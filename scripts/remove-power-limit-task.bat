@echo off
:: Removes the GPU power limit startup tasks
:: Run as Administrator

echo ============================================
echo  Removing GPU Power Limit Startup Tasks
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

schtasks /Delete /TN "NVIDIA_GPU_PowerLimit_GPU0" /F 2>nul
if %errorlevel% equ 0 (
    echo Removed: NVIDIA_GPU_PowerLimit_GPU0
) else (
    echo Not found: NVIDIA_GPU_PowerLimit_GPU0
)

schtasks /Delete /TN "NVIDIA_GPU_PowerLimit_GPU1" /F 2>nul
if %errorlevel% equ 0 (
    echo Removed: NVIDIA_GPU_PowerLimit_GPU1
) else (
    echo Not found: NVIDIA_GPU_PowerLimit_GPU1
)

echo.
echo Resetting power limits to default (350W)...
nvidia-smi -pl 350 -i 0 2>nul
nvidia-smi -pl 350 -i 1 2>nul

echo.
echo ============================================
echo  Startup tasks removed. Power limits
echo  reset to 350W (default).
echo ============================================
pause
