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

# Check if Python 3 is installed
if ! command -v python3 &> /dev/null; then
  echo "Python 3 is not installed."

  # Check if Homebrew is installed
  if command -v brew &> /dev/null; then
    echo "Installing Python 3 via Homebrew..."
    brew install python3
  else
    echo "Homebrew is not installed. Please install Homebrew first:"
    echo '  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"'
    echo "Then run this script again."
    exit 1
  fi
fi

# Set up virtual environment
VENV_DIR=".venv"
if [ ! -d "$VENV_DIR" ]; then
  echo "Creating virtual environment..."
  python3 -m venv "$VENV_DIR"
fi

# Install requirements
echo "Installing requirements..."
"$VENV_DIR/bin/pip" install -q -r requirements.txt

# Run the script with or without duration parameter
if [ -n "$DURATION" ]; then
  echo "Running keep_awake.py with duration: $DURATION"
  "$VENV_DIR/bin/python" keep_awake.py -d "$DURATION"
else
  echo "Running keep_awake.py indefinitely..."
  "$VENV_DIR/bin/python" keep_awake.py
fi