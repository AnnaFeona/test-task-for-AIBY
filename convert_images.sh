# #!/bin/zsh

# # Function to resize images to a width of 500px and save them to the destination directory
# resize_and_save() {
#     local src_file=$1
#     local dest_file=$2
#     local dest_dir=$(dirname "$dest_file")

#     # Ensure the destination directory exists
#     mkdir -p "$dest_dir"

#     # Resize the image using ImageMagick and save it to the destination
#     magick "$src_file" -resize 900x "$dest_file"
#     echo ""$dest_file" saved"
# }

# # Base directories
# src_base_dir="questions_finddiff"
# dest_base_dir="questions_finddiff_preview"

# # Find all WebP files in the source directories and process them
# find "$src_base_dir" -type f -path "*/img/*.webp" | while read -r src_file; do
#     # Construct the destination file path
#     dest_file="${src_file/$src_base_dir/$dest_base_dir}"
#     resize_and_save "$src_file" "$dest_file"
# done

# echo "All WebP images have been resized and saved to the destination directory."

#!/bin/zsh

# Function to resize images to a width of 500px and save them to the destination directory
resize_and_save() {
    local src_file=$1
    local dest_file=$2
    local dest_dir=$(dirname "$dest_file")

    # Ensure the destination directory exists
    mkdir -p "$dest_dir"

    # Resize the image using ImageMagick and save it to the destination
    magick "$src_file" -resize 500x "$dest_file"
    echo ""$dest_file" saved"
}

# Base directories
src_base_dir="questions_finddiff"
dest_base_dir="questions_finddiff_preview"

# Process directories from q248 to q261
for i in {248..261}; do
    src_dir="$src_base_dir/q$i/img"
    dest_dir="$dest_base_dir/q$i/img"

    # Find all WebP files in the current source directory and process them
    if [ -d "$src_dir" ]; then
        find "$src_dir" -type f -name "*.webp" | while read -r src_file; do
            # Construct the destination file path
            dest_file="${src_file/$src_base_dir/$dest_base_dir}"
            resize_and_save "$src_file" "$dest_file"
        done
    fi
done

echo "All WebP images in the specified range have been resized and saved to the destination directory."
