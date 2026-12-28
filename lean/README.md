# Lean 4.37.1 Formalization: Split-Custody ITPoK

Self-contained machine-checked algebraic formalization accompanying *Quantum Immunity of Information-Theoretic Proofs of Knowledge* and *Achieving Quantum Immunity Through Information-Theoretic Proofs of Knowledge*.

## Requirements

- **Lean Toolchain:** `leanprover/lean4:v4.37.1` (pinned in `lean-toolchain`).
- **Build Tool:** `lake` (bundled with `elan` / Lean 4.37.1).
- **External Dependencies:** None (pure Lean 4 core; zero Mathlib download required).
- **Supported Platforms:** macOS (`arm64` / `x86_64`), Linux (`x86_64` / `arm64`), Windows (WSL or native `elan`).

To install `elan` on macOS or Linux if not already present:

```bash
curl https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh -sSf | sh
```

## Build & Verify

```bash
lake build
lake env lean AuditAxioms.lean
```

Expected build output:

```text
Build completed successfully (15 jobs).
```

## Module Index

| File | Theorems Verified |
|---|---|
| `ITPoK/FieldSetup.lean` | `CommRing`, `NoZeroDiv`, `phiSetup_left_inv`, `phiSetup_right_inv`, `unique_intercept_for_slope` |
| `ITPoK/ManyToOne.lean` | `offset_bijection_left`, `silent_join_identity`, `post_join_q_to_one`, `linear_add_preserves_join`, `linear_scale_preserves_join` |
| `ITPoK/OneShotZK.lean` | `psi1S_left_inv`, `psi1S_right_inv`, `mul_gate_expansion`, `simulator_always_accepts` |
| `ITPoK/QuadraticSoundness.lean` | `diff_of_squares`, `quad_sub_factor`, `quadratic_at_most_two_roots`, `minimax_tightness_witness`, `kappa_formula_exact`, `kappa_17_exact` |
| `ITPoK/AppendixAF17.lean` | `appendix_a_witness_valid`, `appendix_a_k_values`, `appendix_a_d_values`, `appendix_a_closing`, `appendix_a_joined_K`, `appendix_a_residuals`, `appendix_a_17_to_1_pre_join`, `appendix_a_17_to_1_post_join` |

## Axiom Hygiene (`AuditAxioms.lean`)

Running `lake env lean AuditAxioms.lean` confirms:

- **17 / 24** theorems depend on **zero axioms** (pure kernel reduction / constructive proofs).
- **7 / 24** theorems depend strictly on Lean's standard core axioms (`propext`, `Classical.choice`, `Quot.sound`).
- **0** `sorryAx`, **0** custom axioms, **0** external dependencies.
