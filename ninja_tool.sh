#!/bin/bash

# Colors
RED='\033[1;31m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
BLUE='\033[1;34m'
CYAN='\033[1;36m'
PURPLE='\033[1;35m'
WHITE='\033[1;37m'
NC='\033[0m'

# Animation functions
typewriter() {
    text=$1
    delay=0.05
    
    echo -n -e "${GREEN}"
    for (( i=0; i<${#text}; i++ )); do
        echo -n "${text:$i:1}"
        sleep $delay
    done
    echo -e "${NC}"
}

ninja_star() {
    echo -e "${RED}"
    echo "    ⠀⠀⠀⠀⠀⠀⠀⢀⣤⣶⣶⣦⣄⠀⠀⠀⠀⠀⠀⠀"
    echo "    ⠀⠀⠀⠀⠀⢀⣴⣿⣿⣿⣿⣿⣿⣷⣄⠀⠀⠀⠀⠀"
    echo "    ⠀⠀⠀⠀⣠⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⡄⠀⠀⠀"
    echo "    ⠀⠀⠀⣴⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣄⠀⠀"
    echo "    ⠀⠀⣼⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡆⠀"
    echo "    ⠀⣸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡀"
    echo "    ⢀⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣇"
    echo "    ⠸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿"
    echo "    ⠀⢻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿"
    echo "    ⠀⠀⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⠀"
    echo "    ⠀⠀⠀⠙⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠋⠀⠀"
    echo "    ⠀⠀⠀⠀⠀⠉⠛⠻⠿⠿⠿⠿⠿⠟⠛⠉⠀⠀⠀⠀"
    echo -e "${NC}"
}

matrix_effect() {
    echo -e "${GREEN}"
    chars="abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789@#$%^&*()"
    for i in {1..30}; do
        echo -n "        "
        for j in {1..50}; do
            echo -n "${chars:$((RANDOM % ${#chars})):1}"
        done
        echo ""
        sleep 0.1
    done
    echo -e "${NC}"
}

cyber_border() {
    echo -e "${CYAN}"
    echo "╔════════════════════════════════════════════════════════════╗"
    echo "║                                                            ║"
    echo -e "║$1║"
    echo "║                                                            ║"
    echo "╚════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
}

# Welcome sound (if termux-api is available)
play_welcome_sound() {
    # Try to play a beep sound
    termux-beep -d 100 -f 800 -r 2 2>/dev/null || \
    echo -e "\a" || \
    play -n synth 0.1 sine 800 2>/dev/null
}

# Voice welcome (if termux-tts-speak is available)
voice_welcome() {
    termux-tts-speak "Welcome to Ninja Cyber Tool" 2>/dev/null &
}

# Main banner with animation
show_banner() {
    clear
    matrix_effect
    clear
    
    echo -e "${RED}"
    figlet -f slant "NINJA CYBER" 2>/dev/null || echo "NINJA CYBER TOOL"
    echo -e "${GREEN}"
    figlet -f small "MULTI TOOL" 2>/dev/null || echo "MULTI TOOL"
    echo -e "${NC}"
    
    ninja_star
    
    cyber_border "    🏮  WELCOME TO NINJA CYBER MULTI-TOOL  🏮    "
    
    echo -e "\n${YELLOW}"
    typewriter "Initializing cyber systems..."
    sleep 1
    typewriter "Loading ninja modules..."
    sleep 1
    typewriter "Establishing secure connection..."
    sleep 1
    echo -e "${NC}"
    
    play_welcome_sound
    voice_welcome
    
    sleep 2
}

# System information with style
system_info() {
    clear
    echo -e "${GREEN}"
    figlet -f small "SYSTEM INFO" 2>/dev/null || echo "=== SYSTEM INFORMATION ==="
    echo -e "${NC}"
    
    echo -e "${CYAN}╔════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║           ${RED}⚡ NINJA SCAN ⚡${CYAN}             ║${NC}"
    echo -e "${CYAN}╚════════════════════════════════════════╝${NC}"
    
    echo -e "\n${YELLOW}🎯 Device Intelligence:${NC}"
    echo -e "  ${GREEN}├─ ${WHITE}Hostname: ${RED}$(uname -n)${NC}"
    echo -e "  ${GREEN}├─ ${WHITE}OS: ${RED}$(uname -o)${NC}"
    echo -e "  ${GREEN}├─ ${WHITE}Kernel: ${RED}$(uname -r)${NC}"
    echo -e "  ${GREEN}├─ ${WHITE}Architecture: ${RED}$(uname -m)${NC}"
    
    echo -e "\n${YELLOW}💾 System Resources:${NC}"
    echo -e "  ${GREEN}├─ ${WHITE}CPU: ${RED}$(cat /proc/cpuinfo | grep 'model name' | head -1 | cut -d':' -f2 | sed 's/^[ \t]*//')${NC}"
    echo -e "  ${GREEN}├─ ${WHITE}Memory: ${RED}$(free -h | grep Mem: | awk '{print $2}') Total${NC}"
    echo -e "  ${GREEN}├─ ${WHITE}Storage: ${RED}$(df -h / | grep / | awk '{print $4}') Free${NC}"
    
    # Battery info with animation
    battery=$(termux-battery-status 2>/dev/null | grep percentage | cut -d':' -f2 | tr -d ' ,}' | sed 's/"//g')
    if [ ! -z "$battery" ]; then
        echo -e "  ${GREEN}├─ ${WHITE}Battery: ${RED}${battery}%${NC}"
        if [ "$battery" -lt 20 ]; then
            echo -e "  ${GREEN}└─ ${RED}⚡ LOW BATTERY WARNING! ⚡${NC}"
        else
            echo -e "  ${GREEN}└─ ${GREEN}🔋 Power: Optimal${NC}"
        fi
    fi
    
    echo -e "\n${CYAN}╔════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║          ${RED}👁️ SCAN COMPLETE 👁️${CYAN}           ║${NC}"
    echo -e "${CYAN}╚════════════════════════════════════════╝${NC}"
}

# Network scanner with ninja style
network_scan() {
    clear
    echo -e "${RED}"
    figlet -f small "NINJA SCAN" 2>/dev/null || echo "=== NINJA NETWORK SCAN ==="
    echo -e "${NC}"
    
    echo -e "${CYAN}╔════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║           ${GREEN}🌐 NETWORK TOOLS 🌐${CYAN}           ║${NC}"
    echo -e "${CYAN}╚════════════════════════════════════════╝${NC}"
    
    echo -e "\n${YELLOW}1. ${GREEN}Target Reconnaissance${NC}"
    echo -e "${YELLOW}2. ${GREEN}Port Vulnerability Scan${NC}"
    echo -e "${YELLOW}3. ${GREEN}Wireless Intelligence${NC}"
    echo -e "${YELLOW}4. ${RED}Back to Dojo${NC}"
    
    echo -e "\n${CYAN}Enter your command: ${NC}"
    read net_choice
    
    case $net_choice in
        1)
            echo -e "\n${RED}🎯 Target IP/Domain: ${NC}"
            read target
            echo -e "${GREEN}Launching ping probe...${NC}"
            ping -c 4 $target | while read line; do
                echo -e "${YELLOW}⚡ $line${NC}"
                sleep 0.1
            done
            ;;
        2)
            echo -e "\n${RED}🎯 Target IP: ${NC}"
            read target
            echo -e "${RED}🚨 Port Range (1-1000): ${NC}"
            read ports
            echo -e "${GREEN}Initiating stealth port scan...${NC}"
            nmap -p $ports $target 2>/dev/null | while read line; do
                if [[ $line == *"open"* ]]; then
                    echo -e "${RED}🔓 $line${NC}"
                else
                    echo -e "${YELLOW}🔒 $line${NC}"
                fi
            done || echo -e "${RED}Nmap not found. Install with: pkg install nmap${NC}"
            ;;
        3)
            echo -e "\n${GREEN}Gathering wireless intelligence...${NC}"
            termux-wifi-connectioninfo
            echo -e "\n${YELLOW}Scanning for access points...${NC}"
            termux-wifi-scaninfo
            ;;
        4) return ;;
        *) echo -e "${RED}Invalid command!${NC}" ;;
    esac
}

