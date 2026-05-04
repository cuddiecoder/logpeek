#!/bin/bash

# =========================
#   LOGPEEK TOOL v1
# =========================

show_help() {
    echo "Usage: ./logpeek.sh -f <file> -p <pattern> -b <before> -a <after>"
    echo ""
    echo "Options:"
    echo "  -f  File to search"
    echo "  -p  Pattern to match"
    echo "  -b  Lines before match (default: 5)"
    echo "  -a  Lines after match (default: 0)"
    echo "  -h  Help"
    exit 0
}

file=""
pattern=""
before=5
after=0

while getopts "f:p:b:a:h" opt; do
    case $opt in
        f) file=$OPTARG ;;
        p) pattern=$OPTARG ;;
        b) before=$OPTARG ;;
        a) after=$OPTARG ;;
        h) show_help ;;
        *) show_help ;;
    esac
done

if [[ -z "$file" || -z "$pattern" ]]; then
    echo "Error: file and pattern required"
    show_help
fi

if [[ ! -f "$file" ]]; then
    echo "Error: file not found"
    exit 1
fi

echo "Searching in: $file"
echo "Pattern: $pattern"
echo "Context: ${before} lines before, ${after} lines after"
echo "----------------------------------------"

# Core logic using grep (best practice)
grep -n -B "$before" -A "$after" "$pattern" "$file"

# Optional logging
mkdir -p logs
grep -n -B "$before" -A "$after" "$pattern" "$file" > "logs/result_$(date +%s).txt"
