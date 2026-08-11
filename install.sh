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

nb_file_copied=0

# // -- FUNCTION -- \\
function safecpy() {
	# FUNCTION PARAMETER :
	# $1 = The destination of the file
	# $2 = The source of the file
	if [ "$1" == "$2" ]; then
		return 0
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
			printf "[!] The file %s was not copy to %s\n" $2 $1
			printf "$RESET"
			return 0
		fi
		cp $1 "$1_backup"
	fi
	cp $2 $1
	printf "$GREEN"
	printf "[+] The file %s was successfully copy to %s\n" $2 $1
	printf "$RESET"
	return 1
}

# -- WALLPAPER CONFIGURATION --
printf "${GREEN}[+] Creating directory at %s\n${RESET}" $WALLPAPER_LOCATION
mkdir -p $WALLPAPER_LOCATION


safecpy "$WALLPAPER_LOCATION" "$ANIMATED_WALLPAPER"
nb_file_copied=$(($nb_file_copied + $?))
safecpy "$WALLPAPER_LOCATION" "$STATIC_WALLPAPER"
nb_file_copied=$(($nb_file_copied + $?))

# -- HYPRLAND CONFIGURATION --
mkdir -p "/home/$USER/.config/hypr"
safecpy "/home/$USER/.config/hypr/hyprland.lua" "./config/hypr/hyprland.lua"
nb_file_copied=$(($nb_file_copied + $?))
safecpy "/home/$USER/.config/hypr/hypridle.conf" "./config/hypr/hypridle.conf"
nb_file_copied=$(($nb_file_copied + $?))
safecpy "/home/$USER/.config/hypr/hyprlock.conf" "./config/hypr/hyprlock.conf"
nb_file_copied=$(($nb_file_copied + $?))
mkdir -p "/home/$USER/.config/hypr/hyprlock"
safecpy "/home/$USER/.config/hypr/hyprlock/songController.sh" "./config/hypr/hyprlock/songController.sh"
nb_file_copied=$(($nb_file_copied + $?))

# -- ROFI CONFIGURATION --
mkdir -p "/home/$USER/.config/rofi"
safecpy "/home/$USER/.config/rofi/config.rasi" "./config/rofi/config.rasi"
nb_file_copied=$(($nb_file_copied + $?))

# -- KITTY CONFIGURATION --
mkdir -p "/home/$USER/.config/kitty"
safecpy "/home/$USER/.config/kitty/kitty.conf" "./config/kitty/kitty.conf"
nb_file_copied=$(($nb_file_copied + $?))
safecpy "/home/$USER/.config/kitty/current-theme.conf" "./config/kitty/current-theme.conf"
nb_file_copied=$(($nb_file_copied + $?))

# -- FASTFETCH CONFIGURATION --
mkdir -p "/home/$USER/.config/fastfetch"
safecpy "/home/$USER/.config/fastfetch/config.jsonc" "./config/fastfetch/config.jsonc"
nb_file_copied=$(($nb_file_copied + $?))
safecpy "/home/$USER/.config/fastfetch/moon.ascii" "./config/fastfetch/moon.ascii"
nb_file_copied=$(($nb_file_copied + $?))
safecpy "/home/$USER/.config/fastfetch/music.sh" "./config/fastfetch/music.sh"
nb_file_copied=$(($nb_file_copied + $?))

# -- ZED CONFIGURATION --
mkdir -p "/home/$USER/.config/zed"
safecpy "/home/$USER/.config/zed/settings.json" "./config/zed/settings.json"
nb_file_copied=$(($nb_file_copied + $?))
safecpy "/home/$USER/.config/zed/tasks.json" "./config/zed/tasks.json"
nb_file_copied=$(($nb_file_copied + $?))

printf "Have copy %s file.\n" $nb_file_copied
