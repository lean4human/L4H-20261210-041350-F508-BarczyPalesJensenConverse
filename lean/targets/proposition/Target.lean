import Mathlib

open scoped BigOperators
open Matrix

/-- A finite convex combination in the original interval subtype. -/
private noncomputable def intervalCombination {I : Set ℝ} (hI : Convex ℝ I) {n : ℕ}
    (w : Fin n → ℝ) (hw0 : ∀ i, 0 ≤ w i) (hw1 : ∑ i, w i = 1)
    (x : Fin n → I) : I :=
  ⟨∑ i, w i * (x i : ℝ), by
    simpa only [smul_eq_mul] using hI.sum_mem
      (fun i _ => hw0 i) hw1 (fun i _ => (x i).property)⟩

/-- The arithmetic mean, with membership proved in the original interval. -/
private noncomputable def intervalMean {I : Set ℝ} (hI : Convex ℝ I) {n : ℕ} (hn : 0 < n)
    (x : Fin n → I) : I :=
  intervalCombination hI (fun _ => (n : ℝ)⁻¹)
    (fun _ => inv_nonneg.mpr (Nat.cast_nonneg n))
    (by simp [ne_of_gt hn]) x

/-- An actual matrix row output in the original interval. -/
private noncomputable def intervalRow {I : Set ℝ} (hI : Convex ℝ I) {n : ℕ}
    (P : Matrix (Fin n) (Fin n) ℝ) (hP : P ∈ doublyStochastic ℝ (Fin n))
    (x : Fin n → I) (i : Fin n) : I :=
  intervalCombination hI (P i)
    (fun j => (mem_doublyStochastic_iff_sum.mp hP).1 i j)
    ((mem_doublyStochastic_iff_sum.mp hP).2.1 i) x

/-- Barczy–Páles, Remark 2.2(i), with the inequality from Theorem 2.1(i). -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (hn : 0 < n) (I : Set ℝ), I.Nonempty → IsOpen I →
    ∀ (hI : Convex ℝ I) (f : I → ℝ)
      (P : Matrix (Fin n) (Fin n) ℝ) (hP : P ∈ doublyStochastic ℝ (Fin n)),
      2 ≤ P.rank →
      (∀ x : Fin n → I,
        f (intervalMean hI hn x) ≤ (∑ i, f (intervalRow hI P hP x i)) / n) →
      ∀ u v : I,
        f (intervalMean hI (by norm_num : 0 < 2) ![u, v]) ≤ (f u + f v) / 2
