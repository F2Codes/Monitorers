#!/bin/bash
# Monitorers - Simple System Monitor
# Works on Termux (Android) & Linux

# Colors
RED="\e[31m"
GREEN="\e[32m"
YELLOW="\e[33m"
CYAN="\e[36m"
RESET="\e[0m"

echo -e "${CYAN}=============================="
echo -e "   💻 ${YELLOW}System Status Monitor${CYAN}   "
echo -e "==============================${RESET}"

# Date & time
echo -e "📅 ${GREEN}Date:${RESET} $(date)"
echo "------------------------------"

# CPU load
echo -e "🔥 ${GREEN}CPU Load:${RESET}"
uptime | awk -F'load average:' '{ print $2 }'
echo "------------------------------"

# Memory usage
echo -e "🧠 ${GREEN}Memory Usage:${RESET}"
free -h | grep Mem
echo "------------------------------"

# Disk usage
echo -e "💾 ${GREEN}Disk Usage:${RESET}"
df -h | grep '/$'
echo "------------------------------"

# Battery info (Android via termux, Linux via upower/acpi)
if command -v termux-battery-status &> /dev/null; then
    echo -e "🔋 ${GREEN}Battery (Android):${RESET}"
    termux-battery-status
elif command -v upower &> /dev/null; then
    echo -e "🔋 ${GREEN}Battery (Linux PC):${RESET}"
    upower -i $(upower -e | grep BAT) | grep -E "state|to full|percentage"
elif command -v acpi &> /dev/null; then
    echo -e "🔋 ${GREEN}Battery (Linux PC):${RESET}"
    acpi -i
else
    echo -e "🔋 ${RED}Battery info not available${RESET}"
fi
echo "------------------------------"

# Internet check (ping)
if command -v ping &> /dev/null; then
    echo -e "🌐 ${GREEN}Internet Ping (Google):${RESET}"
    ping -c 2 8.8.8.8 | tail -2
else
    echo -e "🌐 ${RED}Ping command not found${RESET}"
fi

echo -e "${CYAN}==============================${RESET}"
