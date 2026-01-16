---
name: macos-native
description: macOS-specific development patterns for system utilities and native command integration
allowed-tools: Read, Edit, Write, Bash, Grep, Glob
---

# macOS Native Development

Guidelines for developing macOS-specific utilities and system integrations.

## System Commands

### caffeinate
Prevents system sleep. Common flags:
- `-d`: Prevent display sleep
- `-i`: Prevent idle sleep
- `-m`: Prevent disk idle sleep
- `-s`: Prevent system sleep (AC power only)
- `-t <seconds>`: Timeout duration

```python
import subprocess
subprocess.run(["caffeinate", "-dim", "-t", str(seconds)])
```

### Other Useful Commands
- `pmset`: Power management settings
- `defaults`: Read/write system preferences
- `open`: Open files/URLs with default apps
- `osascript`: Run AppleScript

## Subprocess Best Practices

Always use list form to avoid shell injection:

```python
# Good
subprocess.run(["caffeinate", "-t", str(duration)])

# Bad - shell injection risk
subprocess.run(f"caffeinate -t {duration}", shell=True)
```

## Signal Handling

Handle interrupts gracefully for system utilities:

```python
import signal
import sys

def handle_interrupt(signum, frame):
    print("\nInterrupted. Restoring normal sleep behavior.")
    sys.exit(0)

signal.signal(signal.SIGINT, handle_interrupt)
signal.signal(signal.SIGTERM, handle_interrupt)
```

## Path Handling

Use pathlib for cross-platform compatibility even on macOS:

```python
from pathlib import Path

home = Path.home()
config_dir = home / ".config" / "myapp"
```

## Virtual Environment

Standard venv location for macOS projects:

```bash
python3 -m venv .venv
source .venv/bin/activate
```

## Permissions

- Scripts may need executable permission: `chmod +x script.sh`
- Some operations require sudo (avoid if possible)
- Respect sandboxing and security restrictions
