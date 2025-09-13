#!/bin/sh

export XDG_CONFIG_HOME="$HOME/.config"
#source ~/.aliases

# keyboard
setxkbmap us
setxkbmap -option "caps:escape"
setxkbmap -option "compose:ralt"
xset r rate 150 55
xset b off

feh --bg-scale wallpaper.jpeg

#dbus-update-activation-environment --systemd DISPLAY

exec i3
