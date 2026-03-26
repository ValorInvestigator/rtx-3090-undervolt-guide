# MSI Afterburner Overclocking and Undervolting Guide
**Source:** https://www.msi.com/blog/msi-afterburner-overclocking-undervolting-guide
*Note: Page returned 403 during scrape. Content reconstructed from web search results and Bjorn3D guide.*

## MSI Afterburner Overview

MSI Afterburner is the most widely used GPU overclocking and undervolting utility. It works with ALL NVIDIA and AMD GPUs (not just MSI cards). Free download from MSI's website.

## Key Interface Elements

### Main Window Sliders
- **Core Voltage (mV):** Adjusts GPU core voltage. Usually locked by default.
- **Power Limit (%):** Sets maximum power draw as percentage of TDP. Range varies by card.
- **Temp Limit (C):** Sets thermal throttle target temperature.
- **Core Clock (MHz):** Offset applied to GPU boost clock.
- **Memory Clock (MHz):** Offset applied to VRAM clock.
- **Fan Speed (%):** Manual fan control (when auto is disabled).

### Settings to Enable First
1. Go to Settings (gear icon)
2. Enable "Unlock voltage control"
3. Enable "Unlock voltage monitoring"
4. Enable "Force constant voltage" (for undervolting)

## Voltage-Frequency Curve Editor (Ctrl+F)

This is the KEY tool for undervolting. The curve shows the relationship between voltage (X-axis, in mV) and frequency (Y-axis, in MHz).

### How to Use the Curve Editor for Undervolting

1. **Open curve editor:** Press Ctrl+F in Afterburner
2. **Identify your target voltage:** For RTX 3090, try 800-850 mV
3. **Click the point** at your target voltage on the curve
4. **Drag it up** to your target frequency (e.g., 1800-1875 MHz)
5. **Press L** to lock the point
6. **Click Apply** in the main Afterburner window
7. **Test stability** with a stress test or demanding game

### Alternative Method (Offset Method)
1. Reset to defaults
2. Lower core clock by 250-280 MHz using the main slider
3. Open Curve Editor (Ctrl+F)
4. Find and select your desired voltage/frequency point
5. Apply WITHOUT pressing Ctrl+L
6. Save to profile slot

## Fan Curve Setup

1. Click the "Fan" tab or gear icon for fan settings
2. Enable "User-defined software automatic fan control"
3. Set custom fan curve points:
   - 30C = 30% fan speed (idle)
   - 50C = 40% fan speed
   - 70C = 60% fan speed
   - 80C = 80% fan speed
   - 85C+ = 100% fan speed
4. Adjust to your noise/temperature preferences

## Profile Management
- Save up to 5 profiles in numbered slots
- Different profiles for gaming, mining, daily use
- Can set profiles to apply at Windows startup
- Profiles store: clock offsets, voltage settings, fan curves, power limits

## Monitoring (On-Screen Display)
- Uses RivaTuner Statistics Server (RTSS)
- Can overlay: GPU temp, GPU clock, GPU voltage, GPU usage, VRAM usage, FPS, frame time
- Configure in Afterburner Settings > Monitoring tab
- Select metrics and check "Show in On-Screen Display"

## Tips
- Always stress test after changes
- Start conservative, then push further
- Save stable profiles before experimenting
- Afterburner settings persist across reboots when saved to profiles
- Use "Apply at Windows startup" for persistent undervolting
