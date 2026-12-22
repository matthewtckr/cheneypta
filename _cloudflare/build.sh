#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
export BUNDLE_GEMFILE="$PWD/_cloudflare/Gemfile"
bundle install --jobs 4
JEKYLL_ENV=production bundle exec jekyll build
for file in index.html 404.html sitemap.xml .well-known/security.txt assets/css/site.css assets/js/language.js; do
  test -s "_site/$file" || { echo "Missing build output: $file" >&2; exit 1; }
done

# Log the generated files without adding a manifest to the public site.
ruby -rdigest/sha2 - <<'RUBY'
Dir.chdir("_site") do
  files = Dir.glob("**/*", File::FNM_DOTMATCH).select { |path| File.file?(path) }.sort
  total = 0
  puts "Static asset inventory (SHA-256  bytes  path)"
  files.each do |path|
    size = File.size(path)
    total += size
    puts "#{Digest::SHA256.file(path).hexdigest}  #{size}  #{path.inspect}"
  end
  puts "Static asset total: #{files.length} files, #{total} bytes"
end
RUBY
