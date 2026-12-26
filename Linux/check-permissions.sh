#!/usr/bin/env bash
# Tech Stack - Simplifying IT
# Blog: https://techstack-it.blogspot.com/
#
# Read-only permission check. This script changes NOTHING.
# It shows who you are, lists a folder, and warns about
# world-writable files (anyone can write to them).
#
# Usage:
#   chmod u+x check-permissions.sh
#   ./check-permissions.sh [folder]     # default: current folder
#
# Test in a lab first.

set -u

folder="${1:-.}"

if [ ! -d "$folder" ]; then
  echo "Folder not found: $folder" >&2
  exit 1
fi

echo "User: $(whoami)"
echo "Groups: $(id -Gn)"
echo
echo "Permissions in: $folder"
ls -la "$folder"
echo
echo "World-writable files (review these - usually a security risk):"
# -perm -0002 means the 'others write' bit is set.
# Output is limited to this folder (not recursive).
find "$folder" -maxdepth 1 -type f -perm -0002 -print

echo
echo "Done. Nothing was changed. See linux-permissions.md for chmod examples."
