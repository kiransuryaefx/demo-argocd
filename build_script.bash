#!/bin/bash
set -euo pipefail

# Usage:
#   ./build.sh <build_tag>

BUILD_TAG="${1:-}"

if [[ -z "$BUILD_TAG" ]]; then
    echo "ERROR: BUILD_TAG not provided"
    exit 1
fi

echo "Starting build with tag: $BUILD_TAG"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

BUILD_DIR="$SCRIPT_DIR/build_${BUILD_TAG}"
ARTIFACT="$BUILD_DIR/build_info.txt"

# Cleanup old build
rm -rf "$BUILD_DIR"

# Create build directory
mkdir -p "$BUILD_DIR"

echo "Generating build artifact..."

cat <<EOF > "$ARTIFACT"
Build Successful
Build Tag: $BUILD_TAG
Application: app.py
Build Time: $(date)
EOF

echo "Build completed successfully"
echo "Artifact saved at:"
echo "$ARTIFACT"
