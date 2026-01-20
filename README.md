# 🧠 Linux RAM OOM Killer Analyzer & Fixer

![OS](https://img.shields.io/badge/OS-Ubuntu%20%7C%20CentOS%20%7C%20Debian-orange)
![Issue](https://img.shields.io/badge/Issue-Out%20Of%20Memory%20(OOM)-red)
![Fix](https://img.shields.io/badge/Fix-Swap%20Memory-green)

## 🆘 The Problem
Your database (MySQL/PostgreSQL) or Web Server keeps crashing unexpectedly without any application errors.
If you check the system logs, you see:
> `Out of memory: Kill process 1234 (mysqld) score 900 or sacrifice child`

This is the Linux Kernel's **OOM Killer** terminating your services because the physical RAM is exhausted.

## 🛠️ The Solution
This repository contains a unified script that:
1.  **Detects OOM Kills:** Scans system logs to find exactly when and which process was killed.
2.  **Analyzes Usage:** Lists the top processes currently consuming memory.
3.  **Adds Emergency Swap:** If no Swap memory is detected, it automatically creates a 2GB Swap file to act as a safety buffer.

## 🚀 Usage Guide

### Step 1: Run the Investigator
Download and run the script on the affected server:
```bash
sudo ./oom_investigator.sh

Step 2: Analyze Output
The script will show you:

Recent "Kill" events from kern.log or syslog.

Current RAM/Swap status.

Step 3: Apply Fix (Swap)
If the script detects 0 Bytes Swap, it will ask to create a Swap file. Type y to create it instantly. This usually stops immediate crashes.

Author: Sheikh Alamin Santo
Cloud Infrastructure Specialist
