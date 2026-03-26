# RTX 3090 GDDR6X VRAM Thermal Pad Replacement Guide
**Sources:**
- https://www.tomshardware.com/news/replacing-geforce-rtx-3090-thermal-pads-improves-temps-by-25c
- https://www.fehonda.com/3090/ (model-specific guides)
- https://www.thermalpads.net/asus-rog-strix-geforce-rtx-3090-thermal-pad-replacement-guide/

## Why Replace Thermal Pads?

GDDR6X memory on RTX 3090s runs extremely hot. The stock thermal pads on many cards are inadequate. Replacing them can reduce VRAM temperatures by up to 25C according to Tom's Hardware testing. GDDR6X thermal throttling begins at 110C, and many stock 3090s hit this limit under sustained load.

## Temperature Improvement
- **Before replacement:** VRAM temps reaching 100-110C under load
- **After replacement:** VRAM temps improved by up to 25C
- Typical results: VRAM now running 80-90C range under sustained load

## Thermal Pad Thickness by Card Model

**CRITICAL: Thickness varies significantly by card model. Using wrong thickness = poor contact or excessive pressure.**

| GPU Model | Front VRAM | Back VRAM | VRM/Other |
|---|---|---|---|
| **NVIDIA FE** | 1.5mm | 1.5mm | 1.5mm (universal) |
| **ASUS ROG Strix** | 2.0mm | 2.0mm | 0.5mm, 1.0mm, 2.5mm |
| **Gainward Phoenix** | 1.0-1.5mm | 3.0mm | Measure during disassembly |
| **Palit GamingPro OC** | 2.0mm | 1.0mm | Measure during disassembly |
| **Gigabyte Gaming OC** | 2.0mm | 2.0-2.5mm | 1.0mm, 1.5mm |
| **Gigabyte AORUS Xtreme** | 2.0mm | 2.5-3.0mm | Measure during disassembly |
| **Gigabyte AORUS Master** | 2.0mm | 2.5-3.0mm | 1.0mm, 1.5mm |
| **Gigabyte Vision OC** | 1.5-2.0mm | 2.5-3.0mm | Varies |
| **MSI Suprim X** | 2.0mm | 1.5-3.0mm (complex layout) | 1.25-3.5mm |

## Recommended Thermal Pad Products
- Thermalright Odyssey (12.8 W/mK) -- excellent performance/price ratio
- Gelid Ultimate (15 W/mK)
- Thermal Grizzly Minus Pad 8 (8 W/mK)
- Higher W/mK rating = better thermal conductivity

## Tools Required
- Precision screwdriver set
- Sharp craft knife or precision scissors
- Ruler or digital calipers
- Non-metallic prying tools (optional)
- High-purity isopropyl alcohol (90%+)
- Lint-free cloths
- Anti-static wrist strap (important)
- New thermal pad sheets of correct thicknesses

## Step-by-Step Replacement Process

### 1. Preparation
- Power down and unplug system completely
- Ground yourself with anti-static wrist strap
- Document screw locations and lengths during disassembly
- Take photos at each step

### 2. Disassembly
- Remove GPU from system
- Remove backplate screws
- Carefully separate heatsink from PCB
- Photograph existing pad layout and locations

### 3. Measure Everything
- Meticulously measure all existing thermal pads
- Note dimensions for VRAM modules, VRMs, and all pad locations
- Use digital calipers for thickness measurement
- Record everything before removing old pads

### 4. Remove Old Pads and Clean
- Gently remove all old thermal pad material
- Clean surfaces with isopropyl alcohol
- Remove any oily residue from both component surfaces and heatsink/backplate contact points
- Ensure surfaces are completely dry before applying new pads

### 5. Cut and Apply New Pads
- Cut new thermal pads to match sizes of old ones
- Verify thicknesses are correct for each location
- Carefully place pads on VRAM modules ensuring full coverage
- Avoid air gaps or overlapping

### 6. Reassembly
- Carefully align heatsink back onto PCB
- Apply even pressure when tightening screws
- Follow correct screw tightening pattern (cross pattern)
- Reattach backplate

### 7. Monitor Temps
- Use HWMonitor, MSI Afterburner, or GPU-Z
- Monitor both GPU core and VRAM temperatures under load
- Run sustained workload (mining, rendering, gaming) for validation

## Warnings
- GPU disassembly MAY void warranty (check manufacturer policy)
- Wrong thickness pads can result in poor contact (too thin) or excessive mounting pressure (too thick)
- If not experienced with GPU disassembly, consider professional assistance
- Always verify exact thickness for YOUR specific card model
