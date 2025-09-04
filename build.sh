#!/bin/bash

# Main compilation script for the LaTeX project
# This script calls the compilation script in the scripts directory

echo "Starting LaTeX project compilation..."

# Change to project root directory
cd "$(dirname "$0")"

# Run the compilation script
chmod +x scripts/compile.sh
./scripts/compile.sh

echo "Project compilation completed!"
