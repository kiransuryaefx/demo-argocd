#!/bin/bash
set -euo pipefail

echo "Starting simple build..."

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

BUILD_DIR="$SCRIPT_DIR/build_output"
ARTIFACT="$BUILD_DIR/build_info.txt"

# Cleanup old build
rm -rf "$BUILD_DIR"

# Create build directory
mkdir -p "$BUILD_DIR"

echo "Generating artifact..."

cat <<EOF > "$ARTIFACT"
Build Successful
Application: app.py
Build Time: $(date)
EOF

echo "Build completed successfully"
echo "Artifact saved at:"
echo "$ARTIFACT"
