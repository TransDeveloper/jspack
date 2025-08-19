#!/bin/bash

# Change to the directory where the script is located
cd "$(dirname "$0")" || exit 1

# Function to check if a command exists
check_command() {
  if ! command -v "$1" &> /dev/null; then
    echo "Error: $1 is not installed or not in the system PATH."
    exit 1
  fi
}

# Check if node and npm are installed
check_command "node"
check_command "npm"

# Run npm install
echo "Running npm install..."
npm install

echo "Initialization complete."