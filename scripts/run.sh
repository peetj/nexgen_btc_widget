#!/bin/bash

# Run script for NexGen BTC Widget
# Starts nexgen_tray first, then the BTC widget

echo "Starting NexGen system..."

# Start nexgen_tray in the background
echo "Starting nexgen_tray..."
nexgen_tray &

# Store the process ID
TRAY_PID=$!

# Wait a moment for tray to initialize
sleep 2

# Build and run the BTC widget
echo "Building BTC widget..."
cd ../build
cmake .. >/dev/null 2>&1
make >/dev/null 2>&1

echo "Starting BTC widget..."
./nexgen_btc_widget

# Clean up - kill the tray process when widget exits
echo "Stopping nexgen_tray..."
kill $TRAY_PID 2>/dev/null

echo "Done."