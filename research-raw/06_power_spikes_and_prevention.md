# RTX 3090 Power Spike Prevention via Undervolting
**Sources:**
- https://forums.tomshardware.com/threads/3090-power-spikes.3701780/
- https://hardforum.com/threads/3090-and-3090-ti-power-spikes.2031238/
- https://hardforum.com/threads/transient-power-consumption-spikes.2020336/
- https://www.overclock.net/threads/1799209/

## The Problem: Transient Power Spikes

RTX 3090 cards experience massive transient power spikes that can:
- Spike from 250W to 600W+ instantaneously
- Trip PSU over-current protection, causing system shutdowns
- Occur during rapid load changes (e.g., Alt-Tabbing, scene transitions)
- Happen even with power limits set -- the limit is not enforced fast enough

## Why Power Limiting Alone Fails

Power limit via nvidia-smi is NOT instant. When the power limit is exceeded:
1. The GPU detects it has exceeded the target
2. The GPU pulls back on the boost table to reduce power
3. This takes time -- during that gap, the spike has already happened
4. The spike can be 2x or more of the normal max power target

The root cause is Ampere's voltage behavior. During heavy loads, the GPU can spike to 1.07-1.08V even momentarily, causing massive power draw.

## Solution: Undervolting Prevents Spikes at the Source

Undervolting caps the MAXIMUM voltage the GPU can request. This prevents the sudden voltage surges that cause power spikes -- something that power limits cannot do quickly enough.

### How It Works
- Power limit: reactive (detects overshoot, then corrects)
- Undervolting: preventive (the voltage never goes high enough to cause spikes)

### Recommended Settings for Spike Prevention
- Lock voltage to ~825-850 mV maximum
- At these voltages, even under rapid load changes, power draw stays controlled
- One user reported locking to ~2055 MHz at 1.0V solved instant crashes in Cyberpunk
- Another reports 1815 MHz at 850 mV eliminated all shutdown issues

### Game-Specific Considerations
- Anything over 0.83V (830 mV) will not save power/heat in full ray-tracing games
- In non-ray-tracing games, undervolting up to 0.9V saves significant power and heat
- Different games create different load patterns -- test with your heaviest use case
- Cyberpunk 2077 is a good stability test (uses DLSS + ray tracing)

## Other Mitigation Strategies

### Larger PSU
- 1000W+ recommended for single RTX 3090
- ATX 3.0 PSUs have "power excursion" specs designed for GPU transients
- For dual 3090: 1600W+ or dual PSU setup

### Power Limiting (In Addition to Undervolting)
- Set to 70-80% of TDP as a safety net
- RTX 3090 at 70% (245W) still runs 1800-2000 MHz
- Only 1-2% performance hit
- Combine with undervolting for maximum stability

### Hardware
- UPS or line conditioner helps prevent sags
- Quality PSU with high transient response
- Adequate cooling to prevent thermal throttling interactions

## Key Takeaway
Undervolting is the most effective method for preventing transient power spikes on the RTX 3090. It caps the maximum voltage the GPU can request, preventing sudden surges that cause PSU shutdowns. Power limits are a useful secondary measure but cannot react fast enough to prevent the spikes themselves.
