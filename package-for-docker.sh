#!/bin/bash
# Package script for EA_x86 Docker image
# Creates a self-contained bundle that can be transferred to another machine for Docker build
#
# Usage: ./package-for-docker.sh [output_directory]
#
# The output will be a tarball containing all files needed to build the Docker image.

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PARENT_DIR="$(dirname "$SCRIPT_DIR")"
OUTPUT_DIR="${1:-$PARENT_DIR}"
BUNDLE_NAME="ea_x86_docker_bundle"

echo "=== Packaging EA_x86 for Docker Build ==="
echo "Source directories:"
echo "  - EA_x86:      $SCRIPT_DIR"
echo "  - EA_Triton:   $PARENT_DIR/EA_Triton"
echo "  - newlib-bench: $PARENT_DIR/newlib-bench"
echo "Output: $OUTPUT_DIR/$BUNDLE_NAME.tar.gz"
echo ""

# Check required directories exist
for dir in "$SCRIPT_DIR" "$PARENT_DIR/EA_Triton" "$PARENT_DIR/newlib-bench"; do
    if [ ! -d "$dir" ]; then
        echo "Error: Required directory not found: $dir"
        exit 1
    fi
done

# Create temporary staging directory
STAGING_DIR=$(mktemp -d)
trap "rm -rf $STAGING_DIR" EXIT

echo "Creating staging directory..."

# Copy EA_x86 (exclude .git, __pycache__, etc.)
echo "  Copying EA_x86..."
rsync -a --exclude='.git' --exclude='__pycache__' --exclude='*.pyc' \
    --exclude='experiment/' --exclude='*.o' \
    "$SCRIPT_DIR/" "$STAGING_DIR/EA_x86/"

# Copy EA_Triton (only source files needed for build)
echo "  Copying EA_Triton source..."
mkdir -p "$STAGING_DIR/EA_Triton"
rsync -a --exclude='.git' --exclude='build' --exclude='__pycache__' --exclude='*.pyc' \
    --exclude='*.o' --exclude='*.so' --exclude='.cache' \
    "$PARENT_DIR/EA_Triton/src" "$STAGING_DIR/EA_Triton/"
cp "$PARENT_DIR/EA_Triton/CMakeLists.txt" "$STAGING_DIR/EA_Triton/"
cp -r "$PARENT_DIR/EA_Triton/CMakeModules" "$STAGING_DIR/EA_Triton/"
cp -r "$PARENT_DIR/EA_Triton/doc" "$STAGING_DIR/EA_Triton/" 2>/dev/null || mkdir -p "$STAGING_DIR/EA_Triton/doc"
cp "$PARENT_DIR/EA_Triton/LICENSE.txt" "$STAGING_DIR/EA_Triton/" 2>/dev/null || true
echo "0" > "$STAGING_DIR/EA_Triton/.build_number"

# Copy newlib-bench dataset
echo "  Copying newlib-bench dataset..."
rsync -a --exclude='.git' --exclude='*.o' \
    "$PARENT_DIR/newlib-bench/" "$STAGING_DIR/newlib-bench/"

# Create the tarball
echo "Creating tarball..."
cd "$STAGING_DIR"
tar -czf "$OUTPUT_DIR/$BUNDLE_NAME.tar.gz" EA_x86 EA_Triton newlib-bench

# Calculate size
SIZE=$(du -h "$OUTPUT_DIR/$BUNDLE_NAME.tar.gz" | cut -f1)

echo ""
echo "=== Package Complete ==="
echo "Output: $OUTPUT_DIR/$BUNDLE_NAME.tar.gz ($SIZE)"
echo ""
echo "To build on another machine:"
echo "  1. Transfer $BUNDLE_NAME.tar.gz to the target machine"
echo "  2. Extract: tar -xzf $BUNDLE_NAME.tar.gz"
echo "  3. Build:   cd EA_x86 && docker build -t ea_x86:latest -f Dockerfile .."
echo "  4. Run:     docker run -it ea_x86:latest"
