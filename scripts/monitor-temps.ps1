# RTX 3090 Temperature & Power Monitor with Logging
# Run: powershell -ExecutionPolicy Bypass -File monitor-temps.ps1
# Optional: -LogFile "path\to\log.csv" to enable CSV logging
# Optional: -Interval 5 to set update interval in seconds
# Optional: -AlertTemp 85 to set temperature alert threshold

param(
    [string]$LogFile = "",
    [int]$Interval = 2,
    [int]$AlertTemp = 85
)

$ErrorActionPreference = "SilentlyContinue"

# Check nvidia-smi
$nvsmi = Get-Command nvidia-smi -ErrorAction SilentlyContinue
if (-not $nvsmi) {
    Write-Host "ERROR: nvidia-smi not found in PATH." -ForegroundColor Red
    exit 1
}

# CSV header for logging
if ($LogFile -ne "") {
    "timestamp,gpu_index,name,temp_c,power_w,power_limit_w,clock_mhz,mem_clock_mhz,fan_pct,util_pct" | Out-File $LogFile -Encoding UTF8
    Write-Host "Logging to: $LogFile" -ForegroundColor Green
}

Write-Host "============================================" -ForegroundColor Cyan
Write-Host " RTX 3090 Monitor (Ctrl+C to stop)" -ForegroundColor Cyan
Write-Host " Alert threshold: ${AlertTemp}C" -ForegroundColor Cyan
Write-Host " Update interval: ${Interval}s" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "NOTE: VRAM junction temp not available via nvidia-smi." -ForegroundColor Yellow
Write-Host "Use HWiNFO64 for 'GPU Memory Junction Temperature'" -ForegroundColor Yellow
Write-Host ""

while ($true) {
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $output = nvidia-smi --query-gpu=index,name,temperature.gpu,power.draw,power.limit,clocks.current.graphics,clocks.current.memory,fan.speed,utilization.gpu --format=csv,noheader,nounits

    Clear-Host
    Write-Host "============================================" -ForegroundColor Cyan
    Write-Host " RTX 3090 Monitor - $timestamp" -ForegroundColor Cyan
    Write-Host "============================================" -ForegroundColor Cyan
    Write-Host ""
    Write-Host ("{0,-6} {1,-25} {2,-8} {3,-10} {4,-10} {5,-10} {6,-10} {7,-8} {8,-8}" -f "GPU", "Name", "Temp", "Power", "Limit", "Clock", "MemClk", "Fan", "Util")
    Write-Host ("{0,-6} {1,-25} {2,-8} {3,-10} {4,-10} {5,-10} {6,-10} {7,-8} {8,-8}" -f "---", "----", "----", "-----", "-----", "-----", "------", "---", "----")

    foreach ($line in $output -split "`n") {
        $parts = $line.Trim() -split ",\s*"
        if ($parts.Count -ge 9) {
            $idx = $parts[0]
            $name = $parts[1]
            $temp = [int]$parts[2]
            $power = $parts[3]
            $limit = $parts[4]
            $clock = $parts[5]
            $memclk = $parts[6]
            $fan = $parts[7]
            $util = $parts[8]

            # Color code temperature
            $tempColor = "Green"
            if ($temp -ge $AlertTemp) { $tempColor = "Red" }
            elseif ($temp -ge ($AlertTemp - 10)) { $tempColor = "Yellow" }

            Write-Host ("{0,-6} {1,-25} " -f $idx, $name) -NoNewline
            Write-Host ("{0,-8}" -f "${temp}C") -ForegroundColor $tempColor -NoNewline
            Write-Host ("{0,-10} {1,-10} {2,-10} {3,-10} {4,-8} {5,-8}" -f "${power}W", "${limit}W", "${clock}MHz", "${memclk}MHz", "${fan}%", "${util}%")

            # Alert
            if ($temp -ge $AlertTemp) {
                Write-Host "  WARNING: GPU $idx temperature ${temp}C exceeds alert threshold (${AlertTemp}C)!" -ForegroundColor Red
                [Console]::Beep(1000, 500)
            }

            # Log
            if ($LogFile -ne "") {
                "$timestamp,$idx,$name,$temp,$power,$limit,$clock,$memclk,$fan,$util" | Out-File $LogFile -Append -Encoding UTF8
            }
        }
    }

    Write-Host ""
    Write-Host "Press Ctrl+C to stop monitoring" -ForegroundColor DarkGray

    Start-Sleep -Seconds $Interval
}
