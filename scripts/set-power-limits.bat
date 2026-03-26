@echo off
:: RTX 3090 Power Limit Setter
:: Run as Administrator
:: Sets both GPUs to 280W (down from 350W default)

echo ============================================
echo  RTX 3090 Power Limit Configuration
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

echo Current GPU status:
echo.
nvidia-smi --query-gpu=index,name,power.draw,power.limit,temperature.gpu --format=csv,noheader
echo.

:: Set power limits
echo Setting GPU 0 power limit to 280W...
nvidia-smi -pl 280 -i 0
if %errorlevel% neq 0 (
    echo WARNING: Failed to set GPU 0 power limit. Is nvidia-smi in PATH?
)

echo Setting GPU 1 power limit to 280W...
nvidia-smi -pl 280 -i 1
if %errorlevel% neq 0 (
    echo WARNING: Failed to set GPU 1 power limit. Only one GPU detected?
)

echo.
echo Updated GPU status:
echo.
nvidia-smi --query-gpu=index,name,power.draw,power.limit,temperature.gpu --format=csv,noheader
echo.
echo ============================================
echo  Power limits set successfully.
echo  GPU 0: 280W | GPU 1: 280W
echo  Note: This resets on reboot. Run
echo  install-power-limit-task.bat for persistence.
echo ============================================
pause
