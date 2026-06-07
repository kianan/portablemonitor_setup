#!/bin/bash

# Define absolute path to displayplacer
DISPLAYPLACER="/opt/homebrew/bin/displayplacer"

=========================================
# CONFIGURATION: REPLACE WITH YOUR OWN HARDWARE DETAILS
# Run 'displayplacer list' to find these values.
# =========================================

# 1. MacBook Display Profile
MACBOOK_ID="YOUR_MACBOOK_DISPLAY_ID_HERE"
MACBOOK_RES="1800x1169" # Standard resolution width x height
MACBOOK_HZ="120"        # Target refresh rate (e.g., 60 or 120)

# 2. Portable Monitor Profile
PORTABLE_ID="YOUR_PORTABLE_DISPLAY_ID_HERE"
PORTABLE_RES="1280x800" # Native landscape resolution width x height
PORTABLE_HZ="144"       # Target refresh rate (e.g., 60 or 144)

# =========================================
# SYSTEM PROCESSING (Do not modify below)
# =========================================

# Parse native screen dimensions
MACBOOK_WIDTH=$(echo $MACBOOK_RES | cut -d'x' -f1)
MACBOOK_HEIGHT=$(echo $MACBOOK_RES | cut -d'x' -f2)
BASE_PORTABLE_WIDTH=$(echo $PORTABLE_RES | cut -d'x' -f1)
BASE_PORTABLE_HEIGHT=$(echo $PORTABLE_RES | cut -d'x' -f2)

MACBOOK_CONF="res:$MACBOOK_RES hz:$MACBOOK_HZ color_depth:8 enabled:true scaling:on origin:(0,0) degree:0"
PORTABLE_BASE="res:$PORTABLE_RES hz:$PORTABLE_HZ color_depth:8 enabled:true scaling:on"

# Step 1: Position Menu
echo "Select monitor position relative to your MacBook:"
echo " Left side"
echo " Right side"
echo " Top / Above MacBook"
read -p "Enter choice (1-3): " pos_choice

# Step 2: Orientation Menu
echo ""
echo "Select monitor orientation:"
echo " Horizontal (Standard)"
echo " Vertical (Rotated 90 degrees left)"
echo " Vertical (Rotated 90 degrees right)"
read -p "Enter choice (1-3): " ori_choice

# Handle landscape vs portrait physics swapping
if [ "$ori_choice" -eq 1 ]; then
    DEGREE=0
    PORTABLE_WIDTH=$BASE_PORTABLE_WIDTH
    PORTABLE_HEIGHT=$BASE_PORTABLE_HEIGHT
elif [ "$ori_choice" -eq 2 ]; then
    DEGREE=90
    PORTABLE_WIDTH=$BASE_PORTABLE_HEIGHT
    PORTABLE_HEIGHT=$BASE_PORTABLE_WIDTH
elif [ "$ori_choice" -eq 3 ]; then
    DEGREE=270
    PORTABLE_WIDTH=$BASE_PORTABLE_HEIGHT
    PORTABLE_HEIGHT=$BASE_PORTABLE_WIDTH
else
    echo "Invalid orientation choice. Exiting."
    exit 1
fi

# Determine global display placement layout
if [ "$pos_choice" -eq 1 ]; then
    ORIGIN_X=$(( -PORTABLE_WIDTH ))
    ORIGIN_Y=0
elif [ "$pos_choice" -eq 2 ]; then
    ORIGIN_X=$MACBOOK_WIDTH
    ORIGIN_Y=0
elif [ "$pos_choice" -eq 3 ]; then
    ORIGIN_X=$(( (MACBOOK_WIDTH - PORTABLE_WIDTH) / 2 ))
    ORIGIN_Y=$(( -PORTABLE_HEIGHT ))
else
    echo "Invalid position choice. Exiting."
    exit 1
fi

# Compile the final configuration block
FINAL_COMMAND="$DISPLAYPLACER \"id:$MACBOOK_ID $MACBOOK_CONF\" \"id:$PORTABLE_ID $PORTABLE_BASE origin:($ORIGIN_X,$ORIGIN_Y) degree:$DEGREE\""

echo ""
echo "Applying screen layout..."
eval $FINAL_COMMAND

# Automatically closes the terminal sheet when finished
sleep 1
osascript -e 'tell application "Terminal" to close first window' & exit
