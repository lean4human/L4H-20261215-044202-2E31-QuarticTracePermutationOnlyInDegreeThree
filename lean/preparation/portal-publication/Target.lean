import Mathlib

open scoped BigOperators

noncomputable def fk62Trace (K : Type) [Field K] (j : ℕ) : Polynomial K :=
  ∑ i ∈ Finset.range j, (Polynomial.X : Polynomial K) ^ (4 ^ i)

noncomputable def fk62Polynomial (K : Type) [Field K] (e : ℕ) : Polynomial K :=
  fk62Trace K (e - 1) * fk62Trace K e +
    fk62Trace K 2 ^ (4 ^ (e - 2)) * fk62Trace K (e - 1) +
    fk62Trace K e ^ 2

def wishpool_target_prop : Prop :=
  ∀ (K : Type) [Field K] [Fintype K] (e : ℕ),
    2 < e → Fintype.card K = 4 ^ e →
    (Function.Bijective (fk62Polynomial K e).eval ↔ e = 3)
