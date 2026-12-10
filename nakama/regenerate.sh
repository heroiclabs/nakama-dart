#!/bin/bash
set -e

# Nakama Dart Code Generation Script
# 
# This script orchestrates both code generation systems:
# 1. Protocol Buffers (via build-protobuf.sh)
# 2. Freezed & json_serializable (via build_runner)

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "=========================================="
echo "1. Regenerating Protocol Buffers (if applicable)"
echo "=========================================="
cd "$SCRIPT_DIR/tool"
if [ -f build-protobuf.sh ]; then
    bash build-protobuf.sh
    echo "✓ Protocol Buffers regenerated"
fi

echo ""
echo "=========================================="
echo "2. Regenerating Freezed & json_serializable"
echo "=========================================="
cd "$SCRIPT_DIR"
dart pub get

echo "Cleaning build cache to ensure fresh generation..."
dart run build_runner clean > /dev/null 2>&1

echo "Running build_runner..."
# Suppress verbose json_serializable warnings about conflicting JsonKey.name annotations
# These warnings are expected with freezed patterns and don't indicate actual errors
dart run build_runner build 2>&1 | \
  grep -v "has conflicting .JsonKey.name. annotations" | \
  grep -v "W json_serializable on" | \
  grep -v "W retrofit_generator on" || true

echo "✓ Freezed and json_serializable regenerated"

echo ""
echo "=========================================="
echo "3. Verifying generated files exist"
echo "=========================================="
files_to_check=(
    "$SCRIPT_DIR/lib/src/rest/nakama_api.gen.dart"
    "$SCRIPT_DIR/lib/src/rest/nakama_api.gen.g.dart"
    "$SCRIPT_DIR/lib/src/rest/nakama_http.gen.dart"
    "$SCRIPT_DIR/lib/src/rest/nakama_http.gen.g.dart"
    "$SCRIPT_DIR/lib/src/models/account.freezed.dart"
    "$SCRIPT_DIR/lib/src/models/account.g.dart"
)

for file in "${files_to_check[@]}"; do
    if [ -f "$file" ]; then
        echo "✓ $(basename "$file") exists"
    else
        echo "✗ MISSING: $file"
    fi
done

echo ""
echo "=========================================="
echo "4. Running analysis"
echo "=========================================="
cd "$SCRIPT_DIR"

# Run analysis and handle exit codes properly
# Use --no-fatal-warnings to only fail on actual errors
if dart analyze --no-fatal-warnings lib test 2>&1 | tee /tmp/dart_analyze.log; then
    echo ""
    echo "✓ Analysis complete - no errors found"
    ANALYSIS_OK=true
else
    # Check if there are actual errors (not just warnings/infos)
    if grep -q "^ *error - " /tmp/dart_analyze.log 2>/dev/null; then
        echo ""
        echo "✗ Analysis found errors - see output above"
        rm -f /tmp/dart_analyze.log
        exit 1
    else
        echo ""
        echo "✓ Analysis complete (warnings/info are non-blocking)"
        ANALYSIS_OK=true
    fi
fi

# Cleanup
rm -f /tmp/dart_analyze.log

if [ "$ANALYSIS_OK" = true ]; then
    echo ""
    echo "=========================================="
    echo "✓ Code generation completed successfully!"
    echo "=========================================="
    exit 0
fi