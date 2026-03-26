@echo off
:: Installs a Windows Task Scheduler job to set GPU power limits at startup
:: Run as Administrator

echo ============================================
echo  Installing GPU Power Limit Startup Task
echo ============================================
echo.

:: Check for admin privileges
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: This script must be run as Administrator.
    echo Right-click and select "Run as administrator"
    pause
    exit /b 1
)

:: Find nvidia-smi
where nvidia-smi >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: nvidia-smi not found in PATH.
    echo Typical location: C:\Windows\System32\nvidia-smi.exe
    echo or: C:\Program Files\NVIDIA Corporation\NVSMI\nvidia-smi.exe
    pause
    exit /b 1
)

:: Get full path to nvidia-smi
for /f "tokens=*" %%i in ('where nvidia-smi') do set NVSMI_PATH=%%i
echo Found nvidia-smi at: %NVSMI_PATH%

:: Create the scheduled task
:: Uses schtasks with XML for full control
echo Creating scheduled task "NVIDIA_GPU_PowerLimit"...

:: First, remove any existing task with the same name
schtasks /Delete /TN "NVIDIA_GPU_PowerLimit_GPU0" /F >nul 2>&1
schtasks /Delete /TN "NVIDIA_GPU_PowerLimit_GPU1" /F >nul 2>&1

:: Create task for GPU 0
schtasks /Create /TN "NVIDIA_GPU_PowerLimit_GPU0" /TR "\"%NVSMI_PATH%\" -pl 280 -i 0" /SC ONSTART /DELAY 0000:30 /RL HIGHEST /RU SYSTEM /F
if %errorlevel% neq 0 (
    echo WARNING: Failed to create task for GPU 0.
) else (
    echo Task created for GPU 0: 280W limit at startup.
)

:: Create task for GPU 1
schtasks /Create /TN "NVIDIA_GPU_PowerLimit_GPU1" /TR "\"%NVSMI_PATH%\" -pl 280 -i 1" /SC ONSTART /DELAY 0000:30 /RL HIGHEST /RU SYSTEM /F
if %errorlevel% neq 0 (
    echo WARNING: Failed to create task for GPU 1. Only one GPU?
) else (
    echo Task created for GPU 1: 280W limit at startup.
)

echo.
echo ============================================
echo  Startup tasks installed successfully.
echo  Power limits will be set 30 seconds after
echo  every boot (gives driver time to load).
echo.
echo  To verify: Task Scheduler ^> Task Scheduler
echo  Library ^> NVIDIA_GPU_PowerLimit_GPU0/GPU1
echo.
echo  To change the watt limit, edit the task
echo  arguments or re-run this script.
echo ============================================
pause
