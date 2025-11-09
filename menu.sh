#!/bin/bash
# menu.sh - Simple menu to run maintenance scripts

while true; do
  clear
  echo "=============================="
  echo " SYSTEM MAINTENANCE SUITE"
  echo "=============================="
  echo "1) Run Backup"
  echo "2) Update & Cleanup"
  echo "3) Monitor Logs"
  echo "4) Exit"
  echo "------------------------------"
  read -p "Enter choice [1-4]: " choice

  case $choice in
    1) ./backup.sh ;;
    2) ./update_cleanup.sh ;;
    3) sudo ./log_monitor.sh ;;   # sudo may be required to read /var/log
    4) echo "Goodbye!"; exit 0 ;;
    *) echo "Invalid choice"; sleep 1 ;;
  esac

  echo
  read -p "Press Enter to continue..." dummy
done
