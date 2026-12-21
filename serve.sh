#!/usr/bin/env bash
# Локальный запуск сайта: http://127.0.0.1:4000
# RUBYOPT подгружает заглушку tainted?/untaint — liquid 4.0.3 (из github-pages)
# вызывает эти методы, а Ruby 3.2+ их убрал.
#
#   ./serve.sh                  — сервер с livereload
#   JEKYLL_CMD=build ./serve.sh — разовая сборка в _site
cd "$(dirname "$0")" || exit 1

CMD="${JEKYLL_CMD:-serve}"
if [ "$CMD" = serve ]; then
  set -- --livereload "$@"
fi
exec env RUBYOPT="-r$PWD/_plugins/ruby_compat.rb" bundle exec jekyll "$CMD" "$@"
