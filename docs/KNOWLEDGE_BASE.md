# RTX 3090 Complete Knowledge Base

## Architecture: GA102 GPU (Samsung 8nm)

- 10,496 CUDA cores
- 328 Tensor cores (3rd gen)
- 82 RT cores (2nd gen)
- 24GB GDDR6X (Micron) on 384-bit bus
- Memory bandwidth: 936 GB/s
- TDP: 350W (default), adjustable 100W-390W (model dependent)
- Power connectors: 2x 8-pin PCIe (FE uses 12-pin adapter)
- PCIe: Gen 4 x16
- VRAM on BOTH sides of PCB (unique to 3090, shared with 3090 Ti)

## GDDR6X Memory Deep Dive

GDDR6X (developed by Micron, exclusively used in NVIDIA's high-end Ampere and Ada cards) is the hottest-running memory type in consumer GPUs:

- **Operating voltage**: 1.35V (vs 1.25V for GDDR6)
- **Max rated junction temp**: 110C (throttle point)
- **Max rated case temp**: 95C (Micron datasheet)
- **Power per chip**: ~3W (24 chips on 3090 = ~72W just for memory)
- **PAM4 signaling**: Runs hotter than GDDR6's NRZ due to tighter voltage margins

The 72W of memory power is dissipated through thermal pads to the heatsink and backplate. When pads are poor quality or wrong thickness, this heat has nowhere to go.

## Voltage/Frequency Relationship

The RTX 3090 uses NVIDIA's GPU Boost 4.0, which dynamically adjusts voltage and frequency:

### Stock Boost Table (approximate, varies per card)
| Voltage (mV) | Frequency (MHz) | Notes |
|--------------|-----------------|-------|
| 650 | 210 | Idle |
| 700 | 1200 | Light load |
| 750 | 1500 | Medium load |
| 800 | 1710 | Heavy load |
| 850 | 1830 | Near max |
| 875 | 1890 | Near max |
| 900 | 1935 | Typical boost |
| 950 | 1965 | High boost |
| 1000 | 1980 | Near max boost |
| 1050 | 1995 | Max boost |
| 1075 | 2010 | Max voltage |

### Undervolted Target (recommended)
| Voltage (mV) | Frequency (MHz) | Notes |
|--------------|-----------------|-------|
| 650 | 210 | Idle (unchanged) |
| 700 | 1200 | Light (unchanged) |
| 750 | 1500 | Medium (unchanged) |
| 800 | 1710 | Heavy (unchanged) |
| 850 | 1830 | Capped here or... |
| 875 | 1905 | Capped here (recommended) |
| 900+ | 1905 (flat) | Card never goes above 875mV |

## Power Consumption Breakdown

At stock 350W TDP:
- GPU core: ~230W
- GDDR6X memory: ~72W
- VRMs/power delivery: ~20W
- Other (fans, controllers): ~28W

At undervolted 280W:
- GPU core: ~170W (biggest reduction)
- GDDR6X memory: ~72W (unchanged -- memory voltage is separate)
- VRMs/power delivery: ~15W (less heat from lower current)
- Other: ~23W

**Key insight**: Undervolting primarily reduces GPU CORE heat. VRAM heat is mostly independent of core voltage because memory has its own voltage regulator. That's why thermal pads matter for VRAM even if you undervolt.

## The Transient Spike Mechanism

1. GPU is at idle or light load (700mV, 1200 MHz, ~100W)
2. New frame demands heavy compute (game loads, scene change)
3. GPU Boost requests maximum voltage (1075mV) and frequency (2010 MHz)
4. For ~10-50 microseconds, ALL shader cores activate at max voltage simultaneously
5. Instantaneous power draw exceeds 600W
6. Power limiter detects overshoot, begins throttling (takes ~100us to respond)
7. Power settles to 350W sustained

With undervolting to 875mV:
1. GPU at idle (700mV, 1200 MHz, ~100W)
2. Heavy compute demanded
3. GPU Boost requests 875mV and 1905 MHz (maximum allowed by curve)
4. Voltage step is 175mV instead of 375mV -- transient is proportionally smaller
5. Peak transient: ~400W instead of ~600W
6. Power limit still helps, but the spike is inherently smaller

## Community-Tested Undervolt Settings

### Conservative (rock solid, minimal performance loss)
- 900mV / 1920 MHz
- Power: ~300W sustained
- Performance: ~97% of stock
- Stability: Passes everything

### Balanced (recommended starting point)
- 875mV / 1905 MHz
- Power: ~280W sustained
- Performance: ~95% of stock
- Stability: 99% of cards pass all workloads

### Aggressive (best efficiency, some games may crash)
- 850mV / 1830 MHz
- Power: ~260W sustained
- Performance: ~92% of stock
- Stability: Most cards pass, some titles may crash

### Maximum efficiency (ML/rendering, not for gaming)
- 800mV / 1750 MHz
- Power: ~230W sustained
- Performance: ~88% of stock
- Stability: Extremely stable, very low temps

## nvidia-smi Command Reference

### Query Commands
```cmd
nvidia-smi                                    # Full dashboard
nvidia-smi -L                                 # List GPUs with UUIDs
nvidia-smi -q -d POWER                        # Detailed power info
nvidia-smi -q -d TEMPERATURE                  # Detailed temp info
nvidia-smi -q -d CLOCK                        # Clock speeds and limits
nvidia-smi -q -d PERFORMANCE                  # Performance state
```

### Control Commands (require admin)
```cmd
nvidia-smi -pl 280 -i 0                       # Set power limit GPU 0
nvidia-smi -pl 280 -i 1                       # Set power limit GPU 1
nvidia-smi -lgc 210,1800 -i 0                 # Lock clock range GPU 0
nvidia-smi -rgc -i 0                          # Reset clock lock GPU 0
nvidia-smi -lmc 9501 -i 0                     # Lock memory clock
nvidia-smi -rmc -i 0                          # Reset memory clock
```

### Monitoring Commands
```cmd
nvidia-smi dmon -d 1                          # Real-time monitor (1s interval)
nvidia-smi pmon -d 1                          # Process monitor
nvidia-smi --query-gpu=INDEX,METRIC --format=csv -l 1  # CSV output, 1s loop
```

### Useful Metrics for --query-gpu
```
index, name, uuid
temperature.gpu, temperature.memory
power.draw, power.limit, power.default_limit, power.min_limit, power.max_limit
clocks.current.graphics, clocks.current.memory, clocks.max.graphics
fan.speed
utilization.gpu, utilization.memory
memory.used, memory.total, memory.free
pstate  (P0=max performance, P8=idle)
```

## Known Issues and Gotchas

1. **VRAM temp not in nvidia-smi**: nvidia-smi does NOT report VRAM junction temperature. You MUST use HWiNFO64 or GPU-Z. This is the most critical temperature.

2. **GPU Boost auto-boost**: Even with a locked V/F curve, the GPU may boost 20-40 MHz above your set frequency if it has thermal/power headroom. You can't disable this. If it causes instability, lower your target frequency by 30 MHz.

3. **Cold vs hot behavior**: The V/F curve behaves differently when cold vs hot. Always test stability after the card has been running for 15+ minutes.

4. **Afterburner curve reset**: If Afterburner crashes or updates, your curve resets to stock. Always save to a profile AND enable startup.

5. **Driver updates reset settings**: Major NVIDIA driver updates can sometimes reset Afterburner curves. Re-apply after updating.

6. **Power limit resets on reboot**: nvidia-smi power limits always reset. Use Task Scheduler (see scripts/).

7. **Memory clock is separate**: Undervolting the core does NOT affect memory voltage or clocks. VRAM runs at its own voltage (1.35V, set by Micron, not adjustable by user).

8. **Two different GPUs may need different settings**: Even identical model 3090s have silicon variation. GPU #2 might need 887mV where GPU #1 is fine at 875mV.

9. **NVLink considerations**: If using NVLink bridge, both GPUs should have similar clock speeds to avoid bottlenecking. Undervolt both, but test each individually first.

10. **Persistence mode (Linux only)**: The `-pm 1` flag only works on Linux. Windows users must use Task Scheduler for persistent settings.
