# _lean — ブログ用 Lean 4 プロジェクト

[regmonkey math blog](https://ryonakagami.github.io/regmonkey-math-blog) の記事で扱う
Lean 4 / mathlib のコードを管理するプロジェクト．
ディレクトリ名が `_` 始まりのため，Quarto のレンダリング対象からは自動的に除外される．

## 構成

```text
_lean/
├── lakefile.toml        # パッケージ定義（mathlib v4.32.2 依存）
├── lean-toolchain       # leanprover/lean4:v4.32.2
├── RegmonkeyMath.lean   # ライブラリのルートモジュール（import の集約）
└── RegmonkeyMath/       # 記事ごとの Lean コードを置く
    └── Basic.lean       # サンプルモジュール
```

新しい記事用のコードは `RegmonkeyMath/<トピック名>.lean` として追加し，
`RegmonkeyMath.lean` に `import RegmonkeyMath.<トピック名>` を追記する．

> [!WARNING]
> ライブラリ名を `Lean` にしてはいけない（コアの `Lean` パッケージを
> シャドーイングし，mathlib の `cache` 実行ファイル等が `bad import` で壊れる）．

## セットアップ

[elan](https://github.com/leanprover/elan) がインストール済みであること
（toolchain は `lean-toolchain` に従い自動解決される）．

```bash
cd _lean
lake exe cache get   # mathlib のビルド済みキャッシュを取得（初回のみ・数 GB）
lake build           # ライブラリのビルド
```

mathlib をソースからビルドすると数時間かかるため，`cache get` を必ず先に実行する．

## 記事から Lean を実行する

`script/lean-engine.R` が knitr の `lean` エンジンを定義しており，
プロジェクトルートの `.Rprofile` から自動で読み込まれる（記事側の setup チャンクは不要）．
チャンク内のコードは `lake env lean --stdin` でこのワークスペース上で実行されるため，
mathlib や `RegmonkeyMath` の import が使える．

````markdown
---
title: "..."
engine: knitr   # {r} チャンクを含まない記事では必須（省略すると jupyter に誤判定される）
---

```{lean}
#eval 1 + 1
```
````

- チャンクごとに独立した `lean` プロセスが走るため，**チャンク間で状態は共有されない**
- Lean がエラーを返すとレンダリングは失敗する．失敗する証明を意図的に見せたい場合は
  チャンクに `#| error: true` を付ける
- `import Mathlib.*` を含むチャンクは 1 回あたり数十秒かかる（`freeze: auto` で
  変更のない記事はキャッシュされる）

## mathlib の更新

`lakefile.toml` の `rev` と `lean-toolchain` のバージョンを揃えて更新し，

```bash
lake update mathlib
lake exe cache get
lake build
```
