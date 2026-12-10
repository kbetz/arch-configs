
#!/usr/bin/env bash

set -euo pipefail

# Destination directory (relative to your home directory)
DEST="$HOME/DEV/arch-configs"

# List of paths relative to $HOME
PATHS=(
    ".bashrc"
    ".config/fastfetch"
    ".config/hypr"
    ".config/kitty"
    ".config/nvim"
    ".config/waybar"
    ".config/wofi"
)

mkdir -p "$DEST"

for path in "${PATHS[@]}"; do
    SOURCE="$HOME/$path"

    if [[ -e "$SOURCE" ]]; then
        echo "Copying: $SOURCE"
        echo "...  to: $DEST/$path"
        mkdir -p "$DEST/$(dirname "$path")"
        cp -a "$SOURCE" "$DEST/$(dirname "$path")"
    else
        echo "Warning: $SOURCE does not exist, skipping."
    fi
done

echo "Copy to repo completed in $DEST"
