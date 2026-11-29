@echo off
chcp 65001 >nul
title Cong Cu Kich Hoat Radeon VII Full Tinh Nang - TDP (MI50 / Pro VII)
color 0B

:: Tu dong xin quyen Administrator neu chua co
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Dang yeu cau quyen Administrator...
    powershell -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

:: Tu dong tim vi tri Registry cua GPU Vega 20 (0000, 0001, 0002...)
set "GPU_ID=0000"
for /f "delims=" %%I in ('powershell -NoProfile -Command "$base='HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}'; Get-ChildItem $base -ErrorAction SilentlyContinue | Where-Object { $_.PSChildName -match '^\d{4}$' } | ForEach-Object { $p=Get-ItemProperty $_.PSPath -ErrorAction SilentlyContinue; if ($p.MatchingDeviceId -match 'ven_1002&dev_66a' -or $p.DriverDesc -match 'Radeon.*VII|Instinct.*MI50') { $_.PSChildName } } | Select-Object -First 1"') do set "GPU_ID=%%I"

:MENU
cls
echo ============================================================================
echo    KICH HOAT RADEON VII FULL TINH NANG ADRENALIN - MO KHOA TDP (MI50/PRO VII)
echo ============================================================================
echo   GPU phat hien tai nhanh Registry: %GPU_ID%
echo.
echo   Chon muc cong suat (TDP) ban muon mo khoa cho card do hoa:
echo.
echo     [1] 190W  - An toan, mat me (Phu hop tan long soc / tan nho)
echo     [2] 250W  - Chuan Radeon VII (KHUYEN DUNG - Can bang hieu nang)
echo     [3] 300W  - Ep xung cao (Yeu cau tan nhiet tot va nguon khoe)
echo     [4] 350W  - Toi da (Chi danh cho tan nuoc custom / nguon lon)
echo.
echo     [5] Chi mo khoa Menu Gaming, WattMan, Adrenalin va Doi ten Radeon VII
echo         (Khong thay doi TDP hien tai)
echo     [0] Khoi phuc ve mac dinh ban dau (Xoa bang TDP va go mod Adrenalin)
echo     [X] Thoat
echo.
echo ============================================================================
set /p choice="Nhap lua chon cua ban (0-5 hoac X) roi nhan Enter: "

if /i "%choice%"=="1" set "SPPT_FILE=sppt_190W.reg" & set "TDP_LABEL=190W" & goto APPLY
if /i "%choice%"=="2" set "SPPT_FILE=sppt_250W.reg" & set "TDP_LABEL=250W - Chuan Radeon VII" & goto APPLY
if /i "%choice%"=="3" set "SPPT_FILE=sppt_300W.reg" & set "TDP_LABEL=300W" & goto APPLY
if /i "%choice%"=="4" set "SPPT_FILE=sppt_350W.reg" & set "TDP_LABEL=350W" & goto APPLY
if /i "%choice%"=="5" set "SPPT_FILE=NONE" & set "TDP_LABEL=Giu nguyen" & goto APPLY
if /i "%choice%"=="0" goto RESET_TDP
if /i "%choice%"=="x" exit /b
goto MENU

:RESET_TDP
cls
echo ============================================================================
echo   DANG KHOI PHUC VE MAC DINH BAN DAU (GPU: %GPU_ID%)
echo ============================================================================
echo.
echo [1/3] Dang xoa SoftPowerPlayTable (TDP mod) tai nhanh %GPU_ID%...
reg delete "HKLM\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}\%GPU_ID%" /v "PP_PhmSoftPowerPlayTable" /f >nul 2>&1

