#!/bin/sh

# Keyboard configuration
riverctl keyboard-layout gb
riverctl set-repeat 35 200

# Touchpad configuration
TOUCHPAD="pointer-2-7-SynPS/2_Synaptics_TouchPad"
riverctl input "$TOUCHPAD" tap enabled
riverctl input "$TOUCHPAD" tap-button-map lrm
riverctl input "$TOUCHPAD" disable-while-typing enabled
riverctl input "$TOUCHPAD" natural-scroll enabled
riverctl input "$TOUCHPAD" scroll-method two-finger

# focus following options
riverctl focus-follows-mouse disabled
