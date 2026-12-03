# Week 2: AWS Fundamentals & First Cloud Server

> **Status**: ✅ Complete  
> **Key Takeaway**: I launched my first virtual server in the cloud, secured it with SSH keys, and deployed a live web server.

## 🎯 What I Accomplished
- Created an AWS Free Tier account.
- Set up an AWS Budget ($1.00 alarm) for financial safety.
- Launched an Amazon Linux 2023 EC2 instance (t2.micro).
- Generated RSA SSH Key Pairs and managed permissions (`chmod 400`).
- Connected via SSH using AWS CloudShell (bypassing local browser download issues).
- Installed and configured the Apache Web Server (`httpd`).
- Configured AWS Security Groups to allow HTTP (Port 80) traffic.

## 🐛 Major Debugging Win
**Problem**: My browser silently blocked the download of the `.pem` SSH key file, and the CloudShell generated key was corrupted (invalid format).
**Solution**: 
1. Deleted the broken key.
2. Used the AWS CLI inside CloudShell to generate a clean key: `aws ec2 create-key-pair... | tr -d '\r' > key.pem`
3. Launched a fresh EC2 instance bound to the new key.
**Lesson**: When local tools fail, pivot to native cloud tools (CloudShell). Always use `tr -d '\r'` to strip hidden Windows/Mac formatting errors from CLI-generated text files.

## 🔑 Key Commands Learned
| Command | Purpose |
|---------|---------|
| `sudo dnf install httpd -y` | Install Apache Web Server |
| `sudo systemctl start httpd` | Start the web service |
| `sudo systemctl enable httpd` | Auto-start service on boot |
| `echo "text" \| sudo tee file` | Write to a protected root file |
| `ssh -i "key.pem" user@ip` | Securely connect to a server |

## 🔮 Next Week Preview
- VPC (Virtual Private Cloud) Networking
- Understanding Public vs Private Subnets
- Security Groups vs NACLs
