# Portable Display Automation Tool

A lightweight automation script for macOS to instantly rotate and reposition an external portable display using custom hotkeys or a menu bar interface. Perfect for developers and remote workers who frequently switch desk setups.

## Prerequisites

This tool relies on `displayplacer`, a command-line utility for configuring multi-display layouts on macOS.

1. Open your Terminal and install it using Homebrew:
   ```bash
   brew install displayplacer
   ```
   *(If you don't have Homebrew installed, get it first from [brew.sh](https://brew.sh)).*

## Setup Instructions

### 1. Retrieve Your Hardware IDs
To configure the script, you need to find the unique persistent IDs for both your MacBook screen and your portable monitor.

1. Connect your portable monitor to your Mac.
2. Open your Terminal and run:
   ```bash
   displayplacer list
   ```
3. Scroll to the very bottom of the output text. Look for the command starting with `displayplacer "id:...` and identify your IDs.

#### Full Reference Example
Your terminal output will look like this:
```text
Execute the command below to set your screens to the current arrangement. If screen ids are switching, please run `displayplacer --help` for info on using contextual or serial ids instead of persistent ids.

displayplacer "id:11111111-2222-3333-4444-555555555555 res:1800x1169 hz:120 color_depth:8 enabled:true scaling:on origin:(0,0) degree:0" "id:99999999-8888-7777-6666-555555555555 res:1280x800 hz:144 color_depth:8 enabled:true scaling:on origin:(-1280,0) degree:0"
```
* In this example, the MacBook ID is `11111111-2222-3333-4444-555555555555`
* The Portable Monitor ID is `99999999-8888-7777-6666-555555555555`

### 2. Configure the Script
1. Open `set_monitor.sh` in a text editor.
2. Paste your actual screen IDs into the `MACBOOK_ID` and `PORTABLE_ID` variables at the top of the file.
3. Update the matching base resolutions (`MACBOOK_RES` and `PORTABLE_RES`) and refresh rates (`MACBOOK_HZ` and `PORTABLE_HZ`) if they differ from the defaults.

### 3. Make the Script Executable
Give the script permission to run by executing this command in your project folder:
```bash
chmod +x set_monitor.sh
```

## How to Run

### Via Terminal
Run the script directly from your project directory:
```bash
./set_monitor.sh
```

### Via macOS Menu Bar (Seamless Integration)
To run this script with a single click right from your top menu bar, use **SwiftBar**:

1. Install SwiftBar via Homebrew: `brew install --cask swiftbar`
2. Open SwiftBar and select a folder to use as your Plugins Directory.
3. Create a bridge file in that directory named `MonitorLayout.1d.sh` containing:
   ```bash
   #!/bin/bash
   
   # SwiftBar Metadata Configuration
   # <swiftbar.title>Monitor Automation Layout Changer</swiftbar.title>
   # <swiftbar.author>AI Tool</swiftbar.author>
   
   PROJECT_DIR="/Users/yourusername/path/to/your/project"
   
   echo "🖥️"
   echo "---"
   echo "Change Monitor Layout | terminal=true bash=\${PROJECT_DIR}/set_monitor.sh"
   ```
4. Run `chmod +x` on the bridge file and click **Refresh All** in SwiftBar.
