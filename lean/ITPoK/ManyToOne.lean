import ITPoK.FieldSetup

/-!
  ITPoK.ManyToOne
  ===============
  Formalizes:
  - Eq. 2: One-time-pad wire offset `d_j = v_j - u_j` (bijection for fixed `v_j`).
  - Eq. 5: Silent wire joining `K_j = k_j + d_j * Δ = μ_j + v_j * Δ` (zero witness recovery).
  - Lemma 3: Post-join Q-to-1 indeterminacy (`K_j = μ̃_j + ṽ_j * Δ` has a unique `μ̃_j` for every `ṽ_j`).
  - Linear gate preservation under silent joining.
-/

namespace ITPoK

section ManyToOne
variable {F : Type} [CommRing F]

/-- Eq. 2: One-time-pad wire offset encoding `d = v - u`. -/
def offsetEncode (v u : F) : F := CommRing.sub v u

/-- Inverse recovery of slope from offset and witness: `u = v - d`. -/
def offsetDecodeSlope (v d : F) : F := CommRing.sub v d

theorem offset_bijection_left (v u : F) :
    offsetDecodeSlope v (offsetEncode v u) = u := by
  unfold offsetDecodeSlope offsetEncode
  have hcancel : CommRing.add (CommRing.sub v (CommRing.sub v u)) (CommRing.sub v u) = v :=
    add_sub_cancel v (CommRing.sub v u)
  have hrhs : CommRing.add u (CommRing.sub v u) = v := by
    rw [CommRing.add_comm, add_sub_cancel]
  have hstep := congrArg (fun x => CommRing.sub x (CommRing.sub v u)) (hcancel.trans hrhs.symm)
  simpa [sub_add_cancel] using hstep

/-- Eq. 5 (Silent Wire Joining Identity):
    Given `k = μ + u * Δ` and `d = v - u`, the verifier computes `K = k + d * Δ`,
    which equals `μ + v * Δ` identically without isolating `v`. -/
theorem silent_join_identity (u mu v delta : F) :
    let k := CommRing.add mu (CommRing.mul u delta)
    let d := CommRing.sub v u
    CommRing.add k (CommRing.mul d delta) = CommRing.add mu (CommRing.mul v delta) := by
  dsimp only
  rw [sub_mul]
  -- (μ + u*Δ) + (v*Δ - u*Δ) = μ + v*Δ
  rw [CommRing.add_assoc, CommRing.sub_eq_add_neg,
      CommRing.add_comm (CommRing.mul v delta) (CommRing.neg (CommRing.mul u delta)),
      ← CommRing.add_assoc (CommRing.mul u delta), CommRing.add_neg, CommRing.zero_add]

/-- Lemma 3 (Post-Join Witness Indeterminacy):
    Even after computing `K = k + d * Δ`, every candidate witness `ṽ ∈ F` pairs with a
    unique intercept `μ̃ = K - ṽ * Δ` producing the exact same joined residue `K`. -/
theorem post_join_q_to_one (delta K vTilde : F) :
    ∃ muTilde : F,
      CommRing.add muTilde (CommRing.mul vTilde delta) = K ∧
      ∀ y : F, CommRing.add y (CommRing.mul vTilde delta) = K → y = muTilde :=
  unique_intercept_for_slope delta K vTilde

/-- Linear gate preservation under silent joining: addition of joined wires equals
    the joined representation of the summed wire and summed mask. -/
theorem linear_add_preserves_join (muA vA muB vB delta : F) :
    CommRing.add (CommRing.add muA (CommRing.mul vA delta))
                 (CommRing.add muB (CommRing.mul vB delta)) =
    CommRing.add (CommRing.add muA muB)
                 (CommRing.mul (CommRing.add vA vB) delta) := by
  rw [right_distrib]
  rw [CommRing.add_assoc muA, ← CommRing.add_assoc (CommRing.mul vA delta) muB,
      CommRing.add_comm (CommRing.mul vA delta) muB,
      CommRing.add_assoc muB, ← CommRing.add_assoc muA muB]

/-- Linear scalar multiplication preservation under silent joining. -/
theorem linear_scale_preserves_join (c mu v delta : F) :
    CommRing.mul c (CommRing.add mu (CommRing.mul v delta)) =
    CommRing.add (CommRing.mul c mu) (CommRing.mul (CommRing.mul c v) delta) := by
  rw [CommRing.left_distrib, CommRing.mul_assoc]

end ManyToOne

end ITPoK
