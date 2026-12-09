@echo off
title Tat J.A.R.V.I.S Server
echo Dang tim va tat J.A.R.V.I.S Server (cong 8000)...
powershell -NoProfile -Command "$conns = Get-NetTCPConnection -LocalPort 8000 -State Listen -ErrorAction SilentlyContinue; if (-not $conns) { Write-Host 'J.A.R.V.I.S hien khong chay.' } else { $pids = $conns | Select-Object -ExpandProperty OwningProcess -Unique; foreach ($p in $pids) { Stop-Process -Id $p -Force -ErrorAction SilentlyContinue; Write-Host ('Da tat J.A.R.V.I.S Server (PID ' + $p + ').') } }"
timeout /t 2 >nul
