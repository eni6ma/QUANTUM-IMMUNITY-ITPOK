# Quantum Immunity of Information-Theoretic Proofs of Knowledge

Public publication repository for the **one-shot split-custody Information-Theoretic Proof of Knowledge (ITPoK)** architecture, uniting the final white papers, IACR ePrint submission package, companion Shannon-theory monograph, machine-checked **Lean 4.37.1** formalization, stripped pre-compiled **lab binaries**, **hash-chained evidence bundle**, **HTTP6.org-styled PDF validation report**, and **14-slide illustrated presentation deck with full spoken transcript**.

**Authors (Team: ENI6MA / Rosario Cybernetics):** Dr. Lin Wang, Frank Dylan Rosario, Dr. Dawn Lipscomb, Dr. Octavia Sulea, Dr. Francisco Perez, Dr. Lucas Root, Maxwell Calixto, Robert Bloodgood III

---

## Introduction

Modern cryptography stands at a structural crossroads. For nearly half a century, deployed public-key protocols and zero-knowledge proof systems have rested on a single recurring bargain: expose a mathematical object derived from a secret, and rely on the conjecture that inverting the derivation remains computationally infeasible for every adversary. When Shor's algorithm demonstrated that large-scale quantum computers solve integer factoring and discrete logarithms in polynomial time, that bargain fractured. In response, the global community launched major migration programs led by the National Institute of Standards and Technology (NIST) to replace vulnerable assumptions with harder computational problems grounded in structured lattices, error-correcting codes, and hash trees. Those post-quantum constructions represent essential engineering progress, yet they inherit the same philosophical wager: security depends on the adversary lacking a faster classical or quantum algorithm tomorrow to invert a public artifact captured today.

This repository presents and verifies a fundamentally different foundation: **one-shot split-custody Information-Theoretic Proofs of Knowledge (ITPoK)**. Rather than asking how hard it is to invert a public key on a quantum computer, this construction removes the classical public-key inversion problem from the security foundation altogether. Every algebraic relation required to validate an arithmetic circuit is split across two mutually exclusive, single-use containers. A prover holds the slope and intercept coefficients $(u_j, \mu_j)$ of affine lines over a prime field $\mathbb{F}_Q$. A verifier holds only a single hidden scalar $\Delta \in \mathbb{F}_Q$ and the evaluated line residues $k_j = (\mu_j + u_j \cdot \Delta) \bmod Q$. Neither party independently possesses the information required to reconstruct the other party's secret. Under independent uniform provisioning entropy, every candidate slope $\bar{u}_j \in \mathbb{F}_Q$ pairs with exactly one valid intercept $\bar{\mu}_j = (k_j - \bar{u}_j \cdot \Delta) \bmod Q$ reproducing the verifier's exact observed point. Across a circuit of $D$ rows, the fiber of consistent prover secrets contains $Q^D$ equally likely states. No computational shortcut, classical or quantum, can recover information that the observation itself fails to distinguish.

The central aim of this project is to solve six tightly coupled open problems simultaneously in one coherent, reproducible architecture:

First, **eliminating quantum inversion and harvest-now-decrypt-later (SNDL) exposure.** Because the verifier share and the public proof envelope contain zero RSA moduli, zero cyclic group generators, zero elliptic-curve points, and zero unique preimages, neither Shor's algorithm nor Grover's algorithm has an applicable target. Archiving every proof envelope ever sent yields a permanent public record whose conditional mutual information with the witness equals zero identically:

$$
I(W; \mathsf{sh}_V, \tau_{\mathrm{tr}} \mid X) = 0
$$

By composing Claude Shannon's perfect secrecy theorem (1949) with the quantum Data Processing Inequality, Helstrom's trace-distance bound (1969), and Holevo's bound (1973), every completely positive trace-preserving quantum channel, unitary circuit, ancilla register, and optimal measurement achieves exact guessing probability $1/2$.

