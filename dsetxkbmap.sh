#!/bin/bash

# dsetxkbmap.sh - change the keyboard map and 
# re-source other important things

# INPUT: a valid xkbmap, like ara, latam, us, ru, de ...

# OUTPUT: a change in environment with keymappings restored

# WARNING: don't try on OpenBSD.  Actually, don't even use OpenBSD.

# CONFIGURATION
XRESOURCES="$HOME/.Xresources"
XMODMAP="$HOME/.Xmodmap"

setxkbmap $1
xrdb -merge $XRESOURCES
xmodmap $XMODMAP

