#!/usr/bin/env bash

set -euo pipefail

echo
echo "Atlas Theme Installer"
echo "====================="
echo

# Always run from the directory containing this script
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

# Detect supported editor
if command -v code-oss >/dev/null 2>&1; then
    EDITOR="code-oss"
    EDITOR_NAME="Code - OSS"
elif command -v codium >/dev/null 2>&1; then
    EDITOR="codium"
    EDITOR_NAME="VSCodium"
elif command -v code >/dev/null 2>&1; then
    EDITOR="code"
    EDITOR_NAME="Visual Studio Code"
else
    echo "Error: No supported editor was found."
    echo
    echo "Supported editors:"
    echo "  - Code - OSS"
    echo "  - VSCodium"
    echo "  - Visual Studio Code"
    exit 1
fi

echo "Detected editor: $EDITOR_NAME"
echo

# Check Node.js
if ! command -v node >/dev/null 2>&1; then
    echo "Error: Node.js is required."
    exit 1
fi

# Check npm
if ! command -v npm >/dev/null 2>&1; then
    echo "Error: npm is required."
    exit 1
fi

echo "Node: $(node --version)"
echo "npm:  $(npm --version)"
echo

# Install dependencies
if [ -f "package-lock.json" ]; then
    echo "Installing dependencies with npm ci..."
    npm ci
else
    echo "Installing dependencies with npm install..."
    npm install
fi

echo
echo "Building Atlas..."
npx @vscode/vsce package

# Find newest generated VSIX
VSIX="$(
    find "$SCRIPT_DIR" -maxdepth 1 -type f -name 'atlas-theme-*.vsix' \
    | sort -V \
    | tail -n 1
)"

if [ -z "$VSIX" ]; then
    echo
    echo "Error: Could not find the generated Atlas VSIX."
    exit 1
fi

echo
echo "Package created:"
echo "  $(basename "$VSIX")"
echo

echo "Installing Atlas into $EDITOR_NAME..."
"$EDITOR" --install-extension "$VSIX" --force

echo
echo "Atlas was installed successfully."
echo
echo "To enable it:"
echo "  Color Theme     -> Atlas Dark or Atlas Dune"
echo "  File Icon Theme -> Atlas Icons"
echo