# File manager with ninja theme
file_manager() {
    clear
    echo -e "${GREEN}"
    figlet -f small "SHADOW FILES" 2>/dev/null || echo "=== SHADOW FILE SYSTEM ==="
    echo -e "${NC}"
    
    echo -e "${RED}Current directory: ${CYAN}$(pwd)${NC}"
    echo -e "\n${YELLOW}1. ${GREEN}List Hidden Files${NC}"
    echo -e "${YELLOW}2. ${GREEN}Change Location${NC}"
    echo -e "${YELLOW}3. ${GREEN}Create Safe House${NC}"
    echo -e "${YELLOW}4. ${RED}Eliminate Target${NC}"
    echo -e "${YELLOW}5. ${GREEN}Back to Dojo${NC}"
    
    echo -e "\n${CYAN}Enter your command: ${NC}"
    read file_choice
    
    case $file_choice in
        1) 
            echo -e "\n${GREEN}Revealing all files...${NC}"
            ls -la | while read line; do
                echo -e "${YELLOW}$line${NC}"
                sleep 0.05
            done
            ;;
        2)
            echo -e "\n${RED}Enter new location: ${NC}"
            read dir_path
            cd "$dir_path" 2>/dev/null && echo -e "${GREEN}Location changed!${NC}" || echo -e "${RED}Target location not found!${NC}"
            ;;
        3)
            echo -e "\n${RED}Enter safe house name: ${NC}"
            read dir_name
            mkdir "$dir_name" && echo -e "${GREEN}Safe house created!${NC}" || echo -e "${RED}Failed to create safe house!${NC}"
            ;;
        4)
            echo -e "\n${RED}Enter target to eliminate: ${NC}"
            read to_delete
            rm -rf "$to_delete" && echo -e "${GREEN}Target eliminated!${NC}" || echo -e "${RED}Elimination failed!${NC}"
            ;;
        5) return ;;
        *) echo -e "${RED}Invalid command!${NC}" ;;
    esac
}

