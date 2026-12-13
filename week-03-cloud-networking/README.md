# Week 3: Cloud Networking & Custom VPC Architecture

> **Status**: ✅ Complete  
> **Key Achievement**: Designed and deployed a custom Virtual Private Cloud (VPC) from scratch.

## 🎯 What I Accomplished
- Provisioned a Custom VPC with CIDR `10.0.0.0/16`.
- Carved out Public Subnets (`10.0.1.0/24`).
- Configured an Internet Gateway (IGW) and Route Tables (`0.0.0.0/0`).
- Launched an EC2 instance inside the custom VPC and deployed a live web app.

## 🐛 Major Debugging Win
**The Engine vs. Network Diagnostic**:
My website timed out. I ran `curl http://localhost` inside the server. It returned my HTML, proving the "Engine" (Apache) was fine. This isolated the issue to the "Network" (AWS Security Group was blocking Port 80).
