# Puget Systems: Quad RTX 3090 GPU Power Limiting with Systemd and nvidia-smi
**Source:** https://www.pugetsystems.com/labs/hpc/quad-rtx3090-gpu-power-limiting-with-systemd-and-nvidia-smi-1983/

## Key Configuration Values
- **Default RTX 3090 power limit:** 350W
- **Recommended power limit:** 270W or 280W
- **Performance retention:** ~95% at limited wattage (less than 1% benchmark loss at 300W)
- **Test environment:** Ubuntu 20.04 server

## nvidia-smi Commands

### Enable Persistence Mode
```bash
sudo nvidia-smi -pm 1
sudo nvidia-smi --persistence-mode=1
```

### Set Power Limit
```bash
sudo nvidia-smi -pl 280
sudo nvidia-smi --power-limit=280
```

### Monitor Power Usage
```bash
nvidia-smi -q -d POWER -l 1 | grep "Power Draw"
```

### Query Power Information
```bash
nvidia-smi -q -d POWER
```

## Power Limit Shell Script

**File location:** `/usr/local/sbin/nv-power-limit.sh`

```bash
#!/usr/bin/env bash

# Set power limits on all NVIDIA GPUs

# Make sure nvidia-smi exists
command -v nvidia-smi &> /dev/null || { echo >&2 "nvidia-smi not found ... exiting."; exit 1; }

POWER_LIMIT=280
MAX_POWER_LIMIT=$(nvidia-smi -q -d POWER | grep 'Max Power Limit' | tr -s ' ' | cut -d ' ' -f 6)

if [[ ${POWER_LIMIT%.*}+0 -lt ${MAX_POWER_LIMIT%.*}+0 ]]; then
    /usr/bin/nvidia-smi --persistence-mode=1
    /usr/bin/nvidia-smi  --power-limit=${POWER_LIMIT}
else
    echo 'FAIL! POWER_LIMIT set above MAX_POWER_LIMIT ... '
    exit 1
fi

exit 0
```

**File permissions:**
```bash
chmod 744 /usr/local/sbin/nv-power-limit.sh
```

## Systemd Service File

**File location:** `/usr/local/etc/systemd/nv-power-limit.service`

```ini
[Unit]
Description=NVIDIA GPU Set Power Limit
After=syslog.target systemd-modules-load.service
ConditionPathExists=/usr/bin/nvidia-smi

[Service]
User=root
Environment="PATH=/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin"
ExecStart=/usr/local/sbin/nv-power-limit.sh

[Install]
WantedBy=multi-user.target
```

**File permissions:**
```bash
chmod 644 /usr/local/etc/systemd/nv-power-limit.service
```

## Installation Steps

```bash
# 1. Create systemd directory
sudo mkdir /usr/local/etc/systemd

# 2. Create symbolic link
sudo ln -s /usr/local/etc/systemd/nv-power-limit.service /etc/systemd/system/nv-power-limit.service

# 3. Manual start test
sudo systemctl start nv-power-limit.service

# 4. Check status
sudo systemctl status nv-power-limit.service

# 5. Enable at boot
sudo systemctl enable nv-power-limit.service
```

## Key Takeaways
- Four 350W GPUs = 1,400W of heat to manage
- Power limiting to 280W retains ~95% performance
- Systemd service ensures limits persist across reboots
- The script validates against MAX_POWER_LIMIT to prevent errors
