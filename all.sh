#!/bin/sh
# サブモジュールの作品をビルドして public/ に配置する
set -eu
cd "$(dirname "$0")"

git submodule update --init

# PDF-Writer
cd PDF-Writer
npm install
cd src/lsp-worker/antlr/
docker-compose run antlr4-builder
cd -
npm run build
cd ..
# 既存のコピーを消してから置き換える（古いハッシュ付きアセットが残らないように）
rm -rf public/pdf-writer
cp -r PDF-Writer/dist/pdf-writer public/pdf-writer

# cpu-showcase
cd cpu-showcase
npm install
npm run build
cd ..
# コピー先が残っていると public/cpu-showcase/public/ に入れ子でコピーされるため先に消す
rm -rf public/cpu-showcase
cp -r cpu-showcase/public public/cpu-showcase
