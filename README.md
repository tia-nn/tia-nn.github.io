# tia-nn.github.io

個人のポートフォリオサイトです。<https://tia-nn.github.io/>

経歴・スキル・作ったもの・連絡先を1ページにまとめています。作品のうち次の3つは別リポジトリで開発していて、このサイトの中に同梱して公開しています。

| 作品 | 内容 | リポジトリ | 公開パス |
| --- | --- | --- | --- |
| cpu-showcase | CPU 回路シミュレーター（SystemVerilog → Verilator → emscripten） | [tia-nn/cpu-showcase](https://github.com/tia-nn/cpu-showcase) | `/cpu-showcase/` |
| PDF-Writer | テキストで編集する PDF ライブエディタ（Antlr4 + Monaco Editor） | [tia-nn/PDF-Writer](https://github.com/tia-nn/PDF-Writer) | `/pdf-writer/` |
| COMET-II-X | COMET II を拡張した CPU のシミュレータ＆CASL II/X エディタ（Haxe + React） | [tia-nn/COMET-II-X](https://github.com/tia-nn/COMET-II-X) | `/comet-ii-x/` |

## 技術スタック

React 19 / TypeScript 6 / Vite 8 / Tailwind CSS v4 / devicon

## ディレクトリ構成

```
src/
  App.tsx              セクションを並べるだけのレイアウト
  sections/            BusinessCard / Timeline / Skills / Portfolio / Contact / Footer
  components/Link.tsx  共通のリンクスタイル
public/
  cpu-showcase/        サブモジュールのビルド成果物（all.sh が配置）
  pdf-writer/          同上
  comet-ii-x/          同上
PDF-Writer/, cpu-showcase/, COMET-II-X/   git submodule
dist/                  ビルド結果。GitHub Pages 配信用にコミットしている
```

## 開発

```bash
npm install
npm run dev
```

## ビルドとデプロイ

1. サブモジュールの作品をビルドして `public/` に配置します。PDF-Writer の ANTLR パーサ生成に docker-compose を、COMET-II-X のコアのビルドに Haxe（lix）と Task を使います。

   ```bash
   ./all.sh
   ```

2. サイト本体をビルドします（`dist/` に出力）。

   ```bash
   npm run build
   ```

3. ローカルで確認します（<http://localhost:8000>）。

   ```bash
   ./test.sh
   ```

4. `dist/` をコミットしてから、`pages` ブランチへ subtree push します。

   ```bash
   ./deploy.sh
   ```
