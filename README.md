# RTX 3090 Undervolting, Power Capping & Thermal Management

Complete research and tooling for protecting dual RTX 3090 GPUs from thermal damage and power spikes.

## Why This Exists

The RTX 3090 is notorious for:
- **VRAM temperatures hitting 100-110C** (GDDR6X rated max: 95C by Micron)
- **Transient power spikes of 600W+** on a card rated at 350W TDP
- **PSU shutdowns** from OCP trips even on 1200W units
- **Thermal throttling** that kills performance and shortens card life

This repo contains research, scripts, and guides for a dual 3090 system.

## Quick Start

1. **Immediate protection** -- Apply power limits NOW:
   ```
   Run set-power-limits.bat as Administrator
   ```

2. **Persistent protection** -- Install the startup task:
   ```
   Run install-power-limit-task.bat as Administrator
   ```

3. **Undervolt for real protection** -- Follow the MSI Afterburner guide:
   ```
   See docs/UNDERVOLTING_GUIDE.md
   ```

## Repository Structure

```
gpu-research-repo/
  README.md                          # This file
  docs/
    UNDERVOLTING_GUIDE.md            # Step-by-step MSI Afterburner undervolt
    POWER_MANAGEMENT.md              # nvidia-smi power limiting guide
    THERMAL_MANAGEMENT.md            # Temperature targets, thermal pads, cooling
    TRANSIENT_SPIKES.md              # The 3090 power spike problem explained
    KNOWLEDGE_BASE.md                # Complete research findings compilation
  scripts/
    set-power-limits.bat             # One-shot power limit (run as admin)
    install-power-limit-task.bat     # Install Windows Task Scheduler job
    remove-power-limit-task.bat      # Remove the scheduled task
    monitor-temps.bat                # Quick temperature check
    monitor-temps.ps1                # Detailed monitoring with logging
    afterburner-profiles/
      README.md                      # How to import profiles
  references/
    SOURCES.md                       # All research sources with links
```

## Critical Numbers

| Metric | Stock | Target | Danger |
|--------|-------|--------|--------|
| GPU Core Temp | 80-85C | <75C | >90C |
| VRAM Junction Temp | 95-110C | <85C | >95C (Micron spec) |
| Hotspot Delta | 20-30C | <20C | >25C above core |
| Power Draw | 350W | 280W | 600W+ (transient) |
| Voltage | 1.07-1.08V | 0.850-0.875V | >1.0V sustained |
| Clock Speed | 1900-1950 MHz | 1860-1920 MHz | N/A |

## Defense Layers

This repo implements three layers of protection:

1. **Power Limit (nvidia-smi)** -- Caps average power draw to 280W per GPU. Does NOT prevent transient spikes but reduces their frequency and baseline heat.

2. **Undervolt (MSI Afterburner)** -- Locks voltage at 0.875V, preventing the GPU from ever requesting 1.07V+. This is the PRIMARY defense against transient spikes because it prevents the voltage excursion that causes them.

3. **Thermal Monitoring** -- Scripts to watch temps and alert before damage occurs. Hardware mods (thermal pad replacement) documented for VRAM cooling.

## License

Public domain. Use however you want.
