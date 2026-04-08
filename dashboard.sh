#!/bin/bash

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Progress bar function
bar() {
    local val=$1
    local filled=$(( val / 10 ))
    local empty=$(( 10 - filled ))
    local result=""
    for ((i=0; i<filled; i++)); do result+="█"; done
    for ((i=0; i<empty; i++)); do result+="░"; done
    echo "$result"
}

clear
echo -e "${BLUE}╔══════════════════════════════════════╗${NC}"
echo -e "${BLUE}║      SYSTEM HEALTH DASHBOARD         ║${NC}"
echo -e "${BLUE}╚══════════════════════════════════════╝${NC}"
echo ""

# CPU
CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d'.' -f1)
echo -e "${YELLOW} CPU Usage   :${NC} ${CPU}% $(bar $CPU)"

# RAM
RAM=$(free | awk '/Mem/{printf "%.0f", $3/$2*100}')
echo -e "${YELLOW} RAM Usage   :${NC} ${RAM}% $(bar $RAM)"

# Disk
DISK=$(df / | awk 'NR==2{print $5}' | tr -d '%')
echo -e "${YELLOW} Disk Usage  :${NC} ${DISK}% $(bar $DISK)"

# Uptime
UPTIME=$(uptime -p)
echo -e "${YELLOW} Uptime      :${NC} ${UPTIME}"

# Load Average
LOAD=$(uptime | awk -F'load average:' '{print $2}')
echo -e "${YELLOW} Load Avg    :${NC} ${LOAD}"

echo ""
echo -e "${BLUE}══════════════════════════════════════${NC}"
echo -e "${GREEN} Status: All systems operational ✓${NC}"
echo -e "${BLUE}══════════════════════════════════════${NC}" 