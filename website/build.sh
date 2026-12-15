#!/bin/sh
set -eu

site_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
out_dir=${ZACATL_OUTPUT_DIR:-"$site_dir/build"}
site_url=${ZACATL_SITE_URL:-}

mkdir -p "$out_dir"
cp "$site_dir/styles.css" "$site_dir/zacatl-card.svg" "$site_dir/zacatl-card.png" "$site_dir/zacatl-mark.svg" "$site_dir/sentzunhat-mark.svg" "$site_dir/robots.txt" "$out_dir/"
rm -f "$out_dir/sitemap.xml"

if [ -z "$site_url" ]; then
  cp "$site_dir/index.html" "$out_dir/index.html"
  cp "$site_dir/llms.txt" "$out_dir/llms.txt"
  printf 'Local preview written to %s (noindex, no public host configured)\n' "$out_dir"
  exit 0
fi

case "$site_url" in
  https://*) ;;
  *) printf 'ZACATL_SITE_URL must be an approved HTTPS site root.\n' >&2; exit 1 ;;
esac

site_url=${site_url%/}
authority=${site_url#https://}
case "$authority" in
  ''|*/*|*\?*|*\#*|*\ *|*\@*) printf 'ZACATL_SITE_URL must be a hostname root without credentials, path, query, or fragment.\n' >&2; exit 1 ;;
esac

case "$authority" in
  *:*)
    hostname=${authority%%:*}
    port=${authority#*:}
    case "$port" in
      ''|*[!0-9]*|*:* ) printf 'ZACATL_SITE_URL has an invalid port.\n' >&2; exit 1 ;;
    esac
    ;;
  *) hostname=$authority ;;
esac
case "$hostname" in
  ''|*[!A-Za-z0-9.-]*) printf 'ZACATL_SITE_URL must contain a valid DNS hostname.\n' >&2; exit 1 ;;
esac
# DNS treats a trailing dot as equivalent to the same unqualified spelling.
host_lc=$(printf '%s' "${hostname%.}" | tr '[:upper:]' '[:lower:]')
case "$host_lc" in
  localhost|localhost.*|127.*|0.0.0.0|development.zacatl.online|ondigitalocean.app|*.ondigitalocean.app)
    printf 'ZACATL_SITE_URL cannot point to localhost or a development/preview host.\n' >&2
    exit 1
    ;;
esac
case "$host_lc" in
  *.test|*.invalid|example|*.example)
    if [ "$out_dir" = "$site_dir/build" ]; then
      printf 'Synthetic test hosts require a separate ZACATL_OUTPUT_DIR.\n' >&2
      exit 1
    fi
    ;;
esac

tmp_index="$out_dir/.index.$$.tmp"
awk -v site_url="$site_url" '
  /<meta name="robots" content="noindex, nofollow">/ {
    print "  <meta name=\"robots\" content=\"index, follow\">"
    next
  }
  /<meta name="twitter:card" content="summary">/ {
    print "  <meta name=\"twitter:card\" content=\"summary_large_image\">"
    next
  }
  /<\/head>/ {
    print "  <link rel=\"canonical\" href=\"" site_url "/\">"
    print "  <meta property=\"og:url\" content=\"" site_url "/\">"
    print "  <meta property=\"og:image\" content=\"" site_url "/zacatl-card.png\">"
    print "  <meta property=\"og:image:type\" content=\"image/png\">"
    print "  <meta property=\"og:image:width\" content=\"1200\">"
    print "  <meta property=\"og:image:height\" content=\"630\">"
    print "  <meta property=\"og:image:alt\" content=\"Zacatl — Compose modular services. Keep boundaries clear.\">"
    print "  <meta name=\"twitter:image\" content=\"" site_url "/zacatl-card.png\">"
    print "  <meta name=\"twitter:image:alt\" content=\"Zacatl — Compose modular services. Keep boundaries clear.\">"
  }
  { print }
' "$site_dir/index.html" > "$tmp_index"
mv "$tmp_index" "$out_dir/index.html"

awk -v site_url="$site_url" '
  /^Public marketing URL:/ { print "Public marketing URL: " site_url "/"; next }
  { print }
' "$site_dir/llms.txt" > "$out_dir/llms.txt"

cat > "$out_dir/robots.txt" <<EOF
User-agent: *
Allow: /
Sitemap: $site_url/sitemap.xml
EOF

cat > "$out_dir/sitemap.xml" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
  <url><loc>$site_url/</loc></url>
</urlset>
EOF

printf 'Release candidate written to %s for %s (review only; no deploy performed)\n' "$out_dir" "$site_url"
