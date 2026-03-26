# RTX 3090 Undervolting, Power Limiting, and Thermal Management
## Combined Research Findings

**Date:** March 26, 2026
**Purpose:** Comprehensive reference for RTX 3090 power optimization in dual-GPU setup

---

## Table of Contents
1. [Executive Summary](#executive-summary)
2. [Undervolting Guide](#undervolting-guide)
3. [Power Limiting](#power-limiting)
4. [Power Spike Prevention](#power-spike-prevention)
5. [Thermal Pad Replacement](#thermal-pad-replacement)
6. [Dual GPU Considerations](#dual-gpu-considerations)
7. [Persistent Settings at Boot](#persistent-settings-at-boot)
8. [Recommended Action Plan](#recommended-action-plan)
9. [Sources](#sources)

---

## Executive Summary

The RTX 3090 draws up to 350W stock and can spike to 600W+ during transient loads. For a dual-GPU setup, this means potentially 1,200W+ of GPU power alone. Three complementary strategies address this:

1. **Undervolting** (MSI Afterburner curve editor): Caps maximum voltage to prevent power spikes at the source. Community consensus sweet spot: 825-850 mV at 1800-1875 MHz. Performance loss: 2-5%. Power savings: 50-80W per card.

2. **Power Limiting** (nvidia-smi): Sets a hard watt ceiling. Recommended: 280W per card (from 350W stock). Performance loss: <1%. Can be automated at boot via Windows Task Scheduler.

3. **Thermal Pad Replacement**: Fixes GDDR6X VRAM overheating. Can reduce VRAM temps by up to 25C. Thickness varies by card model -- must measure during disassembly.

**Combined approach is recommended:** Undervolt + power limit + improved thermals = stable, quiet, efficient dual-GPU system.

---

## Undervolting Guide

### What Undervolting Does
Reduces the voltage supplied to the GPU core while maintaining clock speeds. Lower voltage = less power consumption = less heat = less noise. Unlike overclocking, undervolting REDUCES stress on components.

### Recommended Settings

| Profile | Voltage | Frequency | Power Savings | Perf Loss | Use Case |
|---|---|---|---|---|---|
| Conservative | 800 mV | 1710-1800 MHz | 80-100W | 5-8% | 24/7 workloads |
| Balanced | 825-850 mV | 1800-1875 MHz | 50-80W | 2-5% | Daily gaming |
| Performance | 900 mV | 1900-1950 MHz | 20-40W | <2% | Peak performance |

### How to Undervolt (MSI Afterburner)

**Setup:**
1. Open MSI Afterburner Settings
2. Enable "Unlock voltage control"
3. Enable "Unlock voltage monitoring"
4. Enable "Force constant voltage"

**Apply Undervolt:**
1. Press Ctrl+F to open Voltage-Frequency Curve Editor
2. Click the point at your target voltage (e.g., 850 mV)
3. Drag it to your target frequency (e.g., 1860 MHz)
4. Press L to lock the point
5. Click Apply in main window
6. Run stress test for stability

**Alternative Method:**
1. Reset to defaults
2. Lower core clock by 250-280 MHz via slider
3. Open Curve Editor (Ctrl+F)
4. Select desired voltage/frequency point
5. Apply (do NOT press Ctrl+L)
6. Save to profile slot

### Stability Testing
- **Primary test:** Cyberpunk 2077 for 2 hours (DLSS + ray tracing)
- **Benchmarks:** 3DMark Port Royal, Timespy Extreme
- **If crashes:** Raise voltage by 25 mV or lower frequency by 30-50 MHz
- **Safety:** Modern GPUs auto-reset if undervolt is too aggressive

---

## Power Limiting

### nvidia-smi Commands
```bash
# Check current power settings
nvidia-smi -q -d POWER

# Set power limit (requires admin)
nvidia-smi -pl 280

# Per-GPU in dual setup
nvidia-smi -pl 280 -i 0
nvidia-smi -pl 280 -i 1

# Lock GPU clocks
nvidia-smi -lgc 210,1800
```

### RTX 3090 Power Limit Values
- **Stock TDP:** 350W
- **Recommended limit:** 280W (retains ~95% performance)
- **Aggressive limit:** 250W (retains ~92% performance)
- **Safe minimum:** ~200W (significant throttling below this)

---

## Power Spike Prevention

### The Problem
RTX 3090 transient power spikes can reach 600W+ instantaneously. Power limits alone cannot prevent this -- they are reactive, not preventive. The GPU exceeds the limit, then throttles back, but the spike has already occurred.

### The Solution: Undervolting
Undervolting caps the maximum voltage the GPU can request. Since power = voltage x current, limiting voltage prevents the spike from occurring in the first place.

- **Power limiting:** Reactive (detects overshoot, then corrects)
- **Undervolting:** Preventive (voltage never goes high enough to cause spikes)

### Combined Strategy (Best Protection)
1. Undervolt to 825-850 mV maximum
2. Set power limit to 280W as a safety net
3. Use adequate PSU (1600W+ for dual 3090)

---

## Thermal Pad Replacement

### When to Replace
- VRAM temps hitting 100-110C under sustained load
- GDDR6X throttling at 110C
- Memory errors or artifacts during heavy VRAM usage

### Thickness by Card Model (MUST verify for your specific card)

| Model | Front VRAM | Back VRAM |
|---|---|---|
| NVIDIA FE | 1.5mm | 1.5mm |
| ASUS ROG Strix | 2.0mm | 2.0mm |
| Gigabyte Gaming OC | 2.0mm | 2.0-2.5mm |
| Gigabyte AORUS | 2.0mm | 2.5-3.0mm |
| MSI Suprim X | 2.0mm | 1.5-3.0mm |

### Expected Results
- Temperature improvement: Up to 25C reduction
- Before: 100-110C VRAM under load
- After: 80-90C VRAM under load

### Recommended Thermal Pad Products
- Thermalright Odyssey (12.8 W/mK) -- best value
- Gelid Ultimate (15 W/mK) -- premium
- Thermal Grizzly Minus Pad 8 (8 W/mK) -- widely available

---

## Dual GPU Considerations

### Power Budget
- Stock dual 3090: 700W GPU + 200W system = 900W minimum
- Undervolted dual 3090 (280W each): 560W GPU + 200W system = 760W
- Must account for transient spikes: PSU should handle 2x rated load briefly

### Airflow
- Top GPU always runs hotter (restricted airflow from bottom card)
- Consider more aggressive undervolt for top card
- Case fans should provide front-to-back airflow
- Blower-style coolers exhaust heat out of case (better for multi-GPU)
- Axial fans dump heat inside case (problematic for multi-GPU)

### Per-Card Configuration
- MSI Afterburner: Select target GPU from dropdown, configure each separately
- nvidia-smi: Use -i 0, -i 1 flags to target each GPU
- Silicon lottery means each card may have different optimal settings

---

## Persistent Settings at Boot (Windows)

### Method: Task Scheduler + Batch File

**Step 1: Create batch file** (`C:\scripts\set_gpu_power_limit.bat`):
```batch
@echo off
nvidia-smi.exe -pl 280 -i 0
nvidia-smi.exe -pl 280 -i 1
```

**Step 2: Task Scheduler setup:**
1. Win+R > taskschd.msc
2. Create Task (not "Create Basic Task")
3. General: "Run with highest privileges" + "Run whether user is logged on or not"
4. Trigger: "At startup"
5. Action: Start program > point to batch file
6. Settings: "Allow task to be run on demand"

### MSI Afterburner Persistence
- Save undervolt profile to a slot
- Enable "Apply at Windows startup" in settings
- Afterburner profiles persist across reboots automatically

### Combined Approach
- Task Scheduler handles power limits (nvidia-smi)
- MSI Afterburner handles undervolt curves (auto-start with profile)
- Both apply automatically at boot -- no manual intervention needed

---

## Recommended Action Plan

### Phase 1: Immediate (Software Only)
1. Install MSI Afterburner (latest beta)
2. Undervolt both GPUs to 850 mV / 1860 MHz as starting point
3. Set power limit to 280W per card via nvidia-smi
4. Stress test for 2 hours (Cyberpunk or 3DMark)
5. If stable, try lowering to 825 mV
6. Save profiles and enable auto-start

### Phase 2: Automation
1. Create batch file for nvidia-smi power limits
2. Set up Task Scheduler for boot persistence
3. Verify settings survive reboot
4. Monitor for a week under normal workloads

### Phase 3: Thermal (If Needed)
1. Monitor VRAM temps with GPU-Z or HWInfo
2. If VRAM exceeds 95C under sustained load, consider thermal pad replacement
3. Research exact pad thickness for your specific card model
4. Order appropriate thermal pads
5. Perform replacement (or have done professionally)

---

## Sources

### Guides and Articles
- [Bjorn3D: Undervolting the RTX 3080 and RTX 3090](https://bjorn3d.com/2020/10/undervolting-the-rtx-3080-and-the-rtx3090/)
- [Puget Systems: Quad RTX3090 GPU Power Limiting](https://www.pugetsystems.com/labs/hpc/quad-rtx3090-gpu-power-limiting-with-systemd-and-nvidia-smi-1983/)
- [Tom's Hardware: Replacing RTX 3090 Thermal Pads](https://www.tomshardware.com/news/replacing-geforce-rtx-3090-thermal-pads-improves-temps-by-25c)
- [Igor's LAB: RTX 3090 Undervolting Update](https://www.igorslab.de/en/nvidia-geforce-rtx-3090-undervolting-update-so-goes-a-little-reason-even/)
- [Tim Harbakon: NVIDIA GPU Power Optimization](https://timharbakon.com/nvidia-gpu-power-optimization/)
- [MSI: Afterburner Overclocking/Undervolting Guide](https://www.msi.com/blog/msi-afterburner-overclocking-undervolting-guide)

### Tools and Scripts
- [GitHub: NVIDIA Power Limit at Boot (systemd)](https://gist.github.com/DavidAce/67bec5675b4a6cef72ed3391e025a8e5)
- [GitHub: NVIDIA-Power-Limit (Windows PowerShell tool)](https://github.com/Lulech23/NVIDIA-Power-Limit)
- [NVIDIA: nvidia-smi Documentation](https://docs.nvidia.com/deploy/nvidia-smi/index.html)
- [NVIDIA: Driver Persistence](https://docs.nvidia.com/deploy/driver-persistence/index.html)

### Thermal Pad Guides (Model-Specific)
- [Fehonda: RTX 3090 Thermal Pad Database](https://www.fehonda.com/3090/)
- [ThermalPads.net: ASUS ROG Strix RTX 3090 Guide](https://www.thermalpads.net/asus-rog-strix-geforce-rtx-3090-thermal-pad-replacement-guide/)

### Community Discussions
- [Overclockers UK Forums: 3090 Undervolting](https://forums.overclockers.co.uk/threads/3090-undervolting.18923538/)
- [Tom's Hardware Forum: RTX 3090 Strix Undervolting Results](https://forums.tomshardware.com/threads/rtx-3090-strix-oc-temperatures-undervolting-results.3720103/)
- [Linus Tech Tips: 3090 Undervolters Thread](https://linustechtips.com/topic/1307504-looking-for-3090-undervolters/)
- [HardForum: RTX 3000 Series Undervolt Discussion](https://hardforum.com/threads/rtx-3000-series-undervolt-discussion.2003050/)
- [Blackmagic Forum: 3090/4090 Undervolting for Efficiency](https://forum.blackmagicdesign.com/viewtopic.php?f=21&t=218287)
- [Tom's Hardware Forum: 3090 Power Spikes](https://forums.tomshardware.com/threads/3090-power-spikes.3701780/)
- [HardForum: Transient Power Spikes](https://hardforum.com/threads/transient-power-consumption-spikes.2020336/)
- [Level1Techs: GPU Power Consumption and Undervolt Info](https://forum.level1techs.com/t/some-gpu-5090-4090-3090-a600-idle-power-consumption-headless-on-linux-fedora-42-and-some-undervolt-overclock-info/237064)