# Security tools with cyber theme
security_tools() {
    clear
    echo -e "${RED}"
    figlet -f small "CYBER FORGE" 2>/dev/null || echo "=== CYBER FORGE ==="
    echo -e "${NC}"
    
    echo -e "${CYAN}╔════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║           ${GREEN}🔐 SECURITY TOOLS 🔐${CYAN}          ║${NC}"
    echo -e "${CYAN}╚════════════════════════════════════════╝${NC}"
    
    echo -e "\n${YELLOW}1. ${GREEN}Generate Shadow Password${NC}"
    echo -e "${YELLOW}2. ${GREEN}Encrypt Secret File${NC}"
    echo -e "${YELLOW}3. ${GREEN}Decrypt Secret File${NC}"
    echo -e "${YELLOW}4. ${GREEN}Create Digital Fingerprint${NC}"
    echo -e "${YELLOW}5. ${RED}Back to Dojo${NC}"
    
    echo -e "\n${CYAN}Enter your command: ${NC}"
    read sec_choice
    
    case $sec_choice in
        1)
            echo -e "\n${RED}Password length: ${NC}"
            read length
            echo -e "${GREEN}Generating shadow password...${NC}"
            password=$(openssl rand -base64 48 | cut -c1-$length)
            echo -e "${YELLOW}🔑 Your shadow password: ${RED}$password${NC}"
            ;;
        2)
            echo -e "\n${RED}File to encrypt: ${NC}"
            read filename
            echo -e "${GREEN}Encrypting with ninja cipher...${NC}"
            openssl aes-256-cbc -a -salt -in "$filename" -out "$filename.ninja" && \
            echo -e "${GREEN}✅ File encrypted: ${filename}.ninja${NC}" || \
            echo -e "${RED}❌ Encryption failed!${NC}"
            ;;
        3)
            echo -e "\n${RED}File to decrypt: ${NC}"
            read filename
            echo -e "${GREEN}Decrypting ninja secrets...${NC}"
            openssl aes-256-cbc -d -a -in "$filename" -out "${filename%.ninja}" && \
            echo -e "${GREEN}✅ Secrets revealed!${NC}" || \
            echo -e "${RED}❌ Decryption failed!${NC}"
            ;;
        4)
            echo -e "\n${RED}File for fingerprint: ${NC}"
            read filename
            echo -e "${GREEN}Creating digital fingerprint...${NC}"
            echo -e "${YELLOW}🔍 MD5:    ${RED}$(md5sum "$filename" 2>/dev/null | cut -d' ' -f1)${NC}"
            echo -e "${YELLOW}🔍 SHA256: ${RED}$(sha256sum "$filename" 2>/dev/null | cut -d' ' -f1)${NC}"
            ;;
        5) return ;;
        *) echo -e "${RED}Invalid command!${NC}" ;;
    esac
}

