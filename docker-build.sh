#!/bin/bash
# Build script for EA_x86 Docker image
# Run this script from the parent directory containing EA_Triton, EA_x86, and newlib-bench

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BUILD_DIR="$(dirname "$SCRIPT_DIR")"

echo "=== Building EA_x86 Docker Image ==="
echo "Build context: $BUILD_DIR"

# Check if required directories exist
if [ ! -d "$BUILD_DIR/EA_Triton" ]; then
    echo "Error: EA_Triton directory not found at $BUILD_DIR/EA_Triton"
    exit 1
fi

if [ ! -d "$BUILD_DIR/EA_x86" ]; then
    echo "Error: EA_x86 directory not found at $BUILD_DIR/EA_x86"
    exit 1
fi

if [ ! -d "$BUILD_DIR/newlib-bench" ]; then
    echo "Error: newlib-bench directory not found at $BUILD_DIR/newlib-bench"
    exit 1
fi

# Build the Docker image
cd "$BUILD_DIR"
docker build -t ea_x86:latest -f EA_x86/Dockerfile .

# Optionally save the image to a tar file for transfer
# docker save ea_x86:latest | gzip > ea_x86.tar.gz

echo ""
echo "=== Build Complete ==="
echo "Image: ea_x86:latest"
echo ""
echo "To run the container:"
echo "  docker run -it ea_x86:latest"
echo ""
echo "To run with a local directory mounted:"
echo "  docker run -it -v /path/to/local:/workspace ea_x86:latest"
echo ""
echo "Example usage inside container:"
echo "  ./run.sh -f1 data/inEqTests/p7.s -f2 data/inEqTests/p7_add1.s"
