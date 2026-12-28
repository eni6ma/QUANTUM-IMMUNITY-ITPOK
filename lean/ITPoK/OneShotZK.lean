import ITPoK.FieldSetup
import ITPoK.ManyToOne

/-!
  ITPoK.OneShotZK
  ===============
  Formalizes:
  - Theorem 1 (Triangular Bijection Ψ_w^{1S}):
      (u_*, μ_*, μ_z) ↦ (U, V, τ) = (μ_* + S_0, u_* + S_1, μ_z)
    with explicit inverse, proving unconditional secrecy independent of `Deriveχ` internals.
  - Honest completeness of the gate closing identity:
      K_a * K_b - K_c * Δ = A_0 + A_1 * Δ   whenever v_a * v_b = v_c.
  - Witness-free simulator algebraic acceptance:
      fg = W(Δ) - (U + V * Δ) = 0  and  ds = (K_z - target * Δ) - τ = 0.
-/

namespace ITPoK

section OneShotZK
variable {F : Type} [CommRing F]

/-- Closing triangular map Ψ_w^{1S}(u_*, μ_*, μ_z) = (μ_* + S_0, u_* + S_1, μ_z). -/
def psi1S (S0 S1 uStar muStar muZ : F) : F × F × F :=
  (CommRing.add muStar S0, CommRing.add uStar S1, muZ)

/-- Explicit inverse (Ψ_w^{1S})⁻¹(U, V, τ) = (V - S_1, U - S_0, τ). -/
def psi1SInv (S0 S1 U V tau : F) : F × F × F :=
  (CommRing.sub V S1, CommRing.sub U S0, tau)

/-- Theorem 1 (Left Inverse): (Ψ_w^{1S})⁻¹ (Ψ_w^{1S} (u_*, μ_*, μ_z)) = (u_*, μ_*, μ_z). -/
theorem psi1S_left_inv (S0 S1 uStar muStar muZ : F) :
    let (U, V, tau) := psi1S S0 S1 uStar muStar muZ
    psi1SInv S0 S1 U V tau = (uStar, muStar, muZ) := by
  simp [psi1S, psi1SInv]

/-- Theorem 1 (Right Inverse): Ψ_w^{1S} ((Ψ_w^{1S})⁻¹ (U, V, τ)) = (U, V, τ). -/
theorem psi1S_right_inv (S0 S1 U V tau : F) :
    let (uStar, muStar, muZ) := psi1SInv S0 S1 U V tau
    psi1S S0 S1 uStar muStar muZ = (U, V, tau) := by
  simp [psi1S, psi1SInv]

/-- Multiplication-gate polynomial expansion (Eq. 4 & Eq. 6):
    With K_x = μ_x + v_x * Δ, expanding B = K_a * K_b - K_c * Δ yields:
      B = (μ_a * μ_b) + (v_a * μ_b + v_b * μ_a - μ_c) * Δ + (v_a * v_b - v_c) * Δ^2. -/
