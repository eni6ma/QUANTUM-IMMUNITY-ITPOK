# Standards, Specifications, and Assurance Alignment

This document maps the **Quantum Immunity of Information-Theoretic Proofs of Knowledge (ITPoK)** repository to relevant **NIST**, **IEEE**, **ISO/IEC**, **IETF**, and **academic artifact-evaluation** standards and specifications.

> **Scope Notice:** Status classifications below report *technical alignment, implemented mechanisms, and machine-checked / empirical verification* demonstrated inside this repository. Formal accredited laboratory certification (such as CMVP FIPS 140-3 or Common Criteria evaluation certificates) is a separate external process.

---

## Status Legend

- **Verified (Lab / Lean 4):** Directly exercised by the public binaries, evidence bundle, or Lean 4.37.1 proof suite in this repository.
- **Architectural Alignment:** Design and protocol structure directly satisfy the technical objective or threat model of the specification.
- **Decoupled Layer:** Addressed via an explicit downstream interface rather than mixed into the core proof circuit.
- **Premise / Boundary:** Treated as an explicit operational assumption documented in the specification.

---

## 1. NIST Standards and Initiatives

| Standard / Initiative | Topic | How This Repository Addresses It | Evidence / Link | Status |
|---|---|---|---|---|
| **NIST IR 8214C** | *NIST Call for Multi-Party Threshold Schemes* | Implements split-custody correlation shares (`E6SHP1` / `E6SHV1`), single-use affine residues, zero witness reconstruction in live verifier RAM, and extends cleanly to S7 distributed preprocessing and verification with Round 5 erasure and 1-bit multiplicative rejection masking. Multi-platform binaries, validation PDF, and logs included. | [nist-ir-8214c/README.md](nist-ir-8214c/README.md), [Validation Report PDF](nist-ir-8214c/evidence/NIST-IR8214C-VALIDATION-REPORT-20261221-191200.pdf) | Verified (4 Platforms + Reports) |
| **NIST PQC Context (FIPS 203 / 204 / 205)** | Post-quantum confidentiality and integrity | Rather than replacing factoring/ECC with lattice (ML-KEM / ML-DSA) or hash-based hardness assumptions for the core proof, ITPoK eliminates the classical public-key inversion problem from the proof foundation: confidentiality holds with $I = 0$ by Shannon equivocation and soundness holds by finite-field root counting ($\kappa_Q = 3/Q - 2/Q^2$). | [Companion Monograph](papers/companion-paper/HOW-QUANTUM-IMMUNITY-IS-ACHIEVED-COMPANION.pdf), [Exp 2, 6, 8](lab/evidence/validation-report.md) | Verified (Lab / Lean 4) |
| **NIST SP 800-208** | *Stateful Hash-Based Signatures (LMS / XMSS)* | Supports decoupled post-`ACCEPT` receipt signing bound strictly to the public summary $M$, isolating signature key lifecycle from witness custody and proof verification. | [Master Pre-Print](papers/master-preprint/QUANTUM-IMMUNITY-ITPOK-PREPRINT.pdf) | Decoupled Layer |
| **FIPS 180-4** | *Secure Hash Standard (SHA-256)* | Pure-Rust standalone SHA-256 verified against official NIST test vectors (`""` and `"abc"`); powers `Derive_chi` (`Eq. 3`), `request_digest`, `nonce-journal.ndjson`, and `evidence-log.ndjson`. | [Exp 4b, 7b](lab/evidence/validation-report.md), [LOGS-AND-REPORTS.md](lab/LOGS-AND-REPORTS.md) | Verified (Lab) |
| **NIST SP 800-88 Rev. 1** | *Guidelines for Media Sanitization* | Executes volatile in-memory zeroization of secret scalars and overwrite-with-zeros + `fsync` + unlink erasure on `sh_V.bin` after single-use validation. | [Exp 4](lab/evidence/validation-report.md), [run-lab.sh](lab/run-lab.sh) | Verified (Lab) |
| **NIST SP 800-90A / 90B / 90C** | *Entropy Sources & DRBGs* | Provisioning assumes independent uniform field elements filtered via bitmask-and-reject strictly below $Q$. Deterministic seeds are supported strictly for reproducible teaching/audit runs; OS entropy (`/dev/urandom`) is supported via `--seed os`. | [USAGE.md](USAGE.md), [Companion Monograph](papers/companion-paper/HOW-QUANTUM-IMMUNITY-IS-ACHIEVED-COMPANION.pdf) | Premise / Boundary |

---

## 2. IEEE Standards

| Standard | Topic | How This Repository Addresses It | Evidence / Link | Status |
|---|---|---|---|---|
| **IEEE 1363 / 1363.1** | Public-key & lattice-based cryptography frameworks | Provides a structural contrast and post-quantum alternative for proof-of-knowledge verification where no trapdoor public key or lattice SVP/LWE instance exists in the verifier view. | [Master Pre-Print](papers/master-preprint/QUANTUM-IMMUNITY-ITPOK-PREPRINT.pdf) | Architectural Alignment |
| **IEEE P3130 / Formal Verification Practices** | Rigorous mathematical assurance & reproducible reporting | Pairs every runtime claim in the 24-step evidence log directly to machine-checked Lean 4.37.1 theorems (`17/24` zero-axiom, `0 sorryAx`). | [lean/README.md](lean/README.md), [lean/AuditAxioms.lean](lean/AuditAxioms.lean) | Verified (Lean 4) |

