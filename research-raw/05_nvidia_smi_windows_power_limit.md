# nvidia-smi Power Limit on Windows: Persistent at Boot via Task Scheduler
**Sources:**
- https://gist.github.com/DavidAce/67bec5675b4a6cef72ed3391e025a8e5
- https://github.com/Lulech23/NVIDIA-Power-Limit
- https://timharbakon.com/nvidia-gpu-power-optimization/
- https://cryptonews.net/news/mining/12950007/

## The Problem
Power limits set via nvidia-smi reset on every reboot. You need automation to reapply them at boot.

## Windows Method: Task Scheduler + Batch File

### Step 1: Create the Batch File

Save as `C:\scripts\set_gpu_power_limit.bat`:

```batch
@echo off
REM Set power limit for GPU 0
nvidia-smi.exe -pl 280

REM For dual GPU, add a second line:
REM nvidia-smi.exe -pl 280 -i 1
```

**For targeting specific GPUs in multi-GPU setups:**
```batch
@echo off
REM GPU 0
nvidia-smi.exe -pl 280 -i 0
REM GPU 1
nvidia-smi.exe -pl 280 -i 1
```

### Step 2: Set Up Task Scheduler

1. Press Win + R, type `taskschd.msc`, press Enter
2. Click "Create Task..." in the Actions panel
3. **General tab:**
   - Name: "Set GPU Power Limit"
   - Check "Run with highest privileges" (REQUIRED -- nvidia-smi needs admin)
   - Check "Run whether user is logged on or not"
   - Set "Configure for" to your Windows version
4. **Triggers tab:**
   - New trigger: "At startup" (better than "At log on" for headless/server use)
   - Optionally also add "At log on" as a backup trigger
5. **Actions tab:**
   - Action: "Start a program"
   - Program/script: `C:\scripts\set_gpu_power_limit.bat`
6. **Conditions tab:**
   - Uncheck "Start only if on AC power" if applicable
7. **Settings tab:**
   - Check "Allow task to be run on demand"
   - Check "Run task as soon as possible after a scheduled start is missed"

### Step 3: Test
```cmd
REM Run manually from admin command prompt to verify
nvidia-smi.exe -pl 280

REM Check current power settings
nvidia-smi.exe -q -d POWER
```

## Alternative: Shortcut Method (Quick and Dirty)
1. Create a .bat file with `nvidia-smi.exe -pl 280`
2. Create a Windows shortcut to the .bat file
3. Right-click shortcut > Properties > Advanced > Check "Run as administrator"
4. Place shortcut in shell:startup folder
5. Downside: UAC prompt on every login

## Alternative: NVIDIA-Power-Limit PowerShell Tool (for eGPUs)
GitHub project by Lulech23 that auto-generates a PowerShell script and Task Scheduler profile. Designed for eGPUs but works for any NVIDIA GPU. Runs silently on GPU connect, persists across reboots.

## Linux Method: Systemd Service

### Simple Timer-Based Approach
```ini
# /etc/systemd/system/nvidia-tdp.service
[Unit]
Description=Set NVIDIA power limit above default

[Service]
Type=oneshot
ExecStartPre=/usr/bin/nvidia-smi -pm 1
ExecStart=/usr/bin/nvidia-smi -pl 275
```

```ini
# /etc/systemd/system/nvidia-tdp.timer
[Unit]
Description=Set power limit 5 seconds after boot

[Timer]
OnBootSec=5

[Install]
WantedBy=timers.target
```

```bash
sudo systemctl daemon-reload
sudo systemctl enable --now nvidia-tdp.timer
```

### Multiple GPU Configuration (Linux)
```ini
ExecStartPre=/usr/bin/nvidia-smi -pm 1
ExecStart=/usr/bin/nvidia-smi -pl 275 -i 0
ExecStart=/usr/bin/nvidia-smi -pl 250 -i 1
```

## Useful nvidia-smi Commands Reference

```bash
# Check current power settings
nvidia-smi -q -d POWER

# Set power limit (requires admin/root)
nvidia-smi -pl 280

# Set power limit for specific GPU
nvidia-smi -pl 280 -i 0

# Enable persistence mode (Linux)
nvidia-smi -pm 1

# Lock GPU clocks (Windows/Linux)
nvidia-smi -lgc 210,1800

# Monitor in real-time
nvidia-smi -l 1

# Detailed GPU info
nvidia-smi -q
```

## Important Notes
- nvidia-smi requires Administrator privileges on Windows
- Power limits reset on reboot unless automated
- The nvidia-smi executable should be in PATH (usually `C:\Windows\System32\nvidia-smi.exe`)
- Use `-i 0`, `-i 1`, etc. to target specific GPUs in multi-GPU systems
- Setting power limit too low will cause GPU throttling and performance loss
- RTX 3090 safe range: 250W-350W (stock TDP is 350W)
