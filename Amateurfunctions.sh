#!/bin/bash


#Author: Nubeblanca [ Amateur ]
#Why?: I made this to make the transition from windows to linux smoother and easier. You can learn the basic commands to use it in your terminal or only use this script
	#but the thing about linux is to learn how to use the commands and the terminal.
	#read and have fun.
#Year: 2026
#NO AI
#Thanks to The Trancelator with the language issues.
#Song: https://www.youtube.com/watch?v=EZXb-DhuCyk

#variables for colours

RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' 
#end of colours variables

#name and info about your wifi card
function pci {
        sudo iw dev
	sleep 15

}

#name of your wifi
function net_name {
	ss=$4
	echo -e "${GREEN}[INFO]${NC}\n Searching for your net name..."
	sleep 1
	echo "."
	sleep 1
	echo "."
	echo -e "${GREEN}[OK]${NC} Your Net name is ${ss}\n"
	sudo /usr/sbin/iw dev | grep ssid
	sleep 15
	return 0
}

#list of all wifis in your range
function showwifis {
	echo "[INFO]Looking nearby wifis"
	echo "."
	sleep 2
	echo "."
	sleep 2
        sudo nmcli dev wifi list
	sleep 15
	echo "[OK]"
        return 0
}

#this function reescan the wifis near you
function rescan {
    echo -e "${GREEN}[INFO]${NC} Re-Scanning wifis nearby\n"

    w=$(/usr/sbin/iw dev | awk '/Interface/ {print $2; exit}')

    echo -e "${GREEN}${NC}[INFO] WiFi interface: $w \n"

    sudo nmcli dev wifi rescan ifname "$w"

    echo -e "${GREEN}[OK]${NC} Wifis successfully re-scanned \n"
    sleep 10

    return 0
}

#shows information about hard drives
function hardrive {
        sudo df -l
	sleep 10
        return 0
}

#uses traceroute to see the hops until the web you want
function hop { 
	echo "Write down the web you want to know the hops : "
        read -p "Web: " web
        sudo traceroute -T $web
	sleep 15 
        return 0
}


#function to see the resources monitor
function resources {
        sudo htop || top
        return 0
}

#install htop 
function htop_i {
        echo -e "${GREEN}[INFO]{NC} Updating repositories \n" | sleep 5
        sudo apt update
        echo -e "${GREEN}[INFO]${NC} Installing Htop \n" |sleep 5
        sudo apt install htop
        echo -e "${GREEN}[OK]${NC} Htop, advanced resources monitor installed."
        echo -e "From now on the resources monitor option will be showed with Htop \n"
	sleep 5
        return 0
}

#function to see the last things the OS are doing live.
function colalog {
        echo "This will show the last actions your OS is doing live"
        echo "If you want to quit press CRTL+C"
        tail -f /var/log/syslog
        return 0
}

#create a folder
function mkfolder {
	nombre=$9
	carpeta=$(pwd)
        read -r -p "Write the folder's name : " nombre
        mkdir "$nombre"
        echo -e "${GREEN}Folder $nombre created in : $(carpeta) ${NC}\n "
	sleep 5
        return 0
}

#install fastfetch to see the elements you have in your pc
function fastf {
	echo -e "${GREEN}[INFO]${NC} Updating repositories \n" | sleep 4
	sudo apt update
	sleep 3
	echo -e "${GREEN}[OK]${NC} Updated \n"
	echo -e "${GREEN}[INFO]${NC} Installing Fastfetch \n"
	sudo apt install fastfetch
	sleep 5
	echo -e "${GREEN}[OK] Fastfetch, the modern information tool for your pc components installed. Press 15 to use it. ${NC}\n"
	sleep 7
	return 0
}

#shows fastfetch
function fastfv {
	echo -e "${GREEN}[INFO]${NC} Scanning PC; Please wait... \n" 
	sleep 5
	sleep 6 |fastfetch

	return 0
}


#install nmap to monitoring your elements connected in the wifi
function nmap_i {
	echo -e "${GREEN}[INFO]${NC} Updating repositories \n"
	sudo apt update
	echo -e "${GREEN}[OK]${NC} Repositories updated \n"
	sleep 2
	echo -e "${RED}[INFO] Installing nmap ${NC} \n"
	sudo apt install nmap
	echo "${GREEN}[OK] nmap installed. Now you can select the 6th option${NC}\n"
	sleep 4
	return 0
}

#shows elements connected to your wifi
function nmap_v {
	echo -e "${RED}[INFO]${NC} This will collect all the elements connected to your wifi \n"
	ruta=$(ip route | grep -oE '[0-9]{1,3}.[0-9].{0,3}.[1-9]{1,2}.[0-9]{1}/[1-9]{1,2}')
	echo "Looking for your ip route : $ruta"
	sleep 2
	echo -e "${RED}The ip route is $ruta ${NC}\n"
	echo -e "${RED}Start Scanning${NC}\n"
	sudo nmap "$ruta" 
	echo -e "${GREEN}[OK]${NC}\n"
	sleep 15
	return 0
}

