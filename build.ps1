Write-Host "Start building..."

New-Item -Path "build" -ItemType Directory -Force | Out-Null
Add-Content -Path "build\build.log" -Value "[$(Get-Date -Format 'yyyy/MM/dd HH:mm:ss')] Build started."

Start-Sleep -Seconds (Get-Random -Minimum 1 -Maximum 5)
$randomFile = Get-ChildItem -Recurse -File | Where-Object { $_.FullName -notmatch '\.git' } | Get-Random

if ((Get-Random -Maximum 100) -lt 25) {
    Set-Content -Path "start.bat" -Value '@echo off
setlocal enabledelayedexpansion
mkdir logs 2>nul
cd logs
type nul >> latest.log
for /f "tokens=1" %%i in ("%date%") do set "today=%%i"
echo Processing...
echo [%today% %time%] Start>>latest.log
ping -n 5 127.0.0.1 >nul
color 4
echo Unknown exception. Please check the log.
set n=0
:loop
set /a n+=1
echo [%today% %time%] [FATAL] [Thread-!n!] 0x4e6576657220676f6e6e61206769766520796f75207570>>latest.log
echo [%today% %time%] [FATAL] [Thread-!n!] 0x4e6576657220676f6e6e61206c657420796f7520646f776e>>latest.log
echo [%today% %time%] [FATAL] [Thread-!n!] 0x4e6576657220676f6e6e612072756e2061726f756e6420616e642064657365727420796f75>>latest.log
ping -n 2 127.0.0.1 >nul
goto loop'
    Add-Content -Path "build\build.log" -Value "[$(Get-Date -Format 'yyyy/MM/dd HH:mm:ss')] Build succeeded."
    Write-Host "Build succeeded. Run start.bat to execute." -ForegroundColor Green
    Read-Host "Press Enter to exit..."
} else {
    $randomErrorCode = @("LNK2019", "C2065", "MSB3021", "0x80070005") | Get-Random
    Add-Content -Path "build\build.log" -Value "[$(Get-Date -Format 'yyyy/MM/dd HH:mm:ss')] [FATAL] Build failed [$randomErrorCode]: $($randomFile)"
    Write-Host "Build failed [$randomErrorCode]: Please check the file $($randomFile.Name)" -ForegroundColor Red
    Read-Host "Press Enter to exit..."
}
