# Change Log

## 1.2 - 2025-12-11
- Require explicit `disks=` (no auto-discovery of all sd* devices)
- Unify config path to `/etc/disks-spindown.conf` for script, systemd, and OpenRC
- Harden shell: quoting, disk name validation, dependency checks, safer smartctl handling
- Fix config `source` redirect; fix systemd Description; package OpenRC init script
- Expand README; Makefile `clean` / `.PHONY`

## 1.1 - 2025-05-25
- Fix logging

## 1.0 - 2025-05-25
- Change default settings
- Reduce number of messages in logs
- Use templates in build scripts

## 0.9 - 2025-02-01
- Build rpm and deb for release

## 0.8 - 2025-01-30
- Provide support for openrc

## 0.7- 2024-11-11
- Switch to bash
- Simplify code

## 0.6 - 2023-08-15
- Refactor code
- Switch to c++

## 0.5 - 2023-07-30
- Refactor code

## 0.4 - 2022-03-16
- Fix typos

## 0.3 - 2022-03-11
- Add dependencies to RPM

## 0.2 - 2022-03-10
- Use system logger

## 0.1 - 2022-03-10
- Initial release
