# 📋 Changelog

All notable progress in this learning journey will be documented here.
This file follows the [Keep a Changelog](https://keepachangelog.com/en/1.0.0/) format.

## [Week 1] - 2026-11-30
### Added
- Repository structure and professional README
- Week 1 Linux Foundations documentation
- Three Bash scripts: `deploy.sh`, `setup.sh`, `network_check.sh`
- SSH key generation walkthrough
- Mistakes & debugging journal (`mistakes-and-fixes.md`)
- Command cheat sheet

### Learned
- Terminal navigation (`cd`, `ls`, `pwd`) and file manipulation (`cp`, `mv`, `rm`)
- Linux permissions (`chmod`, `chown`, `ls -l`)
- Bash scripting basics (variables, shebang, command substitution)
- SSH key pair generation (`ssh-keygen`)
- Basic networking (public IP discovery with `curl`)

### Fixed (Mistakes & Debugging)
- **"Permission denied" error**: Diagnosed missing execute bit, fixed using `chmod +x`.
- **Accidental file naming error**: Accidentally saved script as `nano` instead of `setup.sh`. Fixed by removing the bad file and verifying filenames with `ls -l` before running.
- **Typo in chmod command**: Capitalized `X` and typed `.xh`. Fixed by using Tab-autocomplete to avoid typos.

## [Week 2] - Upcoming
### Planned
- AWS Free Tier account creation
- Billing alerts and budget setup
- First EC2 instance launch
- SSH connection to remote cloud server