theorem mul_gate_expansion (muA vA muB vB muC vC delta : F) :
    let Ka := CommRing.add muA (CommRing.mul vA delta)
    let Kb := CommRing.add muB (CommRing.mul vB delta)
    let Kc := CommRing.add muC (CommRing.mul vC delta)
    let A0 := CommRing.mul muA muB
    let A1 := CommRing.sub (CommRing.add (CommRing.mul vA muB) (CommRing.mul vB muA)) muC
    let err := CommRing.sub (CommRing.mul vA vB) vC
    let d2 := CommRing.mul delta delta
    CommRing.sub (CommRing.mul Ka Kb) (CommRing.mul Kc delta) =
      CommRing.add (CommRing.add A0 (CommRing.mul A1 delta)) (CommRing.mul err d2) := by
  dsimp only
  rw [CommRing.left_distrib, right_distrib, right_distrib, right_distrib,
      sub_mul, right_distrib, sub_mul]
  simp only [CommRing.sub_eq_add_neg, CommRing.mul_assoc]
  have neg_add : ∀ x y : F,
      CommRing.neg (CommRing.add x y) = CommRing.add (CommRing.neg x) (CommRing.neg y) := by
    intro x y
    have hz : CommRing.add (CommRing.add x y) (CommRing.add (CommRing.neg x) (CommRing.neg y)) =
              CommRing.zero := by
      rw [CommRing.add_assoc, ← CommRing.add_assoc y (CommRing.neg x),
          CommRing.add_comm y (CommRing.neg x), CommRing.add_assoc (CommRing.neg x),
          CommRing.add_neg, CommRing.add_zero, CommRing.add_neg]
    have h2 := congrArg (fun z => CommRing.add (CommRing.neg (CommRing.add x y)) z) hz
    rw [← CommRing.add_assoc, neg_add_cancel, CommRing.zero_add, CommRing.add_zero] at h2
    exact h2.symm
  have t1 : CommRing.mul vA (CommRing.mul delta muB) = CommRing.mul vA (CommRing.mul muB delta) := by
    rw [CommRing.mul_comm delta muB]
  have t2 : CommRing.mul muA (CommRing.mul vB delta) = CommRing.mul vB (CommRing.mul muA delta) := by
    rw [← CommRing.mul_assoc muA vB delta, CommRing.mul_comm muA vB, CommRing.mul_assoc]
  have t3 : CommRing.mul vA (CommRing.mul delta (CommRing.mul vB delta)) =
            CommRing.mul vA (CommRing.mul vB (CommRing.mul delta delta)) := by
    rw [← CommRing.mul_assoc delta vB delta, CommRing.mul_comm delta vB, CommRing.mul_assoc]
  rw [t1, t2, t3, neg_add]
  have rearrange : ∀ a b c d e f : F,
      CommRing.add (CommRing.add (CommRing.add a b) (CommRing.add c d)) (CommRing.add e f) =
      CommRing.add (CommRing.add a (CommRing.add (CommRing.add b c) e)) (CommRing.add d f) := by
    intro a b c d e f
    have hswap : ∀ x y z : F,
        CommRing.add x (CommRing.add y z) = CommRing.add y (CommRing.add x z) := by
      intro x y z
      rw [← CommRing.add_assoc, CommRing.add_comm x y, CommRing.add_assoc]
    rw [CommRing.add_assoc (CommRing.add a b) (CommRing.add c d) (CommRing.add e f)]
    rw [CommRing.add_assoc a b]
    rw [CommRing.add_assoc c d]
    rw [hswap d e f]
    rw [← CommRing.add_assoc c e (CommRing.add d f)]
    rw [← CommRing.add_assoc b (CommRing.add c e) (CommRing.add d f)]
    rw [← CommRing.add_assoc b c e]
    rw [← CommRing.add_assoc a (CommRing.add (CommRing.add b c) e) (CommRing.add d f)]
  exact rearrange _ _ _ _ _ _

/-- Witness-free simulator algebraic acceptance (Algorithm 4 / Theorem 1):
    For ANY `W(Δ), K_z, target, Δ` and ANY chosen slope `V`, setting
      U   := W(Δ) - V * Δ
      tau := K_z - target * Δ
    guarantees `fg = 0` and `ds = 0` identically. -/
theorem simulator_always_accepts (wDelta kz target delta V : F) :
    let U := CommRing.sub wDelta (CommRing.mul V delta)
    let tau := CommRing.sub kz (CommRing.mul target delta)
    CommRing.sub wDelta (CommRing.add U (CommRing.mul V delta)) = CommRing.zero ∧
    CommRing.sub (CommRing.sub kz (CommRing.mul target delta)) tau = CommRing.zero := by
  dsimp only
  constructor
  · rw [add_sub_cancel, sub_self]
  · rw [sub_self]

end OneShotZK

end ITPoK