#shows your ip
function iplist {
	echo "[INFO] Looking for your IP"
	sleep 2
	ipa=$(hostname -I)
	echo -e  "Your IP is: ${RED}$ipa${NC}\n"
	sleep 5
	return 0
}

#shows your subnet
function subnet {
	echo "[INFO] Looking for your subnet"
	sleep 2
	subr="$(ip route | grep -oE '[0-9]{1,3}.[0-9].{0,3}.[1-9]{1,2}.[0-9]{1}/[1-9]{1,2}')"
        echo -e "Your subnet is : ${RED}$subr${NC}\n"
	sleep 15
	return 0
}

#function to install a .deb sowftware
function instadeb {
	echo -e "${RED}[INFO]YOU MUST BE in the same folder you donwloaded the .deb package; It wont work if you are not there (usally is in the Downloads folder)${NC}\n"
	echo "Let's go install the .deb package"
	INS=$1
	read -r -p "Write down the COMPLETE NAME of the package, including commas, lowbars, everything : " INS
	sudo dpkg -i "$INS"
	
	return 0
}
	

function var_r {
	echo "Vamos a rellenar una variable"
	variable=$2
	read -r -p "Dame un argumento: " variable 
	echo -e "La variable es ${GREEN}${variable}${NC}\n"
	return 0
}

#change the name to a folder
function mkrenom {
	echo -e "${RED} YOU MUST BE IN THE SAME FOLDER FROM THE FOLDER YOU WANT TO RENAME${NC}\n"
	cr=$3
	crc=$4
	read -r -p "Write the name from the folder you want to change the name : " cr
	
	echo -e "The folder you want to change the name is ${RED}${cr}${NC}\n"
	read -r -p "Write the new name for the folder : " crc
	mv "$cr" "$crc"
	echo -e "The folder ${RED}${cr}${NC}\n has changed his name to ${GREEN}${crc}${NC}\n"
	sleep 10
	return 0
}

#function to list the archives in your actual folder.
function folderlist {
	echo -e "${RED}[INFO]${NC}\n This will list all the software, documents and folders you have in your actual folder"
	echo -e "Folders will be coloured in ${BLUE}blue${NC}\n"
	ls -lah
	echo -e "${GREEN}[OK]${NC}\n"
	sleep 15
	return 0
}

#install libreoffice
function office {
	echo -e "${RED}[INFO]{NC}\n You are going to install LibreOffice the free office suite"
	sudo apt install libreoffice
	echo -e "${GREEN}[OK]{NC}\n Libre Office Installed"
	sleep 6
	return 0
}

#opens a new writer document
function wordo {
	echo -e "${RED}[INFO]Opening writer ${NC}\n"
	sleep 2
	libreoffice --writer
	return 0
}

#opens a new calc document
function calcu {
        echo -e "${RED}[INFO]Opening Calc ${NC}\n"
        sleep 2
        libreoffice --calc
        return 0
}

#creates a soft link to an archive , like a direct access
function softlink {
	e_doc=$5
	e_enlace=$6
	read -r -p "Write the name of the document (like document.txt) : " e_doc
	echo -e "The chosen document is :${GREEN}$e_doc${NC}\n"
	read -r -p "Now, write the name the direct acces will have : " e_enlace
	ln -s "$e_doc" "$e_enlace"
	echo -e "${GREEN} The direct link to $e_enlace has been created.${NC}\n"
	echo -e "You can access to it writing in the terminal the name you've chosen for it"
	sleep 15
	return 0
}

#creates a soft link to a a folder, like a direct access.
function softlinkfolder {
        ee_d=$7
        ee_enlace=$8
        read -r -p "${RED}Write the name of the folder : ${NC}\n" ee_d
        echo -e "${GREEN} The folder chosen is : $ee_d ${NC}\n"
        read -r -p "${RED}Write now the name the direct access to the folder  will have : ${NC}\n" ee_enlace
	ln -s "$ee_d" "$ee_enlace"
        echo -e "${GREEN} The direct access to $ee_enlace has been created.${NC}{\n}"
        echo -e "You can access to it writing in the terminal the name you've chosen for it"
	sleep 15
        return 0
}

#list of .deb software installed
function dpkglist {
	echo "${RED} [INFO] This will show all the software installed through .deb packages {NC}\n"
	echo "Looking for them..."
	sleep 1
	echo "."
	sleep 1
	echo "."
	sleep 15|dpkg -l
	return 0
}

#shows the software installed in flatpak
function listaflat {
	echo "${RED}All the software installed through sandobox method flatpak will be listed${NC}\n"
	sleep 1
        echo "."
        sleep 1
        echo "."
	echo "${GREEN} [OK] ${NC}\n Software installed through flatpak method : "
	flatpak list
	return 0
}
