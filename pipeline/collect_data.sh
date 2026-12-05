#!/bin/bash
# Data collection script

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
OUTPUT_DIR="$SCRIPT_DIR/output"

if ! mkdir -p "$OUTPUT_DIR" || ! printf '%s\n' "test data" > "$OUTPUT_DIR/raw_data.txt"; then
    echo "Failed to collect data!"
    exit 1
fi

echo "Data collected successfully!"
