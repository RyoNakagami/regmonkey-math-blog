import Mathlib

open Filter Topology
open scoped Nat

namespace RegmonkeyMath


/-- 任意の実数 `a` に対して `aⁿ/n!` は `0` に収束する（等比評価による直接証明）． -/
theorem my_tendsto_pow_div_factorial_atTop1 (a : ℝ) :
    Tendsto (fun n ↦ a ^ n / n ! : ℕ → ℝ) atTop (𝓝 0) := by
  -- 閾値 N: 2|a| ≤ N となる自然数を取る
  obtain ⟨N, hN⟩ : ∃ N : ℕ, 2 * |a| ≤ (N : ℝ) := ⟨⌈2 * |a|⌉₊, Nat.le_ceil _⟩
  -- Step 1: n ≥ N ならば |x_{n+1}| ≤ (1/2)|x_n|
  have hstep : ∀ n, N ≤ n →
      |a ^ (n + 1) / ((n + 1)! : ℝ)| ≤ 1 / 2 * |a ^ n / (n ! : ℝ)| := by
    intro n hn
    have h2a : 2 * |a| ≤ (n : ℝ) + 1 := by
      have h₂ : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
      linarith
    have hfac : ((n + 1)! : ℝ) = ((n : ℝ) + 1) * n ! := by
      rw [Nat.factorial_succ]; push_cast; ring
    have hn1 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
    calc |a ^ (n + 1) / ((n + 1)! : ℝ)|
        = |a| / ((n : ℝ) + 1) * (|a| ^ n / n !) := by
          rw [abs_div, abs_pow, Nat.abs_cast, hfac, pow_succ]
          field_simp
      _ ≤ 1 / 2 * (|a| ^ n / n !) := by
          have h : |a| / ((n : ℝ) + 1) ≤ 1 / 2 := by
            rw [div_le_iff₀ hn1]; linarith
          exact mul_le_mul_of_nonneg_right h (by positivity)
      _ = 1 / 2 * |a ^ n / (n ! : ℝ)| := by
          rw [abs_div, abs_pow, Nat.abs_cast]
  -- Step 2: k についての帰納法で |x_{N+k}| ≤ (1/2)^k * |x_N|
  have hgeo : ∀ k : ℕ,
      |a ^ (N + k) / ((N + k)! : ℝ)| ≤ (1 / 2) ^ k * |a ^ N / (N ! : ℝ)| := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      calc |a ^ (N + (k + 1)) / ((N + (k + 1))! : ℝ)|
          = |a ^ (N + k + 1) / ((N + k + 1)! : ℝ)| := by rw [← add_assoc]
        _ ≤ 1 / 2 * |a ^ (N + k) / ((N + k)! : ℝ)| :=
            hstep (N + k) (Nat.le_add_right N k)
        _ ≤ 1 / 2 * ((1 / 2) ^ k * |a ^ N / (N ! : ℝ)|) :=
            mul_le_mul_of_nonneg_left ih (by norm_num)
        _ = (1 / 2) ^ (k + 1) * |a ^ N / (N ! : ℝ)| := by ring
  -- Step 3: 上界 (1/2)^k * |x_N| は 0 に収束
  have hbound : Tendsto (fun k : ℕ ↦ (1 / 2 : ℝ) ^ k * |a ^ N / (N ! : ℝ)|)
      atTop (𝓝 0) := by
    have hhalf : Tendsto (fun k : ℕ ↦ (1 / 2 : ℝ) ^ k) atTop (𝓝 0) :=
      tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
    simpa using hhalf.mul_const _
  -- Step 4: はさみうちで x_{N+k} → 0 (k → ∞)
  have hshift : Tendsto (fun k ↦ a ^ (N + k) / ((N + k)! : ℝ)) atTop (𝓝 0) := by
    refine squeeze_zero_norm (fun k ↦ ?_) hbound
    rw [Real.norm_eq_abs]
    exact hgeo k
  -- Step 5: 添字シフトを外して x_n → 0 (n → ∞)
  have hshift' : Tendsto (fun k ↦ a ^ (k + N) / ((k + N)! : ℝ)) atTop (𝓝 0) := by
    simpa [add_comm] using hshift
  exact (tendsto_add_atTop_iff_nat N).mp hshift'

end RegmonkeyMath
