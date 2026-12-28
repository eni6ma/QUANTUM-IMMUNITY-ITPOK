# Spoken Dialog Transcript: Achieving Quantum Immunity Through Information-Theoretic Proofs of Knowledge

Companion voice-over script for the 14-slide 16:9 presentation `ITPOK-QUANTUM-IMMUNITY-SLIDE-DECK.pdf`. Estimated runtime: 18 to 20 minutes at a measured technical briefing pace.

---

## Slide 01: Title and Mission (0:00 to 1:15)

**Visual cue:** Title slide showing the line-art plate breaking away from classical public-key inversion.

**Spoken Dialog:**
Welcome. In this briefing, we walk through how Information-Theoretic Proofs of Knowledge achieve genuine quantum immunity. Notice the distinction right on the cover: rather than swapping factoring or elliptic curves for another hard computational problem, this architecture removes the classical public-key inversion target altogether. Every claim we make here is backed in three independent ways: closed-form theory starting from Shannon's 1949 secrecy theorem, machine-checked Lean 4.37.1 proofs with zero sorry statements, and a standalone binary-only lab that anyone can verify offline in under ten seconds.

---

## Slide 02: What You Will Learn in This Briefing (1:15 to 2:30)

**Visual cue:** Two-theorem separation plate illustrating confidentiality on one side and soundness on the other.

**Spoken Dialog:**
Here is our roadmap. First, we separate two properties that many systems tangle together: witness confidentiality, which is governed by Theorem 1, and proof soundness, which is governed by Theorem 2. Second, you will see how split-custody residues let a verifier validate an entire arithmetic circuit without ever reconstructing a single secret witness value. Third, we lift exact classical zero mutual information into quantum immunity using the Data Processing Inequality, Helstrom's trace distance, and Holevo's bound. Finally, we show you how to inspect the Lean 4 axiom audit and run the public binary lab yourself to confirm every number.

---

## Slide 03: Two Halves Instead of a Classical Public Key (2:30 to 4:00)

**Visual cue:** Two-halves line-art metaphor showing prover line coefficients and verifier evaluated point.

**Spoken Dialog:**
In a conventional public-key system, the verifier holds a public key derived from a private key by a one-way function. Here, the dealer samples fresh random scalars over a prime field: a slope $u_j$, an intercept $\mu_j$, and a hidden verifier evaluation point $\Delta$. The dealer computes the single equation on screen, $k_j = (\mu_j + u_j \cdot \Delta) \bmod Q$. The prover keeps the line coefficients $(u_j, \mu_j)$, and the verifier receives only the evaluated point $(\Delta, k_j)$. There is no public key on disk, no public key in transit, and no public key inside verifier RAM.

---

## Slide 04: Why Shor, Grover, and SNDL Lose Their Target (4:00 to 5:30)

**Visual cue:** Attack-elimination synthesis plate mapping quantum attacks against absent targets.

**Spoken Dialog:**
When people ask how this behaves against quantum computers, the answer comes directly from the structure you just saw. Shor's algorithm accelerates period finding on RSA moduli, discrete logs, and elliptic curves; none of those objects exist anywhere in this protocol. Grover's algorithm speeds up searching for a unique preimage; here, every single row of the verifier share matches $Q$ distinct line coefficients, or $Q^D$ across the circuit. And for harvest-now-decrypt-later archiving, storing every proof envelope forever gives an attacker a permanent record whose mutual information with the witness is identically zero.

---

## Slide 05: Hard Split-Custody Containers (5:30 to 6:45)

**Visual cue:** Dual container diagram showing `E6SHP1` and `E6SHV1` magic headers and cross-open refusal.

**Spoken Dialog:**
At the implementation boundary, split custody is enforced physically and syntactically before any field arithmetic runs. The prover container, tagged `E6SHP1`, has exact byte length $8 + 2Dw$ and holds only slopes and intercepts. The verifier container, tagged `E6SHV1`, has exact byte length $8 + (1+D)w$ and holds only $\Delta$ and residues $k$. Handing either container to the wrong role triggers an immediate `ERR_CUSTODY` abort. Furthermore, every decoded element must be strictly less than the prime modulus $Q$; in Experiment 5b of our lab, overwriting $\Delta$ with exact $Q_1$ is rejected cleanly.

