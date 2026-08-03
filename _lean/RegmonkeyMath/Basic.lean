/-!
# RegmonkeyMath.Basic

ブログ記事から参照する Lean 4 コードのサンプルモジュール．
記事ごとにモジュールを追加する場合は `RegmonkeyMath/` 以下に配置し，
`RegmonkeyMath.lean` に import を追記する．
-/

namespace RegmonkeyMath

/-- 動作確認用のサンプル定理：自然数の加法の可換性 -/
theorem sample_add_comm (a b : Nat) : a + b = b + a :=
  Nat.add_comm a b

end RegmonkeyMath
