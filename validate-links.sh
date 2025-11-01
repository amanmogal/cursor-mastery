#!/bin/bash

# Script to validate all markdown links in the repository

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INVALID_LINKS=0
TOTAL_LINKS=0

echo "Validating markdown links..."
echo ""

# Function to resolve relative path
resolve_path() {
    local base_file="$1"
    local link_path="$2"
    local base_dir=$(dirname "$base_file")
    
    # Remove anchor if present
    link_path="${link_path%%#*}"
    
    # Handle absolute paths from root
    if [[ "$link_path" == /* ]]; then
        echo "${ROOT_DIR}${link_path}"
    # Handle relative paths with ../
    elif [[ "$link_path" == ../* ]]; then
        # Change to base directory and resolve relative path
        local target=$(cd "$base_dir" 2>/dev/null && readlink -f "$link_path" 2>/dev/null || echo "${base_dir}/${link_path}")
        # If readlink failed, try manual resolution
        if [[ ! -f "$target" ]] && [[ ! -d "$target" ]]; then
            # Manual path resolution
            local current="$base_dir"
            local path="$link_path"
            while [[ "$path" == ../* ]]; do
                current=$(dirname "$current")
                path="${path#../}"
            done
            target="${current}/${path}"
        fi
        echo "$target"
    # Handle relative paths
    else
        echo "${base_dir}/${link_path}"
    fi
}

# Find all markdown files
while IFS= read -r -d '' file; do
    # Extract markdown links: [text](path)
    while IFS= read -r line; do
        # Match markdown links [text](path)
        if [[ $line =~ \[([^\]]+)\]\(([^\)]+)\) ]]; then
            link_path="${BASH_REMATCH[2]}"
            
            # Skip external links (http/https)
            if [[ "$link_path" =~ ^https?:// ]]; then
                continue
            fi
            
            # Skip anchor-only links
            if [[ "$link_path" =~ ^# ]]; then
                continue
            fi
            
            TOTAL_LINKS=$((TOTAL_LINKS + 1))
            
            # Resolve the path
            resolved=$(resolve_path "$file" "$link_path")
            
            # Check if file exists
            if [ ! -f "$resolved" ] && [ ! -d "$resolved" ]; then
                echo "❌ Invalid link in $file:"
                echo "   Link: $link_path"
                echo "   Resolved to: $resolved"
                echo ""
                INVALID_LINKS=$((INVALID_LINKS + 1))
            fi
        fi
    done < "$file"
done < <(find "$ROOT_DIR" -name "*.md" -type f -print0)

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Validation complete!"
echo "Total links checked: $TOTAL_LINKS"
echo "Invalid links: $INVALID_LINKS"

if [ $INVALID_LINKS -eq 0 ]; then
    echo "✅ All links are valid!"
    exit 0
else
    echo "❌ Found $INVALID_LINKS invalid link(s)"
    exit 1
fi

