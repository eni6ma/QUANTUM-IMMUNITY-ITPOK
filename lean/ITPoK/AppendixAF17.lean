/-!
  ITPoK.AppendixAF17
  ==================
  Kernel-verified (`decide`) concrete check of EVERY equation in Appendix A over `F_17`.
  Matches the Rust `itpok-lab` Experiment 1 and `QUANTUM-IMMUNITY-ITPOK-IACR-EPRINT.pdf`
  down to every single integer.
-/

namespace ITPoK.AppendixAF17

abbrev F17 := Nat

def add (a b : F17) : F17 := (a + b) % 17
def sub (a b : F17) : F17 := (a + 17 - (b % 17)) % 17
def mul (a b : F17) : F17 := (a * b) % 17

-- Appendix A parameters
def delta : F17 := 5
def u0 : F17 := 9
def u1 : F17 := 4
def u2 : F17 := 12
def u3 : F17 := 6
def mu0 : F17 := 4
def mu1 : F17 := 2
def mu2 : F17 := 10
def mu3 : F17 := 7

-- Honest witness v = (11, 7, 9) for w_2 = w_0 * w_1, target_0 = 9
def v0 : F17 := 11
def v1 : F17 := 7
def v2 : F17 := 9
def target0 : F17 := 9
def chi0 : F17 := 3

-- Eq. 1: Verifier residues k_j = (μ_j + u_j * Δ) mod 17
def k0 : F17 := add mu0 (mul u0 delta)
def k1 : F17 := add mu1 (mul u1 delta)
def k2 : F17 := add mu2 (mul u2 delta)
def k3 : F17 := add mu3 (mul u3 delta)

-- Eq. 2: Masked offsets d_j = (v_j - u_j) mod 17
def d0 : F17 := sub v0 u0
def d1 : F17 := sub v1 u1
def d2 : F17 := sub v2 u2

-- Eq. 4: Blinded closing summary (U, V, τ_0)
def A0 : F17 := mul mu0 mu1
def A1 : F17 := sub (add (mul v0 mu1) (mul v1 mu0)) mu2
def U : F17 := add mu3 (mul chi0 A0)
def V : F17 := add u3 (mul chi0 A1)
def tau0 : F17 := mu2

-- Eq. 5: Silent wire joining K_j = (k_j + d_j * Δ) mod 17
def K0 : F17 := add k0 (mul d0 delta)
def K1 : F17 := add k1 (mul d1 delta)
def K2 : F17 := add k2 (mul d2 delta)

-- Eq. 6: Algebraic validation fg = 0 and ds_0 = 0
def B0 : F17 := sub (mul K0 K1) (mul K2 delta)
def wDelta : F17 := add k3 (mul chi0 B0)
def uvDelta : F17 := add U (mul V delta)
def fg : F17 := sub wDelta uvDelta
def ds0 : F17 := sub (sub K2 (mul target0 delta)) tau0

theorem appendix_a_witness_valid : mul v0 v1 = v2 ∧ v2 = target0 := by decide
theorem appendix_a_k_values : k0 = 15 ∧ k1 = 5 ∧ k2 = 2 ∧ k3 = 3 := by decide
theorem appendix_a_d_values : d0 = 2 ∧ d1 = 3 ∧ d2 = 14 := by decide
theorem appendix_a_closing : U = 14 ∧ V = 7 ∧ tau0 = 10 := by decide
theorem appendix_a_joined_K : K0 = 8 ∧ K1 = 3 ∧ K2 = 4 := by decide
theorem appendix_a_residuals : B0 = 4 ∧ wDelta = 15 ∧ uvDelta = 15 ∧ fg = 0 ∧ ds0 = 0 := by decide

/-- Exhaustive kernel-checked verification of Lemma 1 (17-to-1 pre-join ambiguity) on row 0. -/
theorem appendix_a_17_to_1_pre_join :
    ∀ uBar : Fin 17, add (sub k0 (mul uBar.val delta)) (mul uBar.val delta) = k0 := by
  decide

/-- Exhaustive kernel-checked verification of Lemma 3 (17-to-1 post-join ambiguity) on row 0. -/
theorem appendix_a_17_to_1_post_join :
    ∀ vTilde : Fin 17, add (sub K0 (mul vTilde.val delta)) (mul vTilde.val delta) = K0 := by
  decide

end ITPoK.AppendixAF17
