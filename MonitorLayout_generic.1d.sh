#!/bin/bash

# SwiftBar Metadata Configuration
# <swiftbar.title>Monitor Automation Layout Changer</swiftbar.title>
# <swiftbar.author>AI Tool</swiftbar.author>

# -------------------------------------------------------------
# CONFIGURATION: REPLACE WITH THE PATH TO YOUR PROJECT FOLDER
# -------------------------------------------------------------
PROJECT_DIR="/Users/yourusername/path/to/your/project"

# The Text/Emoji visible on your actual macOS Menu bar
echo "🖥️"
echo "---"

# This builds the clickable dropdown row that fires your script inside a Terminal instance
echo "Change Monitor Layout | terminal=true bash=${PROJECT_DIR}/set_monitor.sh"