# Main menu with ninja theme
show_menu() {
    echo -e "\n${CYAN}╔════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║           ${RED}🏯 NINJA DOJO 🏯${CYAN}             ║${NC}"
    echo -e "${CYAN}╚════════════════════════════════════════╝${NC}"
    
    echo -e "\n${YELLOW}1.  ${GREEN}System Intelligence${NC}    ${RED}👁️${NC}"
    echo -e "${YELLOW}2.  ${GREEN}Network Reconnaissance${NC}  ${RED}🌐${NC}"
    echo -e "${YELLOW}3.  ${GREEN}Shadow File System${NC}      ${RED}📁${NC}"
    echo -e "${YELLOW}4.  ${GREEN}Weapon Package Manager${NC}  ${RED}⚔️${NC}"
    echo -e "${YELLOW}5.  ${GREEN}Stealth Text Editor${NC}     ${RED}📝${NC}"
    echo -e "${YELLOW}6.  ${GREEN}Ninja Calculator${NC}        ${RED}🧮${NC}"
    echo -e "${YELLOW}7.  ${GREEN}Download Tactics${NC}        ${RED}⬇️${NC}"
    echo -e "${YELLOW}8.  ${GREEN}Cyber Forge${NC}             ${RED}🔐${NC}"
    echo -e "${YELLOW}9.  ${GREEN}Shadow Backup${NC}           ${RED}💾${NC}"
    echo -e "${YELLOW}10. ${RED}Exit Dojo${NC}                ${RED}🚪${NC}"
    
    echo -e "\n${RED}🗡️  Enter your choice (1-10): ${NC}"
}

# Main execution
main() {
    show_banner
    
    while true; do
        show_menu
        read choice
        
        case $choice in
            1) system_info ;;
            2) network_scan ;;
            3) file_manager ;;
            4) 
                echo -e "\n${GREEN}Launching weapon package manager...${NC}"
                pkg update && pkg upgrade
                ;;
            5)
                echo -e "\n${RED}Enter file name: ${NC}"
                read filename
                nano "$filename" 2>/dev/null || vi "$filename" 2>/dev/null || echo -e "${RED}No stealth editor available${NC}"
                ;;
            6)
                echo -e "\n${RED}Enter ninja calculation: ${NC}"
                read expression
                result=$(echo "$expression" | bc -l 2>/dev/null)
                echo -e "${GREEN}🎯 Result: ${RED}$result${NC}"
                ;;
            7)
                echo -e "\n${RED}Enter target URL: ${NC}"
                read url
                echo -e "${GREEN}Initiating stealth download...${NC}"
                wget "$url" && echo -e "${GREEN}✅ Download complete!${NC}" || echo -e "${RED}❌ Download failed!${NC}"
                ;;
            8) security_tools ;;
            9)
                echo -e "\n${RED}Directory to backup: ${NC}"
                read source_dir
                backup_file="shadow_backup_$(date +%Y%m%d_%H%M%S)"
                tar -czf "$backup_file.tar.gz" "$source_dir" && \
                echo -e "${GREEN}✅ Shadow backup created: $backup_file.tar.gz${NC}" || \
                echo -e "${RED}❌ Backup failed!${NC}"
                ;;
            10)
                echo -e "\n${RED}"
                typewriter "Returning to shadows..."
                typewriter "Ninja out!"
                echo -e "${NC}"
                play_welcome_sound
                exit 0
                ;;
            *)
                echo -e "${RED}"
                typewriter "Invalid command! The dojo does not recognize this technique."
                echo -e "${NC}"
                ;;
        esac
        
        echo -e "\n${YELLOW}Press Enter to return to dojo...${NC}"
        read
        clear
    done
}

# Check if running in Termux
if [ ! -d "/data/data/com.termux/files/usr" ]; then
    echo -e "${RED}Warning: This script is designed for Termux!${NC}"
    echo -e "${YELLOW}Continue anyway? (y/n): ${NC}"
    read answer
    if [ "$answer" != "y" ]; then
        exit 1
    fi
fi

# Start the ninja tool
main