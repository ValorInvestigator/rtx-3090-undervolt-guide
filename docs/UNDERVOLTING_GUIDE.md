# RTX 3090 Undervolting Guide

## What Undervolting Does

Undervolting reduces the voltage your GPU requests while maintaining (or slightly reducing) clock speed. The RTX 3090 stock voltage peaks at 1.07-1.08V. Most cards run perfectly stable at 0.850-0.875V, which:

- Drops power consumption by 60-80W (350W to 270-290W)
- Reduces GPU core temp by 10-15C
- Reduces VRAM temps by 5-10C (less waste heat in the cooler)
- Virtually eliminates transient power spikes (the voltage cap prevents the excursion)
- Performance loss: only 3-8% in most workloads
- Fan noise drops significantly

## Prerequisites

- **MSI Afterburner** (free, works with ALL NVIDIA cards, not just MSI)
  - Download: https://www.msi.com/Landing/afterburner/graphics-cards
- **HWiNFO64** (for monitoring VRAM junction temp, which Afterburner doesn't show)
  - Download: https://www.hwinfo.com/download/
- **A stress test**: 3DMark Time Spy, Unigine Superposition, or a demanding game

## Step 1: Enable Voltage Control

1. Open MSI Afterburner
2. Click the gear icon (Settings)
3. Go to the "General" tab
4. Check "Unlock voltage control"
5. Check "Unlock voltage monitoring"
6. Set voltage control dropdown to "3rd Party"
7. Click OK and restart Afterburner

## Step 2: Find Your Stock Clocks

Before undervolting, know what your card does at stock:
1. Open HWiNFO64 in sensors-only mode
2. Run a game or benchmark for 10 minutes
3. Note the MAX values for:
   - GPU Core Clock (likely 1900-1950 MHz)
   - GPU Core Voltage (likely 1.050-1.075V)
   - GPU Temperature
   - GPU Memory Junction Temperature (this is VRAM -- the dangerous one)
   - Power draw

## Step 3: Open the Voltage/Frequency Curve

1. In Afterburner's main window, press **Ctrl+F**
2. This opens the V/F Curve Editor
3. You'll see a graph:
   - X-axis: Voltage (mV), from ~650mV to ~1100mV
   - Y-axis: Frequency (MHz)
   - Each dot is a voltage-frequency pair

## Step 4: Set Your Undervolt

### Recommended starting point: 875mV @ 1905 MHz

This is the "safe" starting point that works for the vast majority of 3090s.

**How to set it:**

1. Find the **875mV** point on the X-axis
2. Click the dot above 875mV
3. Drag it UP or DOWN to **1905 MHz** on the Y-axis
4. Now flatten everything to the RIGHT of 875mV:
   - Click on the dot at 881mV, drag it down to 1905 MHz or lower
   - Repeat for every dot from 881mV through 1100mV
   - **Shortcut**: Click the 875mV dot, type the desired frequency, then select all points to the right and drag them below 1905 MHz
5. Press **Apply** (checkmark button in main Afterburner window)

### Alternative: The "click and flatten" method

1. Find your target voltage point (875mV)
2. Click it and set it to your target frequency (1905 MHz)
3. Hold Shift and click on the very last point (highest voltage)
4. Drag the entire right side DOWN below your target frequency
5. Apply

### What the curve should look like after:
```
MHz
1950 |          *
1900 |        * * * * * * * * * * * *   <-- flat from 875mV onward
1850 |      *
1800 |    *
1750 |  *
     |________________________
     650  700  750  800  875  950  1050 mV
```

## Step 5: Stress Test

1. Run 3DMark Time Spy Extreme (or Unigine Superposition at 4K)
2. Let it complete the full benchmark
3. Watch for:
   - Any crashes or artifacts = raise voltage by 12.5mV (try 887mV)
   - Monitor temps in HWiNFO64 -- they should be noticeably lower
4. If stable, play your most demanding game for 30+ minutes
5. Some games are harder than benchmarks (Cyberpunk 2077, Spider-Man Remastered)

## Step 6: Fine-Tune (Optional)

If 875mV is rock solid, try going lower:

| Voltage | Typical Max Clock | Stability | Power Savings |
|---------|------------------|-----------|---------------|
| 850mV   | 1815-1905 MHz    | Good, but some games may crash | ~80W saved |
| 862mV   | 1860-1920 MHz    | Very good middle ground | ~75W saved |
| 875mV   | 1900-1950 MHz    | Excellent -- recommended | ~65W saved |
| 900mV   | 1920-1965 MHz    | Near-stock stability | ~45W saved |

**If a game crashes at your chosen voltage:**
- Don't panic -- undervolting crashes are clean (driver reset, no damage)
- Bump voltage up by 12.5mV
- Reduce frequency by 15 MHz at the same voltage
- The auto-boost feature can add 20-40MHz above your set frequency -- account for this

## Step 7: Save Your Profile

1. In Afterburner main window, click a profile slot (1-5 at bottom)
2. Click the save (floppy disk) icon
3. Name it something like "3090 UV 875mV"
4. Go to Settings > General > "Start with Windows" and "Start minimized"
5. Set your profile to load on startup

## Step 8: Apply to BOTH GPUs

If you have two 3090s:
1. In Afterburner Settings > General, use the GPU selection dropdown
2. Select GPU #2
3. Repeat the entire curve editing process
4. Note: Each GPU is different -- GPU #2 may need slightly different settings
5. Save to a different profile slot

## Important Notes

- **Undervolting does NOT void warranty** -- you're reducing stress, not increasing it
- **Changes are applied via software** -- if anything goes wrong, restart and defaults return
- **The curve is offset-based** -- when hot, the actual frequency may differ from what you set. This is normal GPU Boost behavior.
- **Ray tracing is more power hungry** -- games with heavy RT may still pull 300W+ even undervolted. This is normal at 875mV. If you need lower power in RT titles, drop to 850mV.
- **Afterburner must be running** for the undervolt to stay active. Enable "Start with Windows" in settings.

## Troubleshooting

| Problem | Solution |
|---------|----------|
| Game crashes to desktop | Raise voltage by 12.5mV or lower clock by 15 MHz |
| Artifacts (flickering, colored pixels) | Raise voltage -- silicon needs more than you set |
| System freezes/black screen | Reboot -- defaults restore. Was too aggressive. |
| Temps still high after UV | Check VRAM temps separately -- may need thermal pad replacement |
| Performance dropped more than 10% | Your frequency is too low for the voltage -- raise it |
| Afterburner won't save curve | Make sure you click Apply BEFORE saving to profile |
| Second GPU not showing | Enable multi-GPU support in Afterburner settings |
