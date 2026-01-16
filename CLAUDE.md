# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Python utility that prevents macOS from sleeping by wrapping the macOS `caffeinate` command with flexible duration parsing. The script uses `pytimeparse` to allow natural duration inputs like "5m", "2h", or "1h30m".

## Core Architecture

The project consists of:
- `keep_awake.py` - Main Python script that wraps caffeinate with duration parsing
- `run_keep_awake.sh` - Bash wrapper that handles venv setup and dependency installation
- Python virtual environment in `.venv/` directory

The `caffeinate` command is invoked with `-dim` flags to prevent display sleep, idle sleep, and disk idle.

## Development Commands

### Running the script directly
```bash
python3 keep_awake.py                    # Run indefinitely
python3 keep_awake.py -d 5m              # Run for 5 minutes
python3 keep_awake.py -d 2h              # Run for 2 hours
python3 keep_awake.py -d 1h30m           # Run for 1.5 hours
```

### Running via the shell wrapper
```bash
./run_keep_awake.sh                      # Run indefinitely (sets up venv automatically)
./run_keep_awake.sh -d 5m                # Run for 5 minutes
```

### Virtual environment management
```bash
python3 -m venv .venv                    # Create virtual environment
source .venv/bin/activate                # Activate virtual environment
pip install -r requirements.txt          # Install dependencies
deactivate                               # Deactivate virtual environment
```

## Dependencies

The project requires:
- Python 3
- `pytimeparse==1.1.8` - For parsing human-readable duration strings

## macOS Specific

This tool is macOS-specific and relies on the `caffeinate` command built into macOS. It will not work on other operating systems.

## Claude Code Customizations

### Slash Commands

Custom commands available in this project (invoke with `/command`):

| Command | Description |
|---------|-------------|
| `/review [files]` | Comprehensive code review with security and quality checks |
| `/test [pattern]` | Run tests and analyze results |
| `/debug <issue>` | Systematic debugging workflow |
| `/commit [context]` | Prepare well-structured git commits |
| `/refactor [target]` | Refactor code while preserving behavior |
| `/security [files]` | Security audit with vulnerability detection |

### Agent Skills

Auto-activated skills based on context:

| Skill | Description |
|-------|-------------|
| `python-best-practices` | PEP 8, type hints, error handling standards |
| `macos-native` | macOS system command patterns and subprocess safety |
| `code-quality` | Review criteria and refactoring patterns |
| `testing` | pytest patterns and test organization |

Skills are stored in `.claude/skills/` and activate automatically when relevant.
