@echo off
:: Windows 10 Gaming Tweak - NVIDIA / High Performance
:: Run as Administrator

title Windows 10 Gaming Performance Tweak
color 0A

echo -----------------------------------------
echo Applying Gaming Tweaks...
echo -----------------------------------------

:: Enable Ultimate Performance Plan
powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61
powercfg /setactive e9a42b02-d5df-448d-aa00-03f14749eb61
echo [OK] Ultimate Performance enabled.

:: Disable Xbox Game Bar & Game DVR
reg add "HKCU\SOFTWARE\Microsoft\GameBar" /v AllowAutoGameMode /t REG_DWORD /d 0 /f
reg add "HKCU\SOFTWARE\Microsoft\GameBar" /v ShowStartupPanel /t REG_DWORD /d 0 /f
reg add "HKCU\System\GameConfigStore" /v GameDVR_Enabled /t REG_DWORD /d 0 /f
reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR" /v AppCaptureEnabled /t REG_DWORD /d 0 /f
echo [OK] Xbox Game Bar & DVR disabled.

:: Network Tweaks
netsh int tcp set global autotuninglevel=disabled
netsh int tcp set global rss=enabled
netsh int tcp set global chimney=enabled
netsh int tcp set global dca=enabled
netsh int tcp set global ecncapability=disabled
netsh int tcp set global timestamps=disabled
echo [OK] Network optimized.

:: Disable unnecessary background services
sc stop "DiagTrack" >nul 2>&1
sc config "DiagTrack" start= disabled >nul 2>&1
sc stop "SysMain" >nul 2>&1
sc config "SysMain" start= disabled >nul 2>&1
echo [OK] Background services disabled.

:: Clear Temporary Files
del /q /f /s "%TEMP%\*" >nul 2>&1
del /q /f /s "C:\Windows\Temp\*" >nul 2>&1
echo [OK] Temporary files cleared.

echo -----------------------------------------
echo Tweaks applied successfully!
echo Please restart your PC.
echo -----------------------------------------
pause