#!/bin/zsh
#
# Author: Th4ntis
# git clone https://github.com/Th4ntis/Kali-Setup.git
#
# Standard Disclaimer: Author assumes no liability for any damage

# status indicators
green='\e[1;33m[+]\e[0m'

clear

echo -e "\n$green [+] Running sudo apt update and sudo apt-upgrade..."
sudo apt-get -qq update
sudo apt-get -y -qq upgrade
echo -e "$green Complete"

echo -e "\n$green [+] Installing tools via apt-get..."
sudo apt install -y -qq terminator neo4j bloodhound bloodhound.py amass pipx git xclip realtek-rtl88xxau-dkms dkms libcurl4-openssl-dev libssl-dev zlib1g-dev libnetfilter-queue-dev libusb-1.0-0-dev libpcap-dev flameshot bridge-utils xfce4-dev-tools pkg-config golang-gir-gio-2.0-dev libgtk-3-dev libwnck-3-dev libxfce4ui-2-dev libxfce4panel-2.0-dev docker.io docker-compose golang-go gpsd gpsd-clients gpsd-tools xorg xrdp autorecon tesseract-ocr antiword
echo -e "$green Complete"

echo -e "\n$green [+] Copying .zshrc to .zshrc.bak"
cp ~/.zshrc .zshrc.bak

echo -e "\n$green [+] Setting up Oh-My-ZSh with P110k theme..."
sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
git clone --quiet --depth=1 https://github.com/romkatv/powerlevel10k.git ~/.powerlevel10k > /dev/null

echo -e "\n$green [+] Grabbing my dot files..."
git clone --quiet https://github.com/Th4ntis/dotfiles.git ~/dotfiles > /dev/null
echo -e "\n$green [+] Complete"

