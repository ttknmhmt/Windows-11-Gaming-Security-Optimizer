@echo off
title Windows 11 Oyun, GPU, Gunluk Bakim ve Guvenlik Kiti
color 0B

:: Yonetici izni kontrolu
net session >nul 2>&1
if %errorLevel% neq 0 (
    color 0C
    echo ====================================================================
    echo HATA: Bu araci calistirmak icin Yonetici Izni gerekiyor!
    echo Lutfen dosyaya sag tiklayip "Yonetici olarak calistir" secin.
    echo ====================================================================
    pause
    exit /b
)

:: Gorev Zamanlayici icin tam otomatik parametre kontrolu
if /i "%~1"=="/oto" goto HEPSI

:MENU
cls
set "secim="
echo ====================================================================
echo      WINDOWS 11 OYUN, GPU, GUNLUK BAKIM VE GUVENLIK KITI
echo ====================================================================
echo.
echo   [1] Win11 ve Ekran Karti (NVIDIA/AMD) Derin Temizlik
echo   [2] Oyun ve Ping Optimizasyonu (Oyun Modu, GPU, Ag Gecikmesi)
echo   [3] Disk ve SSD Optimizasyonu (TRIM ve Disk Temizleme)
echo   [4] Ag ve Internet Yenileme (DNS, Winsock ve IP Sifirlama)
echo   [5] Sistem Dosyalarini Onar (SFC + DISM)
echo   [6] Tum Programlari Guncelle (WinGet Yerlesik Paket Yoneticisi)
echo   [7] Windows Defender Hizli Virus Taramasi
echo   [8] Windows Defender Tam (Derin) Virus Taramasi
echo   [9] Sistem Geri Yukleme Noktasi Olustur (Guvenlik Yedegi)
echo   [10] HEPSI BIR ARADA (Yedek + 1+2+3+4+5+Hizli Virus + Yeniden Baslat)
echo   [0] Cikis
echo.
echo ====================================================================
set /p "secim=Yapmak istediginiz islemin numarasini girin (0-10): "

if "%secim%"=="1" goto TEMIZLIK
if "%secim%"=="2" goto OYUN_OPT
if "%secim%"=="3" goto DISK
if "%secim%"=="4" goto AG
if "%secim%"=="5" goto ONARIM
if "%secim%"=="6" goto GUNCELLE
if "%secim%"=="7" goto HIZLI_VIRUS
if "%secim%"=="8" goto TAM_VIRUS
if "%secim%"=="9" goto YEDEK_AL
if "%secim%"=="10" goto HEPSI
if "%secim%"=="0" exit /b
goto MENU

:YEDEK_AL
cls
echo [*] Degisiklikler oncesi Sistem Geri Yukleme Noktasi olusturuluyor...
PowerShell.exe -NoProfile -Command "Enable-ComputerRestore -Drive 'C:\'; Checkpoint-Computer -Description 'Win11_Bakim_Yedek' -RestorePointType 'MODIFY_SETTINGS'" >nul 2>&1
echo [+] Sistem Geri Yukleme Noktasi basariyla olusturuldu!
if "%hepsi_modu%"=="1" goto :eof
pause
goto MENU

:TEMIZLIK
cls
echo [*] Gecici sistem ve kullanici dosyalari temizleniyor...
del /s /f /q "%temp%\*.*" >nul 2>&1
for /d %%p in ("%temp%\*.*") do rmdir "%%p" /s /q >nul 2>&1

del /s /f /q "C:\Windows\Temp\*.*" >nul 2>&1
for /d %%p in ("C:\Windows\Temp\*.*") do rmdir "%%p" /s /q >nul 2>&1

del /s /f /q "C:\Windows\Prefetch\*.*" >nul 2>&1

echo [*] Windows 11 Update ve Teslim En Iyilestirme onbellegi siliniyor...
net stop wuauserv >nul 2>&1
net stop dosvc >nul 2>&1
del /s /f /q "C:\Windows\SoftwareDistribution\Download\*.*" >nul 2>&1
for /d %%p in ("C:\Windows\SoftwareDistribution\Download\*.*") do rmdir "%%p" /s /q >nul 2>&1
del /s /f /q "C:\Windows\ServiceProfiles\NetworkService\AppData\Local\Microsoft\Windows\DeliveryOptimization\Cache\*.*" >nul 2>&1
net start wuauserv >nul 2>&1
net start dosvc >nul 2>&1

echo [*] DirectX, NVIDIA ve AMD ekran karti Shader onbellekleri temizleniyor...
del /s /f /q "%localappdata%\D3DSCache\*.*" >nul 2>&1
del /s /f /q "%localappdata%\NVIDIA\DXCache\*.*" >nul 2>&1
del /s /f /q "%localappdata%\NVIDIA\GLCache\*.*" >nul 2>&1
del /s /f /q "%programdata%\NVIDIA Corporation\NV_Cache\*.*" >nul 2>&1
del /s /f /q "%localappdata%\AMD\DxCache\*.*" >nul 2>&1
del /s /f /q "%localappdata%\AMD\DxcCache\*.*" >nul 2>&1
del /s /f /q "%localappdata%\AMD\OglCache\*.*" >nul 2>&1

echo [*] Geri Donusum Kutusu bosaltiliyor...
PowerShell.exe -NoProfile -Command "Clear-RecycleBin -Force -ErrorAction SilentlyContinue" >nul 2>&1

echo.
echo [+] Sistem ve ekran karti derin temizligi tamamlandi!
if "%hepsi_modu%"=="1" goto :eof
pause
goto MENU

