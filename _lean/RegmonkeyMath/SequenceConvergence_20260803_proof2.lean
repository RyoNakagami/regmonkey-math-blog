import Mathlib

/-!
# RegmonkeyMath.SequenceConvergence

記事「$a^n/n!$ は収束するか？」（`posts/2026-08-03-sequence-convergence`）の Lean 証明．

任意の実数 `a` に対して `a ^ n / n !` が `0` に収束することを，記事と同じ
「比 `|x_{n+1}/x_n|` が最終的に `1/2` 以下」の議論で示す．
Mathlib には同じ事実が `FloorSemiring.tendsto_pow_div_factorial_atTop` として登録されている．
-/

open Filter Topology
open scoped Nat

namespace RegmonkeyMath

/-- 任意の実数 `a` に対して `aⁿ/n!` は `0` に収束する． -/
theorem my_tendsto_pow_div_factorial_atTop2 (a : ℝ) :
    Tendsto (fun n ↦ a ^ n / n ! : ℕ → ℝ) atTop (𝓝 0) := by
  -- Step 1: n ≥ ⌈2|a|⌉ ならば |x_{n+1}| ≤ (1/2)|x_n|
  have hratio : ∀ᶠ n in atTop,
      ‖a ^ (n + 1) / ((n + 1)! : ℝ)‖ ≤ 1 / 2 * ‖a ^ n / (n ! : ℝ)‖ := by
    filter_upwards [eventually_ge_atTop ⌈2 * |a|⌉₊] with n hn
    -- n ≥ ⌈2|a|⌉ から 2|a| ≤ n + 1 を取り出す
    have h2a : 2 * |a| ≤ (n : ℝ) + 1 := by
      have h₁ : 2 * |a| ≤ (⌈2 * |a|⌉₊ : ℝ) := Nat.le_ceil _
      have h₂ : ((⌈2 * |a|⌉₊ : ℕ) : ℝ) ≤ n := by exact_mod_cast hn
      linarith
    --- (n+1)! = (n+1)n!
    have hfac : ((n + 1)! : ℝ) = ((n : ℝ) + 1) * n ! := by
      rw [Nat.factorial_succ]; push_cast; ring
    --- 分母 n+1 が正であること
    have hn1 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
    rw [Real.norm_eq_abs, Real.norm_eq_abs]
    calc |a ^ (n + 1) / ((n + 1)! : ℝ)|
        = |a| / ((n : ℝ) + 1) * (|a| ^ n / n !) := by
          rw [abs_div, abs_pow, Nat.abs_cast, hfac, pow_succ]
          field_simp
      _ ≤ 1 / 2 * (|a| ^ n / n !) := by
          have h : |a| / ((n : ℝ) + 1) ≤ 1 / 2 := by
            rw [div_le_iff₀ hn1]
            linarith
          exact mul_le_mul_of_nonneg_right h (by positivity)
      _ = 1 / 2 * |a ^ n / (n ! : ℝ)| := by
          rw [abs_div, abs_pow, Nat.abs_cast]
  -- Step 2: 比判定法により級数 Σ aⁿ/n! は収束する
  have hsum : Summable (fun n ↦ a ^ n / n ! : ℕ → ℝ) :=
    summable_of_ratio_norm_eventually_le (by norm_num) hratio
  -- Step 3: 収束級数の一般項は 0 に収束する
  exact hsum.tendsto_atTop_zero

end RegmonkeyMath
