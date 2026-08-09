#!/bin/bash

WALLPAPER_LOCATION="/usr/share/wallpaper/"
ANIMATED_WALLPAPER="$(find ./assets/ -name "*.gif" 2>/dev/null | grep -v "preview.gif" | head -1)"
STATIC_WALLPAPER="$(ls ./assets/ | grep .jpg | head -1)"

echo "THE SCRIPT IS NOT FINISHED"

if [ $EUID -ne 0 ]; then
	printf "[!] $0 should be launched with root access\n"
	exit 1
fi

printf "[!] Creating directory to %s\n" $WALLPAPER_LOCATION
mkdir -p $WALLPAPER_LOCATION

printf "[!] Copying %s, %s to %s\n" $STATIC_WALLPAPER $ANIMATED_WALLPAPER $WALLPAPER_LOCATION
# cp $WALLPAPER_LOCATION $ANIMATED_WALLPAPER $STATIC_WALLPAPER
