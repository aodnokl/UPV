
#!/usr/bin/env bash

set -e

# Start searching from the current directory
DIR="$PWD"

# Find the nearest parent containing a venv
while true; do
    if [[ -x "$DIR/venv/bin/python" ]]; then
        PYTHON="$DIR/venv/bin/python"
        PROJECT_DIR="$DIR"
        break
    fi

    if [[ -x "$DIR/.venv/bin/python" ]]; then
        PYTHON="$DIR/.venv/bin/python"
        PROJECT_DIR="$DIR"
        break
    fi

    if [[ "$DIR" == "/" ]]; then
        echo "Error: No virtual environment found!"
        exit 1
    fi

    DIR="$(dirname "$DIR")"
done

# Check arguments
if [[ $# -eq 0 ]]; then
    echo "Usage: ../install.sh package1 package2 ..."
    exit 1
fi

echo "Project: $PROJECT_DIR"
echo "Installing: $*"

# Install using the detected environment
"$PYTHON" -m pip install "$@"

# Update ONLY this project's requirements
TMP_FILE="$PROJECT_DIR/requirements.txt.tmp"

"$PYTHON" -m pip freeze > "$TMP_FILE"
mv "$TMP_FILE" "$PROJECT_DIR/requirements.txt"

echo "Successfully updated $PROJECT_DIR/requirements.txt"

