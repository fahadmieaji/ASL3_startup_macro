#!/bin/bash

# Configuration
FILE="/etc/asterisk/rpt.conf"
# Prefix for ilink mode 13 (Permanent Connect)
PREFIX="*813"

# Check if file exists
if [ ! -f "$FILE" ]; then
    echo "Error: $FILE not found."
    exit 1
fi

# 1. Ask for personal node number
read -rp "Enter your personal node number: " MY_NODE

# 2. Ask for the target node number to connect to
read -rp "Enter the node number you want to connect to: " TARGET_NODE

# 3. Confirmation
read -rp "Confirm: Do you want node $MY_NODE to auto-connect to $TARGET_NODE? (y/n): " CONFIRM
if [[ ! "$CONFIRM" =~ ^[Yy]$ ]]; then
    echo "Aborted."
    exit 0
fi

echo "Updating configuration..."

# Target line to set
NEW_STARTUP="startup_macro = ${PREFIX}${TARGET_NODE}"

# Ensure the [functions] section or similar has the ilink,13 mapping if it was part of the user's logic
# Based on your snippet: 813 = ilink,13
# We check if 813 = ilink,13 exists in the file.
ILINK_CHECK="813 = ilink,13"
if ! grep -q "$ILINK_CHECK" "$FILE"; then
    echo "Warning: '$ILINK_CHECK' not found in $FILE functions section."
    echo "You might need to add it manually to enable $PREFIX commands."
fi

# Update the startup_macro
# If it exists, replace it. If not, we'll try to find the node section.
if grep -q "startup_macro =" "$FILE"; then
    # Surgical replacement of the line
    sed -i "s|startup_macro = .*|${NEW_STARTUP}|" "$FILE"
    echo "Success: Updated startup_macro to ${PREFIX}${TARGET_NODE}"
else
    # Attempt to add it under the [MY_NODE] section
    # This is a basic way to find [node] and add a line after it
    if grep -q "\[$MY_NODE\]" "$FILE"; then
        sed -i "/\[$MY_NODE\]/a ${NEW_STARTUP}" "$FILE"
        echo "Success: Added ${NEW_STARTUP} to section [$MY_NODE]"
    else
        echo "Error: Could not find section [$MY_NODE] in $FILE"
        echo "Adding to the end of file as fallback..."
        echo "${NEW_STARTUP}" >> "$FILE"
    fi
fi

echo "Configuration complete. Please reload Asterisk to apply changes."
