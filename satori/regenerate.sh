#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "=========================================="
echo "Satori Code Generation"
echo "=========================================="

echo "1. Running build_runner for json_serializable..."
cd "$SCRIPT_DIR"
dart run build_runner build
echo "✓ Build runner complete"

echo ""
echo "2. Formatting generated code..."
dart format lib > /dev/null
echo "✓ Formatting complete"

echo ""
echo "=========================================="
echo "✓ Code generation completed!"
echo "=========================================="
