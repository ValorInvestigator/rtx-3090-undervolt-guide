# RTX 3090 Undervolt Settings: Community Compilation
**Sources:**
- https://forums.overclockers.co.uk/threads/3090-undervolting.18923538/
- https://forums.tomshardware.com/threads/rtx-3090-strix-oc-temperatures-undervolting-results.3720103/
- https://forums.tomshardware.com/threads/msi-3090-suprim-x-undervolting-questions.3706231/
- https://linustechtips.com/topic/1307504-looking-for-3090-undervolters/
- https://www.dell.com/community/en/conversations/alienware-desktops/dells-rtx-3090-are-you-undervolting/647f9ce6f4ccf8a8de115ff4
- https://forum.blackmagicdesign.com/viewtopic.php?f=21&t=218287
- https://hardforum.com/threads/rtx-3000-series-undervolt-discussion.2003050/

## Reported Stable Settings (Community Data)

| User/Source | Voltage | Frequency | Memory | Power Draw | GPU Temp | Notes |
|---|---|---|---|---|---|---|
| Igor's LAB | 812 mV | 1785 MHz | +500 | 285W max | -- | Most efficient point |
| Bjorn3D | 800 mV | 1710 MHz | Stock | Modest savings | Lower | RTX 3090 Eagle OC |
| HardForum user | 900 mV | 1950 MHz | -- | -- | -- | Higher perf, less savings |
| Blackmagic forum | -250mV offset | 1825 MHz | -- | -- | -- | DaVinci Resolve use |
| LTT forum user | 850 mV | 1815 MHz | -- | -- | <67C | Very quiet operation |
| Overclock.net | 850 mV | 1860-1875 MHz | -- | ~270W | -- | Popular mid-range |
| Tom's HW forum | 825 mV | 1860 MHz | -- | -- | -- | Good balance |
| Dell community | 800 mV | 1800 MHz | -- | ~250W avg | -- | Daily driver setting |
| Level1Techs | -- | 1875 MHz max | +1700 VRAM | -- | -- | Linux LACT tool |

## Consensus Sweet Spots

### Conservative (Maximum Efficiency)
- **Voltage:** 800 mV
- **Frequency:** 1710-1800 MHz
- **Power savings:** ~80-100W vs stock
- **Performance loss:** 5-8%
- **Best for:** 24/7 rendering, mining, server workloads

### Balanced (Best Overall)
- **Voltage:** 825-850 mV
- **Frequency:** 1800-1875 MHz
- **Power savings:** ~50-80W vs stock
- **Performance loss:** 2-5%
- **Best for:** Daily gaming, mixed workloads

### Performance (Minimal Compromise)
- **Voltage:** 900 mV
- **Frequency:** 1900-1950 MHz
- **Power savings:** ~20-40W vs stock
- **Performance loss:** <2%
- **Best for:** Competitive gaming, peak performance needed

## Stability Testing Recommendations

### Recommended Test Applications
1. **Cyberpunk 2077** -- Uses DLSS + ray tracing; 2 hours crash-free = likely stable
2. **3DMark Port Royal** -- Ray tracing stress test
3. **3DMark Timespy Extreme** -- General GPU stress test
4. **Bright Memory: Infinite** -- Heavy ray tracing benchmark
5. **Furmark** -- Maximum power draw stress test (caution: extreme stress)

### Signs of Instability
- Driver crashes / black screen recovery
- Visual artifacts (flickering, color blocks)
- Game crashes to desktop
- System restart
- If any occur: raise voltage by 25 mV or lower frequency by 30-50 MHz

## Safety Notes
- Undervolting is generally considered SAFE and does not void warranty
- Modern GPUs have built-in safety mechanisms that auto-reset if undervolt is too aggressive
- Running at lower voltage = lower temperatures = potentially longer component lifespan
- Each card is unique (silicon lottery) -- your results will differ from others
