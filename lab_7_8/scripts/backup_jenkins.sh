#!/bin/bash
BACKUP_DIR="$HOME/jenkins-docker/backups"
SOURCE_DIR="$HOME/jenkins-docker/jenkins_data"
DATE=$(date +%Y-%m-%d_%H-%M-%S)

tar -czf "${BACKUP_DIR}/jenkins_backup_${DATE}.tar.gz" -C "${SOURCE_DIR}" .
find "${BACKUP_DIR}" -name "jenkins_backup_*.tar.gz" -mtime +7 -delete
echo "[$(date)] Backup completed: jenkins_backup_${DATE}.tar.gz"