Second, **avoiding witness reconstruction inside live validator memory.** Conventional zero-knowledge narratives often describe proving a statement while hiding the witness without separating two distinct operations: recovering the witness and recovering an algebraic representation sufficient to validate the computation. During one-shot verification, the prover sends only one-time-pad masked wire offsets $d_j = (v_j - u_j) \bmod Q$. Inside ephemeral RAM, the verifier computes $K_j^{\mathrm{dir}} = (k_j + d_j \cdot \Delta) \bmod Q$. The random slope term $u_j \cdot \Delta$ cancels algebraically, producing $\mu_j + v_j \cdot \Delta \pmod Q$. That single operation lets the verifier evaluate every linear and multiplicative gate across the entire circuit while preserving exact $Q$-to-$1$ indeterminacy over every single underlying wire value $v_j$.

Third, **decoupling unconditional confidentiality from proof soundness.** Confidentiality (`Theorem 1`) holds purely from bijective masking and the reserved blinding row $* = D - 1$, completely independent of any assumption on SHA-256 or the deterministic challenge function. Soundness (`Theorem 2`) follows independently from finite-field polynomial geometry: any nonzero multiplication-gate error turns acceptance into a quadratic equation $F(\Delta) = E(\chi)\Delta^2 + B_1\Delta + B_0 = 0$ in the hidden verifier scalar $\Delta$. Over any prime field $\mathbb{F}_Q$, hyperplane cancellation occurs with probability $1/Q$ and a nonzero quadratic possesses at most two distinct roots, producing the exact minimax soundness bound $\kappa_Q = \frac{3}{Q} - \frac{2}{Q^2}$ completely independent of circuit size $g$.

Fourth, **enforcing Shannon's single-use requirement durably against crashes and replays.** Perfect secrecy collapses if a mask is reused across distinct messages. Our architecture makes single-use durability explicit and auditable: an append-only SHA-256 hash-chained ledger (`nonce-journal.ndjson`) replays from genesis `0^64`, refuses any previously observed nonce before reading the verifier share, writes `STATE_BURNED` with file and directory `fsync` strictly prior to opening `sh_V.bin`, and finishes with `STATE_RETIRED`, volatile RAM zeroization, and overwrite-plus-unlink erasure. Our lab demonstrates empirically why this blinding discipline is load-bearing: over $\mathbb{F}_5$, free single-use blinding achieves $L_1 = 0$ and $I = 0.000000000000$ bits, whereas fixing the blinder leaks $0.480000$ bits.

Fifth, **aligning with multi-party threshold and cryptographic assurance standards.** Responding directly to the architectural direction of **NIST IR 8214C** (*Threshold Schemes for Cryptographic Primitives*), **NIST SP 800-208** (decoupled post-`ACCEPT` stateful hash-based receipts), **FIPS 180-4** (SHA-256), **NIST SP 800-88 Rev. 1** (media sanitization), **ISO/IEC 19790 / FIPS 140-3** (role separation, canonical `< Q` decoding, known-answer tests), **ISO/IEC 19592** (secret sharing), and **ISO/IEC 15408** (formal methods assurance), this repository separates normative claims from certified compliance and provides concrete technical evidence for every implemented property. See [STANDARDS.md](STANDARDS.md) for the complete mapping.

Sixth, **delivering fully transparent, offline-reproducible academic verification without exposing proprietary circuit source code.** Every algebraic theorem in the core protocol is machine-checked in [lean/](lean/README.md) using Lean `4.37.1` with zero external dependencies, zero `sorry` statements, and a runnable axiom audit showing **17 of 24 theorems depend on zero axioms whatsoever** while the remaining 7 rely strictly on Lean's standard core axioms. Simultaneously, the [lab/](lab/README.md) directory ships six stripped `arm64` Mach-O executables with zero Rust or Cargo source code, a hash-chained 24-step evidence log, deterministic 3-run verification, tamper-rejection testing, and an automated HTTP6.org-styled 8-page PDF report generator. Together, the papers, Lean proofs, slide deck, and binary lab let any reviewer inspect, replay, and verify every mathematical, empirical, and lifecycle claim offline in under half a minute via `./verify-all.sh`.

