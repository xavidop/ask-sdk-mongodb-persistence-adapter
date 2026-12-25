#!/bin/sh
set -eu

for file in ./lib/esm/*.js; do
  echo "Updating $file contents..."
  sed -E 's/(from "\.[^"]*)(\.js)?"/\1.mjs"/g' "$file" > "$file.tmp"
  mv "$file.tmp" "$file"
  echo "Renaming $file to ${file%.js}.mjs..."
  mv "$file" "${file%.js}.mjs"
done