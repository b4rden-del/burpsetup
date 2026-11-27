#!/bin/bash
green='\033[0;32m'
red='\033[1;38;5;196m'
yellow='\033[0;33m'
nc='\033[0m'
Xtigervnc :1 -geometry 720x1600 -depth 24 -rfbport 5901 -SecurityTypes None -localhost > /dev/null 2>&1 &
sleep 2
DISPLAY=:1 openbox > /dev/null 2>&1 &
DISPLAY=:1 burpsuite > /dev/null 2>&1 &
/usr/share/novnc/utils/novnc_proxy --vnc localhost:5901 --listen 8081 > /dev/null 2>&1 &
echo -e "${green}[+]Burpsuite successfully started on http://127.0.0.1:8081 !"
qkill() {
echo -e "\n${yellow}[~]Press 'q' and hit enter to quit!"
read a
if [ $a = "q" ]
then
 pkill -f Xtigervnc; pkill -f novnc_proxy; pkill -f burpsuite &
 echo -e "$\n${red}[-]Terminated! ${nc}"
else
 qkill
fi
}
qkill
