#!/usr/bin/env sh
# Install the cgroup-delegation drop-in for user@.service.
# Run with sudo. Backs up any destination it would change (no symlinks).
set -e

DIR="$(cd "$(dirname "$0")" && pwd)"

if [ "$(id -u)" -ne 0 ]; then
    echo "error: run with sudo — this writes to /etc/systemd/system" >&2
    exit 1
fi

dest=/etc/systemd/system/user@.service.d/delegate.conf
if [ -e "$dest" ] && ! cmp -s "$DIR/delegate.conf" "$dest"; then
    cp -p "$dest" "$dest.bak"
    echo "backed up $dest -> $dest.bak"
fi

install -Dm644 "$DIR/delegate.conf" "$dest"
echo "installed $DIR/delegate.conf -> $dest"

systemctl daemon-reload
echo "done — log out and back in (or reboot) so user@\$UID.service restarts"
