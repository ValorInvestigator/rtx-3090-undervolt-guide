# MSI Afterburner Profile Import

MSI Afterburner profiles are stored in:
```
%ProgramFiles(x86)%\MSI Afterburner\Profiles\
```

Profiles are hardware-specific (tied to GPU hardware ID) and cannot be shared between different cards or systems. You must create your own curves using the guide in `docs/UNDERVOLTING_GUIDE.md`.

## Quick Reference: Recommended Settings

### GPU 0 and GPU 1 (set independently)

1. Open Afterburner, select GPU in dropdown
2. Press Ctrl+F for V/F Curve Editor
3. Set 875mV point to 1905 MHz
4. Flatten everything above 875mV to 1905 MHz or below
5. Apply, then save to profile slot 1
6. Repeat for GPU 2 in second profile slot

### Afterburner Startup Settings

1. Settings > General
2. Check: "Start with Windows"
3. Check: "Start minimized"
4. Check: "Unlock voltage control"
5. Apply startup profile: Select your saved profile

### Fan Curve (Settings > Fan)

Enable custom fan curve with these approximate points:
- 40C: 30%
- 50C: 40%
- 60C: 50%
- 70C: 65%
- 80C: 85%
- 85C: 100%
