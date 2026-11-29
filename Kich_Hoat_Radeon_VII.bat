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
echo   Buoc 1: Chon muc cong suat (TDP) muon ap dung (sau do chon tinh nang):
echo.
echo     [1] 190W  - An toan, mat me (Phu hop tan long soc / tan nho)
echo     [2] 250W  - Chuan Radeon VII (KHUYEN DUNG - Can bang hieu nang)
echo     [3] 300W  - Ep xung cao (Yeu cau tan nhiet tot va nguon khoe)
echo     [4] 350W  - Toi da (Chi danh cho tan nuoc custom / nguon lon)
echo.
echo     [5] Tuy chinh tinh nang (Khong thay doi TDP mac dinh)
echo     [0] Khoi phuc ve mac dinh ban dau (Xoa bang TDP va go tat ca mod)
echo     [X] Thoat
echo.
echo ============================================================================
set "choice="
set /p choice="Nhap lua chon cua ban (0-5 hoac X) roi nhan Enter: "

if /i "%choice%"=="1" set "SPPT_FILE=sppt_190W.reg" & set "TDP_LABEL=190W" & set "OPT_SPPT=1" & goto INIT_CHECKLIST
if /i "%choice%"=="2" set "SPPT_FILE=sppt_250W.reg" & set "TDP_LABEL=250W - Chuan Radeon VII" & set "OPT_SPPT=1" & goto INIT_CHECKLIST
if /i "%choice%"=="3" set "SPPT_FILE=sppt_300W.reg" & set "TDP_LABEL=300W" & set "OPT_SPPT=1" & goto INIT_CHECKLIST
if /i "%choice%"=="4" set "SPPT_FILE=sppt_350W.reg" & set "TDP_LABEL=350W" & set "OPT_SPPT=1" & goto INIT_CHECKLIST
if /i "%choice%"=="5" set "SPPT_FILE=NONE" & set "TDP_LABEL=Giu nguyen" & set "OPT_SPPT=0" & goto INIT_CHECKLIST
if /i "%choice%"=="0" goto RESET_TDP
if /i "%choice%"=="x" exit /b
goto MENU

:INIT_CHECKLIST
set "OPT_ADRENALIN=1"
set "OPT_RENAME=1"
set "OPT_REBAR=1"

:CHECKLIST
set "M_ADR=[ ]"
if "%OPT_ADRENALIN%"=="1" set "M_ADR=[X]"
set "M_REN=[ ]"
if "%OPT_RENAME%"=="1" set "M_REN=[X]"
set "M_REB=[ ]"
if "%OPT_REBAR%"=="1" set "M_REB=[X]"
set "M_SPP=[ ]"
if "%OPT_SPPT%"=="1" set "M_SPP=[X]"

cls
echo ============================================================================
echo   BUOC 2: TICH CHON CAC TINH NANG BAN CAN KICH HOAT (GPU: %GPU_ID%)
echo ============================================================================
echo   Nhap so (1-4) de bat/tat tung muc ([X] = Bat / Da chon, [ ] = Tat / Bo qua):
echo.
echo     [1] %M_ADR% Mo khoa Menu Gaming, WattMan, Adrenalin Edition
echo     [2] %M_REN% Dong bo ten "AMD Radeon VII" trong Device Manager
echo     [3] %M_REB% Kich hoat Resizable BAR (Smart Access Memory - SAM)
echo     [4] %M_SPP% Nap bang PowerPlay mo khoa TDP (%TDP_LABEL%)
echo.
echo     [A] Chon tat ca / Bo chon tat ca
echo     [S] BAT DAU THUC HIEN cac muc da chon
echo     [B] Quay tro lai Menu chinh
echo.
echo ============================================================================
set "chk="
set /p chk="Nhap phim (1-4, A, S hoac B) roi nhan Enter: "

if "%chk%"=="1" goto TOGGLE_1
if "%chk%"=="2" goto TOGGLE_2
if "%chk%"=="3" goto TOGGLE_3
if "%chk%"=="4" goto TOGGLE_4
if /i "%chk%"=="a" goto TOGGLE_ALL
if /i "%chk%"=="s" goto VALIDATE_APPLY
if /i "%chk%"=="b" goto MENU
goto CHECKLIST

