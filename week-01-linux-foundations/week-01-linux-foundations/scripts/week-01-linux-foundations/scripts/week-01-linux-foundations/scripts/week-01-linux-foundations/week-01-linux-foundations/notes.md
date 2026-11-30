# 📓 Week 1: Personal Study Notes

## Day 1: Terminal Basics
- The terminal is not scary. It's just text-based buttons.
- Everything in Linux is a file. Even hardware devices.
- The file system is a tree. `/` is the root (top of the tree).
- My home directory is where my personal stuff lives.

## Day 2: File Manipulation
- `rm` is PERMANENT. There is no recycle bin in the terminal.
- Always double-check before running `rm -r`.
- `mv` does double duty: it moves AND renames.

## Day 3: Permissions
- This is the most important concept for cloud security.
- If a hacker gets into your server, permissions are what stop 
  them from modifying critical files.
- The numeric system (755, 644, 700) is just shorthand for rwx.
- 7 = 4+2+1 = read+write+execute

## Day 4: Bash Scripting
- Scripts are just lists of commands that run in order.
- The shebang (`#!/bin/bash`) tells Linux WHICH interpreter to use.
- Variables don't use `$` when assigning, only when reading:
  - `NAME="John"` (assigning)
  - `echo $NAME` (reading)
- `$(command)` runs a command and returns its output.

## Day 5: Networking & SSH
- Every device on a network has an IP address.
- Ports determine WHICH service gets the traffic.
  - Port 22 = SSH
  - Port 80 = HTTP
  - Port 443 = HTTPS
- SSH keys are more secure than passwords.
- NEVER share your private key. Treat it like your house key.
- Your public key is like your lock — you can put it on any door.

## Key Mental Models
- **Cloud = Someone else's Linux server**
- **Terminal = The remote control for that server**
- **SSH = The secure tunnel to reach it**
- **Permissions = The bouncer at the door**

## Questions for Next Week
- [ ] How do I actually create a server in the cloud?
- [ ] What is a VPC and why does it matter?
- [ ] How do Security Groups work (firewalls)?
- [ ] What's the difference between a region and availability zone?
