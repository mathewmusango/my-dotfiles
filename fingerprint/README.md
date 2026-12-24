# Fingerprint

**Logs in and unlocks with a finger** — SDDM and tty login, plus the KDE lock screen; the
password stays as fallback and `sudo` stays password-only.

## Files

- [`pam.d/sddm`](pam.d/sddm) — password **or** fingerprint at the SDDM greeter
- [`pam.d/system-local-login`](pam.d/system-local-login) — the same for tty login
- [`install.sh`](install.sh) — copies both into `/etc/pam.d/` (root)

## Setup

**1. Install fprintd**

```sh
yay -S fprintd
```

**2. Enroll a finger** *(run as yourself, touch the sensor ~5 times)*

```sh
fprintd-enroll
fprintd-verify
```

**3. Install the PAM configs**

```sh
sudo ./fingerprint/install.sh
```

**4. Verify**

```sh
fprintd-list "$USER"    # lists the enrolled finger
```

Then lock the screen — the fingerprint prompt appears there. At SDDM, press Enter on an
empty password field to start the sensor.

## Notes

- The KDE lock screen needs no config: `kscreenlocker` ships `/etc/pam.d/kde-fingerprint`,
  and it covers unlocking an existing session only.
- `sudo` and polkit are deliberately untouched: `sudo` stays password-only, and the KDE
  polkit agent has no fingerprint prompt. Never use a bare `sufficient pam_fprintd.so`
  stack for sudo/polkit (CVE-2024-37408 — fingerprint hijacking).
- The `pam_unix.so ... success=1` line keeps password login (and KWallet unlock at SDDM)
  working; the `pam_fprintd.so` line catches the empty password.
- `system-local-login` is owned by `pambase`, so a package upgrade leaves a `.pacnew` —
  re-run `install.sh` to keep the fingerprint lines.

More: [`fprint`](https://wiki.archlinux.org/title/Fprint)
