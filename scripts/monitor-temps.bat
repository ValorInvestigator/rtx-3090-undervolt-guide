@echo off
:: Quick GPU temperature and power monitor
:: Updates every 2 seconds. Press Ctrl+C to stop.

echo ============================================
echo  RTX 3090 Temperature Monitor
echo  Press Ctrl+C to stop
echo ============================================
echo.
echo NOTE: This shows GPU core temp only.
echo For VRAM junction temps, use HWiNFO64.
echo.

:loop
cls
echo ============================================
echo  RTX 3090 Monitor - %date% %time%
echo ============================================
echo.
nvidia-smi --query-gpu=index,name,temperature.gpu,power.draw,power.limit,clocks.current.graphics,clocks.current.memory,fan.speed,utilization.gpu --format=csv
echo.
echo ---
echo VRAM temps not available via nvidia-smi.
echo Use HWiNFO64 for "GPU Memory Junction Temperature"
echo ---
timeout /t 2 /nobreak >nul
goto loop
