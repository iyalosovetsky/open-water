#!/usr/bin/env bash
# Викладає сторінку на zen4: ~/www/open-water → https://web.ibotz.space/open-water/
# (лише те, що потрібно браузеру: index.html, src/, assets/ з авторами звуків; без media/, render/, tools/)
set -euo pipefail
cd "$(dirname "$0")"
rsync -a --delete index.html LICENSE src assets zen4:www/open-water/ --rsync-path="mkdir -p ~/www/open-water && rsync"
echo "Готово: https://web.ibotz.space/open-water/"
