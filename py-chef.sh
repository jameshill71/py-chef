#!/usr/bin/env bash
set -euo pipefail

# Print title and get input
echo "Python File Creator"
read -p "Enter the name of the Python file (without.py): " name

# Sanitize input
# Trim leading/trailing whitespace
name="$(echo "$name" | xargs)"

# Remove internal whitespace (spaces/tabs)
name=$(echo "$name" | tr -d ' ')

# Check if filename is empty
if [[ -z "$name" ]]; then
    echo "Error: filename cannot be empty."
    exit 1
fi

# Restrict characters to letters, numbers, underscores, and dashes
if [[ ! "$name" =~ ^[a-zA-Z0-9_-]+$ ]]; then
    echo "Error: use only letters, numbers, underscores, or dashes."
    exit 1
fi

# append file extension to filename
filename="${name}.py"

# Check if the file exists and is a regular file (-f)
if [ -f "$filename" ]; then
    echo "File already exists: $filename"
    exit 1
fi

# Create Python file and boilerplate
cat <<EOF > "$filename"
#!/usr/bin/env python3
"""
File: $filename
Author: James C. Hill
Created: $(date +"%Y-%m-%d")
Description:
    Description goes here.
""" 

def main():
    print("Hello from $filename")
    
# Script entry point
if __name__ == "__main__":
    main()
EOF

# Make executable
chmod +x "$filename"

echo "Created $filename with boilerplate and executable permissions"