echo [2/3] Dang go cac co mod Gaming / OverDrive / Ten card tuy chinh...
for %%V in (DisableWorkstation ForceWorkstationSupport KMD_IsGamingDriver KMD_ForceReportNonWorkStation KMD_SoftwareOverdriveSupport SOFTWARE_OVERDRIVE SOFTWARE_OVERDRIVE_DEF SOFTWARE_OVERDRIVE_NA OverDrive OverDrive_NA OverDrive1 OverDrive1_NA OverDrive2 OverDrive2_NA OverDrive3 OverDrive3_NA OverDrive4 OverDrive4_NA OverDrive5 OverDrive5_NA OverDrive6 OverDrive6_NA) do (
    reg delete "HKLM\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}\%GPU_ID%" /v "%%V" /f >nul 2>&1
)
for %%S in (amdkmdag amdkmdap amdwddmg amdgpuv atikmdag) do (
    for %%V in (DisableWorkstation ForceWorkstationSupport KMD_IsGamingDriver KMD_ForceReportNonWorkStation KMD_SoftwareOverdriveSupport SOFTWARE_OVERDRIVE OverDrive) do (
        reg delete "HKLM\SYSTEM\CurrentControlSet\Services\%%S" /v "%%V" /f >nul 2>&1
    )
)
powershell -NoProfile -Command "Get-ChildItem 'HKLM:\SYSTEM\CurrentControlSet\Enum\PCI\VEN_1002&DEV_66A*' -ErrorAction SilentlyContinue | Get-ChildItem -ErrorAction SilentlyContinue | ForEach-Object { try { Remove-ItemProperty -Path $_.PSPath -Name 'FriendlyName' -ErrorAction Stop } catch {} }" >nul 2>&1

echo [3/3] Dang khoi dong lai giao dien AMD Software...
taskkill /f /im RadeonSoftware.exe >nul 2>&1
taskkill /f /im AMDRSServ.exe >nul 2>&1
taskkill /f /im AMDRSSrcExt.exe >nul 2>&1
taskkill /f /im amdow.exe >nul 2>&1
timeout /t 2 /nobreak >nul
if exist "C:\Program Files\AMD\CNext\CNext\RadeonSoftware.exe" (
    start "" "C:\Program Files\AMD\CNext\CNext\RadeonSoftware.exe"
)

echo.
echo     -^> Da khoi phuc ve mac dinh cua driver va vBIOS!
echo     -^> Vui long khoi dong lai may (Restart) de hoan tat.
echo.
set /p reboot_now="Ban co muon khoi dong lai may ngay bay gio khong? (Y/N): "
if /i "%reboot_now%"=="y" (
    shutdown /r /t 3
)
exit /b

:APPLY
cls
echo ============================================================================
echo   DANG TIEN HANH KICH HOAT (GPU: %GPU_ID% - Muc TDP: %TDP_LABEL%)
echo ============================================================================
echo.

if "%SPPT_FILE%"=="NONE" goto SKIP_SPPT
if not exist "%~dp0%SPPT_FILE%" (
    echo [LOI] Khong tim thay file "%SPPT_FILE%" trong thu muc!
    pause
    exit /b
)
echo [1/4] Dang nap bang PowerPlay mo khoa TDP %TDP_LABEL%...
if "%GPU_ID%"=="0000" (
    reg import "%~dp0%SPPT_FILE%" >nul 2>&1
) else (
    powershell -NoProfile -Command "$c = Get-Content -Raw '%~dp0%SPPT_FILE%'; $c -replace '\\0000\]', '\%GPU_ID%]' | Set-Content -Encoding Unicode '%TEMP%\tmp_sppt.reg'"
    reg import "%TEMP%\tmp_sppt.reg" >nul 2>&1
    del "%TEMP%\tmp_sppt.reg" >nul 2>&1
)
if %errorlevel% equ 0 (
    echo     -^> Nap %SPPT_FILE% thanh cong!
) else (
    echo [LOI] Khong the nap %SPPT_FILE% vao Registry!
    pause
    exit /b
)
goto STEP2

:SKIP_SPPT
echo [1/4] Bo qua buoc thay doi TDP theo lua chon cua ban.

:STEP2

