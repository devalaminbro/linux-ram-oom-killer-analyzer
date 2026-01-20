```bash
#!/bin/bash

# ============================================================
# Linux OOM (Out of Memory) Investigator & Fixer
# Author: Sheikh Alamin Santo
# Use Case: Diagnoses RAM crashes & adds Swap
# ============================================================

# Color Codes
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${GREEN}==============================================${NC}"
echo -e "${GREEN}   LINUX MEMORY & OOM INVESTIGATOR            ${NC}"
echo -e "${GREEN}==============================================${NC}"

# 1. Check RAM Status
echo -e "\n${YELLOW}[+] Current Memory Status:${NC}"
free -h

# 2. Search for Previous OOM Kills in Logs
echo -e "\n${YELLOW}[+] Checking Logs for 'Out of Memory' events...${NC}"
if grep -i "Out of memory" /var/log/syslog /var/log/kern.log 2>/dev/null; then
    echo -e "${RED}[!] WARNING: OOM Killer events detected!${NC}"
    grep -i "Out of memory" /var/log/syslog /var/log/kern.log | tail -n 5
    echo "..."
else
    echo -e "${GREEN}[OK] No recent OOM kills found in standard logs.${NC}"
fi

# 3. Show Top 5 Memory Hogs
echo -e "\n${YELLOW}[+] Top 5 Processes Consuming RAM:${NC}"
ps aux --sort=-%mem | head -n 6

# 4. Check for Swap
SWAP_TOTAL=$(free | grep Swap | awk '{print $2}')

if [ "$SWAP_TOTAL" -eq 0 ]; then
    echo -e "\n${RED}[CRITICAL] No Swap Memory Detected!${NC}"
    echo "Without Swap, Linux will kill services immediately when RAM is full."
    
    read -p "Do you want to create a 2GB Emergency Swap file? (y/n): " CREATE_SWAP
    if [ "$CREATE_SWAP" == "y" ]; then
        echo -e "${GREEN}[+] Creating /swapfile (2GB)...${NC}"
        fallocate -l 2G /swapfile
        chmod 600 /swapfile
        mkswap /swapfile
        swapon /swapfile
        echo '/swapfile none swap sw 0 0' >> /etc/fstab
        echo -e "${GREEN}[SUCCESS] Swap Enabled!${NC}"
        free -h
    fi
else
    echo -e "\n${GREEN}[OK] Swap is enabled.${NC}"
fi
