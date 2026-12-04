# Week 3: Cloud Networking & Custom VPC Architecture

> **Duration**: 7 days  
> **Status**: ✅ Complete  
> **Key Achievement**: Designed and deployed a custom Virtual Private Cloud (VPC) from scratch, moving away from the insecure Default VPC.

## 🎯 What I Accomplished

### Network Architecture (Cloud-HQ)
- Provisioned a Custom VPC with a dedicated CIDR block (`10.0.0.0/16`).
- Carved out Public Subnets (`10.0.1.0/24`) for internet-facing resources.
- Configured an Internet Gateway (IGW) to connect the private VPC to the public internet.
- Programmed custom Route Tables (the "GPS") to direct outbound traffic (`0.0.0.0/0`) through the IGW.

### Compute in Custom Networks
- Launched an Amazon Linux 2023 EC2 instance directly into the custom Public Subnet.
- Assigned a Public IP to allow external routing to the internal private IP (`10.0.x.x`).
- Installed and configured Apache (`httpd`) inside the custom network environment.

### Security & Firewalls
- Configured Security Groups to act as stateful cloud firewalls.
- Opened Port 22 (SSH) for secure administration.
- Opened Port 80 (HTTP) for public web traffic.

## 🧠 Core Mental Models Mastered
- **VPC**: The private land I own in the AWS cloud. Nobody else can access it.
- **Subnets**: Neighborhoods inside my land. Public subnets have doors to the internet; private subnets are locked away.
- **Internet Gateway (IGW)**: The main gate connecting my land to the outside world.
- **Route Tables**: The GPS system. Without a route pointing to the IGW, traffic is trapped inside the subnet.
- **Security Groups**: The bouncer at the door of my server. If Port 80 isn't explicitly allowed, the web server is invisible to the world.

## 🐛 Major Debugging Wins

### 1. The "Engine vs. Network" Diagnostic
**Problem**: My web server was running, I had a public IP, but my browser timed out.
**Solution**: I used the `curl http://localhost` command *inside* the server. 
- It returned my HTML, proving the "Engine" (Apache) was working perfectly.
- This isolated the issue to the "Network" (AWS Security Group was blocking Port 80).
**Lesson**: Always split the problem in half. Test the application locally before blaming the cloud firewall.

### 2. Terminal Context Awareness
**Problem**: Kept getting `System has not been booted with systemd` when trying to start Apache.
**Root Cause**: I was accidentally running Linux commands on my local Mac terminal instead of being SSH'd into the EC2 instance.
**Solution**: Learned to strictly monitor the terminal prompt:
- `legover@Dagold-2 ~ %` = Local Mac (Stop! No `systemctl` here).
- `[cloudshell-user@...]$` = AWS CloudShell (Good for AWS CLI).
- `[ec2-user@ip-10-x...]$` = Inside the Server (Run `systemctl` and `dnf` here!).

### 3. The Hidden UI Filters
**Problem**: The AWS Console wasn't showing my newly created subnets.
**Solution**: Bypassed the buggy UI by using the AWS CLI in CloudShell: `aws ec2 describe-subnets --filters "Name=vpc-id,Values=<my-vpc-id>"`. 
**Lesson**: When the graphical interface lies to you, the Command Line Interface (CLI) tells the truth.

## 🔑 Key Commands Mastered

| Command | Purpose |
|---------|---------|
| `aws ec2 describe-subnets` | Bypass UI and verify network components via CLI |
| `curl http://localhost` | Test if the web engine is running internally |
| `cat <<'EOF' \| sudo tee file` | Safely write multi-line text to protected root files |

## 🌐 Live Architecture
**VPC Name**: Cloud-HQ  
**CIDR Block**: 10.0.0.0/16  
**Public Web Server**: Successfully deployed and accessible via HTTP.

## 🔮 Next Week Preview
- Cloud Storage Deep Dive: Amazon S3 (Simple Storage Service)
- Object storage vs Block storage (EBS)
- Hosting a static website directly from an S3 bucket
- IAM Roles: Giving my EC2 server permission to read from S3 securely
