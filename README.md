# regmonkey math blog

Lean4 を用いた数学ブログ．[Quarto](https://quarto.org/) website として構築し，GitHub Pages で公開しています．

- Site: <https://ryonakagami.github.io/regmonkey-math-blog>

## Requirements

| Tool | 用途 |
| ---- | ---- |
| Quarto (>= 1.10) | サイトのレンダリング |
| R + knitr | 実行エンジン（`{r}` / `{bash}` / `{python}` via reticulate） |
| Python 3.14 + uv | `{python}` チャンク（可視化）．`uv sync` で `.venv` を作成すると `.Rprofile` が reticulate に自動設定 |
| elan / Lean 4 | 記事内 Lean コードの実行（執筆マシンのみ） |
| just | 記事作成・検索用のタスクランナー（`justfile`） |

## Build

```bash
quarto preview        # ローカルプレビュー (port 4212)
quarto render         # 全体ビルド → _site/
```

実行エンジンは knitr（`engine: knitr`）．`freeze: auto` のため，全体レンダリングは `_freeze/` のキャッシュを使い，コードの再実行は記事を単体レンダリングしたときだけ走ります．

## Tasks (just)

```bash
just help                 # レシピ一覧（just help <recipe> で詳細）
just new <slug> [date]    # posts/<date>-<slug>/index.qmd を作成（date 省略時は今日）
just tag-search <pattern> # categories を正規表現で検索（--asc / --desc / -a）
```

## Publish

```bash
quarto publish
```

## Lean setup

- `_lean/` に Lake プロジェクトを置き，記事ごとの Lean ソースを管理する
- バージョン固定は `lean-toolchain`（ツールチェイン）と `lake-manifest.json`（依存）で完結
- 記事からは knitr チャンク経由で `lake env lean` を実行し，`#eval` / `#check` の出力を埋め込む
- 実行結果は freeze にキャッシュされるため，サイト全体の再ビルドに Lean 環境は不要

```bash
cd _lean && lake build   # 全記事の Lean コードがコンパイルに通るか検証
```

単体の Lean ファイルを実行して `#eval` / `#check` の出力を確認する場合:

```bash
cd _lean
lake env lean RegmonkeyMath/SequenceConvergence_20260803.lean
```

## Extensions

- `regmonkey_glossary_generator` — `.glossary-container` ブロックを用語集 `<dl>` に変換（filter）．用語・説明文中の `$...$` などの数式は MathJax で描画
- `reveal_vspace` — `{{< reveal_vspace >}}` / `{{< reveal_hspace >}}` shortcode
- `custom-numbered-blocks` ほか

## Filters

`filters/` の Lua フィルタ（`_quarto.yml` で登録）:

- `crossref-heading-title.lua` — `#def-` / `#thm-` などの cross-reference ブロック先頭の見出し（`##`〜`####`）を `[タイトル]{.def-title}` と同じ表示にする
- `command-block.lua` — `::: {#cmd-xxx .custom_command .blog-custom-border}` を「Command N」付きブロックにし，`@cmd-xxx` で参照できるようにする
- `circle-numbered.lua` — `::: {.circle-numbered}` の ①②③ 番号付きリストで，開始番号と `circle-numbered-style="..."` による番号の装飾を扱う

## Styling utilities

- `::: {#cor-xxx .custom_problem .custom_rule .blog-custom-border}` — Corollary を「Rule N」として表示（`include/custom_section.html`）
- `::: {.paren-list}` — (1) (2) … 形式の番号付きリスト
- `::: {.circle-numbered}` — ①②③ … 形式（太字）の番号付きリスト
- `[STEP 1]{.step-tag}` — 工程タグ
- `.padding-left-05` 〜 `.padding-left-20` / `.code-padding` — 左余白ユーティリティ
- 記事一覧（listing table）は列幅を固定し，狭い画面ではカード表示に切り替わる

VS Code のスニペット（`.vscode/custom.code-snippets`）に `def` / `thm` / `rule` / `command` などのブロックを用意しています．
