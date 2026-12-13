@echo off
title Windows 11 All-in-One Gaming, GPU & Security Optimizer
color 0B

:: Check Administrator Privileges
net session >nul 2>&1
if %errorLevel% neq 0 (
    color 0C
    echo ====================================================================
    echo ERROR: Administrator privileges are required to run this tool!
    echo Please right-click the file and select "Run as administrator".
    echo ====================================================================
    pause
    exit /b
)

:: Silent / Scheduled Task Mode
if /i "%~1"=="/auto" goto ALL_IN_ONE

:MENU
cls
set "choice="
echo ====================================================================
echo       WINDOWS 11 GAMING, GPU, MAINTENANCE AND SECURITY KIT
echo ====================================================================
echo.
echo   [1] Deep System and GPU Cache Clean (Win11, NVIDIA, AMD)
echo   [2] Gaming and Latency Optimization (Game Mode, GPU, Network)
echo   [3] Disk and SSD Optimization (TRIM and Disk Cleanup)
echo   [4] Network and Internet Reset (DNS, Winsock, IP Renew)
echo   [5] Repair System Files (SFC and DISM Health Restore)
echo   [6] Update All Installed Apps (Built-in WinGet)
echo   [7] Microsoft Defender Quick Virus Scan
echo   [8] Microsoft Defender Full (Deep) Virus Scan
echo   [9] Create System Restore Point (Safety Backup)
echo   [10] ALL-IN-ONE (Restore Point + 1+2+3+4+5+Quick Scan + Reboot)
echo   [0] Exit
echo.
echo ====================================================================
set /p "choice=Enter the number of your choice (0-10): "

if "%choice%"=="1" goto CLEANUP
if "%choice%"=="2" goto GAME_OPT
if "%choice%"=="3" goto DISK
if "%choice%"=="4" goto NETWORK
if "%choice%"=="5" goto REPAIR
if "%choice%"=="6" goto UPDATE_APPS
if "%choice%"=="7" goto QUICK_SCAN
if "%choice%"=="8" goto FULL_SCAN
if "%choice%"=="9" goto RESTORE_POINT
if "%choice%"=="10" goto ALL_IN_ONE
if "%choice%"=="0" exit /b
goto MENU

:RESTORE_POINT
cls
echo [*] Creating a System Restore Point before making changes...
PowerShell.exe -NoProfile -Command "Enable-ComputerRestore -Drive 'C:\'; Checkpoint-Computer -Description 'Win11_Optimizer_Backup' -RestorePointType 'MODIFY_SETTINGS'" >nul 2>&1
echo [+] System Restore Point created successfully!
if "%all_mode%"=="1" goto :eof
pause
goto MENU

:CLEANUP
cls
echo [*] Cleaning temporary system and user files...
del /s /f /q "%temp%\*.*" >nul 2>&1
for /d %%p in ("%temp%\*.*") do rmdir "%%p" /s /q >nul 2>&1

del /s /f /q "C:\Windows\Temp\*.*" >nul 2>&1
for /d %%p in ("C:\Windows\Temp\*.*") do rmdir "%%p" /s /q >nul 2>&1

del /s /f /q "C:\Windows\Prefetch\*.*" >nul 2>&1

echo [*] Cleaning Windows 11 Update and Delivery Optimization cache...
net stop wuauserv >nul 2>&1
net stop dosvc >nul 2>&1
del /s /f /q "C:\Windows\SoftwareDistribution\Download\*.*" >nul 2>&1
for /d %%p in ("C:\Windows\SoftwareDistribution\Download\*.*") do rmdir "%%p" /s /q >nul 2>&1
del /s /f /q "C:\Windows\ServiceProfiles\NetworkService\AppData\Local\Microsoft\Windows\DeliveryOptimization\Cache\*.*" >nul 2>&1
net start wuauserv >nul 2>&1
net start dosvc >nul 2>&1

echo [*] Cleaning DirectX, NVIDIA, and AMD Shader caches...
del /s /f /q "%localappdata%\D3DSCache\*.*" >nul 2>&1
del /s /f /q "%localappdata%\NVIDIA\DXCache\*.*" >nul 2>&1
del /s /f /q "%localappdata%\NVIDIA\GLCache\*.*" >nul 2>&1
del /s /f /q "%programdata%\NVIDIA Corporation\NV_Cache\*.*" >nul 2>&1
del /s /f /q "%localappdata%\AMD\DxCache\*.*" >nul 2>&1
del /s /f /q "%localappdata%\AMD\DxcCache\*.*" >nul 2>&1
del /s /f /q "%localappdata%\AMD\OglCache\*.*" >nul 2>&1

echo [*] Emptying Recycle Bin...
PowerShell.exe -NoProfile -Command "Clear-RecycleBin -Force -ErrorAction SilentlyContinue" >nul 2>&1

