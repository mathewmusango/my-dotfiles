#!/usr/bin/env sh
# Install the repo's PAM files: fingerprint login for SDDM and tty login.
# Run with sudo. Backs up any destination it would change (no symlinks).
# Leaves /etc/pam.d/sudo and system-auth alone, so sudo stays password-only.
set -e

DIR="$(cd "$(dirname "$0")" && pwd)"

if [ "$(id -u)" -ne 0 ]; then
    echo "error: run with sudo — this writes to /etc/pam.d" >&2
    exit 1
fi

install_cfg() {
    src="$1"; dest="$2"
    if [ -e "$dest" ] && ! cmp -s "$src" "$dest"; then
        cp -p "$dest" "$dest.bak"
        echo "backed up $dest -> $dest.bak"
    fi
    install -Dm644 "$src" "$dest"
    echo "installed $src -> $dest"
}

install_cfg "$DIR/pam.d/sddm"               /etc/pam.d/sddm
install_cfg "$DIR/pam.d/system-local-login" /etc/pam.d/system-local-login
