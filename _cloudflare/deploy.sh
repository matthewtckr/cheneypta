#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
test -s _site/index.html
npx --yes wrangler@4.176.2 deploy --config _cloudflare/wrangler.jsonc
