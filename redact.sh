#!/bin/bash

INPUT_FILE="$1"
OUTPUT_DIR="redacted_output"
OUTPUT_FILE="$OUTPUT_DIR/$(basename "$INPUT_FILE")"

mkdir -p "$OUTPUT_DIR"

sed \
    -e 's/[A-Za-z0-9._%+-]\+@[A-Za-z0-9.-]\+\.[A-Za-z]\{2,6\}/[REDACTED_EMAIL]/g' \
    -e 's/[0-9][0-9 ()+-]\{8,15\}/[REDACTED_PHONE]/g' \
    -e 's/\b[0-9]\{1,3\}\(\.[0-9]\{1,3\}\)\{3\}\b/[REDACTED_IP]/g' \
    -e 's/[0-9][0-9 ]\{11,18\}/[REDACTED_CREDIT_CARD]/g' \
    -e 's/[a-f0-9]\{8\}-[a-f0-9]\{4\}-[a-f0-9]\{4\}-[a-f0-9]\{4\}-[a-f0-9]\{12\}/[REDACTED_API_KEY]/g' \
    "$INPUT_FILE" > "$OUTPUT_FILE"

echo "Redacted output saved to: $OUTPUT_FILE"
