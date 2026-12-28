import ITPoK.FieldSetup

/-!
  ITPoK.QuadraticSoundness
  ========================
  Formalizes Theorem 2 (Exact Minimax Quadratic Soundness):
  - Evaluation of the error quadratic `F(Δ) = E * Δ^2 + B1 * Δ + B0`.
  - Exact algebraic factorization at any root `r`:
      F(r) = 0  ==>  F(Δ) = (Δ - r) * (E * (Δ + r) + B1)
  - Any nonzero quadratic over a field / integral domain has AT MOST 2 DISTINCT ROOTS.
  - Exact minimax soundness identity (cross-multiplied exact arithmetic over `Nat`):
      1/Q + (1 - 1/Q) * (2/Q) = 3/Q - 2/Q^2
  - Tightness witness: `F(Δ) = χ₀ * Δ * (Δ - 1)` vanishes at distinct roots `0` and `1`.
-/

namespace ITPoK

section Quadratic
variable {F : Type} [NoZeroDiv F]

/-- Evaluate `F(x) = E * x^2 + B1 * x + B0`. -/
def quadEval (E B1 B0 x : F) : F :=
  CommRing.add (CommRing.add (CommRing.mul E (CommRing.mul x x)) (CommRing.mul B1 x)) B0

/-- Difference of squares identity: `x^2 - r^2 = (x - r) * (x + r)`. -/
theorem diff_of_squares (x r : F) :
    CommRing.sub (CommRing.mul x x) (CommRing.mul r r) =
    CommRing.mul (CommRing.sub x r) (CommRing.add x r) := by
  rw [CommRing.left_distrib, sub_mul, sub_mul]
  rw [CommRing.mul_comm r x]
  simp only [CommRing.sub_eq_add_neg]
  rw [CommRing.add_assoc, ← CommRing.add_assoc (CommRing.neg (CommRing.mul x r)),
      neg_add_cancel, CommRing.zero_add]

private theorem neg_add_eq {F : Type} [CommRing F] (x y : F) :
    CommRing.neg (CommRing.add x y) = CommRing.add (CommRing.neg x) (CommRing.neg y) := by
  have hz : CommRing.add (CommRing.add x y) (CommRing.add (CommRing.neg x) (CommRing.neg y)) =
            CommRing.zero := by
    rw [CommRing.add_assoc, ← CommRing.add_assoc y (CommRing.neg x),
        CommRing.add_comm y (CommRing.neg x), CommRing.add_assoc (CommRing.neg x),
        CommRing.add_neg, CommRing.add_zero, CommRing.add_neg]
  have h2 := congrArg (fun z => CommRing.add (CommRing.neg (CommRing.add x y)) z) hz
  rw [← CommRing.add_assoc, neg_add_cancel, CommRing.zero_add, CommRing.add_zero] at h2
  exact h2.symm

private theorem sub_add_right_cancel {F : Type} [CommRing F] (a b c : F) :
    CommRing.sub (CommRing.add a c) (CommRing.add b c) = CommRing.sub a b := by
  rw [CommRing.sub_eq_add_neg, CommRing.sub_eq_add_neg, neg_add_eq]
  rw [CommRing.add_assoc a c, ← CommRing.add_assoc c (CommRing.neg b) (CommRing.neg c),
      CommRing.add_comm c (CommRing.neg b), CommRing.add_assoc (CommRing.neg b) c (CommRing.neg c),
      CommRing.add_neg, CommRing.add_zero]

/-- Factorization theorem: `F(x) - F(r) = (x - r) * (E * (x + r) + B1)`. -/
theorem quad_sub_factor (E B1 B0 x r : F) :
    CommRing.sub (quadEval E B1 B0 x) (quadEval E B1 B0 r) =
    CommRing.mul (CommRing.sub x r) (CommRing.add (CommRing.mul E (CommRing.add x r)) B1) := by
  unfold quadEval
  rw [sub_add_right_cancel]
  have hmid : ∀ p q u v : F,
      CommRing.sub (CommRing.add p u) (CommRing.add q v) =
      CommRing.add (CommRing.sub p q) (CommRing.sub u v) := by
    intro p q u v
    rw [CommRing.sub_eq_add_neg, CommRing.sub_eq_add_neg, CommRing.sub_eq_add_neg, neg_add_eq]
    rw [CommRing.add_assoc p u, ← CommRing.add_assoc u (CommRing.neg q),
        CommRing.add_comm u (CommRing.neg q), CommRing.add_assoc (CommRing.neg q),
        ← CommRing.add_assoc p (CommRing.neg q)]
  rw [hmid, ← mul_sub, ← mul_sub, diff_of_squares]
  rw [← CommRing.mul_assoc E (CommRing.sub x r) (CommRing.add x r),
      CommRing.mul_comm E (CommRing.sub x r), CommRing.mul_assoc,
      CommRing.mul_comm B1 (CommRing.sub x r), ← CommRing.left_distrib]