:TOGGLE_1
if "%OPT_ADRENALIN%"=="1" (set "OPT_ADRENALIN=0") else (set "OPT_ADRENALIN=1")
goto CHECKLIST

:TOGGLE_2
if "%OPT_RENAME%"=="1" (set "OPT_RENAME=0") else (set "OPT_RENAME=1")
goto CHECKLIST

:TOGGLE_3
if "%OPT_REBAR%"=="1" (set "OPT_REBAR=0") else (set "OPT_REBAR=1")
goto CHECKLIST

:TOGGLE_4
if "%OPT_SPPT%"=="1" (
    set "OPT_SPPT=0"
    goto CHECKLIST
)
if "%SPPT_FILE%"=="NONE" (
    set "SPPT_FILE=sppt_250W.reg"
    set "TDP_LABEL=250W - Chuan Radeon VII"
)
set "OPT_SPPT=1"
goto CHECKLIST

:TOGGLE_ALL
if "%OPT_ADRENALIN%%OPT_RENAME%%OPT_REBAR%%OPT_SPPT%"=="1111" (
    set "OPT_ADRENALIN=0"
    set "OPT_RENAME=0"
    set "OPT_REBAR=0"
    set "OPT_SPPT=0"
) else (
    set "OPT_ADRENALIN=1"
    set "OPT_RENAME=1"
    set "OPT_REBAR=1"
    if "%SPPT_FILE%"=="NONE" (
        set "SPPT_FILE=sppt_250W.reg"
        set "TDP_LABEL=250W - Chuan Radeon VII"
    )
    set "OPT_SPPT=1"
)
goto CHECKLIST

:VALIDATE_APPLY
if "%OPT_ADRENALIN%%OPT_RENAME%%OPT_REBAR%%OPT_SPPT%"=="0000" (
    echo.
    echo [THONG BAO] Ban chua tich chon muc nao! Vui long chon it nhat 1 tinh nang.
    timeout /t 2 /nobreak >nul
    goto CHECKLIST
)
goto APPLY

:RESET_TDP
cls
echo ============================================================================
echo   DANG KHOI PHUC VE MAC DINH BAN DAU (GPU: %GPU_ID%)
echo ============================================================================
echo.
echo [1/3] Dang xoa SoftPowerPlayTable (TDP mod) tai nhanh %GPU_ID%...
reg delete "HKLM\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}\%GPU_ID%" /v "PP_PhmSoftPowerPlayTable" /f >nul 2>&1

