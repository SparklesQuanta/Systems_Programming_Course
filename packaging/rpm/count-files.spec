Name:           count-files
Version:        1.0
Release:        3%{?dist}
Summary:        Script to count regular files in /etc
License:        MIT
URL:            https://github.com/SparklesQuanta/Systems_Programming_Course
Source0:        %{name}-%{version}.tar.gz
BuildArch:      noarch
Requires:       bash
Requires:       coreutils
Requires:       findutils

%description
A Bash script that counts the number of regular files
in the /etc directory, excluding directories and symbolic links.
Default directory and extension are read from /etc/count-files.conf.

%prep
%setup -q

%install
install -D -m 755 count_files.sh %{buildroot}%{_bindir}/count_files
install -D -m 644 count-files.conf %{buildroot}%{_sysconfdir}/count-files.conf

%files
%{_bindir}/count_files
%config(noreplace) %{_sysconfdir}/count-files.conf

%changelog
* Sat Dec 19 2026 Stanislav Pankevych <gate82245@gmail.com> - 1.0-3
- Build package automatically with GitHub Actions
- Add configuration file /etc/count-files.conf

* Thu Dec 17 2026 Stanislav Pankevych <gate82245@gmail.com> - 1.0-1
- Initial package release
