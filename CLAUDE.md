# CLAUDE.md

個人ポートフォリオサイト（React 19 + TypeScript 6 + Vite 8 + Tailwind CSS v4）。GitHub Pages で `pages` ブランチから配信している。

## コマンド

- `npm run dev`: 開発サーバー
- `npm run build`: `tsc -b && vite build`。型エラーがあると失敗する
- `npm run lint`: ESLint
- `./all.sh`: サブモジュール (PDF-Writer, cpu-showcase, COMET-II-X) をビルドして `public/` にコピーする。npm install、docker-compose、Haxe のビルドを実行するので時間がかかる
- `./test.sh`: `dist/` を python の http.server で配信
- `./deploy.sh`: `git subtree push --prefix dist origin pages`。公開操作なので、ユーザーに確認せずに実行しない

## 構成と注意点

- `src/App.tsx` が `src/sections/*` を縦に並べるだけの1ページ構成。ルーティングはない。
- 文言はすべて日本語。UI テキストを変えるときは既存のくだけた口調に合わせる。
- `public/pdf-writer/`、`public/cpu-showcase/`、`public/comet-ii-x/` は `all.sh` が生成するビルド成果物。手で編集しない。直すなら各サブモジュールのリポジトリ側で直す。
- COMET-II-X は `stage1` タグに固定している。サイト内のサブパスで配信するための base（`/comet-ii-x/`）は、サブモジュール側の設定を変えずに `all.sh` から `vite build --base` で渡している。
- TypeScript は typescript-eslint の対応範囲（`<6.1.0`）に合わせて 6.0 系に留めている。
- `dist/` は GitHub Pages 用にあえてコミットしている（`.gitignore` 参照）。ソースを変更したら `npm run build` して `dist/` も一緒にコミットする。
- `src/sections/Portfolio.tsx` は `'/cpu-showcase/index.html?url'` のように `public/` 内のファイルを import している。`public/` にファイルがないとビルドが通らない。
- Tailwind は v4 だが、設定はまだ `tailwind.config.js` にあり、`src/index.css` から `@config` で読み込んでいる。カスタムカラー（`sky-blue`, `portage`, `lavender`, `lavender-rose`, `french-lilac`）はそこで定義している。
- スキルのアイコンは `devicon` パッケージの SVG を直接 import している。
- `src/sections/SkillGraph.tsx` と `src/debug.ts` は現在どこからも使われていない。
