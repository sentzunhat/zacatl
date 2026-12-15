#!/bin/sh
set -eu

site_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
tmp_dir=$(mktemp -d "${TMPDIR:-/tmp}/zacatl-website-test.XXXXXX")
trap 'rm -rf "$tmp_dir"' EXIT HUP INT TERM

ZACATL_SITE_URL='' ZACATL_OUTPUT_DIR="$tmp_dir/preview" sh "$site_dir/build.sh"
grep -Fq 'content="noindex, nofollow"' "$tmp_dir/preview/index.html"
if grep -Fq 'rel="canonical"' "$tmp_dir/preview/index.html"; then
  echo 'Preview must not have a canonical URL.' >&2
  exit 1
fi
test ! -e "$tmp_dir/preview/sitemap.xml"

for host in development.zacatl.online DEVELOPMENT.ZACATL.ONLINE. development.zacatl.online:443 other-preview.ondigitalocean.app; do
  if ZACATL_SITE_URL="https://$host" ZACATL_OUTPUT_DIR="$tmp_dir/rejected" sh "$site_dir/build.sh" >"$tmp_dir/rejected.log" 2>&1; then
    printf 'Unexpectedly accepted preview host: %s\n' "$host" >&2
    exit 1
  fi
  grep -Fq 'cannot point to localhost or a development/preview host' "$tmp_dir/rejected.log"
  test ! -e "$tmp_dir/rejected/index.html"
  test ! -e "$tmp_dir/rejected/sitemap.xml"
done

ZACATL_SITE_URL='https://zacatl.example.test' ZACATL_OUTPUT_DIR="$tmp_dir/release" sh "$site_dir/build.sh"
grep -Fq 'content="index, follow"' "$tmp_dir/release/index.html"
grep -Fq 'rel="canonical" href="https://zacatl.example.test/"' "$tmp_dir/release/index.html"
grep -Fq 'content="https://zacatl.example.test/zacatl-card.png"' "$tmp_dir/release/index.html"
grep -Fq '<loc>https://zacatl.example.test/</loc>' "$tmp_dir/release/sitemap.xml"
echo 'Website preview and release safeguards passed.'
