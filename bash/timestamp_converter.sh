#!/usr/bin/env bash

# Simple Unix timestamp converter
# Usage: ./timestamp_converter.sh

echo "Unix Timestamp Converter"
echo "Format: YYYY-MM-DD HH:MM:SS"
echo ""

read -p "Enter Unix timestamp: " timestamp

if [[ "$timestamp" =~ ^[0-9]+$ ]]; then
    formatted_date=$(date -r "$timestamp" "+%Y-%m-%d %H:%M:%S")
    echo "Formatted date: $formatted_date"
else
    echo "Error: Please enter a valid Unix timestamp (numbers only)"
    exit 1
fi