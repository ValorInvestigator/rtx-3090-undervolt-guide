# RTX 3090 Transient Power Spikes

## The Problem

The RTX 3090 has a well-documented transient power spike issue that was investigated by Gamers Nexus, Igor's Lab, and others.

**Key facts:**
- The 3090 has a rated TDP of 350W
- During rapid load transitions, it can spike to **600W+ for microseconds**
- That's nearly **2x the rated power draw** in a fraction of a millisecond
- These spikes are invisible to most monitoring software (too fast to sample)
- They trip PSU overcurrent protection (OCP), causing system shutdowns
- They stress VRMs, capacitors, and power connectors

## Why This Happens

GPU Boost 3.0/4.0 aggressively adjusts voltage and frequency based on thermal and power headroom. When load suddenly increases (loading screen to gameplay, scene transitions):

1. The boost algorithm requests maximum voltage (1.07-1.08V)
2. All shader cores activate simultaneously
3. For a few microseconds, power draw vastly exceeds the average TDP
4. The power limit controller detects the overshoot and throttles back
5. But for that brief moment, the PCIe cables delivered 600W+

The 3090 was **never really a 350W card**. The power limit artificially constrains a chip that would happily pull 500W+ continuously. The transient shows the card's true appetite before the limiter kicks in.

## Real-World Impact

### PSU Shutdowns
- Corsair RM850X: Shuts down from 3090 FE power spikes despite rated wattage
- Seasonic Platinum 1200W: Hard crashes at only 500W wall load due to OCP circuit sensitivity
- Pre-2019 Seasonic Focus/Prime: Known problematic OCP circuit with Ampere cards
- Multiple reports of PSUs being DEGRADED over time by repeated transient abuse

### Specific PSU Issues
- Old Seasonic units (X-1050, X-1200, original Prime/Focus before 2019) used an OCP circuit that was too sensitive for Ampere transients
- The newer "OneSeasonic" platform (2020+) has an upgraded OCP circuit
- ATX 3.0 PSUs are designed specifically to handle these transients
- Corsair AX1200 users reported capacitor aging causing locks after weeks of 3090 use

### What Monitoring Shows
- Software reads power every ~100ms
- Transient spikes last microseconds
- You'll see 350W max in monitoring while the PSU is tripping at 600W+
- Only oscilloscope measurements at the PCIe connector can capture them

## Defenses Against Transient Spikes

### Layer 1: Undervolting (MOST EFFECTIVE)

Undervolting to 0.875V prevents the voltage excursion that causes the spike:
- Stock: Card requests 1.07V at boost, causing massive current draw
- Undervolted: Card never exceeds 0.875V, so current stays manageable
- The spike magnitude is proportional to the voltage step -- smaller step = smaller spike
- This is the ONLY software solution that actually reduces the spike amplitude

### Layer 2: Power Limit

`nvidia-smi -pl 280` reduces the average power budget but does NOT prevent spikes:
- The card will still spike above 280W for microseconds
- But the lower baseline means spikes start from a lower point
- Spikes from 280W to 500W are less dangerous than 350W to 600W+
- Think of it as reducing the ceiling, not preventing the jump

### Layer 3: Clock Locking

Locking the GPU to a lower clock reduces the current demanded during transitions:
- `nvidia-smi -lgc 210,1800` caps the boost clock
- Lower clocks = less current = smaller transients
- But you lose more performance than undervolting achieves

### Layer 4: Proper PSU and Cabling

Hardware mitigation:
- **ATX 3.0 PSU**: Designed to handle transients per spec (200% for 100 microseconds)
- **High-quality ATX 2.x PSU**: EVGA SuperNOVA, Corsair HX/AX, Seasonic Prime TX (2020+)
- **Separate PCIe cables**: NEVER use split/daisy-chain cables. Each 8-pin gets its own cable from PSU
- **Dual GPU = dual cable runs**: Each 3090 gets its own set of dedicated cables
- **PSU wattage**: 1200W minimum for dual 3090s, 1600W recommended

### Layer 5: NVIDIA Driver Updates

NVIDIA driver 456.55 specifically addressed RTX 3080/3090 crash issues related to boost behavior and transients. Always run current drivers.

## The Combined Defense (What You Should Do)

For a dual RTX 3090 system:

1. **Undervolt both cards to 0.875V** via MSI Afterburner (see UNDERVOLTING_GUIDE.md)
2. **Set power limits to 280W per card** via nvidia-smi (see scripts/)
3. **Use separate PCIe cables** for each GPU -- no daisy chains
4. **Verify your PSU** supports Ampere transients (ATX 3.0, or high-quality 2020+ unit)
5. **Update drivers** to latest stable release
6. **Monitor** with HWiNFO64 for any remaining instability

This combination addresses transients at the source (voltage cap), reduces baseline power (power limit), and ensures the delivery infrastructure can handle residual spikes (cabling + PSU).

## How to Tell If You Have a Transient Problem

Symptoms:
- System shuts down completely (not BSOD, total power loss)
- Happens during load transitions (loading screens, scene changes)
- PSU click/pop sound at shutdown
- Only happens under GPU load, never during CPU-only work
- System restarts fine immediately after
- Gets worse in newer/more demanding games

If you see these symptoms, apply the defenses above in order. Undervolting alone fixes most cases.
