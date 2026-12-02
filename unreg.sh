#!/bin/sh
# Removes the fake registration and restarts the UI.
LOG=/mnt/us/fakereg_log.txt
exec >> "$LOG" 2>&1
echo "=== $(date) unreg ==="

rm -f /var/local/java/prefs/reginfo
sync
echo "reginfo removed"

nohup sh -c 'sleep 2; /etc/init.d/framework restart' >/dev/null 2>&1 &