Whether a reader approaches this repository as a cryptographer auditing Theorem 1 and Theorem 2, a formal-methods researcher checking the zero-axiom Lean 4 proofs, a standards engineer mapping NIST IR 8214C and ISO/IEC 19790 controls, or an independent evaluator running the stripped binaries for reproducible evidence, every primary entry point is directly linked in the PDF library, standards matrix, and repository map below. Start with the [Companion Monograph](papers/companion-paper/HOW-QUANTUM-IMMUNITY-IS-ACHIEVED-COMPANION.pdf) or the [Illustrated Slide Deck](slides/ITPOK-QUANTUM-IMMUNITY-SLIDE-DECK.pdf) for conceptual orientation, then proceed to the [Master Pre-Print](papers/master-preprint/QUANTUM-IMMUNITY-ITPOK-PREPRINT.pdf), [Artifact Evaluation Guide](ARTIFACT-EVALUATION.md), and one-command verifier (`./verify-all.sh`).

---

## Animated Briefing Video (14 Slides · 10:36 · 1.2× Audio)

Watch the full narrated walkthrough covering split-custody setup, Shor/Grover/SNDL elimination, silent wire joining, Theorem 1 & Theorem 2, burn-before-validate durability, distributed S7 custody, Lean 4.37.1 proofs, and the reproducible binary lab:

