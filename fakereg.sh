#!/bin/sh
# Fake registration for Kindle 3 (FW 3.4.x). Writes /var/local/java/prefs/reginfo.
# Personal values come from fakereg.conf next to this script (gitignored).
DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET=/var/local/java/prefs/reginfo
LOG=/mnt/us/fakereg_log.txt

# Generic defaults, overridden by fakereg.conf
DEVICE_NAME="My Kindle 3"
GIVEN_NAME="Kindle"
ACCOUNT_NAME="Kindle User"
EMAIL_PREFIX="kindleuser"
[ -f "$DIR/fakereg.conf" ] && . "$DIR/fakereg.conf"

# Strip CRs and escape XML special characters
esc() { printf '%s' "$1" | tr -d '\r' | sed 's/&/\&amp;/g; s/</\&lt;/g; s/>/\&gt;/g'; }

exec >> "$LOG" 2>&1
echo "=== $(date) ==="

mkdir -p /var/local/java/prefs

cat > "$TARGET" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<response>
  <user_device_name>$(esc "$DEVICE_NAME")</user_device_name>
  <given_name>$(esc "$GIVEN_NAME")</given_name>
  <name>$(esc "$ACCOUNT_NAME")</name>
  <alias>$(esc "$EMAIL_PREFIX")</alias>
</response>
EOF

chmod 644 "$TARGET"
sync
echo "reginfo written"

# Restart the UI so it re-reads reginfo (detached so it survives KUAL closing)
nohup sh -c 'sleep 2; /etc/init.d/framework restart' >/dev/null 2>&1 &
