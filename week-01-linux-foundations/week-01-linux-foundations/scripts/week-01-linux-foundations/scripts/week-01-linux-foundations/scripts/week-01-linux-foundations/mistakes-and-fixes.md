# 🐛 Mistakes & Debugging Journal

> Every mistake is a lesson. This document tracks every error I encountered,
> why it happened, and how I fixed it. This is the most valuable file in 
> this repo because it shows real problem-solving.

---

## Mistake #1: "Permission Denied" When Running Script

**Date**: Week 1, Day 3  
**Command that failed**: `./deploy.sh`  
**Error message**: `zsh: permission denied: ./deploy.sh`

### What Happened
I created a Bash script and tried to run it, but Linux refused to execute it.

### Root Cause
The file was created with default permissions (`-rw-r--r--`), which means:
- Owner can Read and Write
- But **nobody can Execute** (the `x` bit was missing)

### How I Diagnosed It
```bash
ls -l deploy.sh
# Output: -rw-r--r-- 1 user user 28 Nov 30 deploy.sh
#                ^^^ No 'x' anywhere!

##The Fix
chmod +x deploy.sh
## Lesson Learned
Always check permissions with ls -l before running a script.
New files are NEVER executable by default. You must explicitly
add the execute bit with chmod +x.