echo [2/3] Dang go cac co mod Gaming / OverDrive / Resizable BAR / Ten card...
for %%V in (DisableWorkstation ForceWorkstationSupport KMD_IsGamingDriver KMD_ForceReportNonWorkStation KMD_SoftwareOverdriveSupport KMD_RebarControlMode KMD_RebarControlSupport KMD_EnableRebarForLegacyASIC SOFTWARE_OVERDRIVE SOFTWARE_OVERDRIVE_DEF SOFTWARE_OVERDRIVE_NA OverDrive OverDrive_NA OverDrive1 OverDrive1_NA OverDrive2 OverDrive2_NA OverDrive3 OverDrive3_NA OverDrive4 OverDrive4_NA OverDrive5 OverDrive5_NA OverDrive6 OverDrive6_NA) do (
    reg delete "HKLM\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}\%GPU_ID%" /v "%%V" /f >nul 2>&1
)
for %%S in (amdkmdag amdkmdap amdwddmg amdgpuv atikmdag) do (
    for %%V in (DisableWorkstation ForceWorkstationSupport KMD_IsGamingDriver KMD_ForceReportNonWorkStation KMD_SoftwareOverdriveSupport KMD_RebarControlMode KMD_RebarControlSupport KMD_EnableRebarForLegacyASIC SOFTWARE_OVERDRIVE OverDrive) do (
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
set "reboot_now="
set /p reboot_now="Ban co muon khoi dong lai may ngay bay gio khong? (Y/N): "
if /i "%reboot_now%"=="y" (
    shutdown /r /t 3
)
exit /b

:APPLY
cls
echo ============================================================================
echo   DANG TIEN HANH KICH HOAT THEO LUA CHON CUA BAN (GPU: %GPU_ID%)
echo ============================================================================
echo.

:: [1/4] SPPT / TDP
if not "%OPT_SPPT%"=="1" (
    echo [1/4] Bo qua nap bang PowerPlay TDP.
    goto STEP_ADRENALIN
)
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

:STEP_ADRENALIN
echo.
if not "%OPT_ADRENALIN%"=="1" (
    echo [2/4] Bo qua mo khoa Menu Gaming, WattMan, Adrenalin Edition.
    goto STEP_RENAME
)
echo [2/4] Dang mo khoa Menu Gaming, WattMan, Adrenalin Edition...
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
    echo     -^> Cap nhat Registry Adrenalin thanh cong!
) else (
    echo [LOI] Co loi khi cap nhat adrenalin_unlock.reg!
    pause
    exit /b
)

:STEP_RENAME
echo.
if not "%OPT_RENAME%"=="1" (
    echo [3/4] Bo qua dong bo ten "AMD Radeon VII" trong Device Manager.
    goto STEP_REBAR
)
echo [3/4] Dang dong bo ten "AMD Radeon VII" trong Device Manager...
powershell -NoProfile -Command "Get-ChildItem 'HKLM:\SYSTEM\CurrentControlSet\Enum\PCI\VEN_1002&DEV_66A*' -ErrorAction SilentlyContinue | Get-ChildItem -ErrorAction SilentlyContinue | ForEach-Object { try { Set-ItemProperty -Path $_.PSPath -Name 'FriendlyName' -Value 'AMD Radeon VII' -ErrorAction Stop } catch {} }" >nul 2>&1
echo     -^> Hoan tat dong bo ten card!

:STEP_REBAR
echo.
if not "%OPT_REBAR%"=="1" (
    echo [4/4] Bo qua kich hoat Resizable BAR ^(SAM^).
    goto STEP_RESTART_UI
)
echo [4/4] Dang kich hoat Resizable BAR ^(Smart Access Memory - SAM^)...
set "GPU_REG=HKLM\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}\%GPU_ID%"
reg add "%GPU_REG%" /v "KMD_RebarControlMode" /t REG_DWORD /d 1 /f >nul 2>&1
reg add "%GPU_REG%" /v "KMD_RebarControlSupport" /t REG_DWORD /d 1 /f >nul 2>&1
reg add "%GPU_REG%" /v "KMD_EnableRebarForLegacyASIC" /t REG_DWORD /d 1 /f >nul 2>&1
if %errorlevel% equ 0 (
    echo     -^> Da kich hoat Resizable BAR ^(SAM^) thanh cong!
) else (
    echo [LOI] Khong the ghi khoa Registry Resizable BAR!
    pause
    exit /b
)

:STEP_RESTART_UI
echo.
echo Dang khoi dong lai giao dien AMD Software...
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
echo   HOAN TAT! (GPU: %GPU_ID%)
if "%OPT_ADRENALIN%"=="1" echo   - Adrenalin Edition / Gaming / WattMan : Da kich hoat
if "%OPT_RENAME%"=="1"    echo   - Ten GPU trong Device Manager         : AMD Radeon VII
if "%OPT_REBAR%"=="1"     echo   - Resizable BAR (SAM)                  : Da bat (can bat trong BIOS)
if "%OPT_SPPT%"=="1"      echo   - Muc TDP da nap                       : %TDP_LABEL%
echo.
echo   QUAN TRONG: Ban nen KHOI DONG LAI MAY (Restart) de Windows va driver
echo   nhan day du cac thay doi Registry moi!
echo ============================================================================
echo.
set "reboot_now="
set /p reboot_now="Ban co muon khoi dong lai may ngay bay gio khong? (Y/N): "
if /i "%reboot_now%"=="y" (
    shutdown /r /t 3
)
exit /b
