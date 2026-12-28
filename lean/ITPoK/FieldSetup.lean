/-!
  ITPoK.FieldSetup
  ================
  Machine-checked formalization of the Split-Custody Affine Setup Bijection (Eq. 1 & Lemma 1):
    k_j = μ_j + u_j * Δ

  We define a minimal self-contained `CommRing` and `IntegralField` interface in pure Lean 4
  so the entire library builds in seconds with zero external dependencies and zero `sorry`s.
-/

namespace ITPoK

/-- Minimal commutative ring structure over a carrier type `F`. -/
class CommRing (F : Type) where
  zero : F
  one : F
  add : F → F → F
  sub : F → F → F
  mul : F → F → F
  neg : F → F
  add_comm : ∀ a b, add a b = add b a
  add_assoc : ∀ a b c, add (add a b) c = add a (add b c)
  add_zero : ∀ a, add a zero = a
  zero_add : ∀ a, add zero a = a
  sub_eq_add_neg : ∀ a b, sub a b = add a (neg b)
  add_neg : ∀ a, add a (neg a) = zero
  mul_comm : ∀ a b, mul a b = mul b a
  mul_assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  mul_one : ∀ a, mul a one = a
  one_mul : ∀ a, mul one a = a
  mul_zero : ∀ a, mul a zero = zero
  left_distrib : ∀ a b c, mul a (add b c) = add (mul a b) (mul a c)

/-- Minimal integral domain / field property: zero products imply a zero factor. -/
class NoZeroDiv (F : Type) extends CommRing F where
  mul_eq_zero : ∀ a b : F, mul a b = zero → a = zero ∨ b = zero

section AlgebraicLemmas
variable {F : Type} [CommRing F]

@[simp] theorem add_sub_cancel (a b : F) :
    CommRing.add (CommRing.sub a b) b = a := by
  rw [CommRing.sub_eq_add_neg, CommRing.add_assoc, CommRing.add_comm (CommRing.neg b) b,
      CommRing.add_neg, CommRing.add_zero]

@[simp] theorem sub_add_cancel (a b : F) :
    CommRing.sub (CommRing.add a b) b = a := by
  rw [CommRing.sub_eq_add_neg, CommRing.add_assoc, CommRing.add_neg, CommRing.add_zero]

theorem neg_add_cancel (a : F) :
    CommRing.add (CommRing.neg a) a = CommRing.zero := by
  rw [CommRing.add_comm, CommRing.add_neg]

theorem sub_self (a : F) :
    CommRing.sub a a = CommRing.zero := by
  rw [CommRing.sub_eq_add_neg, CommRing.add_neg]

theorem right_distrib (a b c : F) :
    CommRing.mul (CommRing.add a b) c = CommRing.add (CommRing.mul a c) (CommRing.mul b c) := by
  rw [CommRing.mul_comm, CommRing.left_distrib, CommRing.mul_comm c a, CommRing.mul_comm c b]

theorem sub_eq_zero_iff (a b : F) :
    CommRing.sub a b = CommRing.zero ↔ a = b := by
  constructor
  · intro h
    have h1 := congrArg (fun x => CommRing.add x b) h
    simp [add_sub_cancel, CommRing.zero_add] at h1
    exact h1
  · intro h
    rw [h, sub_self]

theorem mul_neg (a b : F) :
    CommRing.mul a (CommRing.neg b) = CommRing.neg (CommRing.mul a b) := by
  have h : CommRing.add (CommRing.mul a b) (CommRing.mul a (CommRing.neg b)) = CommRing.zero := by
    rw [← CommRing.left_distrib, CommRing.add_neg, CommRing.mul_zero]
  have h2 := congrArg (fun x => CommRing.add (CommRing.neg (CommRing.mul a b)) x) h
  rw [← CommRing.add_assoc, neg_add_cancel, CommRing.zero_add, CommRing.add_zero] at h2
  exact h2

theorem mul_sub (a b c : F) :
    CommRing.mul a (CommRing.sub b c) = CommRing.sub (CommRing.mul a b) (CommRing.mul a c) := by
  rw [CommRing.sub_eq_add_neg, CommRing.left_distrib, mul_neg, ← CommRing.sub_eq_add_neg]

theorem sub_mul (a b c : F) :
    CommRing.mul (CommRing.sub a b) c = CommRing.sub (CommRing.mul a c) (CommRing.mul b c) := by
  rw [CommRing.mul_comm, mul_sub, CommRing.mul_comm c a, CommRing.mul_comm c b]

/-- Affine setup map Φ_setup(u, μ, Δ) = (k, u, Δ) with k = μ + u * Δ (Eq. 1). -/
def phiSetup (u mu delta : F) : F × F × F :=
  (CommRing.add mu (CommRing.mul u delta), u, delta)

/-- Explicit inverse Φ_setup⁻¹(k, u, Δ) = (u, k - u * Δ, Δ) (Eq. 12a). -/
def phiSetupInv (k u delta : F) : F × F × F :=
  (u, CommRing.sub k (CommRing.mul u delta), delta)

/-- Theorem (Bijection Left Inverse): Φ_setup⁻¹ (Φ_setup (u, μ, Δ)) = (u, μ, Δ). -/
theorem phiSetup_left_inv (u mu delta : F) :
    let (k, u', d') := phiSetup u mu delta
    phiSetupInv k u' d' = (u, mu, delta) := by
  simp [phiSetup, phiSetupInv]

/-- Theorem (Bijection Right Inverse): Φ_setup (Φ_setup⁻¹ (k, u, Δ)) = (k, u, Δ). -/
theorem phiSetup_right_inv (k u delta : F) :
    let (u', mu', d') := phiSetupInv k u delta
    phiSetup u' mu' d' = (k, u, delta) := by
  simp [phiSetup, phiSetupInv]

/-- Lemma 1 (Exact Fiber Characterization):
    For any fixed verifier share `(Δ, k)` and ANY candidate slope `ū ∈ F`,
    there exists a UNIQUE intercept `μ̄ ∈ F` such that `μ̄ + ū * Δ = k`. -/
theorem unique_intercept_for_slope (delta k uBar : F) :
    ∃ muBar : F,
      CommRing.add muBar (CommRing.mul uBar delta) = k ∧
      ∀ y : F, CommRing.add y (CommRing.mul uBar delta) = k → y = muBar := by
  refine ⟨CommRing.sub k (CommRing.mul uBar delta), ?_, ?_⟩
  · exact add_sub_cancel k (CommRing.mul uBar delta)
  · intro y hy
    have h := congrArg (fun x => CommRing.sub x (CommRing.mul uBar delta)) hy
    simpa [sub_add_cancel] using h

end AlgebraicLemmas

end ITPoK
