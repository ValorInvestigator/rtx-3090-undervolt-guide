# Bjorn3D: Undervolting the RTX 3080 and RTX 3090
**Source:** https://bjorn3d.com/2020/10/undervolting-the-rtx-3080-and-the-rtx3090/

## Voltage and Frequency Values Tested

### RTX 3080 (Gigabyte Eagle OC)
- **Stock baseline:** 960 mV, 1805 MHz average (spikes to 1860 MHz)
- **Test Setting 1:** 825 mV / 1815 MHz
- **Test Setting 2:** 850 mV / 1860 MHz

### RTX 3090 (Gigabyte Eagle OC)
- **Test Setting:** 800 mV / 1710 MHz

### Recommended Voltage Ranges
- RTX 3080: 800-900 mV
- RTX 3090: 750-800 mV

## Step-by-Step MSI Afterburner Instructions

### Finding Your Baseline
1. Run a demanding game or benchmark (Bright Memory: Infinite for 30+ minutes, or 3DMark Port Royal / Timespy Extreme stress test)
2. Log data using GPU-Z to record average voltage and GPU clock
3. Note peak voltages and frequencies

### Creating the Undervolt Curve (Ctrl+F in Afterburner)
1. Click voltage point on the curve graph
2. Drag the point to the desired frequency value
3. Lock settings with the "L" key
4. Return to main window and click APPLY
5. Run stress tests to verify stability

### Finalizing Settings
1. Reset everything to default
2. Reduce core clock by 250-280 MHz using the slider
3. Re-enter Curve Editor
4. Select your locked voltage/frequency point
5. Press APPLY (do NOT press Ctrl+L this time)
6. Save to a slot via the Save icon

## Performance Results

### RTX 3080 at 825 mV / 1815 MHz vs Stock
- Power draw reduction: ~80W
- Temperature decrease: Significant
- Fan speed: Reduced
- Noise: Lower
- Performance: Small FPS loss in some games

### RTX 3080 at 850 mV / 1860 MHz vs Stock
- Improvements across temperature, power, noise metrics
- Less performance impact than 825 mV setting

### RTX 3090 at 800 mV / 1710 MHz
- Power consumption: Modest reduction vs RTX 3080 gains
- Temperature: Lower
- Fan speed: Reduced
- Performance loss: Very small
- Card already quiet and cool at baseline

## Testing Software Used
- GPU-Z (monitoring)
- Generic Log Viewer (data charting)
- MSI Afterburner beta
- 3DMark (Timespy Extreme, Port Royal)
- Bright Memory: Infinite Ray Tracing
- Various commercial games

## Key Tips
- Every card differs due to silicon lottery; individual testing required
- Save settings to MSI Afterburner slots for selective use
- Can combine undervolting with overclocking for additional performance
- Primary benefits: reduced temperatures, lower noise, decreased power consumption

## Warnings
- You take full responsibility when modifying card settings
- Minimal risk of damage, but be aware of any risk however minor
- Your card may perform differently (better or worse) than the test cards
