# RTX 3090 Thermal Management

## Temperature Targets

### GPU Core
| Range | Status | Action |
|-------|--------|--------|
| < 70C | Excellent | No action needed |
| 70-80C | Normal | Monitor regularly |
| 80-85C | Warm | Consider undervolt |
| 85-90C | Hot | Undervolt + increase fan curve |
| > 90C | DANGER | Stop workload, investigate immediately |
| 83C | Throttle point | NVIDIA starts reducing clocks |

### VRAM Junction (GDDR6X) -- THE REAL DANGER
| Range | Status | Action |
|-------|--------|--------|
| < 80C | Excellent | Rare without mods |
| 80-90C | Good | Healthy operating range |
| 90-95C | Warm | At Micron's rated max (95C case temp) |
| 95-100C | HOT | Exceeding spec. Reduce load or mod cooling |
| 100-106C | DANGER | Memory throttling imminent |
| 106-110C | THROTTLING | Card is actively downclocking VRAM |
| > 110C | CRITICAL | Potential permanent damage |

### Hotspot Delta (Hotspot - Core)
| Delta | Status |
|-------|--------|
| 11-12C | Ideal mount pressure |
| 15C | Great |
| 17-22C | Normal range |
| 25C+ | Poor contact -- investigate mount/paste |
| 30C+ | Bad cooler contact -- repaste needed |

## Monitoring Tools

### HWiNFO64 (Recommended)
- Shows VRAM Junction Temperature (Afterburner does NOT show this)
- Shows hotspot temperature
- Shows per-VRM temperatures
- Can log to CSV for analysis
- Download: https://www.hwinfo.com/download/

### GPU-Z
- Shows all sensor readings
- Good for quick checks
- Download: https://www.techpowerup.com/gpuz/

### nvidia-smi
```cmd
:: Quick temp check
nvidia-smi --query-gpu=index,temperature.gpu,power.draw --format=csv

:: Note: nvidia-smi does NOT report VRAM junction temp
:: You MUST use HWiNFO64 for VRAM temps
```

## The VRAM Problem (Why 3090s Run Hot)

The RTX 3090 has a unique design problem:
1. **24GB of GDDR6X** memory -- the most power-hungry memory type
2. **VRAM on BOTH sides of the PCB** -- front AND back
3. **The backplate is NOT a heatsink** on most models -- it's cosmetic
4. **Stock thermal pads are often poor quality** or incorrectly sized
5. **The 3090 FE cooler prioritizes the GPU die** -- VRAM is secondary

This means:
- GPU core can be 75C while VRAM is 105C+
- You can have "normal" GPU temps while VRAM is being cooked
- **You MUST monitor VRAM junction temperature separately**

## Thermal Pad Replacement

### Why Replace Pads?

Stock thermal pads on many 3090 models are:
- Low thermal conductivity (1-3 W/mK)
- Sometimes the wrong thickness
- Sometimes partially missing from factory

Aftermarket pads (12-20 W/mK) can drop VRAM temps by **20-25C**.

### Recommended Thermal Pads

| Brand | W/mK | Price | Notes |
|-------|------|-------|-------|
| Thermalright Odyssey | 12.8 | $$ | Most popular, proven results |
| Gelid Solutions Ultimate | 15 | $$ | Good balance of price/performance |
| Kritical Pads | 20 | $$$ | Highest performance, model-specific kits |
| Thermal Grizzly Minus Pad 8 | 8 | $$ | Decent, widely available |

### Pad Thickness by Model

**IMPORTANT: Wrong thickness = poor contact = worse temps or GPU damage**

#### NVIDIA RTX 3090 Founders Edition
- All positions: **1.5mm** (both front and back VRAM)
- Need: 3x Thermalright Odyssey 85x45x1.5mm packs (or 1x 120x120mm)

#### ASUS ROG Strix RTX 3090
- VRAM (around GPU core): **2.0mm**
- MOSFETs/VRMs: **2.5mm**
- Other components: **1.0mm**

#### Gigabyte RTX 3090 Gaming OC
- VRAM Front: **2.0mm**
- VRAM Back: **2.0mm** or **2.5mm**
- Side components: **1.0mm** and **1.5mm**
- Large back pad: **3.0mm**

#### MSI RTX 3090 SUPRIM X
- Range from **1.25mm to 3.5mm** (complex layout)
- Back VRAM: **1.5mm** and **2.5mm**
- Check model-specific guide at fehonda.com

### Replacement Procedure (General)

1. **Prepare**: Isopropyl alcohol (90%+), microfiber cloths, plastic spudger, thermal paste for GPU die
2. **Remove backplate**: Usually 4-8 screws. Note screw positions (different lengths)
3. **Remove heatsink**: More screws around GPU die area. Gently twist -- don't pull straight up
4. **Clean everything**: IPA on all VRAM chips, VRMs, and heatsink contact points
5. **Cut new pads**: Match size of each VRAM chip. Slight overlap is OK, gaps are not
6. **Apply to VRAM chips**: Both front and back of PCB
7. **Apply thermal paste to GPU die**: Small pea or X pattern
8. **Reassemble**: Snug screws in star/cross pattern, don't overtighten
9. **Test**: Run stress test, monitor VRAM junction temps -- should be 20-25C lower

### Risks
- Voiding warranty (check your manufacturer's policy)
- Incorrect pad thickness can INCREASE temps or cause GPU die contact issues
- Static damage if not grounded
- Small screws and fragile ribbon cables

## Fan Curve Optimization

### MSI Afterburner Custom Fan Curve

1. Open Afterburner > Settings > Fan tab
2. Enable "Enable user defined software automatic fan control"
3. Set curve points:

| GPU Temp | Fan Speed |
|----------|-----------|
| 40C | 30% (quiet idle) |
| 50C | 40% |
| 60C | 50% |
| 70C | 65% |
| 75C | 75% |
| 80C | 90% |
| 85C | 100% |

4. After undervolting, you likely won't need aggressive fan curves since temps will be much lower

### Case Airflow Tips for Dual 3090s

- Minimum 3 intake fans, 2-3 exhaust
- Bottom intake fans directly under GPUs are most effective
- Leave at least 2 slots of spacing between GPUs if possible
- Consider a case with mesh front panel for maximum airflow
- Side panel fans blowing directly onto GPUs help significantly
- Ambient room temperature matters -- AC in summer can drop GPU temps 5-10C

## Advanced: Water Cooling

For the most demanding use cases:
- AIO GPU coolers (NZXT Kraken G12 + AIO)
- Full custom loop
- Typical results: Core 50-60C, VRAM 70-80C (with pad replacement)
- Eliminates thermal throttling entirely
- Expensive and complex but the definitive solution

## Emergency: What If You Already Hit 100C+

If your GPUs have been running at 100C+:

1. **Stop the workload immediately**
2. **Check VRAM junction temps** in HWiNFO64 -- this is what matters most
3. **Apply power limits NOW** (`nvidia-smi -pl 280 -i 0` and `-i 1`)
4. **Undervolt** following the guide in UNDERVOLTING_GUIDE.md
5. **Plan thermal pad replacement** if VRAM temps stay above 95C after undervolting
6. **The card is likely fine** -- NVIDIA's throttling protection engages before permanent damage in most cases, but sustained operation above spec degrades GDDR6X lifespan
