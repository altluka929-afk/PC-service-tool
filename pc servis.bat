@echo off
title PC SERVIS ALAT
color 0A

:MENU
cls
echo ===============================
echo        PC SERVIS ALAT
echo ===============================
echo.
echo 1. Obrisi TEMP fajlove
echo 2. Obrisi %%TEMP%% fajlove
echo 3. Obrisi PREFETCH fajlove
echo 4. Obrisi sve gore navedeno
echo 5. DNS flush
echo 6. SFC provera sistema
echo 7. DISM popravka sistema
echo 8. CHKDSK provera diska
echo 9. Informacije o racunaru
echo 10. Otvori pregled temperature
echo 11. Brisanje Recycle Bin-a
echo 12. Lista programa koji se pale uz Windows
echo 13. Health check baterije
echo 14. Prikaz IP adrese
echo 15. Prikaz zauzeca diska
echo 16. Full dijagnostika
echo 0. Izlaz
echo.
set /p izbor=Izaberi opciju: 

if "%izbor%"=="1" goto TEMP_WINDOWS
if "%izbor%"=="2" goto TEMP_USER
if "%izbor%"=="3" goto PREFETCH
if "%izbor%"=="4" goto CLEAN_ALL
if "%izbor%"=="5" goto DNS
if "%izbor%"=="6" goto SFC
if "%izbor%"=="7" goto DISM
if "%izbor%"=="8" goto CHKDSK
if "%izbor%"=="9" goto INFO
if "%izbor%"=="10" goto TEMP_MONITOR
if "%izbor%"=="11" goto RECYCLE
if "%izbor%"=="12" goto STARTUP
if "%izbor%"=="13" goto BATTERY
if "%izbor%"=="14" goto IP
if "%izbor%"=="15" goto DISK_USAGE
if "%izbor%"=="16" goto FULL
if "%izbor%"=="0" exit
goto MENU

:TEMP_WINDOWS
cls
echo Brisem C:\Windows\Temp...
del /f /s /q "C:\Windows\Temp\*" >nul 2>&1
for /d %%x in ("C:\Windows\Temp\*") do rd /s /q "%%x" >nul 2>&1
echo Gotovo.
pause
goto MENU

:TEMP_USER
cls
echo Brisem %%TEMP%%...
del /f /s /q "%TEMP%\*" >nul 2>&1
for /d %%x in ("%TEMP%\*") do rd /s /q "%%x" >nul 2>&1
echo Gotovo.
pause
goto MENU

:PREFETCH
cls
echo Brisem C:\Windows\Prefetch...
del /f /s /q "C:\Windows\Prefetch\*" >nul 2>&1
echo Gotovo.
pause
goto MENU

:CLEAN_ALL
cls
echo Brisem TEMP, %%TEMP%% i PREFETCH...
del /f /s /q "C:\Windows\Temp\*" >nul 2>&1
for /d %%x in ("C:\Windows\Temp\*") do rd /s /q "%%x" >nul 2>&1

del /f /s /q "%TEMP%\*" >nul 2>&1
for /d %%x in ("%TEMP%\*") do rd /s /q "%%x" >nul 2>&1

del /f /s /q "C:\Windows\Prefetch\*" >nul 2>&1
echo Gotovo.
pause
goto MENU

:DNS
cls
echo Resetujem DNS cache...
ipconfig /flushdns
pause
goto MENU

:SFC
cls
echo Pokrecem SFC /scannow...
sfc /scannow
pause
goto MENU

:DISM
cls
echo Pokrecem DISM restore health...
DISM /Online /Cleanup-Image /RestoreHealth
pause
goto MENU

:CHKDSK
cls
echo Provera diska C...
chkdsk C: /scan
pause
goto MENU

:INFO
cls
echo Cuvam informacije o sistemu na Desktop...
systeminfo > "%USERPROFILE%\Desktop\pc_info.txt"
echo Sacuvano: Desktop\pc_info.txt
pause
goto MENU

:TEMP_MONITOR
cls
echo Za pregled temperature instaliraj HWMonitor ili HWiNFO.
echo.
echo Ako imas HWMonitor instaliran, pokusavam da ga otvorim...
start "" "C:\Program Files\CPUID\HWMonitor\HWMonitor.exe" >nul 2>&1
start "" "C:\Program Files (x86)\CPUID\HWMonitor\HWMonitor.exe" >nul 2>&1
echo.
echo Ako se nije otvorio, instaliraj HWMonitor.
pause
goto MENU

:FULL
cls
echo Pokrecem FULL SERVIS...

del /f /s /q "C:\Windows\Temp\*" >nul 2>&1
for /d %%x in ("C:\Windows\Temp\*") do rd /s /q "%%x" >nul 2>&1

del /f /s /q "%TEMP%\*" >nul 2>&1
for /d %%x in ("%TEMP%\*") do rd /s /q "%%x" >nul 2>&1

del /f /s /q "C:\Windows\Prefetch\*" >nul 2>&1

ipconfig /flushdns
sfc /scannow
DISM /Online /Cleanup-Image /RestoreHealth
chkdsk C: /scan

systeminfo > "%USERPROFILE%\Desktop\pc_info.txt"

echo FULL SERVIS ZAVRSEN.

:STARTUP
cls
echo Lista programa koji se pale uz Windows...
echo.

echo === Startup folder ===
dir "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"

echo.
echo === Registry startup ===
reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Run"
reg query "HKLM\Software\Microsoft\Windows\CurrentVersion\Run"

echo.
PowerShell.exe -NoProfile -Command "Clear-RecycleBin -Force"
powercfg /batteryreport /output "%USERPROFILE%\Desktop\battery_report.html"
wmic logicaldisk get caption,description,filesystem,freespace,size > "%USERPROFILE%\Desktop\disk_info.txt"
ipconfig > "%USERPROFILE%\Desktop\ip_info.txt"

echo.
pause
goto MENU


:BATTERY
cls
echo Pravim battery health report...
powercfg /batteryreport /output "%USERPROFILE%\Desktop\battery_report.html"
echo.
echo Sacuvano na Desktop: battery_report.html
start "" "%USERPROFILE%\Desktop\battery_report.html"
pause
goto MENU


:IP
cls
echo Prikaz IP adrese...
echo.
ipconfig
echo.
pause
goto MENU


:DISK_USAGE
cls
echo Prikaz zauzeca diska...
echo.
wmic logicaldisk get caption,description,filesystem,freespace,size
echo.
pause
goto MENU


:RECYCLE
cls
echo Brisem Recycle Bin...
PowerShell.exe -NoProfile -Command "Clear-RecycleBin -Force -ErrorAction SilentlyContinue"
echo.
echo Recycle Bin obrisan.
pause
goto MENU

pause
goto MENU