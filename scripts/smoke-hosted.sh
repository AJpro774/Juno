#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT/ide"

if [[ ! -d node_modules ]]; then
  echo "Installing IDE dependencies..."
  npm ci
fi

echo "Building WASM compiler..."
npm run build:wasm

echo "Building production IDE (GitHub Pages base)..."
GITHUB_PAGES=true KUNI_BASE=/Juno/kuni/ LUNI_BASE=/Juno/luni/ npm run build

echo ""
echo "Smoke build OK. Preview with:"
echo "  cd ide && npx vite preview"
echo ""
echo "Then open the printed URL and Run: Hello World, Game Paddle, Vec2, Lines, Scene3D."
