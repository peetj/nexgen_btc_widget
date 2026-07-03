#!/bin/bash

# Build script for NexGen BTC Widget

echo "Building NexGen BTC Widget..."

# Create build directory if it doesn't exist
mkdir -p ../build

# Navigate to build directory
cd ../build

# Run CMake
echo "Running CMake..."
cmake ..

# Build the project
echo "Building project..."
make

echo "Build completed successfully!"
echo "To run the widget, execute: ./scripts/run.sh"