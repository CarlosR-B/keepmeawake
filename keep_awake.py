#!/usr/bin/env python3
import argparse
import subprocess
import sys
from pytimeparse import parse as parse_timespan

def parse_duration(duration_str):
    """
    Parses a duration string using pytimeparse.
    Supports formats like:
      '5s', '10m', '2h', '1h30m', '3 days'
    """
    seconds = parse_timespan(duration_str)
    if seconds is None:
        raise ValueError(
            "Invalid duration format. Examples: '5m', '2h', '30s', '1h30m'"
        )
    return seconds

def prevent_sleep(duration_seconds=None):
    """
    Runs caffeinate for a given duration (or indefinitely).
    """
    try:
        if duration_seconds is not None:
            print(f"Preventing sleep for {duration_seconds} seconds...")
            subprocess.run(["caffeinate", "-dim", "-t", str(duration_seconds)])
            print("Sleep prevention finished.")
        else:
            print("Preventing sleep indefinitely. Press Ctrl+C to stop.")
            subprocess.run(["caffeinate", "-dim"])
    except KeyboardInterrupt:
        print("\nSleep prevention stopped.")

def main():
    parser = argparse.ArgumentParser(
        description="Prevent Mac from sleeping using caffeinate."
    )
    parser.add_argument(
        "-d",
        "--deactivate-after",
        type=str,
        help="Duration to keep awake (e.g., '5m', '2h', '1h30m'). If omitted, runs indefinitely."
    )

    args = parser.parse_args()

    duration_seconds = None
    if args.deactivate_after:
        try:
            duration_seconds = parse_duration(args.deactivate_after)
        except ValueError as e:
            print(f"Error: {e}")
            sys.exit(1)

    prevent_sleep(duration_seconds)

if __name__ == "__main__":
    main()
