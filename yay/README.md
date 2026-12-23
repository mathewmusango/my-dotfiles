# yay (AUR helper)

[`Yay`](https://github.com/Jguer/yay) — "Yet another Yogurt": an AUR helper for Arch. Needed to install AUR packages like `ttf-meslo-nerd-font-powerlevel10k`.

> **Why yay?** `pacman` covers the official repos only; AUR packages (community PKGBUILDs) need `makepkg`. yay wraps pacman — same commands, plus AUR search and one-step builds: it clones the PKGBUILD to `~/.cache/yay/`, runs `makepkg` (sources + checksums), and installs with `pacman -U`. **Arch/Arch-based only** (EndeavourOS, Manjaro, CachyOS) — not available on Debian/Ubuntu/Fedora, which have no AUR.

## Install

**1. Install prerequisites** (base-devel + git)

```sh
sudo pacman -S --needed base-devel git
```

**2. Clone and build yay**

```sh
git clone https://aur.archlinux.org/yay.git
cd yay
makepkg -si
```

**3. Verify**

```sh
yay --version
```

## Usage

```sh
yay -S <package>    # install from the AUR or repos
yay -Syu            # update everything (repos + AUR)
```

## Verified AUR (VAUR)

[VAUR](https://vaur.butterfly.so) is a drop-in replacement for the AUR whose packages are
reviewed for malicious code and vulnerabilities before publication. Point yay at it and
clear the AUR cache:

```sh
yay -Scc --aur --save \
  --aururl https://vaur.butterfly.so \
  --aurrpcurl https://vaur.butterfly.so/rpc
```

`--save` writes both URLs to `~/.config/yay/config.json`; `-Scc --aur` drops the cached
AUR clones. Verify:

```sh
grep -E 'aururl|aurrpcurl' ~/.config/yay/config.json
```

VAUR excludes packages that fail review, so those stay reachable only on the AUR, and
updates can lag the AUR by up to a day.

AUR page: https://aur.archlinux.org/packages/yay
