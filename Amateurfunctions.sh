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
	iw dev | grep ssid

	return 0
}

#list of all wifis in your range
function showwifis {
	echo "[INFO]Looking nearby wifis"
        sudo nmcli dev wifi list
	sleep 5
	echo "[OK]"
        return 0
}

#this function reescan the wifis near you
function rescan {
	echo "[INFO] Re-Scanning wifis nearby"
        sudo nmcli dev wifi rescan ifname wlp4s0
	echo "[OK] Wifis succesfully re-scaned; Please, enter number 1 again to list the wifis again with the new information searched"
        return 0
}

#shows information about hard drives
function hardrive {
        sudo df -l
	sleep 5
        return 0
}

#uses traceroute to see the hops until the web you want
function hop {
        sudo traceroute "$1" 
	echo "Write down the web you want to know the hops : "
        read -p "Web: " web 
        hop "$web" 
        return 0
}


#function to see the resources monitor
function resources {
        sudo htop || top
        return 0
}

#install htop 
function htop_i {
        echo "[INFO] Updating repositories" | sleep 5
        sudo apt update
        echo "[INFO] Installing Htop" |sleep 5
        sudo apt install htop
        echo "[OK] Htop, advanced resources monitor installed."
        echo "From now on the resources monitor option will be showed with Htop"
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
        read -r -p "Write the folder's name :" nombre
        mkdir "$nombre"
        echo "Folder $nombre created in : $(.) "
        return 0
}

#install fastfetch to see the elements you have in your pc
function fastf {
	echo "[INFO] Updating repositories" | sleep 2
	sudo apt update
	sleep 3
	echo "[OK] Updated"
	echo "[INFO] Installing Fastfetch"
	sudo apt install fastfetch
	sleep 5
	echo "[OK] Fastfetch, the modern information tool for your pc components installed. Press 15 to show it."
	return 0
}

#shows fastfetch
function fastfv {
	echo "[INFO] Scanning PC; Please wait..." 
	sleep 5
	fastfetch
	return 0
}


#install nmap to monitoring your elements connected in the wifi
function nmap_i {
	echo "[INFO] Updating repositories"
	sudo apt update
	echo "[OK] Repositories updated"
	echo "[INFO] Installing nmap"
	sudo apt install nmap
	echo "[OK] nmap installed. Now you can select the 6 option"
	return 0
}

#shows elements connected to your wifi
function nmap_v {
	echo "[INFO] This will collect all the elements connected to your wifi"
	ruta=$(ip route | grep -oE '[0-9]{1,3}.[0-9].{0,3}.[1-9]{1,2}.[0-9]{1}/[1-9]{1,2}')
	echo "Looking for your ip route : $ruta"
	sleep 2
	echo "The ip route is $ruta"
	echo "Start Scanning"
	sudo nmap "$ruta" 
	echo "[OK]"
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
	read -r -p "Write the name from the folder you want to change the name" cr
	
	echo -e "The folder you want to change the name is ${RED}${cr}${NC}\n"
	read -r -p "Write the new name for the folder : " crc
	mv "$cr" "$crc"
	echo -e "The folder ${RED}${cr}${NC}\n has changed his name to ${GREEN}${crc}${NC}\n"
	return 0
}

#function to list the archives in your actual folder.
function folderlist {
	echo -e "${RED}[INFO]${NC}\n This will list all the software, documents and folders you have in your actual folder"
	echo -e "Folders will be coloured in ${BLUE}blue${NC}\n"
	ls -lah
	echo -e "${GREEN}[OK]${NC}\n"
	return 0
}

#install libreoffice
function office {
	echo -e "${RED}[INFO]{NC}\n You are going to install LibreOffice the free office suite"
	sudo apt install libreoffice
	echo -e "${GREEN}[OK]{NC}\n Libre Office Installed"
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
	dpkg -l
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
