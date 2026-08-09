#!/bin/bash

# // -- WALLPAPER LOCATION -- \\
WALLPAPER_LOCATION="/home/$USER/.local/share/wallpaper/"
ANIMATED_WALLPAPER="$(find ./assets/ -name "*.gif" 2>/dev/null | head -1)"
STATIC_WALLPAPER="$(find ./assets/ -name "*.jpg" 2>/dev/null | head -1)"

# // -- COLORS -- \\
BLACK="\033[30m"
RED="\033[31m"
GREEN="\033[32m"
YELLOW="\033[33m"
BLUE="\033[34m"
MAGENTA="\033[35m"
CYAN="\033[36m"
WHITE="\033[37m"
RESET="\033[0m"

# // -- FUNCTION -- \\
function confirmChoise() {
	# FUNCTION PARAMETER :
	# $1 = The file that we want replace
	printf "$YELLOW"
	printf "The file $1 already exist. Did you want do a backup and overwrite it ? (Y/n): "
	printf "$RESET"
	read c
	if	[ "$c" == "y" ] || \
			[ "$c" == "Y" ] || \
			[ "$c" == "yes" ] || \
			[ "$c" == "Yes" ] || \
			[ "$c" == "YES" ]; then
		return 1
	else
		return 0
	fi
}

function safecpy() {
	# FUNCTION PARAMETER :
	# $1 = The destination of the file
	# $2 = The source of the file
	if [ "$1" == "$2" ]; then
		return
	fi
	if [ -f $1 ]; then
		printf "$YELLOW"
		printf "The file $1 already exist. Did you want overwrite it (a backup of you current config will be created) ? (Y/n): "
		printf "$RESET"
		read c
		if	[ "$c" != "y" ] && \
				[ "$c" != "Y" ] && \
				[ "$c" != "yes" ] && \
				[ "$c" != "Yes" ] && \
				[ "$c" != "YES" ]; then
			printf "$RED"
			printf "[!] The file %s was not copy to %s" $2 $1
			printf "$RESET"
			return
		fi
		cp $1 "$1_backup"
	fi
	cp $2 $1
	printf "$GREEN"
	printf "[+] The file %s was successfully copy to %s\n" $2 $1
	printf "$RESET"
}

# -- WALLPAPER CONFIGURATION --
printf "${GREEN}[+] Creating directory at %s\n${RESET}" $WALLPAPER_LOCATION
mkdir -p $WALLPAPER_LOCATION

safecpy "$WALLPAPER_LOCATION" "$ANIMATED_WALLPAPER"
safecpy "$WALLPAPER_LOCATION" "$STATIC_WALLPAPER"

# -- HYPRLAND CONFIGURATION --
safecpy "/home/$USER/.config/hypr/hyprland.lua" "./config/hypr/hyprland.lua"
