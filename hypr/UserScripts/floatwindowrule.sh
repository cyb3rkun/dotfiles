#!/bin/bash

#get the details of the active window in Hyprland
winInfo=$(hyprctl activewindow)
echo "$winInfo"
floatingrulesfilepath="$HOME/.config/hypr/UserConfigs/FloatingWindows.conf"

# Use grep with Perl-compatible regex (-P) and output only the match (-o)
# \K resets the start of the reported match, so we only get what's *after* 'class: \s*'
# get the window class
winClass=$(echo "$winInfo" | grep -oP '^\s*class:\s*\K[^\n]*' | xargs)
winTitle=$(echo "$winInfo" | grep -oP '^\s*title:\s*\K[^\n]*' | xargs)
winInitialClass=$(echo "$winInfo" | grep -oP '^\s*initialClass:\s*\K[^\n]*' | xargs)
winInitialTitle=$(echo "$winInfo" | grep -oP '^\s*initialTitle:\s*\K[^\n]*' | xargs)

# floating window
winf="windowrulev2 = float,"
# center window
winc="windowrulev2 = center,"

floatRule="$winf class:^($winClass)$, initialTitle:^($winInitialTitle)$, title:^($winTitle)$"
centerRule="$winc class:^($winClass)$, initialTitle:^($winInitialTitle)$, title:^($winTitle)$"

if [[ -n "$winClass"  &&  -n "$winTitle" ]]; then
	echo "class: $winClass"
	echo "title: $winTitle"
	echo "initial class: $winInitialClass"
	echo "initial title: $winInitialTitle"
	echo "$floatRule"
	echo "$centerRule"

   # Append the generated rule to FlotingWindowRules.conf
   # echo "# $(date +'%Y-%m-%d %H:%M')" >> "$floatingrulesfilepath"
   currentDate=$(date +'%Y-%m-%d %H:%M')
   {
	   echo "# Added on $currentDate"
	   echo "$floatRule" 
	   echo "$centerRule" 
   } >> "$floatingrulesfilepath"
   # echo "$floatRule" >> "$floatingrulesfilepath"
   # echo "$centerRule" >> "$floatingrulesfilepath"
else
	echo "Window class line not found in hyprctl output." >&2 # Print error to stderr
fi
