# #!/bin/zsh

# Convert all PNG files in brainover_3/core/characters with subfolders to WEBP

# Function to convert PNG to WebP and delete original PNG files
convert_and_cleanup() {
    local file=$1
    cwebp -q 85 "$file" -o "${file%.*}.webp"
    rm "$file"
}

# Base directory to start the search
base_dir="assets/img"


# Find all PNG files in the base directory and its subdirectories
find "$base_dir" -type f -name "*.png" | while read -r file; do
    convert_and_cleanup "$file"
done
