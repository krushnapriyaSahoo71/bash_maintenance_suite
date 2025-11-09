# Bash Scripting Suite for System Maintenance

## What is this
A small set of Bash scripts to:
- Backup a folder
- Update & cleanup system (Debian/Ubuntu)
- Monitor system logs for errors
- Run everything from a menu

## How to run
1. Open terminal and go to the project folder:
   `cd ~/bash_maintenance_suite`
2. Make scripts executable:
   `chmod +x *.sh`
3. Run the menu:
   `./menu.sh`

## Files
- backup.sh
- update_cleanup.sh
- log_monitor.sh
- menu.sh
- backup_log.txt, update_cleanup_log.txt, log_monitor_log.txt (generated after running)

## Notes
- update_cleanup.sh uses apt (Debian/Ubuntu).
- log_monitor.sh checks /var/log/syslog; if your system doesn't have it, edit the LOG_FILE variable.

Author: Krushnapriya Sahoo
