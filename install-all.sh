#!/bin/sh
set -e

echo "=========================================================="
echo "  Intellix JVM Environment Setup (Java 21, Kotlin & LSPs) "
echo "=========================================================="

SCRIPT_DIR=$(dirname "$0")

if [ -f "$SCRIPT_DIR/install-java.sh" ]; then
    sh "$SCRIPT_DIR/install-java.sh"
fi

if [ -f "$SCRIPT_DIR/install-kotlin.sh" ]; then
    sh "$SCRIPT_DIR/install-kotlin.sh"
fi

echo "=========================================================="
echo "  All JVM LSPs and Toolchains Configured Successfully!    "
echo "=========================================================="
