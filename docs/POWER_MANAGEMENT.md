# RTX 3090 Power Limit Management

## Why Power Limiting Matters

The RTX 3090's default TDP is 350W, but:
- Transient spikes can hit **600W+** for microseconds
- Two 3090s = 700W baseline, 1200W+ in spikes
- Power limiting caps the AVERAGE draw (not transients -- that's what undervolting does)
- Setting 280W per card = ~95% performance at ~80% power

## nvidia-smi Power Limiting

### Quick One-Shot (Run as Administrator)

```cmd
:: Check current limits
nvidia-smi -q -d POWER

:: Set GPU 0 to 280W
nvidia-smi -pl 280 -i 0

:: Set GPU 1 to 280W
nvidia-smi -pl 280 -i 1

:: Verify
nvidia-smi
```

### Finding Your Card's Limits

```cmd
nvidia-smi -q -d POWER
```

Look for:
```
Power Limit                     : 350.00 W      <-- current
Min Power Limit                 : 100.00 W      <-- minimum you can set
Max Power Limit                 : 390.00 W      <-- maximum (some AIBs allow more)
Default Power Limit             : 350.00 W      <-- factory default
```

### Recommended Power Limits

| Use Case | Per-GPU Limit | Performance Impact | Heat Reduction |
|----------|--------------|-------------------|----------------|
| Maximum protection | 250W | ~10-12% loss | Significant |
| Balanced (recommended) | 280W | ~5% loss | Good |
| Light reduction | 300W | ~2% loss | Moderate |
| Stock | 350W | Baseline | None |

### Important: Power Limit vs Undervolt

| | Power Limit (nvidia-smi) | Undervolt (Afterburner) |
|---|---|---|
| What it caps | Average power draw | Maximum voltage |
| Prevents transient spikes? | NO -- card still spikes, then throttles | YES -- voltage never goes high enough |
| Performance impact | Throttles clocks when limit hit | Consistent lower clocks |
| Requires software running? | No (kernel driver) | Yes (Afterburner) |
| Persists across reboot? | No (needs Task Scheduler) | No (needs Afterburner startup) |

**Best practice: Use BOTH.** Power limit as a safety net, undervolt as the primary protection.

## Making Power Limits Persistent on Windows

Power limits reset on every reboot. You need Windows Task Scheduler.

### Method 1: Batch File + Task Scheduler (Recommended)

See `scripts/install-power-limit-task.bat` -- it creates a scheduled task that runs at startup with admin privileges.

### Method 2: Manual Task Scheduler Setup

1. Open Task Scheduler (taskschd.msc)
2. Click "Create Task" (not "Create Basic Task")
3. General tab:
   - Name: "NVIDIA GPU Power Limit"
   - Check "Run with highest privileges"
   - Configure for: Windows 10/11
4. Triggers tab:
   - New > "At startup"
   - Delay task for: 30 seconds (gives driver time to load)
5. Actions tab:
   - New > Start a program
   - Program: `nvidia-smi`
   - Arguments: `-pl 280 -i 0`
   - Add another action for GPU 1: `-pl 280 -i 1`
6. Conditions tab:
   - Uncheck "Start only if on AC power"
7. Settings tab:
   - Check "Run task as soon as possible after scheduled start is missed"
   - Uncheck "Stop the task if it runs longer than"

### Method 3: Startup Folder Shortcut

1. Create `set-power-limits.bat` (see scripts/)
2. Create a shortcut to it
3. Right-click shortcut > Properties > Advanced > "Run as administrator"
4. Move shortcut to `shell:startup` folder
5. Downside: UAC prompt on every login

## Monitoring Power Draw

### Real-time monitoring
```cmd
:: Continuous monitoring (updates every 1 second)
nvidia-smi dmon -d 1

:: Power and temp only
nvidia-smi --query-gpu=index,name,power.draw,power.limit,temperature.gpu --format=csv -l 1
```

### Log to file
```cmd
nvidia-smi --query-gpu=timestamp,index,power.draw,temperature.gpu,clocks.current.graphics,clocks.current.memory --format=csv -l 5 > gpu_log.csv
```

## Dual GPU Considerations

With two 3090s:
- Total system power budget matters -- 280W x 2 = 560W GPU alone
- Add CPU + system = probably 700-800W total
- PSU should be rated for at LEAST 1000W (1200W recommended)
- Use SEPARATE 8-pin PCIe cables for each GPU (never split/daisy-chain)
- Each GPU gets its own power limit: `-i 0` and `-i 1`
- GPU numbering: check `nvidia-smi -L` to see which is which

## nvidia-smi Clock Locking (Alternative to Afterburner)

For headless/server use where Afterburner isn't practical:

```cmd
:: Lock GPU clock to specific frequency (requires admin)
nvidia-smi -lgc 210,1800 -i 0
nvidia-smi -lgc 210,1800 -i 1

:: Lock memory clock
nvidia-smi -lmc 9501 -i 0

:: Reset clocks to default
nvidia-smi -rgc -i 0
nvidia-smi -rmc -i 0
```

Note: Clock locking via nvidia-smi does NOT set voltage -- it picks whatever voltage the boost table says for that clock speed. For true undervolting, use Afterburner or the V/F curve.