echo.
echo [+] Deep system and GPU cleanup completed!
if "%all_mode%"=="1" goto :eof
pause
goto MENU

:GAME_OPT
cls
echo [*] Enabling Windows 11 Game Mode and Hardware-Accelerated GPU Scheduling...
reg add "HKCU\Software\Microsoft\GameBar" /v "AutoGameModeEnabled" /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v "HwSchMode" /t REG_DWORD /d 2 /f >nul 2>&1

echo [*] Optimizing network throttling and system responsiveness for lower ping...
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v "NetworkThrottlingIndex" /t REG_DWORD /d 4294967295 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v "SystemResponsiveness" /t REG_DWORD /d 0 /f >nul 2>&1

echo [*] Setting High CPU/GPU priority for games...
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "GPU Priority" /t REG_DWORD /d 8 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Priority" /t REG_DWORD /d 6 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Scheduling Category" /t REG_SZ /d "High" /f >nul 2>&1

echo.
echo [+] Gaming and latency optimizations applied!
if "%all_mode%"=="1" goto :eof
pause
goto MENU

:DISK
cls
echo [*] Optimizing C: drive (Running SSD TRIM)...
defrag C: /O /U
echo [*] Running built-in Windows Disk Cleanup...
cleanmgr /autoclean
echo.
echo [+] Disk optimization completed!
if "%all_mode%"=="1" goto :eof
pause
goto MENU

:NETWORK
cls
echo [*] Flushing DNS cache and resetting network stack...
ipconfig /flushdns >nul 2>&1
ipconfig /release >nul 2>&1
ipconfig /renew >nul 2>&1
netsh winsock reset >nul 2>&1
netsh int ip reset >nul 2>&1
echo.
echo [+] Network settings refreshed!
if "%all_mode%"=="1" goto :eof
pause
goto MENU

:REPAIR
cls
echo [*] Scanning and repairing corrupted Windows 11 system files (SFC)...
echo (This may take 5-10 minutes depending on your drive speed)
echo.
sfc /scannow
echo.
echo [*] Checking Windows 11 component store health (DISM)...
DISM /Online /Cleanup-Image /RestoreHealth
echo.
echo [+] System repair completed!
if "%all_mode%"=="1" goto :eof
pause
goto MENU

:UPDATE_APPS
cls
echo [*] Updating installed applications via built-in WinGet...
echo.
winget upgrade --all --include-unknown --accept-package-agreements --accept-source-agreements
echo.
echo [+] Application updates completed!
pause
goto MENU

:FIND_DEFENDER
set "DEF_PATH=%ProgramFiles%\Windows Defender\MpCmdRun.exe"
for /f "delims=" %%i in ('dir /b /ad /o-n "%ProgramData%\Microsoft\Windows Defender\Platform" 2^>nul') do (
    if exist "%ProgramData%\Microsoft\Windows Defender\Platform\%%i\MpCmdRun.exe" (
        set "DEF_PATH=%ProgramData%\Microsoft\Windows Defender\Platform\%%i\MpCmdRun.exe"
        goto :eof
    )
)
goto :eof

:QUICK_SCAN
cls
call :FIND_DEFENDER
echo [*] Updating Microsoft Defender virus definitions...
"%DEF_PATH%" -SignatureUpdate
echo.
echo [*] Starting Quick Virus Scan, please wait...
"%DEF_PATH%" -Scan -ScanType 1
echo.
echo [+] Quick Virus Scan completed!
if "%all_mode%"=="1" goto :eof
pause
goto MENU

:FULL_SCAN
cls
call :FIND_DEFENDER
echo [*] Updating Microsoft Defender virus definitions...
"%DEF_PATH%" -SignatureUpdate
echo.
echo [*] Starting FULL (Deep) Virus Scan. This may take a while...
"%DEF_PATH%" -Scan -ScanType 2
echo.
echo [+] Full Virus Scan completed!
pause
goto MENU

:ALL_IN_ONE
set all_mode=1
call :RESTORE_POINT
call :CLEANUP
call :GAME_OPT
call :DISK
call :NETWORK
call :REPAIR
call :QUICK_SCAN
set all_mode=0
cls
color 0E
echo ====================================================================
echo   ALL MAINTENANCE, GAMING OPTIMIZATION AND SECURITY TASKS DONE!
echo.
echo   Your PC will AUTOMATICALLY REBOOT in 60 seconds.
echo   (Press any key below if you want to cancel the reboot)
echo ====================================================================
shutdown /r /t 60 /c "Windows 11 Optimizer completed. Rebooting in 1 minute..."
echo.
echo Press any key to CANCEL automatic reboot...
pause >nul
shutdown /a
color 0A
echo.
echo [!] Automatic reboot CANCELLED by user.
if /i "%~1"=="/auto" exit /b
pause
goto MENU