---

## Slide 06: Exact $Q$-to-$1$ Ambiguity on Every Wire (6:45 to 8:15)

**Visual cue:** $Q$-to-$1$ fiber plate showing all candidate slopes pairing with unique intercepts.

**Spoken Dialog:**
This slide captures Lemma 1, the core Shannon equivocation result. Because $k_j = (\mu_j + u_j \cdot \Delta) \bmod Q$, the setup map $\Phi_{\mathrm{setup}}$ is a bijection with explicit inverse $\bar{\mu}_j = (k_j - \bar{u}_j \cdot \Delta) \bmod Q$. Pick any candidate slope $\bar{u}_j$ you like; there is exactly one intercept that reproduces the verifier's exact observed point. In our Appendix A worked example over $\mathbb{F}_{17}$ with $\Delta = 5$ and $k_0 = 15$, all 17 out of 17 candidates match identically. The verifier's conditional entropy over the prover's slopes stays at the full unconditional entropy, $D \log_2 Q$ bits.

---

## Slide 07: One-Time-Pad Offsets and Silent Wire Joining (8:15 to 9:45)

**Visual cue:** Silent join diagram illustrating cancellation of $u_j \cdot \Delta$ inside ephemeral RAM.

**Spoken Dialog:**
Now watch how a proof is actually checked. For every direct wire $v_j$, the prover sends a one-time-pad masked offset $d_j = (v_j - u_j) \bmod Q$. Zero raw witness bytes cross the channel. Inside ephemeral RAM, the verifier computes $K_j = (k_j + d_j \cdot \Delta) \bmod Q$. The random slope term $u_j \cdot \Delta$ cancels identically, leaving $\mu_j + v_j \cdot \Delta$. That is silent wire joining: the verifier obtains an authenticated representation of the computation without isolating $v_j$. Even after joining, Lemma 3 holds: $K_0 = 8$ in $\mathbb{F}_{17}$ still matches all 17 possible witness values.

---

## Slide 08: Triangular Closing Blinding and Witness-Free Simulation (9:45 to 11:15)

**Visual cue:** Theorem 1 plate highlighting the reserved blinding row $* = D - 1$ and triangular bijection.

**Spoken Dialog:**
To check multiplication gates without leaking cross terms, we reserve one extra blinding row at index $* = D - 1$. Its fresh uniform elements $u_*$ and $\mu_*$ are strictly excluded from the SHA-256 challenge derivation `Derive_chi`. That turns the closing frame $(U, V, \tau)$ into a triangular bijection with an explicit inverse. As a result, Algorithm 4 can synthesize a completely valid, accepting proof envelope over $Q_1 = 2^{130}-5$ using only the verifier share, session ID, and nonce, with zero witness input. That proves Theorem 1: exact mutual information equals zero, with zero reliance on any hash assumption for secrecy.

---

## Slide 09: From Shannon Equality to Quantum Immunity (11:15 to 12:45)

**Visual cue:** Dual uniformity plate connecting classical distribution equality to quantum bounds.

**Spoken Dialog:**
Once two witnesses produce identical classical transcript distributions, three textbook theorems carry us straight to quantum immunity. First, by the quantum Data Processing Inequality, no completely positive trace-preserving quantum channel, no unitary circuit, and no adaptive measurement can increase mutual information above zero. Second, because the transcript density matrices satisfy $\rho_0 = \rho_1$, Helstrom's bound puts the trace distance at zero and fixes the optimal quantum guessing probability at exactly one half. Third, Holevo's accessible-information quantity $\chi$ collapses to zero. On screen you can also see our empirical $\mathbb{F}_5$ audit: zero bits leaked when blinded, versus $0.48$ bits leaked when we intentionally fix the blinder as a negative control.

---

## Slide 10: Quadratic Soundness Over Finite Field $\mathbb{F}_Q$ (12:45 to 14:15)

