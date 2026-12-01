#!/bin/sh
# One-click fake reginfo for Kindle 3 (B006). Backs up original, writes new, logs.
TARGET=/var/local/java/prefs/reginfo
BACKUP=/mnt/us/fakereg_reginfo.bak
LOG=/mnt/us/fakereg_log.txt

exec >> "$LOG" 2>&1
echo "=== $(date) ==="

mkdir -p /var/local/java/prefs

# Back up original once (or record that none existed)
if [ ! -f "$BACKUP" ]; then
  if [ -f "$TARGET" ]; then cp "$TARGET" "$BACKUP"; else echo "NOFILE" > "$BACKUP"; fi
fi

echo "--- BEFORE ---"
if [ -f "$TARGET" ]; then cat "$TARGET"; else echo "(no reginfo file)"; fi

cat > "$TARGET" <<'EOF'
givenName=Kindle
userId=amzn1.account.PLACEHOLDER0000000000000000
deviceName=My Kindle 3
userName=Kindle User
deviceEmailAddress=kindleuser@kindle.com
EOF

chmod 644 "$TARGET"
sync

echo "--- AFTER ---"
cat "$TARGET"
echo "Done. Restart the Kindle now."