echo.
echo [2/4] Dang mo khoa Menu Gaming, WattMan, Adrenalin va Doi ten AMD Radeon VII...
if not exist "%~dp0adrenalin_unlock.reg" (
    echo [LOI] Khong tim thay file "adrenalin_unlock.reg"!
    pause
    exit /b
)
if "%GPU_ID%"=="0000" (
    reg import "%~dp0adrenalin_unlock.reg" >nul 2>&1
) else (
    powershell -NoProfile -Command "$c = Get-Content -Raw '%~dp0adrenalin_unlock.reg%'; $c -replace '\\0000', '\%GPU_ID%' | Set-Content -Encoding UTF8 '%TEMP%\tmp_adr.reg'"
    reg import "%TEMP%\tmp_adr.reg" >nul 2>&1
    del "%TEMP%\tmp_adr.reg" >nul 2>&1
)
if %errorlevel% equ 0 (
    echo     -^> Cap nhat Registry Adrenalin va Radeon VII thanh cong!
) else (
    echo [LOI] Co loi khi cap nhat adrenalin_unlock.reg!
    pause
    exit /b
)

echo.
echo [3/4] Dang dong bo ten "AMD Radeon VII" trong Device Manager...
powershell -NoProfile -Command "Get-ChildItem 'HKLM:\SYSTEM\CurrentControlSet\Enum\PCI\VEN_1002&DEV_66A*' -ErrorAction SilentlyContinue | Get-ChildItem -ErrorAction SilentlyContinue | ForEach-Object { try { Set-ItemProperty -Path $_.PSPath -Name 'FriendlyName' -Value 'AMD Radeon VII' -ErrorAction Stop } catch {} }" >nul 2>&1
echo     -^> Hoan tat dong bo ten card!

echo.
echo [4/5] Dang mo khoa tuy chinh MSI Afterburner (neu da cai dat)...
powershell -NoProfile -Command "$paths = @('C:\Program Files (x86)\MSI Afterburner\MSIAfterburner.cfg', 'C:\Program Files\MSI Afterburner\MSIAfterburner.cfg'); foreach ($p in $paths) { if (Test-Path $p) { Stop-Process -Name 'MSIAfterburner' -Force -ErrorAction SilentlyContinue; Start-Sleep -Milliseconds 500; $c = Get-Content $p -Raw; $c = $c -replace '(?m)^(UnlockVoltageControl\s*=\s*)0', '${1}1'; $c = $c -replace '(?m)^(UnlockVoltageMonitoring\s*=\s*)0', '${1}1'; $c = $c -replace '(?m)^(UnofficialOverclockingMode\s*=\s*)0', '${1}1'; $c = $c -replace '(?m)^(ODNX2UnofficialOverclocking\s*=\s*)0', '${1}1'; $c = $c -replace '(?m)^UnofficialOverclockingEULA\s*=.*$', 'UnofficialOverclockingEULA = I confirm that I am aware of unofficial overclocking limitations and fully understand that MSI will not provide me any support on it'; Set-Content -Path $p -Value $c -NoNewline } }" >nul 2>&1
echo     -^> Da mo khoa cau hinh MSI Afterburner!

echo.
echo [5/5] Dang khoi dong lai giao dien AMD Software...
taskkill /f /im RadeonSoftware.exe >nul 2>&1
taskkill /f /im AMDRSServ.exe >nul 2>&1
taskkill /f /im AMDRSSrcExt.exe >nul 2>&1
taskkill /f /im amdow.exe >nul 2>&1
timeout /t 2 /nobreak >nul
if exist "C:\Program Files\AMD\CNext\CNext\RadeonSoftware.exe" (
    start "" "C:\Program Files\AMD\CNext\CNext\RadeonSoftware.exe"
)

echo.
echo ============================================================================
echo   HOAN TAT!
echo   - Driver da chuyen sang che do: AMD Software: Adrenalin Edition
echo   - Ten GPU: AMD Radeon VII (Nhanh Registry: %GPU_ID%)
echo   - Muc TDP da chon: %TDP_LABEL%
echo.
echo   QUAN TRONG: Ban BAT BUOC phai KHOI DONG LAI MAY (Restart) de nhan driver
echo   nap bang TDP moi va mo khoa day du tab Performance ^> Tuning (WattMan)!
echo ============================================================================
echo.
set /p reboot_now="Ban co muon khoi dong lai may ngay bay gio khong? (Y/N): "
if /i "%reboot_now%"=="y" (
    shutdown /r /t 3
)
exit /b
