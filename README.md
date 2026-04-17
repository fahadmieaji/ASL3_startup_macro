# AllStar Link Auto-Connect (Startup Macro)

This script automates the process of setting up a permanent auto-connect (startup macro) for an AllStar Link (ASL) node. This ensures that your node automatically connects to your desired target whenever the system reboots or Asterisk starts.

## Features
- Prompts for your personal node number.
- Prompts for the target node you wish to connect to.
- Automatically updates `startup_macro` in `/etc/asterisk/rpt.conf`.
- Ensures persistent connection after every reboot.
- Handles section identification for multi-node systems.

## Usage
1. Transfer `startup_macro.sh` to your AllStar Link node.
2. Make it executable:
   ```bash
   chmod +x startup_macro.sh
   ```
3. Run the script:
   ```bash
   ./startup_macro.sh
   ```
4. Follow the on-screen prompts.
5. Reload Asterisk to apply changes:
   ```bash
   asterisk -rx "rpt reload"
   ```

## Prerequisites
- An active AllStar Link installation.
- Sudo/Root privileges to modify `/etc/asterisk/rpt.conf`.

## Credits
Special thanks to **S21TIP** for providing the foundational logic and assistance used in this script.