---

## 3. ISO / IEC Security and Cryptography Standards

| Standard | Topic | How This Repository Addresses It | Evidence / Link | Status |
|---|---|---|---|---|
| **ISO/IEC 19790** (aligned with **FIPS 140-3**) | Security requirements for cryptographic modules | Demonstrates hard role separation (`E6SHP1` vs. `E6SHV1` with `ERR_CUSTODY`), canonical `< Q` parameter validation, zeroization of sensitive security parameters (SSPs), and deterministic known-answer tests (Appendix A over $\mathbb{F}_{17}$). | [Exp 1, 5, 5b](lab/evidence/validation-report.md) | Architectural Alignment & KAT Verified |
| **ISO/IEC 19592** | Secret sharing | Implements affine split-custody share construction over prime fields $\mathbb{F}_Q$ where neither share alone reconstructs the opposing secret (`Q^D`-element fiber). | [FieldSetup.lean](lean/ITPoK/FieldSetup.lean), [Exp 2a, 2b](lab/evidence/validation-report.md) | Verified (Lab / Lean 4) |
| **ISO/IEC 15408 (Common Criteria)** | Evaluation assurance & formal methods | Supports high-assurance formal-methods review via self-contained machine-checked Lean 4 proofs, zero custom axioms, deterministic 3-run reproducibility, and tamper-evident evidence logging. | [ARTIFACT-EVALUATION.md](ARTIFACT-EVALUATION.md), [AuditAxioms.lean](lean/AuditAxioms.lean) | Verified (Formal Proof Artifact) |
| **ISO/IEC 18031** | Random bit generation | Uniform field sampling uses bitmask-and-reject filtering strictly below $Q$ to avoid modulo bias. | [Companion Monograph](papers/companion-paper/HOW-QUANTUM-IMMUNITY-IS-ACHIEVED-COMPANION.pdf) | Premise / Boundary |
| **ISO/IEC 27001 / 27002** | Audit logging, replay prevention, key lifecycle | Append-only SHA-256 hash-chained `nonce-journal.ndjson` enforces durable burn-before-validate (`STATE_BURNED` before opening `sh_V.bin`), preventing share reuse and replay attacks. | [Exp 4, 4b](lab/evidence/validation-report.md), [LOGS-AND-REPORTS.md](lab/LOGS-AND-REPORTS.md) | Verified (Lab) |

---

## 4. IETF, Academic Publishing, and Artifact-Evaluation Standards

| Standard / Specification | Topic | How This Repository Addresses It | Evidence / Link | Status |
|---|---|---|---|---|
| **RFC 6234** | US Secure Hash Algorithms (SHA-256) | Matches SHA-256 digest definitions used in `Derive_chi`, header request digests, and both NDJSON hash chains. | [LOGS-AND-REPORTS.md](lab/LOGS-AND-REPORTS.md) | Verified (Lab) |
| **IACR Cryptology ePrint Archive** | Pre-print submission & metadata | Dedicated submission-ready PDF, LaTeX source, embedded PDF metadata, and paste-ready submission metadata form. | [papers/iacr-eprint/](papers/iacr-eprint/IACR-EPRINT-SUBMISSION-METADATA.md) | Ready for Submission |
| **ACM / USENIX / IACR Artifact Evaluation** | Open reproducible research artifacts | Provides `LICENSE`, `CITATION.cff`, `REQUIREMENTS.md`, `ARTIFACT-EVALUATION.md`, `USAGE.md`, `SHA256SUMS.txt`, one-command `verify-all.sh`, 3-run determinism baseline, and tamper-rejection negative test. | [ARTIFACT-EVALUATION.md](ARTIFACT-EVALUATION.md), [verify-all.sh](verify-all.sh) | Verified |
| **Citation File Format (CFF 1.2.0)** | Machine-readable scholarly citation | Included at repository root for GitHub, Zenodo, and citation indexers. | [CITATION.cff](CITATION.cff) | Verified |

---

## 5. Summary of Open Problems Addressed

1. **Quantum Inversion of Public Keys (Shor):** Eliminated structurally by removing factoring, discrete logarithms, and elliptic-curve groups from the proof relation.
2. **Unstructured Preimage Search (Grover):** Eliminated structurally by enforcing exact $Q$-to-$1$ fibers per row ($Q^D$ across the circuit) rather than unique preimages.
3. **Harvest-Now-Decrypt-Later (SNDL):** Eliminated by exact distributional equality across all public envelopes:

$$
I(W; \mathsf{sh}_V, \tau_{\mathrm{tr}} \mid X) = 0
$$
4. **Live-RAM Witness Exposure:** Avoided via silent wire joining (`K_j = k_j + d_j * Delta`), leaving exact $Q$-to-$1$ witness indeterminacy in live validator RAM.
5. **Single-Use Mask Reuse / Two-Time-Pad Collapse:** Enforced via durable burn-before-validate ledger commits (`STATE_BURNED` + `fsync`) strictly before opening verifier shares.
6. **Non-Verifiable Proof Claims:** Resolved by shipping **24/24** hash-chained runtime checks paired directly to **24** axiom-audited Lean 4.37.1 theorems (`17/24` zero-axiom, `0 sorryAx`).