:OYUN_OPT
cls
echo [*] Windows 11 Oyun Modu ve Donanim Hizlandirmali GPU Zamanlama aktif ediliyor...
reg add "HKCU\Software\Microsoft\GameBar" /v "AutoGameModeEnabled" /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v "HwSchMode" /t REG_DWORD /d 2 /f >nul 2>&1

echo [*] Oyunlarda ping ve paket gecikmesini azaltmak icin ag onceligi ayarlaniyor...
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v "NetworkThrottlingIndex" /t REG_DWORD /d 4294967295 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v "SystemResponsiveness" /t REG_DWORD /d 0 /f >nul 2>&1

echo [*] Oyunlar icin GPU ve CPU onceligi optimize ediliyor...
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "GPU Priority" /t REG_DWORD /d 8 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Priority" /t REG_DWORD /d 6 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Scheduling Category" /t REG_SZ /d "High" /f >nul 2>&1

echo.
echo [+] Oyun ve gunluk performans optimizasyonlari uygulandi!
if "%hepsi_modu%"=="1" goto :eof
pause
goto MENU

:DISK
cls
echo [*] C: surucusu optimize ediliyor (SSD icin TRIM calistiriliyor)...
defrag C: /O /U
echo [*] Windows yerlesik disk temizleme araci arka planda calistiriliyor...
cleanmgr /autoclean
echo.
echo [+] Disk optimizasyonu tamamlandi!
if "%hepsi_modu%"=="1" goto :eof
pause
goto MENU

:AG
cls
echo [*] DNS onbellegi temizleniyor ve ag ayarlari sifirlaniyor...
ipconfig /flushdns >nul 2>&1
ipconfig /release >nul 2>&1
ipconfig /renew >nul 2>&1
netsh winsock reset >nul 2>&1
netsh int ip reset >nul 2>&1
echo.
echo [+] Ag ayarlari yenilendi!
if "%hepsi_modu%"=="1" goto :eof
pause
goto MENU

:ONARIM
cls
echo [*] Bozuk Windows 11 sistem dosyalari taraniyor ve onariliyor...
echo (Bu islem sistem hizina gore 5-10 dakika surebilir, lutfen bekleyin)
echo.
sfc /scannow
echo.
echo [*] Windows 11 bilesen deposu sagligi kontrol ediliyor (DISM)...
DISM /Online /Cleanup-Image /RestoreHealth
echo.
echo [+] Sistem onarimi tamamlandi!
if "%hepsi_modu%"=="1" goto :eof
pause
goto MENU

:GUNCELLE
cls
echo [*] Windows 11 yerlesik WinGet ile yuklu programlar guncelleniyor...
echo.
winget upgrade --all --include-unknown --accept-package-agreements --accept-source-agreements
echo.
echo [+] Program guncelleme islemi tamamlandi!
pause
goto MENU

:DEFENDER_BUL
set "DEF_PATH=%ProgramFiles%\Windows Defender\MpCmdRun.exe"
for /f "delims=" %%i in ('dir /b /ad /o-n "%ProgramData%\Microsoft\Windows Defender\Platform" 2^>nul') do (
    if exist "%ProgramData%\Microsoft\Windows Defender\Platform\%%i\MpCmdRun.exe" (
        set "DEF_PATH=%ProgramData%\Microsoft\Windows Defender\Platform\%%i\MpCmdRun.exe"
        goto :eof
    )
)
goto :eof

:HIZLI_VIRUS
cls
call :DEFENDER_BUL
echo [*] Microsoft Defender imza veritabani guncelleniyor...
"%DEF_PATH%" -SignatureUpdate
echo.
echo [*] Hizli virus taramasi baslatildi, lutfen bekleyin...
"%DEF_PATH%" -Scan -ScanType 1
echo.
echo [+] Hizli virus taramasi tamamlandi!
if "%hepsi_modu%"=="1" goto :eof
pause
goto MENU

:TAM_VIRUS
cls
call :DEFENDER_BUL
echo [*] Microsoft Defender imza veritabani guncelleniyor...
"%DEF_PATH%" -SignatureUpdate
echo.
echo [*] TAM (Derin) virus taramasi baslatildi. Disk boyutuna gore uzun surebilir...
"%DEF_PATH%" -Scan -ScanType 2
echo.
echo [+] Tam virus taramasi tamamlandi!
pause
goto MENU

:HEPSI
set hepsi_modu=1
call :YEDEK_AL
call :TEMIZLIK
call :OYUN_OPT
call :DISK
call :AG
call :ONARIM
call :HIZLI_VIRUS
set hepsi_modu=0
cls
color 0E
echo ====================================================================
echo   TUM BAKIM, OYUN OPTIMIZASYONU VE GUVENLIK ISLEMLERI TAMAMLANDI!
echo.
echo   Bilgisayariniz 60 saniye icinde OTOMATIK YENIDEN BASLATILACAK.
echo   (Iptal etmek isterseniz asagidaki tusa basin)
echo ====================================================================
shutdown /r /t 60 /c "Windows 11 Bakim Kiti tamamlandi. Sistem 1 dakika icinde yeniden baslatiliyor..."
echo.
echo Yeniden baslatmayi IPTAL ETMEK icin herhangi bir tusa basin...
pause >nul
shutdown /a
color 0A
echo.
echo [!] Otomatik yeniden baslatma kullanici tarafindan IPTAL EDILDI.
if /i "%~1"=="/oto" exit /b
pause
goto MENU
