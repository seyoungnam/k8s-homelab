#!/bin/bash

ISO_URL="https://github.com/siderolabs/talos/releases/latest/download/metal-amd64.iso"
STORAGE_PATH="$(PWD)/assets/iso"

echo "Downloading Talos Linux ISO..."

if command -v wget >/dev/null 2>&1; then
    mkdir -p "$STORAGE_PATH"
    wget -P "$STORAGE_PATH" "$ISO_URL"
elif command -v curl >/dev/null 2>&1; then
    mkdir -p "$STORAGE_PATH"
    curl -L -o "$STORAGE_PATH/$(basename "$ISO_URL")" "$ISO_URL"
else
    echo "Error: Neither wget nor curl found."
    exit 1
fi

echo "Done."