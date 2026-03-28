#!/bin/bash
# DriveNow - Build & Run Script

echo "=========================================="
echo "  DriveNow Car Rental System"
echo "=========================================="

# Collect all Java files
SRC=$(find src -name "*.java" | tr '\n' ' ')

echo "[1/3] Compiling Java sources..."
mkdir -p out
javac -d out $SRC

if [ $? -ne 0 ]; then
  echo "❌ Compilation failed. Fix errors above."
  exit 1
fi

echo "[2/3] Compilation successful!"
echo "[3/3] Starting server..."
echo ""
java -cp out com.carrental.server.CarRentalServer
