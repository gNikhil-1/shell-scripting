#!/bin/bash

analyze_directory() {
    dir="$1"

    echo "----------------------------------------"
    echo "Analyzing directory: $dir"

    if [ ! -d "$dir" ]; then
        echo "Error: Directory '$dir' does not exist or is not a valid directory."
        return
    fi

    file_count=$(find "$dir" -type f 2>/dev/null | wc -l)
    echo "File Count: $file_count files"
    disk_usage_human=$(du -sh "$dir" 2>/dev/null | awk '{print $1}')
    echo "Disk Usage: $disk_usage_human"
    size_kb=$(du -s "$dir" 2>/dev/null | awk '{print $1}')
    threshold_small=102400
    threshold_large=1048576

    if [ "$size_kb" -lt "$threshold_small" ]; then
        echo "Category: Small (<100 MB)"
    elif [ "$size_kb" -ge "$threshold_small" ] && [ "$size_kb" -le "$threshold_large" ]; then
        echo "Category: Medium (100 MB–1 GB)"
    else
        echo "Category: Large (>1 GB)"
    fi
}

if [ $# -eq 0 ]; then
    echo "Usage: $0 <directory1> <directory2> ... <directoryN>"
    exit 1
fi

for dir in "$@"; do
    analyze_directory "$dir"
done

echo "----------------------------------------"
echo "Directory health report completed."
