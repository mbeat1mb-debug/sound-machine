#!/bin/sh
# Copy the source-of-truth content into the app bundle. Run after editing content/*.json.
set -e
cd "$(dirname "$0")/.."
cp content/tips.json content/rules.json content/stages.json app/MoveCore/Sources/MoveCore/ContentData/
echo "Content synced."
