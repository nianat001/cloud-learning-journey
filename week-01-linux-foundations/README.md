# Week 1: Linux Foundations & Bash Scripting

> **Duration**: 7 days  
> **Status**: ✅ Complete  
> **Key Takeaway**: The cloud is just someone else's Linux server. 
> Master the terminal, master the cloud.

## 🎯 Learning Objectives

- [x] Navigate the Linux file system without a GUI
- [x] Create, edit, move, copy, and delete files/directories
- [x] Understand and modify file permissions
- [x] Write and execute Bash scripts
- [x] Understand IP addresses and basic networking
- [x] Generate and manage SSH key pairs

## 📚 Topics Covered

### 1. Terminal Navigation
The terminal is the primary interface for cloud engineers. No mouse allowed.

| Command | Purpose | Example |
|---------|---------|---------|
| `pwd` | Print current directory | `pwd` → `/home/user` |
| `ls` | List files | `ls -la` (detailed + hidden) |
| `cd` | Change directory | `cd /var/log` |
| `cd ~` | Go home | Returns to `/home/username` |
| `cd ..` | Go up one level | Moves to parent directory |

### 2. File & Directory Manipulation

| Command | Purpose | Example |
|---------|---------|---------|
| `mkdir` | Create folder | `mkdir my_project` |
| `touch` | Create empty file | `touch notes.txt` |
| `cp` | Copy file | `cp file.txt backup.txt` |
| `mv` | Move/Rename | `mv old.txt new.txt` |
| `rm` | Delete file | `rm file.txt` |
| `rm -r` | Delete folder + contents | `rm -r my_folder/` |

### 3. File Editing with Nano

| Shortcut | Action |
|----------|--------|
| `nano filename` | Open/create file |
| `Ctrl + O` | Save (Write Out) |
| `Enter` | Confirm filename |
| `Ctrl + X` | Exit editor |
| `Ctrl + K` | Cut line |
| `Ctrl + U` | Paste line |

### 4. Linux Permissions (Critical for Cloud Security)

Permissions are displayed as: `-rwxr-xr--`

| Position | Meaning |
|----------|---------|
| 1st char | File type (`-` = file, `d` = directory) |
| Chars 2-4 | Owner permissions |
| Chars 5-7 | Group permissions |
| Chars 8-10 | Others permissions |

**Permission Values:**

| Letter | Meaning | Numeric |
|--------|---------|---------|
| `r` | Read | 4 |
| `w` | Write | 2 |
| `x` | Execute | 1 |
| `-` | No permission | 0 |

**Common chmod examples:**
```bash
chmod 755 script.sh   # Owner: rwx, Group: r-x, Others: r-x
chmod 700 secret.sh   # Only owner can do anything
chmod 644 config.txt  # Owner: rw-, Others: r--
chmod +x script.sh    # Add execute permission
