#!/usr/bin/env bash
# Publish index.html at https://ianmiell.com/litcrit/. Run with sudo; rerun after editing the page.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
site=/etc/nginx/sites-available/ianmiell.com
snippet=/etc/nginx/snippets/litcrit.conf
include_line='    include snippets/litcrit.conf;'

install -d -m 755 /var/www/litcrit
install -m 644 "$here/../index.html" /var/www/litcrit/index.html
install -m 644 "$here/litcrit.conf" "$snippet"

if ! grep -qF 'include snippets/litcrit.conf;' "$site"; then
    cp -p "$site" "$site.bak-litcrit"
    # add it after the people map include, before the WordPress catch-all
    sed -i "/include snippets\/people-3d.conf;/a\\
\\
    ## critical theory reading list (~/git/ianmiell/critical-theory-reading-list)\\
$include_line" "$site"
fi

if nginx -t; then
    systemctl reload nginx
    echo "Live at https://ianmiell.com/litcrit/"
else
    echo "nginx -t failed; restoring $site" >&2
    [ -f "$site.bak-litcrit" ] && cp -p "$site.bak-litcrit" "$site"
    exit 1
fi