**Visual cue:** Parabola root-counting plate illustrating at most two distinct roots over $\mathbb{F}_Q$.

**Spoken Dialog:**
Confidentiality comes from Shannon equivocation; soundness comes from polynomial geometry. If a cheating prover injects any nonzero error on a multiplication gate, the acceptance check collapses into a quadratic equation $F(\Delta) = E(\chi)\Delta^2 + B_1\Delta + B_0 = 0$ in the hidden scalar $\Delta$. The leading term cancels with probability $1/Q$. When it is nonzero, a quadratic over a prime field has at most two distinct roots. Combining those gives the exact minimax bound $\kappa_Q = 3/Q - 2/Q^2$, completely independent of circuit size $g$. Over $\mathbb{F}_{17}$, our exhaustive sweep hits at most $33/289$, safely inside the theoretical bound $49/289$, and the tightness witness $\chi_0 \Delta(\Delta - 1)$ hits exact roots zero and one.

---

## Slide 11: Burn-Before-Validate Ledger Durability (14:15 to 15:30)

**Visual cue:** Burn-before-validate ledger sequence showing `STATE_BURNED`, `fsync`, open, `STATE_RETIRED`, and wipe.

**Spoken Dialog:**
Shannon secrecy requires strict single-use discipline. Our negative control proved why: reusing or fixing a blinder breaks independence. In Algorithm 3, durability comes first. The validator replays the append-only SHA-256 nonce ledger from genesis, refuses any seen nonce immediately, and appends `STATE_BURNED` with file and directory `fsync` strictly before opening `sh_V.bin`. Only after that durable burn does it join wires, check residuals, emit a one-bit verdict, append `STATE_RETIRED`, zeroize live RAM, and overwrite plus unlink the share file. Replaying nonce 9001 aborts with `opened_delta` and `circuit_checked` both false.

---

## Slide 12: Distributed S7 Custody and Decoupled Receipts (15:30 to 16:30)

**Visual cue:** Distributed committee plate showing S7 shares and decoupled SP 800-208 receipts.

**Spoken Dialog:**
Beyond the single-verifier one-shot core, the same split-custody geometry scales cleanly to distributed deployments. Under the S7 profile, preprocessing and verification are shared across committee members with Round 5 erasure and one-bit multiplicative rejection masking so rejected queries leak zero structural hints. Downstream post-ACCEPT receipts using SP 800-208 stateful hash-based signatures (`LMS`/`XMSS`) bind exclusively to the public summary $M$, keeping signature key life completely decoupled from witness custody.

---

## Slide 13: Machine-Checked Lean 4.37.1 Proofs (16:30 to 17:45)

**Visual cue:** Proof verification plate representing the 5 Lean modules and axiom audit.

**Spoken Dialog:**
Every core algebraic claim in the paper is formalized in Lean 4.37.1 with zero external dependencies and zero `sorry` statements across five focused modules: `FieldSetup`, `ManyToOne`, `OneShotZK`, `QuadraticSoundness`, and `AppendixAF17`. Running `lake build` completes cleanly across all 15 jobs in seconds. Even stronger, our `AuditAxioms.lean` script checks every single theorem: 17 out of 24 depend on zero axioms whatsoever, purely kernel reduction and constructive algebra, and the remaining 7 rely strictly on Lean's standard core axioms.

---

## Slide 14: Reproducible Public Binary Lab (17:45 to 19:00)

**Visual cue:** One-shot verification plate paired with the public binary lab workflow.

**Spoken Dialog:**
To wrap up, everything you need to test this offline is right inside the repository. The `lab/` folder ships six stripped `arm64` binaries with zero Rust or Cargo source code, SHA-256 checksums, and an automated runner. Running `lab/run-lab.sh` verifies all checksums, runs all 24 evidence-logged steps, replays both hash chains from genesis, and generates an eight-page visual PDF validation report. Across three consecutive independent runs, the evidence chain tip hash matched bit for bit, and our tamper-resistance test confirmed the report generator immediately rejects any altered log line. Thank you for watching, and happy verifying.
