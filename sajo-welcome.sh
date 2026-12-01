[Cancer666]
#!/bin/bash
# Hanya tampil kalau login pakai terminal interaktif
if [ -n "$SSH_CLIENT" ] && [ -z "$SFTP" ]; then

clear
echo -e "\e[1;36m"
cat << "EOF"
   _____        _       _____ _____ _____  
  / ____|      | |     |  __ \___  |___  | 
 | (___   __ _ | | ___ | |  | |  / /  / /  
  \___ \ / _` || |/ _ \| |  | | / /  / /   
  ____) | (_| || | (_) | |__| |/ /__/ /__  
 |_____/ \__,_||_|\___/|_____//_____/_____|
                                          
       C L O U D   W O R K S T A T I O N
EOF
echo -e "\e[0m"

echo -e "\e[1;33m──────────────────────────────────────────\e[0m"
echo -e "\e[1;32m[+] Hostname :\e[0m $(hostname)"
echo -e "\e[1;32m[+] OS       :\e[0m $(. /etc/os-release && echo $PRETTY_NAME)"
echo -e "\e[1;32m[+] CPU      :\e[0m $(lscpu | grep 'Model name' | awk -F':' '{print $2}' | xargs)"
echo -e "\e[1;32m[+] Core     :\e[0m $(nproc) Core"
echo -e "\e[1;32m[+] RAM      :\e[0m $(free -h | awk '/^Mem:/{print $3"/"$2}')"
echo -e "\e[1;32m[+] Disk     :\e[0m $(df -hP / | awk 'NR==2{print $3"/"$2" ("$5")"}')"
echo -e "\e[1;32m[+] IP       :\e[0m $(hostname -I | awk '{print $1}')"
echo -e "\e[1;33m──────────────────────────────────────────\e[0m"
echo -e "\e[1;36mKetik 'neofetch' untuk info lengkap.\e[0m"
echo -e "\e[1;31m⚠️  Peringatan: File akan hilang jika server restart!\e[0m"
echo ""

fi
