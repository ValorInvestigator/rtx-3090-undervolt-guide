# RTX 3090 Dual/Multi-GPU Power Management and Undervolting
**Sources:**
- https://www.pugetsystems.com/labs/articles/quad-geforce-rtx-3090-in-a-desktop-does-it-work-1935/
- https://forums.developer.nvidia.com/t/second-rtx-3090-remains-in-high-idle-power/334266
- https://forums.developer.nvidia.com/t/dual-3090-crashes-when-i-use-both-the-gpus/163602
- https://forum.level1techs.com/t/some-gpu-5090-4090-3090-a600-idle-power-consumption-headless-on-linux-fedora-42-and-some-undervolt-overclock-info/237064
- https://forum.blackmagicdesign.com/viewtopic.php?f=21&t=218287

## Power Budget for Multiple RTX 3090s

### Total System Power Requirements
- Single RTX 3090 at stock: 350W TDP
- Dual RTX 3090 at stock: 700W GPU power alone
- Quad RTX 3090 at stock: 1,400W GPU power alone
- System overhead (CPU, RAM, etc.): 150-300W additional

### PSU Requirements
- Single 3090: 850W minimum, 1000W recommended
- Dual 3090: 1300W minimum, 1600W recommended
- Quad 3090: Dual PSU setup required (2x 1600W)
- Consider ATX 3.0 PSUs for better transient handling

## Common Dual 3090 Problems

### Crashes When Using Both GPUs Simultaneously
- Reported by multiple users with dual 3090 setups
- Works fine on either GPU individually, crashes when both are loaded
- Root cause: PSU unable to handle combined transient power spikes
- Fix: Undervolt both cards AND set power limits

### Second GPU Stuck in High Idle Power State
- Reported on Linux systems with identical 3090 cards
- Despite matching firmware and driver configurations, second GPU stays at higher power
- Fix: Use nvidia-smi persistence mode and explicit power management per GPU

### Thermal Issues in Multi-GPU
- Blower-style coolers recommended for multi-GPU (exhaust heat out of case)
- Axial fan coolers (most consumer cards) dump heat inside the case
- Top GPU always runs hotter due to restricted airflow
- Consider water cooling for sustained multi-GPU workloads

## Undervolting Both Cards

### MSI Afterburner (Windows)
- Afterburner can control multiple GPUs from a single instance
- Select target GPU from dropdown in main window
- Set undervolt curve (Ctrl+F) for EACH card separately
- Silicon lottery means each card may have different optimal settings
- Save separate profiles for each card

### nvidia-smi Per-GPU Commands (Windows and Linux)
```bash
# Set power limit per GPU
nvidia-smi -pl 280 -i 0    # First GPU
nvidia-smi -pl 280 -i 1    # Second GPU

# Lock clocks per GPU
nvidia-smi -lgc 210,1800 -i 0
nvidia-smi -lgc 210,1800 -i 1
```

### LACT (Linux Alternative)
- GUI tool for GPU management on Linux
- Can undervolt multiple GPUs
- Example settings from user reports:
  - 1875 MHz max core clock
  - +150 MHz core clock offset
  - +1700 MHz VRAM offset

## Power Savings from Undervolting Dual Setup

### Per Card Savings
- Stock: 350W per card = 700W total GPU power
- Undervolted (280W): 280W per card = 560W total GPU power
- Savings: 140W total, or ~20% reduction
- With aggressive undervolt (250W): 200W total savings

### Performance Impact
- At 280W limit: less than 1% benchmark loss (Puget Systems testing)
- At 250W limit: approximately 5-8% loss
- Undervolting to 825 mV / 1800 MHz: minimal performance impact with significant power savings

## Recommended Multi-GPU Configuration

1. **Undervolt both cards** to 800-850 mV / 1750-1875 MHz
2. **Set power limits** to 280W per card via nvidia-smi
3. **Automate at boot** via Task Scheduler (Windows) or systemd (Linux)
4. **Monitor temperatures** -- top card may need more aggressive settings
5. **Ensure adequate PSU** -- even with undervolting, plan for transient spikes
6. **Consider airflow** -- case fans, GPU spacing, ambient temperature
