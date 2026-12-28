# Artifact Evaluation & Reproducibility Guide

Prepared for independent academic review, peer evaluation, and industry audit against *Quantum Immunity of Information-Theoretic Proofs of Knowledge* and its companion monograph *Achieving Quantum Immunity Through Information-Theoretic Proofs of Knowledge*.

## 1. Environment & Prerequisites

- **Tested Platform:** macOS `arm64` (Apple Silicon), Mach-O 64-bit stripped binaries.
- **Required Tools:**
  - `shasum` (standard macOS/POSIX)
  - `python3` (standard library only; no `pip` packages required)
  - Google Chrome / Chromium (for headless PDF rendering in `lab/generate-report.py`)
  - Lean `4.37.1` / `lake` (optional; only needed to rebuild `lean/` proofs from scratch)
- **Expected Runtime:**
  - `lab/run-lab.sh`: under `10` seconds
  - `lean/` fresh `lake build`: under `15` seconds
- **Network Requirement:** None (100% offline reproducible).

## 2. Claims-to-Evidence Matrix

| Claim | Verification Command / File | Expected Result |
|---|---|---|
| Artifact integrity | `shasum -a 256 -c SHA256SUMS.txt` | All files report `OK` |
| Zero circuit source shipped | `find . \( -name '*.rs' -o -name 'Cargo.*' \)` | Empty output (`0` files) |
| Exact Appendix A ($\mathbb{F}_{17}$) arithmetic | `lab/bin/itpok-lab` (Exp 1) & `lean/ITPoK/AppendixAF17.lean` | `k=[15,5,2,3]`, `d=[2,3,14]`, `(U,V,tau_0)=(14,7,10)`, `K=[8,3,4]`, `fg=0`, `ds_0=0` |
| Exact $Q$-to-$1$ fiber indeterminacy | `lab/bin/itpok-lab` (Exp 2) & `lean/ITPoK/FieldSetup.lean` | `17/17` pre-join & `17/17` post-join matches |
| Unconditional secrecy ($I = 0$) | `lab/bin/itpok-view-law` | $\mathbb{F}_5$ honest: `L1=0, I=0.000000000000 bits`; fixed-blinder control: `L1=24, I=0.480000 bits` |
| Quadratic soundness & tightness | `lab/bin/itpok-lab` (Exp 6) & `lean/ITPoK/QuadraticSoundness.lean` | `33/289 = 0.114187 <= 49/289 = 0.169550`; tightness roots `[0, 1]` |
| Witness-free simulation | `lab/bin/itpok-simulate --field q1` | `ACCEPT` with zero witness input |
| Burn-before-validate replay refusal | `lab/run-lab.sh` | Run 1 `ACCEPT` & wiped; Run 2 `REJECT` (`opened_delta=false`, `circuit_checked=false`) |
| Lean 4 axiom hygiene | `cd lean && lake build && lake env lean AuditAxioms.lean` | `0` `sorryAx`, `0` custom axioms (`17/24` zero-axiom theorems) |

## 3. Verified Determinism Baseline (3 Consecutive Runs)

Across 3 fresh independent runs of `lab/run-lab.sh` in an isolated temporary copy of the repository:

- **`evidence-log.ndjson` SHA-256 (all 3 runs):** `2bce224d7f43aa6e266b9077da8bd334314e171bd26411e7e1d315b4ff1769b5`
- **`evidence-log.ndjson` chain tip (all 3 runs):** `811da8dd21b0c9439cc1d9af0ae1d812f76505fc92b762718a9011823236608c`
- **`nonce-journal.ndjson` SHA-256 (all 3 runs):** `7fb4c856d5d810191f0ce9282928f908e040724ca11df76c8db790f814c4e34f`
- **`ITPOK-LAB-VALIDATION-REPORT.pdf` size (all 3 runs):** `892,204` bytes (`8` pages, Letter `612 x 792 pts`)

## 4. Lean 4 Axiom Audit Summary

Running `lake env lean AuditAxioms.lean` inside `lean/` confirms:

- **17 theorems** depend on **zero axioms** (pure kernel reduction / constructive proofs):
  `unique_intercept_for_slope`, `offset_bijection_left`, `silent_join_identity`, `post_join_q_to_one`, `linear_add_preserves_join`, `linear_scale_preserves_join`, `mul_gate_expansion`, `simulator_always_accepts`, `kappa_17_exact`, and all 8 theorems in `ITPoK.AppendixAF17`.
- **7 theorems** depend strictly on Lean's standard core axioms (`propext`, `Classical.choice`, `Quot.sound`):
  `phiSetup_left_inv`, `phiSetup_right_inv`, `psi1S_left_inv`, `psi1S_right_inv`, `quadratic_at_most_two_roots`, `minimax_tightness_witness`, `kappa_formula_exact`.
- **Count of `sorryAx` or custom axioms:** `0`.

## 5. Tamper-Resistance Negative Test

Modifying any single field inside `lab/evidence/evidence-log.ndjson` (for example changing `"PASS"` to `"FAIL"` on line 1) causes `lab/generate-report.py` to abort with a nonzero exit code:

```text
INTEGRITY FAILURE: evidence_chain_ok=False, nonce_ledger_ok=True
```

## 6. Reproducibility Notice Regarding Cross-Platform Builds

The shipped pre-compiled executables target `macOS arm64` so that readers can evaluate the complete lab immediately without access to the private circuit-building Rust source. Independent verification of the algebraic theorems on any operating system (Linux, macOS, Windows) is supported directly through the Lean 4.37.1 proofs in `lean/`.
