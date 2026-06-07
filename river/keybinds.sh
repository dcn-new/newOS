#!/bin/sh

# Core system and application launch
riverctl map normal $MOD Return spawn "$TERMINAL"
riverctl map normal $MOD D spawn "$LAUNCHER"
riverctl map normal $MOD Q spawn "$BROWSER"
riverctl map normal $MOD E spawn "$NOTES"
riverctl map normal $MOD A spawn "$TERMINAL -e $MONITOR"
riverctl map normal $MOD+Shift E exit
riverctl map normal $MOD Backspace close


# Core window management
riverctl map normal $MOD J focus-view next # Cycle forward through stack
riverctl map normal $MOD K focus-view previous # Cycle backward through stack

riverctl map normal $MOD+Shift J swap next # Push current window down stack
riverctl map normal $MOD+Shift K swap previous # Pull current window up the stack

# Zoom feature: instant promotion to master
riverctl map normal $MOD Period zoom

# Shifting the vertical split line
riverctl map normal $MOD H send-layout-cmd rivertile "main-ratio -0.05" # Shrink master width
riverctl map normal $MOD L send-layout-cmd rivertile "main-ratio +0.05" # Grow master width

# Increase/decrease the main view count
riverctl map normal $MOD+Shift H send-layout-cmd rivertile "main-count +1" 
riverctl map normal $MOD+Shift L send-layout-cmd rivertile "main-count -1" 

# Toggle window states
riverctl map normal $MOD F toggle-fullscreen
riverctl map normal $MOD+Shift Space toggle-float

# Super + mouse buttons to move/resize (floating) window
riverctl map-pointer normal $MOD BTN_LEFT move-view
riverctl map-pointer normal $MOD BTN_RIGHT resize-view

# --- THE 32-BIT BITMASK TAG SYSTEM ---
# Loop to dynamically map workspaces 1-9 using the same binary shift method
for i in $(seq 1 9)
do
	TAGS=$((1 << ($i - 1)))
	
	# Mod + Number -> Go to workspace
	riverctl map normal $MOD $i set-focused-tags $TAGS

	# Mod + Shift + Number -> Send window to workspace
	riverctl map normal $MOD+Shift $i set-view-tags $TAGS

	# Mod + Ctrl + Number -> Overlay workspace onto current screen
	riverctl map normal $MOD+Control $i toggle-focused-tags $TAGS
done

# The emergency valve: View all tags combined at once (use with care)
ALL_TAGS=$(((1 << 32) - 1))
riverctl map normal $MOD+Shift 0 set-view-tags $ALL_TAGS
# Set window as all tags (sticky window hack?)
riverctl map normal $MOD 0 set-focused-tags $ALL_TAGS

# Volume controls
riverctl map -options -locked normal None XF86AudioMute spawn 'wpctl set-mute @DEFAULT_SINK@ toggle'
riverctl map -options -locked normal None XF86AudioRaiseVolume spawn 'wpctl set-volume -l 1.0 @DEFAULT_SINK@ 5%+'
riverctl map -options -locked normal None XF86AudioLowerVolume spawn 'wpctl set-volume @DEFAULT_SINK@ 5%-'
riverctl map -options -locked normal None XF86AudioMicMute spawn 'wpctl set-mute @DEFAULT_SOURCE@ toggle'

# Brightness controls
riverctl map -options -locked normal None XF86MonBrightnessUp spawn 'brightnessctl set 5%+'
riverctl map -options -locked normal None XF86MonBrightnessDown spawn 'brightnessctl set 5%-'

# Screenshot (fullscreen)
riverctl map normal $MOD Print spawn "grim $HOME/Pictures/screenshots/$(date +%F_%H-%M-%S).png"
# Screenshot (area selection)
riverctl map normal $MOD+Shift Print spawn "grim -g '$(slurp)' $HOME/Pictures/screenshots/$(date +%F_%H-%M-%S).png"
