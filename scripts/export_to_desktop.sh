#!/bin/bash

SRC_DIR="$1"
DST_DIR="/usr/local/google/home/mcdean/Desktop"

if [ -z "$SRC_DIR" ]; then
    echo "Usage: $0 <source_directory_containing_pngs>"
    exit 1
fi

if [ ! -d "$SRC_DIR" ]; then
    echo "Source directory does not exist: $SRC_DIR"
    exit 1
fi

mkdir -p "$DST_DIR"

echo "Exporting stickers from $SRC_DIR to $DST_DIR as transparent PNG..."

# Use nullglob in case no files match
shopt -s nullglob
FILES=( "$SRC_DIR"/*sticker*.png )
shopt -u nullglob

if [ ${#FILES[@]} -eq 0 ]; then
    echo "No sticker PNGs found in $SRC_DIR"
    exit 0
fi

for src_path in "${FILES[@]}"; do
    f=$(basename "$src_path")
    filename=$(basename "$f" .png)
    
    # Remove timestamp if present
    if [[ "$filename" =~ ^(.*)_[0-9]+$ ]]; then
        base_name="${BASH_REMATCH[1]}"
    else
        base_name="$filename"
    fi

    # We want to save as PNG to preserve transparency
    new_name="${base_name}.png"
    dst_path="$DST_DIR/$new_name"
    
    # Convert PNG to transparent PNG by flood-filling the black background
    # We use -fuzz 5% to handle slight variations in the black background
    convert "$src_path" -fuzz 5% -fill transparent -draw "color 0,0 floodfill" "$dst_path"
    if [ $? -eq 0 ]; then
        echo "Exported (Transparent): $new_name"
    else
        echo "Failed to convert: $f"
    fi
done

echo "Export complete."
