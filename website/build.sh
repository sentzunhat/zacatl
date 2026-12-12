#!/bin/sh
set -eu

site_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
out_dir="$site_dir/build"
mkdir -p "$out_dir"
cp "$site_dir/index.html" "$site_dir/styles.css" "$site_dir/zacatl-card.svg" "$site_dir/zacatl-mark.svg" "$out_dir/"
printf 'Static site written to %s\n' "$out_dir"
