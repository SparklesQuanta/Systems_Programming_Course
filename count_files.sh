#!/bin/bash
# Configuration file with default values
CONFIG_FILE="/etc/count-files.conf"

# Built-in defaults (used if config file is missing)
DEFAULT_DIR="/etc"
DEFAULT_EXT=""

# Read config file if it exists
if [ -r "$CONFIG_FILE" ]; then
    . "$CONFIG_FILE"
fi

# Command line arguments override config values
TARGET_DIR="${1:-$DEFAULT_DIR}"
EXT="${2:-$DEFAULT_EXT}"

if [ ! -d "$TARGET_DIR" ]; then
    echo "error: directory $TARGET_DIR not found"
    exit 1
fi

if [ -n "$EXT" ]; then
    file_count=$(find "$TARGET_DIR" -type f -name "*.$EXT" 2>/dev/null | wc -l)
    total_size=$(find "$TARGET_DIR" -type f -name "*.$EXT" -printf '%s\n' 2>/dev/null | awk '{s+=$1} END {print s+0}')
    echo "Directory: $TARGET_DIR"
    echo "Extension filter: *.$EXT"
else
    file_count=$(find "$TARGET_DIR" -type f 2>/dev/null | wc -l)
    total_size=$(find "$TARGET_DIR" -type f -printf '%s\n' 2>/dev/null | awk '{s+=$1} END {print s+0}')
    echo "Directory: $TARGET_DIR"
    echo "Extension filter: (all files)"
fi

echo "Config file: $CONFIG_FILE"
echo "File count: $file_count"
echo "Total size: $total_size bytes ($(numfmt --to=iec $total_size))"
exit 0
