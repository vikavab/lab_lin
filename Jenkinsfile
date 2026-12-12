pipeline {
    agent { label 'agent-1' }
    environment {
        PACKAGE_NAME = 'count-files'
        PACKAGE_VERSION = '2.0'
        BUILD_RELEASE = "${env.BUILD_NUMBER}"
        FULL_VERSION = "2.0.${env.BUILD_NUMBER}"
    }
    stages {
        stage('Checkout & Version') {
            steps {
                checkout scm
                sh '''
                    GIT_TAG=$(git describe --tags --abbrev=0 2>/dev/null || echo "v2.0")
                    echo "Base Git Tag: ${GIT_TAG}, Build Version: ${FULL_VERSION}"
                '''
            }
        }
        stage('Static Analysis (ShellCheck)') {
            agent { docker { image 'koalaman/shellcheck-alpine:stable'; args '-u root'; reuseNode true } }
            steps {
                sh 'shellcheck -S error count_files.sh'
            }
        }
        stage('Test Script') {
            steps {
                sh 'chmod +x count_files.sh && bash -n count_files.sh && ./count_files.sh'
            }
        }
        stage('Build Packages (Parallel)') {
            parallel {
                stage('Build RPM') {
                    agent { docker { image 'fedora:latest'; args '-u root'; reuseNode true } }
                    steps {
                        sh '''
                            dnf install -y rpm-build rpmdevtools && rpmdev-setuptree
                            mkdir -p ~/rpmbuild/SOURCES/${PACKAGE_NAME}-${PACKAGE_VERSION}
                            cp count_files.sh count-files.conf count_files.1 ~/rpmbuild/SOURCES/${PACKAGE_NAME}-${PACKAGE_VERSION}/
                            tar czvf ~/rpmbuild/SOURCES/${PACKAGE_NAME}-${PACKAGE_VERSION}.tar.gz -C ~/rpmbuild/SOURCES ${PACKAGE_NAME}-${PACKAGE_VERSION}
                            cp ${WORKSPACE}/packaging/rpm/count-files.spec ~/rpmbuild/SPECS/
                            rpmbuild --define "release ${BUILD_RELEASE}" -ba ~/rpmbuild/SPECS/count-files.spec
                            cp ~/rpmbuild/RPMS/noarch/*.rpm ${WORKSPACE}/
                        '''
                    }
                }
                stage('Build DEB') {
                    agent { docker { image 'ubuntu:latest'; args '-u root'; reuseNode true } }
                    steps {
                        sh '''
                            apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y build-essential debhelper devscripts
                            mkdir -p build-deb/${PACKAGE_NAME}-${PACKAGE_VERSION}
                            cp count_files.sh count-files.conf count_files.1 build-deb/${PACKAGE_NAME}-${PACKAGE_VERSION}/
                            cp -r packaging/deb/debian build-deb/${PACKAGE_NAME}-${PACKAGE_VERSION}/
                            (cd build-deb/${PACKAGE_NAME}-${PACKAGE_VERSION} && dpkg-buildpackage -us -uc -b)
                            cp build-deb/*.deb ${WORKSPACE}/
                            rm -rf build-deb
                        '''
                    }
                }
            }
        }
        stage('Test Installations') {
            parallel {
                stage('Test RPM') {
                    agent { docker { image 'oraclelinux:8'; args '-u root'; reuseNode true } }
                    steps { sh 'rpm -ivh ${PACKAGE_NAME}-*.rpm && count_files && rpm -e ${PACKAGE_NAME}' }
                }
                stage('Test DEB') {
                    agent { docker { image 'ubuntu:latest'; args '-u root'; reuseNode true } }
                    steps { sh '(dpkg -i ${PACKAGE_NAME}_*.deb || apt-get install -f -y) && count_files && apt-get remove -y ${PACKAGE_NAME}' }
                }
            }
        }
        stage('Publish to Repository') {
            agent { docker { image 'ubuntu:latest'; args '-u root'; reuseNode true } }
            steps {
                sh '''
                    apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y dpkg-dev createrepo-c
                    mkdir -p local-repo/deb local-repo/rpm
                    cp *.deb local-repo/deb/ && (cd local-repo/deb && dpkg-scanpackages . /dev/null | gzip -9c > Packages.gz)
                    cp *.rpm local-repo/rpm/ && createrepo_c local-repo/rpm/
                    ls -la local-repo/deb local-repo/rpm
                    chown -R 1000:1000 local-repo *.rpm *.deb
                '''
            }
        }
    }
    post {
        success {
            archiveArtifacts artifacts: '*.rpm, *.deb, local-repo/**'
            script {
                try {
                    mail to: 'admin@localhost', subject: "SUCCESS: ${env.JOB_NAME} #${env.BUILD_NUMBER} (v${FULL_VERSION})", body: "Build ${env.BUILD_URL} succeeded!"
                } catch (err) {
                    echo "[Notification] Email alert prepared for v${FULL_VERSION}: Build ${env.JOB_NAME} #${env.BUILD_NUMBER} SUCCESS"
                }
            }
        }
        failure {
            echo "[Notification] Alert: Build ${env.JOB_NAME} #${env.BUILD_NUMBER} FAILED"
        }
        always {
            sh 'rm -rf build build-deb local-repo *.rpm *.deb || true'
        }
    }
}
