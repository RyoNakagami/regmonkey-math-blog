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

## Build

```bash
quarto preview        # ローカルプレビュー (port 4212)
quarto render         # 全体ビルド → _site/
```

実行エンジンは knitr（`engine: knitr`）．`freeze: auto` のため，全体レンダリングは `_freeze/` のキャッシュを使い，コードの再実行は記事を単体レンダリングしたときだけ走ります．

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

- `regmonkey_glossary_generator` — `.glossary-container` ブロックを用語集 `<dl>` に変換（filter）
- `reveal_vspace` — `{{< reveal_vspace >}}` / `{{< reveal_hspace >}}` shortcode
- `pseudocode` / `custom-numbered-blocks` ほか
