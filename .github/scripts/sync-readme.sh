#!/usr/bin/env bash
# Copies README.md and the local images it uses from a checkout of the personal
# profile repository into the root and profile/ of this repository.
set -euo pipefail

source_dir=$1
test -s "$source_dir/README.md"

mapfile -t images < <(grep -oE '\./[A-Za-z0-9_-]+\.(svg|png|jpg|gif)' "$source_dir/README.md" | sort -u)

for target in . profile; do
  for file in README.md "${images[@]}"; do
    cp "$source_dir/$file" "$target/"
    git add -- "$target/$file"
  done
done
