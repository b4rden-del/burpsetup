# Burpsuite setup tool
A mini script made for start burpsuite graphically in android Kali Nethunter(both rooted and rootless) without using VNC apps.
---
## ⚠️ DISCLAIMER
> **WARNING:** Misuses of this script can be illegal. Developer will not be responsible for it. This tool also can change some configurations sometimes(in rare cases) in your kali machine. So read the source code of 'config.sh' once.
---
Installation guide:
1. **Make sure git package is installed in your Kali Nethunter.**
2. **Clone this tool.**
   ```bash
   git clone https://www.github.com/b4rden-del/burpsetup
   ```
---
How to use?
1. **Change directory into burpsetup:**
   ```bash
   cd burpsetup
   ```
2. **Configure enviroment (Only for first time):**
   ```bash
   bash configure.sh
   ```
3. **Make script executable:**
   ```bash
   chmod +x burpsuite-start.sh
   ```
4. **Run script:**
   ```bash
   ./burpsuite-start.sh
   ```
5. **Open browser and visit http://127.0.0.1:8081 and click on vnc.html to use burp suite.**
## Thank You!
