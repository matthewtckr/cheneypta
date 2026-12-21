#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
export BUNDLE_GEMFILE="$PWD/_cloudflare/Gemfile"
bundle install --jobs 4
JEKYLL_ENV=production bundle exec jekyll build
for file in index.html 404.html sitemap.xml .well-known/security.txt assets/css/site.css assets/js/language.js; do
  test -s "_site/$file" || { echo "Missing build output: $file" >&2; exit 1; }
done
rm -f _site/CNAME
cp _cloudflare/_headers _site/_headers
