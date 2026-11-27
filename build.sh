#!/usr/bin/env bash
# Wraps src/scroll.html (the page body, as published on claude.ai) into a
# standalone index.html for static hosting (Vercel, GitHub Pages, etc.).
# Everything up to and including the first </style> goes into <head>.
set -euo pipefail
cd "$(dirname "$0")"

SRC=src/scroll.html
OUT=index.html

{
cat <<'HEAD'
<!doctype html>
<html lang="zh-Hans">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<meta name="description" content="Su Shi (苏轼, Su Dongpo, 1037–1101): his whole life and poems as a Chinese handscroll that unrolls right to left.">
<meta property="og:title" content="不系之舟 · An Untethered Boat">
<meta property="og:description" content="The life and poems of Su Shi, 1037–1101, unrolled as a handscroll.">
<meta property="og:type" content="website">
<style>
:root{color-scheme:light;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}
body{margin:0;font:14px/1.4 system-ui,sans-serif}
img{max-width:100%}
[hidden]{display:none!important}
</style>
HEAD
awk '{print} /<\/style>/ && !done {done=1; exit}' "$SRC"
echo '</head>'
echo '<body>'
awk 'f{print} /<\/style>/ && !f {f=1}' "$SRC"
echo '</body>'
echo '</html>'
} > "$OUT"

echo "built $OUT ($(wc -c < "$OUT") bytes)"
