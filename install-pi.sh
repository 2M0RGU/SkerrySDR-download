#!/usr/bin/env bash
# Puts SkerrySDR on a Raspberry Pi, to be used from a browser on another machine. Run it again to update.
#   bash install-pi.sh            install or update
#   bash install-pi.sh --remove   take it off again (settings are kept)
# It asks for your password (sudo) only to set SkerrySDR to start with the Pi, and to add python3-venv if that is missing.
set -euo pipefail

FROM="https://github.com/2M0RGU/SkerrySDR-download/raw/main/SkerrySDR-Pi.tar.gz"
SUM="90e71fa7ce7ea3a83c574b4c8a1c3f7ff843c8672c3585ca2389167ba8bd519b"
VERSION="20261230.1215"
PLACE="$HOME/skerrysdr"
DATA="$HOME/.local/share/skerrysdr"
UNIT="/etc/systemd/system/skerrysdr.service"
PORT=8738

say() { printf '\n%s\n' "$*"; }
stop() { printf '\n%s\n' "$*" >&2; exit 1; }

[ "$(id -u)" -ne 0 ] || stop "Run this as your ordinary user, without sudo."

if [ "${1:-}" = "--remove" ]; then
    sudo systemctl disable --now skerrysdr 2>/dev/null || true
    sudo rm -f "$UNIT"
    sudo systemctl daemon-reload
    rm -rf "$PLACE/app" "$PLACE/venv"
    say "SkerrySDR has been removed. Your settings are still in $DATA and $HOME/.skerrysdr.json."
    exit 0
fi

[ "$(uname -m)" = "aarch64" ] || stop "This needs 64-bit Raspberry Pi OS. This system says it is $(uname -m)."
command -v python3 >/dev/null || stop "Python 3 is missing. Install it with: sudo apt install python3"
python3 -c 'import sys; sys.exit(sys.version_info < (3, 11))' || stop "This needs Raspberry Pi OS Bookworm (2023) or later. Your Python is $(python3 -V)."
if ! python3 -c 'import venv, ensurepip' 2>/dev/null; then
    say "Adding python3-venv."
    sudo apt-get update -qq && sudo apt-get install -y python3-venv
fi

say "Fetching SkerrySDR $VERSION."
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
curl -fL --progress-bar "$FROM" -o "$work/skerrysdr.tar.gz"
echo "$SUM  $work/skerrysdr.tar.gz" | sha256sum -c --quiet || stop "The download isn't the file that was expected, so nothing was changed. Fetch install-pi.sh again, as it changes with each version."

mkdir -p "$PLACE" "$DATA" "$work/app"
chmod 700 "$DATA"
tar -xzf "$work/skerrysdr.tar.gz" -C "$work/app"
[ -x "$PLACE/venv/bin/python" ] || python3 -m venv "$PLACE/venv"
say "Adding the maths library. This can take a few minutes."
"$PLACE/venv/bin/python" -m pip install -q --disable-pip-version-check --only-binary=:all: "numpy>=2" certifi
"$PLACE/venv/bin/python" -c 'import numpy' || stop "The maths library doesn't work on this Pi."

if [ -f "$PLACE/app/no-marine.txt" ] || [ ! -d "$PLACE/app" ]; then marine=""; else marine="yes"; fi
if [ ! -f "$HOME/.skerrysdr.json" ]; then
    printf '\nYour callsign, or just press Enter: '; read -r callsign </dev/tty || callsign=""
    printf 'Put the UK marine channels in scan bank 2? [y/N] '; read -r answer </dev/tty || answer=""
    case "$answer" in [Yy]*) marine="yes" ;; esac
fi
[ -z "$marine" ] || rm -f "$work/app/no-marine.txt"

sudo systemctl stop skerrysdr 2>/dev/null || true
rm -rf "$PLACE/app"
mv "$work/app" "$PLACE/app"
export DMR_DATA_DIR="$DATA"
run() { "$PLACE/venv/bin/python" "$PLACE/app/remote.py" "$@"; }

if [ ! -f "$HOME/.skerrysdr.json" ]; then
    server="127.0.0.1:5555"
    if ! (exec 3<>/dev/tcp/127.0.0.1/5555) 2>/dev/null; then
        say "There is no SpyServer on this Pi at port 5555."
        printf 'Address of your SpyServer, such as 192.168.1.20:5555, or Enter to choose it later: '; read -r typed </dev/tty || typed=""
        server="${typed:-$server}"
    fi
    run --server "$server"
    [ -z "$callsign" ] || run --callsign "$callsign"
    chmod 600 "$HOME/.skerrysdr.json"
fi
[ -f "$DATA/remote.json" ] || run --password </dev/tty

sudo tee "$UNIT" >/dev/null <<UNIT_END
[Unit]
Description=SkerrySDR, for a browser
After=network-online.target
Wants=network-online.target

[Service]
User=$(id -un)
Environment="DMR_DATA_DIR=$DATA"
WorkingDirectory=$PLACE/app
ExecStart="$PLACE/venv/bin/python" "$PLACE/app/remote.py" --port $PORT
Restart=always
RestartSec=5
Nice=5
NoNewPrivileges=yes
ProtectSystem=full
PrivateTmp=yes

[Install]
WantedBy=multi-user.target
UNIT_END
sudo systemctl daemon-reload
sudo systemctl enable --quiet skerrysdr
sudo systemctl restart skerrysdr

for _ in $(seq 30); do
    if curl -fs -o /dev/null "http://127.0.0.1:$PORT/"; then
        say "SkerrySDR $VERSION is running. On your home network, open:"
        echo "    http://$(hostname -I | awk '{print $1}'):$PORT"
        if command -v tailscale >/dev/null && away="$(tailscale ip -4 2>/dev/null)"; then
            echo "From anywhere, on a device signed in to your Tailscale:"
            echo "    http://$away:$PORT"
        fi
        echo "Don't forward port $PORT on your router."
        exit 0
    fi
    sleep 1
done
stop "SkerrySDR didn't start. To see why: journalctl -u skerrysdr -n 40"
