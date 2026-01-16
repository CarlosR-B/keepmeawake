#!/bin/bash
# Script to run keep_awake.py with virtual environment setup
# Usage: ./run_keep_awake.sh [-d DURATION]

# Parse command line arguments
DURATION=""
while getopts "d:" opt; do
  case $opt in
    d)
      DURATION=$OPTARG
      ;;
    \?)
      echo "Invalid option: -$OPTARG" >&2
      exit 1
      ;;
    :)
      echo "Option -$OPTARG requires an argument." >&2
      exit 1
      ;;
  esac
done

# Set up virtual environment
VENV_DIR=".venv"
if [ ! -d "$VENV_DIR" ]; then
  echo "Creating virtual environment..."
  python3 -m venv "$VENV_DIR"
fi

# Activate virtual environment
echo "Activating virtual environment..."
source "$VENV_DIR/bin/activate"

# Install requirements
echo "Installing requirements..."
pip install -r requirements.txt

# Run the script with or without duration parameter
if [ -n "$DURATION" ]; then
  echo "Running keep_awake.py with duration: $DURATION"
  python keep_awake.py -d "$DURATION"
else
  echo "Running keep_awake.py indefinitely..."
  python keep_awake.py
fi

# Deactivate virtual environment
deactivate