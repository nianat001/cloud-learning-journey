# Week 2: AWS Fundamentals & First Cloud Server

> **Duration**: 7 days  
> **Status**: ✅ Complete  
> **Key Achievement**: Launched and configured a live web server on AWS EC2

## 🎯 What I Accomplished

### Infrastructure Provisioning
- Created AWS Free Tier account with billing alerts ($1.00 budget)
- Launched Amazon Linux 2023 EC2 instance (t2.micro)
- Generated and managed RSA SSH key pairs for secure access
- Used AWS CloudShell for terminal-based operations (bypassed local browser issues)

### Web Server Deployment
- Installed Apache HTTP Server (`httpd`) using `dnf`
- Started and enabled the service for automatic startup
- Created custom HTML landing page
- Configured file permissions and ownership

### Security & Networking
- Configured SSH key-based authentication (replacing password login)
- Managed AWS Security Groups (cloud firewall)
- Opened Port 80 (HTTP) for public web traffic
- Understood inbound vs outbound rules

## 🐛 Major Debugging Wins

### 1. SSH Key Download Issue
**Problem**: Web browser silently blocked `.pem` file download
**Solution**: Used AWS CLI inside CloudShell to generate keys directly:
```bash
aws ec2 create-key-pair --key-name week2-fixed-key --query 'KeyMaterial' --output text | tr -d '\r' > week2-fixed-key.pem
