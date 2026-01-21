#!/bin/bash

PATH_DIR=~/.config/i3
FILE="Wallpaper.png"
rm -r "${PATH_DIR}/${FILE}" 
curl "https://cataas.com/cat" > ${PATH_DIR}/${FILE}
feh --bg-tile ${PATH_DIR}/${FILE}
