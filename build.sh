#!/bin/bash
set -e

SRC="mic_check.swift"
OUT="mic_check"

echo "Building arm64..."
swiftc -O "$SRC" -o "${OUT}_arm64" -target arm64-apple-macos11

echo "Building x86_64..."
swiftc -O "$SRC" -o "${OUT}_x86_64" -target x86_64-apple-macos11

echo "Combining into universal binary..."
lipo -create -output "$OUT" "${OUT}_arm64" "${OUT}_x86_64"
rm "${OUT}_arm64" "${OUT}_x86_64"

# Ad-hoc підпис, щоб Gatekeeper не блокував
codesign --force --sign - "$OUT"

echo "Done. Run with: ./$OUT"
echo "Output: 1 = mic active, 0 = mic inactive"
