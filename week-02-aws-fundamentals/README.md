# Week 2: AWS Fundamentals & First Cloud Server

> **Status**: ✅ Complete  
> **Key Achievement**: Launched and configured a live web server on AWS EC2.

## 🎯 What I Accomplished
- Created AWS Free Tier account with a $1.00 billing alarm.
- Launched Amazon Linux 2023 EC2 instance (t2.micro).
- Used AWS CloudShell to bypass local SSH key download issues.
- Installed Apache (`httpd`) and opened Port 80 in Security Groups.

## 🐛 Major Debugging Win
**Problem**: Ran `systemctl` on my local Mac instead of the EC2 server.
**Solution**: Learned to check the terminal prompt to know WHERE I was:
- `legover@Mac %` = Local (Stop!)
- `[cloudshell-user@...]$` = AWS CloudShell (Use AWS CLI)
- `[ec2-user@ip-10...]$` = EC2 Server (Run `systemctl` here!)