echo -e "\n$green [+] Copying fonts..."
sudo mkdir /usr/share/fonts/truetype/MesloLGS
sudo cp ~/dotfiles/fonts/* /usr/share/fonts/truetype/MesloLGS/

echo -e "\n$green [+] Adding pipx to path"
pipx ensurepath
echo -e "$green Complete"

echo -e "\n$green [+] adding GOPATH to .zshrc"
echo '# GO Path' >> ~/.zshrc
echo 'export GOPATH="$HOME/.go"' >> ~/.zshrc
echo 'export PATH="$PATH:${GOPATH//://bin:}/bin"' >> ~/.zshrc
mkdir -p ~/.go/{bin,pkg,src}
echo -e "$green Complete"

source ~/.zshrc

echo -e "\n$green [+] Installing Netexec via pipx"
sudo apt install -y rustc cargo build-essential pkg-config
pipx install git+https://github.com/Pennyw0rth/NetExec
echo -e "$green Complete"

echo -e "\n$green [+] Installing Dehashed-API-Tool via pipx"
pipx install git+https://github.com/hmaverickadams/DeHashed-API-Tool
echo -e "$green Complete"

echo -e "\n$green [+] Installing ShodanCLI via pipx"
pipx install shodan
echo -e "$green Complete"

echo -e "\n$green [+] Installing ManSpider via pipx"
pipx install git+https://github.com/blacklanternsecurity/MANSPIDER
echo -e "$green Complete"

echo -e "\n$green [+] Installing DonPAPI via pipx"
pipx install donpapi
echo -e "$green Complete"

echo -e "\n$green [+] Making tools folder under ~/Tools"
mkdir ~/Tools

echo -e "\n$green [+] Installiong AzureHound"
git clone --quiet https://github.com/BloodHoundAD/AzureHound.git ~/Tools/AzureHound > /dev/null
cd ~/Tools/AzureHound
go build -ldflags="-s -w -X github.com/bloodhoundad/azurehound/v2/constants.Version=`git describe --tags --exact-match 2> /dev/null || git rev-parse HEAD`"
cd ~/
echo -e "$green Complete"

echo -e "\n$green [+] Getting PEASS in directory ~/Tools/"
git clone --quiet https://github.com/carlospolop/PEASS-ng.git ~/Tools/PEASS-ng > /dev/null
echo -e "$green Complete"

echo -e "\n$green [+] Getting PCredz in directory ~/Tools/"
sudo apt-get install python3-pip libpcap-dev
pip3 install pcapy-ng --break-system-packages
git clone --quiet https://github.com/lgandx/PCredz.git ~/Tools/PCredz > /dev/null
echo -e "$green Complete"

echo -e "\n$green [+] Getting OneDriveUser Enum in directory ~/Tools/"
git clone --quiet https://github.com/nyxgeek/onedrive_user_enum.git ~/Tools/OneDrive_User_Enum > /dev/null
echo -e "$green Complete"

echo -e "\n$green [+] Getting gnmap parser in directory ~/Tools/"
git clone --quiet https://github.com/jasonjfrank/gnmap-parser.git ~/Tools/gnmap-parser > /dev/null
echo -e "$green Complete"

echo -e "\n$green [+] Getting Kerbrute in directory ~/Tools/"
cd ~/Tools/
wget https://github.com/ropnop/kerbrute/releases/download/v1.0.3/kerbrute_linux_amd64
chmod +x kerbrute_linux_amd64
cd ~/
echo -e "$green Complete"

echo -e "\n$green [+] Getting SMBCrunch in directory ~/Tools/"
git clone --quiet https://github.com/Raikia/SMBCrunch.git ~/Tools/SMBCrunch > /dev/null
echo -e "$green Complete"

echo -e "\n$green [+] Getting SMBSpray in directory ~/Tools/"
git clone --quiet https://github.com/absolomb/smbspray.git ~/Tools/smbspray > /dev/null
echo -e "$green Complete"

echo -e "\n$green [+] Getting DNSDumpster in directory ~/Tools/"
git clone --quiet https://github.com/nmmapper/dnsdumpster.git ~/Tools/DNSDumpster > /dev/null
echo -e "$green Complete"

echo -e "\n$green [+] Getting Enum4Linux in directory ~/Tools/"
git clone --quiet https://github.com/cddmp/enum4linux-ng.git ~/Tools/Enum4Linux > /dev/null
echo -e "$green Complete"

echo -e "\n$green [+] Getting Fast Google Dork Scan(FGDS) in directory ~/Tools/"
git clone --quiet https://github.com/IvanGlinkin/Fast-Google-Dorks-Scan.git ~/Tools/Fast-Google-Dorks-Scan > /dev/null
echo -e "$green Complete"

echo -e "\n$green [+] Getting GraphRunner in directory ~/Tools/"
git clone --quiet https://github.com/dafthack/GraphRunner.git ~/Tools/GraphRunner > /dev/null
echo -e "$green Complete"

echo -e "\n$green [+] Getting Seclists in directory ~/Tools/"
git clone --quiet https://github.com/danielmiessler/SecLists.git ~/Tools/Seclists > /dev/null
echo -e "$green Complete"

echo -e "\n$green [+] Getting Statistically likely usernames in directory ~/Tools/"
git clone --quiet https://github.com/insidetrust/statistically-likely-usernames.git ~/Tools/statistically-likely-usernames > /dev/null
echo -e "$green Complete"


echo -e "\n$green [+] Getting krbrelayx in directory ~/Tools/"
git clone --quiet https://github.com/dirkjanm/krbrelayx.git ~/Tools/krbrelayx > /dev/null
echo -e "$green Complete"


echo -e "\n$green [+] Getting PetitPotam in directory ~/Tools/"
git clone --quiet https://github.com/topotam/PetitPotam.git ~/Tools/PetitPotam > /dev/null
echo -e "$green Complete"

# --- AD tooling backported to match the ludus_kali_tools role ---
echo -e "\n$green [+] Installing AD tooling via apt (impacket-scripts, responder, bloodyAD, evil-winrm, sprayhound, hashcat, john)..."
sudo apt install -y -qq impacket-scripts responder bloodyad evil-winrm sprayhound hashcat john
echo -e "$green Complete"

echo -e "\n$green [+] Installing Certipy-AD via pipx"
pipx install certipy-ad
echo -e "$green Complete"

echo -e "\n$green [+] Installing Coercer via pipx"
pipx install coercer
echo -e "$green Complete"

echo -e "\n$green [+] Installing ldapdomaindump via pip"
pip3 install ldapdomaindump --break-system-packages
echo -e "$green Complete"

echo -e "\n$green [+] Installing mitm6 via pipx"
pipx install mitm6
echo -e "$green Complete"

echo -e "\n$green [+] Installing lsassy via pipx"
pipx install lsassy
echo -e "$green Complete"

echo -e "\n$green [+] Installing pypykatz via pipx"
pipx install pypykatz
echo -e "$green Complete"

echo -e "\n$green [+] Installing ldeep via pipx"
pipx install ldeep
echo -e "$green Complete"

echo -e "\n$green [+] Installing adidnsdump via pipx"
pipx install adidnsdump
echo -e "$green Complete"

echo -e "\n$green [+] Getting pyGPOAbuse in directory ~/Tools/"
git clone --quiet https://github.com/Hackndo/pyGPOAbuse.git ~/Tools/pyGPOAbuse > /dev/null
echo -e "$green Complete"

echo -e "\n$green [+] Getting targetedKerberoast in directory ~/Tools/"
git clone --quiet https://github.com/ShutdownRepo/targetedKerberoast.git ~/Tools/targetedKerberoast > /dev/null
echo -e "$green Complete"

echo -e "\n$green [+] Getting gMSADumper in directory ~/Tools/"
git clone --quiet https://github.com/micahvandeusen/gMSADumper.git ~/Tools/gMSADumper > /dev/null
echo -e "$green Complete"

echo -e "\n$green [+] Getting PKINITtools in directory ~/Tools/"
git clone --quiet https://github.com/dirkjanm/PKINITtools.git ~/Tools/PKINITtools > /dev/null
pip3 install -r ~/Tools/PKINITtools/requirements.txt --break-system-packages
echo -e "$green Complete"

echo -e "\n$green [+] Installing Google Chrome..."
wget -q https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb -O ~/Chrome.deb
sudo dpkg -i ~/Chrome.deb;sudo apt install -y -f 2> /dev/null
sudo rm -r ~/Chrome.deb
echo -e "$green Complete"

echo -e "\n$green [+] Installing Bettercap and Bettercap WebUI..."
go install github.com/bettercap/bettercap@latest
sudo ~/.go/bin/bettercap -eval "caplets.update; ui.update; q"
echo -e "$green Complete"

echo -e "\n$green [+] Installing Hashcat Utils"
git clone --quiet https://github.com/hashcat/hashcat-utils.git ~/Tools/hashcat-utils > /dev/null
echo -e "$green Complete"

echo -e "\n$green [+] Installing HCXDumpTool"
git clone --quiet https://github.com/ZerBea/hcxdumptool ~/Tools/hcxdumptool > /dev/null
cd ~/Tools/hcxdumptool && sudo make && sudo make install
cd ~/
echo -e "$green Complete"

echo -e "\n$green [+] Installing HCXTools"
git clone --quiet https://github.com/ZerBea/hcxtools.git ~/Tools/hcxtools > /dev/null
cd ~/Tools/hcxtools&& sudo make && sudo make install
cd ~/
echo -e "$green Complete"

echo -e "\n$green [+] Unzipping rockyou.txt"
cd /usr/share/wordlists && sudo gzip -dqf /usr/share/wordlists/rockyou.txt.gz
cd ~/

echo -e "\n$green [+] Getting config/dot files..."
echo -e "\n$green [+] Copying zshrc..."
cp ~/dotfiles/zsh/zshrc ~/.zshrc

echo -e "\n$green [+] Copying aliases..."
cp ~/dotfiles/zsh/aliases ~/.aliases

echo -e "\n$green [+] Copying terminator config..."
mkdir ~/.config/terminator
cp ~/dotfiles/terminator/config ~/.config/terminator/config

echo -e "\n$green [+] Copying tmux files and plugins..."
cp ~/dotfiles/tmux/tmux.conf ~/.tmux.conf
mkdir ~/.tmux
mkdir ~/.tmux/plugins
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm > /dev/null
git clone https://github.com/tmux-plugins/tmux-cpu ~/.tmux/plugins/tmux-cpu > /dev/null
git clone https://github.com/tmux-plugins/tmux-yank ~/.tmux/plugins/tmux-yank > /dev/null

echo -e "\n$green [+] Saving Wallapapers to /usr/share/backgrounds/ ..."
sudo wget -q -O /usr/share/backgrounds/th4ntis.png https://raw.githubusercontent.com/th4ntis/Kali-Setup/main/images/CyberSpider-UG-Outline.png
sudo wget -q -O /usr/share/backgrounds/kali-linux.png https://raw.githubusercontent.com/th4ntis/Kali-Setup/main/images/Kali-Linux.png

echo -e "\n$green [+] ===== All finished! Reboot for any/all changes to take affect ===== $green\n"