[![Watch the ITPoK Quantum Immunity Briefing Video](slides/ITPOK-BRIEFING-POSTER.png)](https://github.com/eni6ma/QUANTUM-IMMUNITY-ITPOK/raw/main/slides/ITPOK-QUANTUM-IMMUNITY-ANIMATED-1.2x.mp4)

Direct stream / inline player URL:

https://raw.githubusercontent.com/eni6ma/QUANTUM-IMMUNITY-ITPOK/main/slides/ITPOK-QUANTUM-IMMUNITY-ANIMATED-1.2x.mp4

> Companion files: [Illustrated 16:9 Slide Deck (PDF)](slides/ITPOK-QUANTUM-IMMUNITY-SLIDE-DECK.pdf) · [Spoken Transcript](slides/SLIDE-DECK-TRANSCRIPT.md)

---

## PDF Library (Start Here)

Every PDF inside this repository is ready to read offline:

| Document | Pages | Description |
|---|---:|---|
| [QUANTUM-IMMUNITY-ITPOK-PREPRINT.pdf](papers/master-preprint/QUANTUM-IMMUNITY-ITPOK-PREPRINT.pdf) | 51 | **Master Pre-Print White Paper.** Full technical specification with 43 line-art plates, Sections 1 to 13, formal theorems, proofs, and Appendices A to F. |
| [QUANTUM-IMMUNITY-ITPOK-IACR-EPRINT.pdf](papers/iacr-eprint/QUANTUM-IMMUNITY-ITPOK-IACR-EPRINT.pdf) | 51 | **IACR ePrint Submission Version.** Archive-formatted edition with embedded PDF metadata. Paired with [IACR-EPRINT-SUBMISSION-METADATA.md](papers/iacr-eprint/IACR-EPRINT-SUBMISSION-METADATA.md). |
| [HOW-QUANTUM-IMMUNITY-IS-ACHIEVED-COMPANION.pdf](papers/companion-paper/HOW-QUANTUM-IMMUNITY-IS-ACHIEVED-COMPANION.pdf) | 9 | **Companion Monograph.** *Achieving Quantum Immunity Through Information-Theoretic Proofs of Knowledge.* Step-by-step derivation from Shannon (1949), Data Processing, Helstrom (1969), and Holevo (1973), linked to Lean 4 and lab reproduction appendices. |
| [ITPOK-LAB-VALIDATION-REPORT.pdf](lab/evidence/ITPOK-LAB-VALIDATION-REPORT.pdf) | 8 | **Lab Validation Evidence Report.** HTTP6.org-styled multi-page PDF generated directly from the verified 24-step hash-chained evidence bundle, pairing every runtime check to its paper equation and Lean 4 theorem. |
| [ITPOK-QUANTUM-IMMUNITY-SLIDE-DECK.pdf](slides/ITPOK-QUANTUM-IMMUNITY-SLIDE-DECK.pdf) | 14 | **Illustrated 16:9 Slide Deck.** Visual briefing using 14 line-art plates covering theory, attack elimination, Lean 4 proofs, and lab reproduction. Paired with [SLIDE-DECK-TRANSCRIPT.md](slides/SLIDE-DECK-TRANSCRIPT.md). |
| [NIST-IR8214C-VALIDATION-REPORT-20261221-191200.pdf](nist-ir-8214c/evidence/NIST-IR8214C-VALIDATION-REPORT-20261221-191200.pdf) | Report | **NIST IR 8214C Validation Report.** Cross-platform validation results, proof reports, and raw verification logs ([package index](nist-ir-8214c/README.md)). |
| [ITPOK-NIST-IR8214C-CANDIDATE.pdf](nist-ir-8214c/reports/ITPOK-NIST-IR8214C-CANDIDATE.pdf) | Filing | **NIST IR 8214C Candidate Specification.** Threshold filing candidate PDF paired with pre-compiled binaries for `darwin`/`linux` (`arm64` & `amd64`). |

---

## Standards and Specifications Addressed

This repository provides explicit technical alignment and verification artifacts across major cryptographic and assurance frameworks (see full matrix and status legend in [STANDARDS.md](STANDARDS.md)):

- **NIST:** **NIST IR 8214C** (split-custody single-use threshold shares & S7 distributed extension), **PQC context (FIPS 203/204/205)** (information-theoretic alternative removing public-key inversion), **NIST SP 800-208** (decoupled post-`ACCEPT` LMS/XMSS receipts), **FIPS 180-4** (SHA-256 verified against NIST vectors), **NIST SP 800-88 Rev. 1** (zeroization and overwrite+`fsync`+unlink erasure), and **NIST SP 800-90A/B/C** (uniform entropy provisioning premise).
- **IEEE:** Structural contrast with **IEEE 1363 / 1363.1** public-key/lattice frameworks and formal-methods alignment with rigorous verification and reporting practices.
- **ISO/IEC:** **ISO/IEC 19790 / FIPS 140-3** (hard role separation `ERR_CUSTODY`, canonical `< Q` decoding, SSP zeroization, Appendix A known-answer tests), **ISO/IEC 19592** (affine secret sharing), **ISO/IEC 15408 (Common Criteria)** (machine-checked Lean 4 proofs, `0 sorryAx`), **ISO/IEC 18031** (bias-free rejection sampling), and **ISO/IEC 27001 / 27002** (tamper-evident audit logging and replay prevention).
- **IETF / Academic Artifact Standards:** **RFC 6234** (SHA-256), **IACR Cryptology ePrint** submission package, **CFF 1.2.0** (`CITATION.cff`), and **ACM/USENIX/IACR Artifact Evaluation** reproducibility baseline (`ARTIFACT-EVALUATION.md`, `verify-all.sh`, `SHA256SUMS.txt`).

---

## Fundamental Theory Breakdown

ITPoK separates **witness confidentiality** (`Theorem 1`) from **proof soundness** (`Theorem 2`) over a prime field $\mathbb{F}_Q$ (teaching profile $Q = 17$; production profiles $Q_1 = 2^{130} - 5$ and $Q_2 = 2^{194} - 33$):

1. **Split-Custody Affine Setup (`Eq. 1`, `Lemma 1`):**

   $$
   k_j = (\mu_j + u_j \cdot \Delta) \bmod Q, \qquad \bar{\mu}_j = (k_j - \bar{u}_j \cdot \Delta) \bmod Q.
   $$

   The prover holds `E6SHP1` carrying $(u, \mu)$; the verifier holds `E6SHV1` carrying $(\Delta, k)$. Every candidate slope matches exactly one intercept, yielding $H(u \mid \mathsf{sh}_V) = D \log_2 Q$.

2. **One-Time-Pad Offsets & Silent Wire Joining (`Eq. 2`, `Eq. 5`, `Lemma 3`):**

   $$
   d_j = (v_j - u_j) \bmod Q, \qquad K_j^{\mathrm{dir}} = (k_j + d_j \cdot \Delta) \bmod Q \equiv \mu_j + v_j \cdot \Delta \pmod Q.
   $$

   The slope $u_j \Delta$ cancels identically, enabling full circuit evaluation without isolating $v_j$.

3. **Triangular Closing Blinding & Unconditional Secrecy (`Eq. 4`, `Theorem 1`):**
   Free blinding row $(u_*, \mu_*)$ is excluded from `Derive_chi` (`Eq. 3`), creating a triangular bijection giving exact distributional equality:

   $$
   I(W; \mathsf{sh}_V, \tau_{\mathrm{tr}} \mid X) = 0.
   $$

4. **Lifting Shannon Equality to Quantum Immunity:**
   By the **Quantum Data Processing Inequality**, $I(W; \mathcal{E}(T) \mid X) \le 0$ for every CPTP quantum channel $\mathcal{E}$; by **Helstrom (1969)**, $D(\rho_0, \rho_1) = 0 \implies p_{\mathrm{succ}}^{\max} = 1/2$; by **Holevo (1973)**, $\chi = S(\rho) - S(\rho) = 0$.

5. **Exact Minimax Quadratic Soundness (`Eq. 6`, `Eq. 13`, `Theorem 2`):**

   $$
   \kappa_Q = \frac{1}{Q} + \Bigl(1 - \frac{1}{Q}\Bigr)\frac{2}{Q} = \frac{3}{Q} - \frac{2}{Q^2}.
   $$
   For $Q = 17$, $\kappa_{17} = 49/289 \approx 0.169550$ (empirical worst case `33/289 = 0.114187`; tightness witness $F(\Delta) = \chi_0 \Delta(\Delta - 1)$ vanishes at roots `0` and `1`).

6. **Burn-Before-Validate Single-Use Lifecycle (`Algorithm 3`):**
   Replays `nonce-journal.ndjson` from genesis `0^64`, commits `STATE_BURNED` + `fsync` strictly before reading `sh_V.bin`, aborts replays with `opened_delta = false`, and runs `STATE_RETIRED`, RAM zeroization, and overwrite+unlink erasure.

---

## Quick Verification (One Command)

```bash
./verify-all.sh
```

Verifies all repository SHA-256 checksums, confirms zero Rust/Cargo source files are present, runs the 24-step binary lab, regenerates the 8-page HTTP6.org PDF report, and rebuilds + audits all Lean 4.37.1 theorems.

---

## Complete Repository Map

### Core Guides & Metadata
- [STANDARDS.md](STANDARDS.md): NIST, IEEE, ISO/IEC, IETF, and academic artifact-evaluation standards matrix.
- [USAGE.md](USAGE.md): full command, flag, and exit-code reference for every script and binary.
- [ARTIFACT-EVALUATION.md](ARTIFACT-EVALUATION.md): claims-to-evidence matrix, 3-run determinism baseline, Lean axiom summary, and tamper-rejection test.
- [REQUIREMENTS.md](REQUIREMENTS.md): platform, tooling, offline, and runtime matrix.
- [CITATION.cff](CITATION.cff): machine-readable citation metadata (CFF 1.2.0).
- [LICENSE](LICENSE): CC BY 4.0 (papers/docs) and MIT (Lean proofs, scripts, public binaries).
- [SHA256SUMS.txt](SHA256SUMS.txt): SHA-256 integrity manifest across all published files.
- [verify-all.sh](verify-all.sh): master end-to-end verification runner.

### White Papers (`papers/`)
- `papers/master-preprint/`: [PDF](papers/master-preprint/QUANTUM-IMMUNITY-ITPOK-PREPRINT.pdf) · [TeX](papers/master-preprint/QUANTUM-IMMUNITY-ITPOK-PREPRINT.tex) · [Markdown](papers/master-preprint/QUANTUM-IMMUNITY-ITPOK-PREPRINT.md)
- `papers/iacr-eprint/`: [PDF](papers/iacr-eprint/QUANTUM-IMMUNITY-ITPOK-IACR-EPRINT.pdf) · [TeX](papers/iacr-eprint/QUANTUM-IMMUNITY-ITPOK-IACR-EPRINT.tex) · [Submission Metadata](papers/iacr-eprint/IACR-EPRINT-SUBMISSION-METADATA.md)
- `papers/companion-paper/`: [PDF](papers/companion-paper/HOW-QUANTUM-IMMUNITY-IS-ACHIEVED-COMPANION.pdf) · [TeX](papers/companion-paper/HOW-QUANTUM-IMMUNITY-IS-ACHIEVED-COMPANION.tex) · [Markdown](papers/companion-paper/HOW-QUANTUM-IMMUNITY-IS-ACHIEVED-COMPANION.md) · [preamble.tex](papers/companion-paper/preamble.tex)

### Slide Deck & Transcript (`slides/`)
- [ITPOK-QUANTUM-IMMUNITY-SLIDE-DECK.pdf](slides/ITPOK-QUANTUM-IMMUNITY-SLIDE-DECK.pdf): 14-slide 16:9 presentation with line-art plates.
- [SLIDE-DECK-TRANSCRIPT.md](slides/SLIDE-DECK-TRANSCRIPT.md): spoken narration script for Slides 01 to 14 (~19 min).
- [build-deck.py](slides/build-deck.py): slide deck HTML-to-PDF renderer.

### Machine-Checked Lean 4.37.1 Proofs (`lean/`)
- [lean/README.md](lean/README.md): Lean setup, module index, and expected build output.
- [lean/run-lean.sh](lean/run-lean.sh): builds all 15 jobs, runs `AuditAxioms.lean`, and writes [lean/logs/lean-verification.log](lean/logs/lean-verification.log).
- [lean/AuditAxioms.lean](lean/AuditAxioms.lean): `#print axioms` audit (**17/24 zero-axiom**, **7/24 standard core**, **0 `sorryAx`**).
- Proof modules: [FieldSetup.lean](lean/ITPoK/FieldSetup.lean) · [ManyToOne.lean](lean/ITPoK/ManyToOne.lean) · [OneShotZK.lean](lean/ITPoK/OneShotZK.lean) · [QuadraticSoundness.lean](lean/ITPoK/QuadraticSoundness.lean) · [AppendixAF17.lean](lean/ITPoK/AppendixAF17.lean)

### Binary-Only Lab, Logs & PDF Report (`lab/`)
- [lab/README.md](lab/README.md) · [lab/LAB-GUIDE.md](lab/LAB-GUIDE.md) · [lab/LOGS-AND-REPORTS.md](lab/LOGS-AND-REPORTS.md)
- [lab/run-lab.sh](lab/run-lab.sh): verifies binary checksums, runs `itpok-lab`, builds PDF report, and executes CLI walkthrough.
- [lab/generate-report.py](lab/generate-report.py): replays both SHA-256 chains from genesis `0^64` and renders the HTTP6.org-styled PDF.
- `lab/bin/`: 6 stripped `arm64` Mach-O executables: `itpok-deal`, `itpok-prove`, `itpok-verify`, `itpok-simulate`, `itpok-view-law`, `itpok-lab` (zero Rust/Cargo source code shipped).
- `lab/evidence/`: [evidence-log.ndjson](lab/evidence/evidence-log.ndjson) · [nonce-journal.ndjson](lab/evidence/nonce-journal.ndjson) · [manifest.json](lab/evidence/manifest.json) · [validation-report.md](lab/evidence/validation-report.md) · [ITPOK-LAB-VALIDATION-REPORT.pdf](lab/evidence/ITPOK-LAB-VALIDATION-REPORT.pdf)

### NIST IR 8214C Validation Package (`nist-ir-8214c/`)
- [nist-ir-8214c/README.md](nist-ir-8214c/README.md): multi-platform pre-compiled binaries (`darwin-arm64`, `darwin-amd64`, `linux-arm64`, `linux-amd64`: `cells`, `deal`, `signer`, `verifier`, `view-law`), validation report PDF/MD, candidate filing PDF, proof reports, and 8 raw `.log.txt` verification logs (zero source code).
