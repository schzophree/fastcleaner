@echo off
:: Cek apakah dijalankan sebagai Administrator
fsutil dirty query %systemdrive% >nul
if %errorlevel% neq 0 (
    echo Meminta izin Administrator...
    powershell -Command "Start-Process '%~0' -Verb RunAs"
    exit
)

color 0A
title Pembersih Cache Windows
:: ... (lanjutkan dengan sisa kode kamu di bawahnya) ...
color 0A
title Pembersih Cache Windows
echo ===================================================
echo        MEMULAI PEMBERSIHAN CACHE SISTEM
echo ===================================================
echo.
echo [1/6] Membersihkan User Temp (%temp%)...
del /q /f /s "%TEMP%\*" >nul 2>&1
for /d %%x in ("%TEMP%\*") do @rd /s /q "%%x" >nul 2>&1
echo [2/6] Membersihkan System Temp (Windows\Temp)...
del /q /f /s "%WINDIR%\Temp\*" >nul 2>&1
for /d %%x in ("%WINDIR%\Temp\*") do @rd /s /q "%%x" >nul 2>&1
echo [3/6] Membersihkan Prefetch...
del /q /f /s "%WINDIR%\Prefetch\*" >nul 2>&1
echo [4/6] Membersihkan Cache Windows Update...
del /q /f /s "%WINDIR%\SoftwareDistribution\Download\*" >nul 2>&1
for /d %%x in ("%WINDIR%\SoftwareDistribution\Download\*") do @rd /s /q "%%x" >nul 2>&1
echo [5/6] Mengosongkan Recycle Bin...
rd /s /q %systemdrive%\$Recycle.Bin >nul 2>&1
echo [6/6] Membersihkan DNS Cache...
ipconfig /flushdns >nul 2>&1
echo.
echo ===================================================
echo           	    PEMBERSIHAN SELESAI!
echo ===================================================
echo.
pauses