Name:           count-files
Version:        2.0
Release:        1%{?dist}
Summary:        Advanced script to count regular files in directories
License:        MIT
URL:            https://github.com/vikavab/lab_lin
Source0:        %{name}-%{version}.tar.gz
BuildArch:      noarch
Requires:       bash
Requires:       coreutils
Requires:       findutils
%description
A Bash utility (v2.0) that counts regular files with custom directory, -r recursive flag, -e extension filter, -h help, and largest file output.
%prep
%setup -q
%install
mkdir -p %{buildroot}%{_bindir}
mkdir -p %{buildroot}%{_sysconfdir}
mkdir -p %{buildroot}%{_mandir}/man1
install -m 755 count_files.sh %{buildroot}%{_bindir}/count_files
install -m 644 count-files.conf %{buildroot}%{_sysconfdir}/count-files.conf
install -m 644 count_files.1 %{buildroot}%{_mandir}/man1/count_files.1
%pre
echo "Preparing to install count-files 2.0..."
%post
echo "count-files 2.0 installed! Run 'count_files -h' or 'man count_files'."
%files
%{_bindir}/count_files
%config(noreplace) %{_sysconfdir}/count-files.conf
%{_mandir}/man1/count_files.1*
%changelog
* Sat Dec 12 2026 Viktoriia Pavlenko <my.acc4homestudy@gmail.com> - 2.0-1
- Release 2.0: add directory argument, -r, -e, -h, and largest file output
* Sat Dec 12 2026 Viktoriia Pavlenko <my.acc4homestudy@gmail.com> - 1.0-1
- Initial package release
