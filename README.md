# Keep Me Awake

A simple Python utility to prevent your Mac from sleeping. Wraps macOS's `caffeinate` command with flexible, human-readable duration parsing.

## Features

- Prevent Mac from sleeping for a specified duration or indefinitely
- Natural duration input (e.g., "5m", "2h", "1h30m", "3 days")
- Prevents display sleep, system idle sleep, and disk idle
- Easy to use command-line interface

## Requirements

- macOS (uses the built-in `caffeinate` command)
- Python 3

## Installation

1. Clone or download this repository
2. Install dependencies:

```bash
pip install -r requirements.txt
```

Or use the provided shell script which handles setup automatically:

```bash
./run_keep_awake.sh
```

## Usage

### Basic Usage

**Run indefinitely** (press Ctrl+C to stop):
```bash
python3 keep_awake.py
```

**Run for a specific duration**:
```bash
python3 keep_awake.py -d 5m        # 5 minutes
python3 keep_awake.py -d 2h        # 2 hours
python3 keep_awake.py -d 1h30m     # 1 hour and 30 minutes
python3 keep_awake.py -d 3d        # 3 days
```

### Using the Shell Wrapper

The `run_keep_awake.sh` script automatically sets up a virtual environment and installs dependencies:

```bash
./run_keep_awake.sh              # Run indefinitely
./run_keep_awake.sh -d 30m       # Run for 30 minutes
```

### Duration Format Examples

The script supports flexible duration formats:
- `5s` - 5 seconds
- `10m` - 10 minutes
- `2h` - 2 hours
- `1h30m` - 1 hour and 30 minutes
- `3 days` - 3 days
- `1d 6h` - 1 day and 6 hours

## Use Cases

- Preventing sleep during long downloads or uploads
- Keeping display active during presentations
- Running overnight processes without system sleep interruption
- Temporary override of power-saving settings

## How It Works

The script uses macOS's built-in `caffeinate` command with the `-dim` flag, which prevents the display from sleeping, system idle sleep, and disk idle. The `pytimeparse` library handles parsing human-readable duration strings.

## License

This is a simple utility script. Feel free to use and modify as needed.
