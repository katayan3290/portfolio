#!/bin/sh

# 1. build フォルダからプロジェクトのルート (eleventy-sample) に移動
cd "$(dirname "$0")/.."

# 2. 残存プロセスの終了とキャッシュ削除
lsof -ti:8080 | xargs kill -9 2>/dev/null || true
rm -rf _site .eleventy-cache

# 3. 開発サーバー起動
CHOKIDAR_USEPOLLING=true npx @11ty/eleventy --serve --port=8080
