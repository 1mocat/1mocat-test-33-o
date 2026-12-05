#!/bin/bash
# Report generation script

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
OUTPUT_DIR="$SCRIPT_DIR/output"

# Check if processed data exists
if [ -f "$OUTPUT_DIR/processed_data.txt" ]; then
    # Generate the report
    if ! {
        echo "=== ANALYSIS REPORT ==="
        echo "Generated on: $(date)"
        echo "Data summary: $(cat "$OUTPUT_DIR/processed_data.txt")"
    } > "$OUTPUT_DIR/final_report.txt"; then
        echo "Error: Report generation failed!"
        exit 1
    fi
    echo "Report generated successfully!"
    exit 0
else
    echo "Error: Processed data not found!"
    exit 1
fi
