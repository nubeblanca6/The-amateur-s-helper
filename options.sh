#!/bin/bash

#Author: Nubeblanca [ Amateur ]
#Why?: I made this to make the transition from windows to linux smoother and easier. You can learn the basic commands to use it in your terminal or only use this script
	#but the thing about linux is to learn how to use the commands and the terminal.
	#read and have fun.
#Year: 2026
#NO AI and you can see that because the code has errors an amateur will make. The thing is to learn and not to think we are learning thanks to AI.
#Thanks to The Trancelator with the language issues.
#Song: https://www.youtube.com/watch?v=EZXb-DhuCyk

#variables for colours

RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' 
#end of colours variables

#aquí cargamos las funciones que hemos creado previamente para que se usen aquí
source Amateurfunctions.sh

#we use while and true to create a menu
while true; do

	cat <<EOF #esto se pone para que no tenga que estar poniendo echo todo el rato, es un here document

***The Amateur's helper***
-------------------------------
Please, Select an option below 
------------------------------
----NET and WIFI---	
	1.- Information about your network card.
	2.- Information about your wifi connection.
	3.- List of nearby wifis.
	4.- Re-scan nearby wifis.
	5.- Install NMAP (To list the devices your network has connected).
	6.- List all the devices your network has (You need NMAP installed previously).
	7.- Hops from your router to an any web.
	8.- Shows your IP.
	9.- Shows your subnet.
---HARDWARE AND RESOURCE MONITOR---
	10.- Common information about your HDD.
        11.- Install htop (Advanced system resource monitor).
	12.- Open the system resource monitor(If htop is not installed will be shown with top).
	13.- Show the last actions your OS are doing live.
	14.- Install Fastfech (To list the components of your PC).
        15.- List your PC components with Fastfecth (you need to have previously installed Fastfetch).
---OFFICE PRODUCTIVITY---	
	16.- Install LibreOffice (The stable and open source version from microsoft office).
	17.- Create a new folder (at the folder you are now).
	18.- Create a new WRITER document (Word Alike).
	19.- Create a new CALC document (Excel Alike).
	20.- Create a direct access to some document.
	21.- Create a direct access to some folder.
	23.- Change the name to a folder.
	24.- List the elements at your actual folder.

---BETA--- (use this at your own risk)
	25.- Installing a .deb software.
	26.- Create a variable. (just to learn you can check the code)
	28.- List the .deb software installed.
	27.- end 
EOF

	read -p "Select an option from 0 al 27: "
	#ahora usamos case para hacer las opciones sin ifs

	case "$REPLY" in
	1) echo "This is your network card : "
	pci
	;;
	2) echo "List of the actual wifis around you : "
	net_name
	;;
	3) echo "Wifis re-scanned. Press the 1st option to see the new information"
	showwifis
	;;
	4)rescan
	;;
	5)nmap_i
	;;
	6)nmap_v
	;;
	7)salto
	;;
	8)iplist
	;;
	9)subnet
	;;
	10) echo "This the common info : "
	hardrive
	;;
	11)htop_i
	;;
	12) echo "HTOP installation recommended; press CRTL+C if you want to quit"
	resources
	;;
	13)colalog
	;;
	14)fastf
	;;
	15)fastfv
	;;
	16)office
	;;
	17)c_carpeta
	;;
	18)wordo
	;;
	19)calcu
	;;
	20)softlink
	;;
	21)softlinkfolder
	;;
	22)mkfolder
	;;
	23)mkrenom
	;;
	24)folderlist
	;;
	25)instadeb
	;;
	26)var_r
	;;	
	27)exit
	;;
	28) dpkglist
	;;
	esac
done

#nubeblanca2026
