# ITPoK One-Shot Lab Validation Evidence Report

Every step below maps a runtime execution record to the corresponding equation, theorem, or algorithm in *Quantum Immunity of Information-Theoretic Proofs of Knowledge* and its machine-checked Lean 4.37.1 proof identifier.

- **Total Logged Steps:** 24
- **Passed Steps:** 24/24
- **Chain Genesis:** `0000000000000000000000000000000000000000000000000000000000000000`
- **Chain Tip Hash:** `811da8dd21b0c9439cc1d9af0ae1d812f76505fc92b762718a9011823236608c`
- **Evidence Log SHA-256:** `2bce224d7f43aa6e266b9077da8bd334314e171bd26411e7e1d315b4ff1769b5`

| Step | Experiment | Paper Ref | Lean 4 Theorem | Formula / Check | Observed Output | Status |
|---:|---|---|---|---|---|---|
| 1 | Exp 1a: Appendix A Setup | Eq. 1, Appendix A | `ITPoK.AppendixAF17.appendix_a_k_values` | k_j = (mu_j + u_j * Delta) mod 17 | k=[15, 5, 2, 3] | **PASS** |
| 2 | Exp 1f: Appendix A Witness Check | Appendix A | `ITPoK.AppendixAF17.appendix_a_witness_valid` | v_0 * v_1 = v_2 = target_0 (mod 17) | 11*7 mod 17 = 9, target_0 = 9, valid=true | **PASS** |
| 3 | Exp 1b: Appendix A Offsets | Eq. 2, Appendix A | `ITPoK.AppendixAF17.appendix_a_d_values` | d_j = (v_j - u_j) mod 17 | d=[2, 3, 14] | **PASS** |
| 4 | Exp 1c: Appendix A Closing | Eq. 4, Appendix A | `ITPoK.AppendixAF17.appendix_a_closing` | U = mu_* + chi_0*A_0; V = u_* + chi_0*A_1; tau_0 = mu_2 | U=14, V=7, tau_0=10 | **PASS** |
| 5 | Exp 1d: Silent Wire Join | Eq. 5, Appendix A | `ITPoK.ManyToOne.silent_join_identity / ITPoK.AppendixAF17.appendix_a_joined_K` | K_j = (k_j + d_j * Delta) mod 17 | K=[8, 3, 4] | **PASS** |
| 6 | Exp 1e: Algebraic Validation | Eq. 6, Appendix A | `ITPoK.OneShotZK.mul_gate_expansion / ITPoK.AppendixAF17.appendix_a_residuals` | fg = W(Delta) - (U + V*Delta); ds_0 = (K_2 - 9*Delta) - tau_0 | B_0=4, W(Delta)=15, U+V*Delta=15, fg=0, ds_0=0, accept=true | **PASS** |
| 7 | Exp 2a: Pre-Join 17-to-1 Fiber | Eq. 12a, Lemma 1 | `ITPoK.FieldSetup.unique_intercept_for_slope / ITPoK.AppendixAF17.appendix_a_17_to_1_pre_join` | mu_bar = (k_0 - u_bar * Delta) mod 17 | 17/17 unique intercepts match k_0 | **PASS** |
| 8 | Exp 2b: Post-Join 17-to-1 Fiber | Lemma 3 | `ITPoK.ManyToOne.post_join_q_to_one / ITPoK.AppendixAF17.appendix_a_17_to_1_post_join` | mu_tilde = (K_0 - v_tilde * Delta) mod 17 | 17/17 unique intercepts match K_0 | **PASS** |
| 9 | Exp 2c: Setup Bijection Round-Trip | Eq. 1, Lemma 1 | `ITPoK.FieldSetup.phiSetup_left_inv / ITPoK.FieldSetup.phiSetup_right_inv` | Phi_setup^-1(Phi_setup(u,mu,Delta)) = (u,mu,Delta) | all_rows_exact=true | **PASS** |
| 10 | Exp 3: F_Q1 (Q1 = 2^130 - 5) End-to-End | Appendix F, Eq. 1-6 | `ITPoK.FieldSetup.phiSetup_left_inv / ITPoK.ManyToOne.silent_join_identity` | deal -> prove -> silent join -> fg=0, ds=0 | E6SHP1=246B, E6SHV1=144B, Pi_1S=378B, fg=0, ds_0=0, accept=true | **PASS** |
| 11 | Exp 3: F_Q2 (Q2 = 2^194 - 33) End-to-End | Appendix F, Eq. 1-6 | `ITPoK.FieldSetup.phiSetup_left_inv / ITPoK.ManyToOne.silent_join_identity` | deal -> prove -> silent join -> fg=0, ds=0 | E6SHP1=358B, E6SHV1=208B, Pi_1S=450B, fg=0, ds_0=0, accept=true | **PASS** |
| 12 | Exp 4: Burn-Before-Validate | Algorithm 3, Lifecycle | `ITPoK.FieldSetup.phiSetup_left_inv (single-use premise)` | STATE_BURNED + fsync -> open sh_V -> ACCEPT -> STATE_RETIRED + wipe; replay aborted | run1=(accept:true,opened:true), wiped:true, run2=(accept:false,opened:false,checked:false) | **PASS** |
| 13 | Exp 4b: Ledger Chain Replay | Algorithm 3, Durability | `ITPoK.FieldSetup.phiSetup_left_inv (replay prevention)` | replay(0^64 -> seq 0 STATE_BURNED -> seq 1 STATE_RETIRED) | entries=2, tip=695f56bc78b1fcab..., burned_before_retired=true | **PASS** |
| 14 | Exp 5: Custody Separation | Appendix B (E6SHP1 / E6SHV1) | `ITPoK.FieldSetup.phiSetup_right_inv (role-separated share tuples)` | decode_P(E6SHV1) = ERR_CUSTODY; decode_V(E6SHP1) = ERR_CUSTODY | P_err=ERR_CUSTODY, V_err=ERR_CUSTODY | **PASS** |
| 15 | Exp 5b: Canonical < Q Decoding | Appendix B (E6SHV1) | `ITPoK.FieldSetup.phiSetup_left_inv (canonical field representatives)` | decode_V(Delta = Q_1) = NonCanonical | rejected_non_canonical=true | **PASS** |
| 16 | Exp 6a: Cheating Prover Reject | Theorem 2, Eq. 6 | `ITPoK.QuadraticSoundness.quadratic_at_most_two_roots` | corrupted wire v_2=8 (true 9) yields nonzero residual | fg=10, ds_0=12, accept=false | **PASS** |
| 17 | Exp 6b: F_17 Soundness Sweep | Theorem 2, Eq. 13 | `ITPoK.QuadraticSoundness.kappa_formula_exact / ITPoK.QuadraticSoundness.kappa_17_exact` | 1/Q + (1 - 1/Q)*(2/Q) = 3/Q - 2/Q^2 = 49/289 | worst_hits=33/289=0.114187 <= kappa_17=0.169550 | **PASS** |
| 18 | Exp 6c: Minimax Tightness Witness | Theorem 2 (tightness) | `ITPoK.QuadraticSoundness.minimax_tightness_witness` | F(Delta) = chi_0 * Delta * (Delta - 1) = 0 | roots=[0, 1], exact_two_roots=true | **PASS** |
| 19 | Exp 3c: Linear Gate Preservation | Eq. 5 (linearity) | `ITPoK.ManyToOne.linear_add_preserves_join / ITPoK.ManyToOne.linear_scale_preserves_join` | K_a+K_b=(mu_a+mu_b)+(v_a+v_b)*Delta; c*K_a=c*mu_a+(c*v_a)*Delta | add_ok=true, scale_ok=true | **PASS** |
| 20 | Exp 7: Witness-Free Simulator | Theorem 1, Algorithm 4 | `ITPoK.OneShotZK.psi1S_left_inv / ITPoK.OneShotZK.simulator_always_accepts` | U = W(Delta) - V*Delta; tau = K_z - target*Delta => fg=0, ds=0 | Pi_1S=378B, fg=0, ds_0=0, accept=true | **PASS** |
| 21 | Exp 7b: Derive_chi Determinism | Eq. 3 (Derive_chi) | `ITPoK.OneShotZK.psi1S_left_inv (chi independent of u_*, mu_*, Delta)` | SHA-256('E6CHI\x01' // sid // nonce // cid // stmt // d // i // c) < Q_1 | deterministic=true, weights=3, chi_0=0x02da0d3966ad86e4ab0b09de34d359b13c | **PASS** |
| 22 | Exp 8a: F_5 Honest View Law | Theorem 1 (I=0) | `ITPoK.OneShotZK.psi1S_right_inv` | L1 count distance = 0, I(W; view / X) = 0 | L1=0, I=0.000000000000 bits, shared=625 | **PASS** |
| 23 | Exp 8b: F_5 Fixed-Blinder Control | Theorem 1 (blinder load-bearing) | `ITPoK.OneShotZK.psi1S_left_inv (free blinder required)` | fixed u_*=mu_*=0 exhibits strictly positive leakage | L1=24, I=0.480000 bits, shared=13 | **PASS** |
| 24 | Exp 8c: F_17 View Law | Theorem 1 (I=0) | `ITPoK.OneShotZK.psi1S_right_inv` | L1 count distance = 0, I(W; view / X) = 0 | L1=0, I=0.000000000000 bits, shared=289 | **PASS** |

## Verification Procedure

Each line `step` in `evidence-log.ndjson` chains into the next via:

$$
\text{entry\_hash} = \operatorname{SHA256}(\text{step} \parallel \text{experiment} \parallel \text{paper\_ref} \parallel \text{lean\_theorem} \parallel \text{formula} \parallel \text{inputs} \parallel \text{outputs} \parallel \text{status} \parallel \text{prev\_hash})
$$

with pipe-delimited (`|`) UTF-8 fields anchored at 64 ASCII zeroes.
