#!/bin/bash
# Data processing script

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
OUTPUT_DIR="$SCRIPT_DIR/output"

# Check if input data exists
if [ -f "$OUTPUT_DIR/raw_data.txt" ]; then
    # Process the data
    if ! tr 'a-z' 'A-Z' < "$OUTPUT_DIR/raw_data.txt" > "$OUTPUT_DIR/processed_data.txt"; then
        echo "Error: Data processing failed!"
        exit 1
    fi
    echo "Data processed successfully!"
    exit 0
else
    echo "Error: Input data not found!"
    exit 1
fi