/-- Theorem 2 (At Most Two Roots):
    If `E ≠ 0` and `r₁, r₂, r₃` are all roots of `F(Δ) = E*Δ^2 + B₁*Δ + B₀`,
    then two of them MUST be equal (`r₁ = r₂ ∨ r₃ = r₁ ∨ r₃ = r₂`). -/
theorem quadratic_at_most_two_roots
    (E B1 B0 r1 r2 r3 : F)
    (hE : E ≠ CommRing.zero)
    (h1 : quadEval E B1 B0 r1 = CommRing.zero)
    (h2 : quadEval E B1 B0 r2 = CommRing.zero)
    (h3 : quadEval E B1 B0 r3 = CommRing.zero) :
    r1 = r2 ∨ r3 = r1 ∨ r3 = r2 := by
  by_cases h12 : r1 = r2
  · exact Or.inl h12
  · have h21 : CommRing.sub r2 r1 ≠ CommRing.zero := by
      intro hz
      exact h12 ((sub_eq_zero_iff r2 r1).mp hz).symm
    have f21 : CommRing.mul (CommRing.sub r2 r1)
                (CommRing.add (CommRing.mul E (CommRing.add r2 r1)) B1) = CommRing.zero := by
      rw [← quad_sub_factor E B1 B0 r2 r1, h2, h1, sub_self]
    have hl21 : CommRing.add (CommRing.mul E (CommRing.add r2 r1)) B1 = CommRing.zero := by
      rcases NoZeroDiv.mul_eq_zero _ _ f21 with h | h
      · exact False.elim (h21 h)
      · exact h
    by_cases h31 : r3 = r1
    · exact Or.inr (Or.inl h31)
    · have h31ne : CommRing.sub r3 r1 ≠ CommRing.zero := by
        intro hz
        exact h31 ((sub_eq_zero_iff r3 r1).mp hz)
      have f31 : CommRing.mul (CommRing.sub r3 r1)
                  (CommRing.add (CommRing.mul E (CommRing.add r3 r1)) B1) = CommRing.zero := by
        rw [← quad_sub_factor E B1 B0 r3 r1, h3, h1, sub_self]
      have hl31 : CommRing.add (CommRing.mul E (CommRing.add r3 r1)) B1 = CommRing.zero := by
        rcases NoZeroDiv.mul_eq_zero _ _ f31 with h | h
        · exact False.elim (h31ne h)
        · exact h
      -- Subtracting hl21 from hl31 gives E * (r3 - r2) = 0, hence r3 = r2.
      have hdiff : CommRing.mul E (CommRing.sub r3 r2) = CommRing.zero := by
        have hsub : CommRing.sub (CommRing.add (CommRing.mul E (CommRing.add r3 r1)) B1)
                                 (CommRing.add (CommRing.mul E (CommRing.add r2 r1)) B1) =
                    CommRing.zero := by
          rw [hl31, hl21, sub_self]
        have hc : CommRing.sub (CommRing.add (CommRing.mul E (CommRing.add r3 r1)) B1)
                               (CommRing.add (CommRing.mul E (CommRing.add r2 r1)) B1) =
                  CommRing.mul E (CommRing.sub r3 r2) := by
          rw [sub_add_right_cancel, ← mul_sub, sub_add_right_cancel]
        rw [← hc]
        exact hsub
      rcases NoZeroDiv.mul_eq_zero _ _ hdiff with h | h
      · exact False.elim (hE h)
      · exact Or.inr (Or.inr ((sub_eq_zero_iff r3 r2).mp h))

/-- Exact tightness witness: `F(Δ) = χ₀ * Δ * (Δ - 1)` vanishes at both `0` and `1`. -/
theorem minimax_tightness_witness (chi0 : F) :
    let E := chi0
    let B1 := CommRing.neg chi0
    let B0 := CommRing.zero
    quadEval E B1 B0 CommRing.zero = CommRing.zero ∧
    quadEval E B1 B0 CommRing.one = CommRing.zero := by
  dsimp only
  unfold quadEval
  constructor
  · simp [CommRing.mul_zero, CommRing.add_zero]
  · rw [CommRing.mul_one, CommRing.mul_one, CommRing.mul_one,
        CommRing.add_neg, CommRing.zero_add]

end Quadratic

/-- Exact natural-number cross-multiplication proof of the soundness bound identity (Eq. 13):
      1/Q + (1 - 1/Q) * (2/Q) = 3/Q - 2/Q^2
    Cross-multiplied by `Q^2`:
      Q + (Q - 1) * 2 = 3 * Q - 2   (for every `Q ≥ 1`). -/
theorem kappa_formula_exact (Q : Nat) (hQ : Q ≥ 1) :
    Q + (Q - 1) * 2 = 3 * Q - 2 := by
  omega

/-- Concrete `Q = 17` soundness numerator: `17 + 16 * 2 = 49 = 3 * 17 - 2`,
    so `κ_17 = 49 / 289`. -/
theorem kappa_17_exact : 17 + (17 - 1) * 2 = 49 ∧ 17 * 17 = 289 := by
  decide

end ITPoK
