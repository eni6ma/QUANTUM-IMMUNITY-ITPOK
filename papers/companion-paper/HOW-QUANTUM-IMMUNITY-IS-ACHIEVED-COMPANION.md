---
title: "Achieving Quantum Immunity Through Information-Theoretic Proofs of Knowledge"
subtitle: "A Companion Monograph Grounded in Shannon Theory, Post-Processing Bounds, Finite-Field Geometry, Machine-Checked Lean 4 Proofs, and Reproducible Binary Verification"
author:
  - "Dr. Lin Wang"
  - "Frank Dylan Rosario"
  - "Dr. Dawn Lipscomb"
  - "Dr. Octavia Sulea"
  - "Dr. Francisco Perez"
  - "Dr. Lucas Root"
  - "Maxwell Calixto"
  - "Robert Bloodgood III"
date: 'December 2026 \\ \vspace{0.4em} {\small Team: ENI6MA / Rosario Cybernetics}'
documentclass: article
classoption:
  - 10.5pt
  - letterpaper
geometry: margin=0.82in
toc: false
numbersections: false
---

\tableofcontents
\vspace{1em}

## Abstract

This companion white paper presents a step-by-step formal and conceptual derivation of how one-shot split-custody Information-Theoretic Proofs of Knowledge (ITPoK) achieve quantum immunity across both witness confidentiality and proof soundness. Rather than substituting one conjectured hard computational problem for another, the construction rests on classical information theory and elementary finite-field algebra. Starting from Claude Shannon's theorem on perfect secrecy (1949), each phase of the protocol is derived in sequence: affine split-custody provisioning over a prime field $\mathbb{F}_Q$, one-time-pad wire masking, deterministic challenge binding, triangular closing blinding, silent wire joining without witness reconstruction, finite-field quadratic root counting, and durable burn-before-validate single-use enforcement.

Confidentiality against unbounded quantum adversaries follows by composing three foundational results: exact conditional uniformity and $Q$-to-$1$ fiber indeterminacy (yielding mutual information $I(W; \mathsf{sh}_V, \tau_{\mathrm{tr}} \mid X) = 0$), the quantum Data Processing Inequality for completely positive trace-preserving (CPTP) maps, and Helstrom trace-distance indistinguishability combined with Holevo's bound. Soundness follows independently from the Fundamental Theorem of Algebra over $\mathbb{F}_Q$, which restricts any nonzero quadratic residual polynomial to at most two distinct roots and yields the exact minimax bound $\kappa_Q = \frac{3}{Q} - \frac{2}{Q^2}$. Complete reproduction instructions linking every claim to the machine-checked Lean 4.37.1 formalization and the stripped public binary lab with its 24-step hash-chained evidence bundle appear in Appendices A through C.

---

## 1. Foundations: Two Distinct Pillars of Quantum Immunity

Modern cryptographic proofs must protect two orthogonal security properties against an adversary equipped with an arbitrary quantum computer:

1. **Witness Confidentiality (Zero Knowledge / Hiding):** Even with unbounded quantum computation, unlimited memory, and full access to the verifier share $\mathsf{sh}_V = (\Delta, k)$ plus the entire public proof envelope $\Pi_{\mathrm{1S}}$, the adversary gains zero additional information about the private witness $W$ beyond what the public statement $X$ already implies.
2. **Proof Soundness (Forgery Resistance):** Even with unbounded quantum computation, a cheating prover who lacks a valid satisfying witness $W$ can persuade the verifier to output `ACCEPT` only with probability bounded by $\kappa_Q = \frac{3}{Q} - \frac{2}{Q^2}$ over a hidden verifier evaluation scalar $\Delta \in \mathbb{F}_Q$.

Conventional public-key systems couple both properties to conjectured computational hardness: integer factoring, discrete logarithms on elliptic curves, or noisy linear systems over Euclidean lattices. Quantum immunity in ITPoK separates both properties into exact mathematical invariants that hold purely by probability distribution and polynomial geometry.

- Confidentiality is a consequence of **bijective masking and Shannon equivocation** over $\mathbb{F}_Q$.
- Soundness is a consequence of **finite-field polynomial root counting** over $\mathbb{F}_Q$.
- Lifecycle durability is a consequence of **strict single-use enforcement** via a burn-before-validate append-only ledger.

---

## 2. Step 1: Shannon's Perfect Secrecy and Exact Equivocation (1949)

In *Communication Theory of Secrecy Systems* (1949), Claude Shannon defined a cryptosystem to possess **perfect secrecy** when the posterior distribution of the plaintext message $M$ given the observed ciphertext $C$ equals the prior distribution of $M$:

$$
\Pr[M = m \mid C = c] = \Pr[M = m] \qquad \text{for all } m, c \text{ with } \Pr[C = c] > 0.
$$

Equivalently, in terms of Shannon entropy $H(\cdot)$ and mutual information $I(\cdot ; \cdot)$:

$$
H(M \mid C) = H(M) \iff I(M; C) = H(M) - H(M \mid C) = 0.
$$

Shannon proved three necessary structural conditions for perfect secrecy:

1. **Key-Space Lower Bound:** The entropy of the secret key material must equal or exceed the entropy of the protected message ($|\mathcal{K}| \ge |\mathcal{M}|$).
2. **Uniformity:** Every valid message maps onto every observed ciphertext with equal probability under the uniform key distribution.
3. **Single-Use Discipline:** Each fresh independent secret mask protects exactly one message; reusing a mask destroys statistical independence and creates observable differences between plaintexts.

In a prime field $\mathbb{F}_Q$, the additive one-time pad $d = (v - u) \bmod Q$ realizes Shannon's conditions with exact equality. For any fixed message $v \in \mathbb{F}_Q$, the map $u \mapsto (v - u) \bmod Q$ is a bijection on $\mathbb{F}_Q$. When $u$ is drawn uniformly from $\mathbb{F}_Q$, the masked offset $d$ is uniformly distributed on $\mathbb{F}_Q$ regardless of $v$.

ITPoK applies this exact mechanism at **every single wire** of the arithmetic circuit and reinforces it with an affine residue share whose missing degrees of freedom preserve exact $Q$-to-$1$ equivocation before and after joining.

---

## 3. Step 2: Split-Custody Affine Setup and Exact $Q$-to-$1$ Ambiguity

During single-use provisioning (Algorithm 1), the dealer samples independent uniform scalars $\Delta \in \mathbb{F}_Q$, $u = (u_0, \dots, u_{D-1}) \in \mathbb{F}_Q^D$, and $\mu = (\mu_0, \dots, \mu_{D-1}) \in \mathbb{F}_Q^D$, where $D = n_{\mathrm{in}} + g + 1$ counts all $n_{\mathrm{in}}$ private inputs, all $g$ multiplication-gate outputs, and one reserved closing blinding row $* = D - 1$.

For every row $j \in \{0, \dots, D - 1\}$, the setup map evaluates the affine line $L_j(X) = \mu_j + u_j X$ at the verifier's hidden point $\Delta$:

$$
k_j = (\mu_j + u_j \cdot \Delta) \bmod Q. \tag{Eq. 1}
$$

Custody is physically and syntactically split into two mutually incompatible binary containers:

- The **Prover Share Container** ($\mathcal{C}_P$, tag `E6SHP1`, length $8 + 2Dw$ bytes) stores $(u, \mu)$.
- The **Verifier Share Container** ($\mathcal{C}_V$, tag `E6SHV1`, length $8 + (1 + D)w$ bytes) stores $(\Delta, k)$.

The setup transformation $\Phi_{\mathrm{setup}}(u_j, \mu_j, \Delta) = (k_j, u_j, \Delta)$ is an exact bijection over $\mathbb{F}_Q^3$ with explicit inverse:

$$
\Phi_{\mathrm{setup}}^{-1}(k_j, u_j, \Delta) = \bigl(u_j,\; (k_j - u_j \cdot \Delta) \bmod Q,\; \Delta\bigr). \tag{Eq. 12a}
$$

This algebraic structure establishes **Lemma 1 (Exact $Q$-to-$1$ Fiber)**: given the verifier's complete observation $(\Delta, k_j)$ on row $j$, **every** candidate slope $\bar{u}_j \in \mathbb{F}_Q$ pairs with exactly one valid intercept $\bar{\mu}_j = (k_j - \bar{u}_j \cdot \Delta) \bmod Q$ satisfying Eq. 1. Across all $D$ rows, the fiber of consistent prover secrets has exact cardinality $Q^D$:

$$
\Pr\bigl[u = \bar{u} \mid \mathsf{sh}_V = (\Delta, k)\bigr] = Q^{-D} \qquad \text{for every } \bar{u} \in \mathbb{F}_Q^D.
$$

From a Shannon perspective, the equivocation $H(u \mid \mathsf{sh}_V)$ equals the full unconditional entropy $H(u) = D \log_2 Q$ bits. The verifier holds zero uniquely determined slopes, zero uniquely determined intercepts, and zero classical public key whose inversion could recover the prover's state.

In the Lean 4 formalization, this step is machine-checked without `sorry` by `ITPoK.FieldSetup.phiSetup_left_inv`, `ITPoK.FieldSetup.phiSetup_right_inv`, and `ITPoK.FieldSetup.unique_intercept_for_slope`.

---

## 4. Step 3: Wire Masking, Silent Joining, and Witness-Reconstruction Avoidance

When proving a valid witness $W \in \mathbb{F}_Q^{n_{\mathrm{in}}}$, the signing circuit evaluates all direct circuit wires $v_0, \dots, v_{D-2}$ and encodes each direct wire using a fresh slope $u_j$:

$$
d_j = (v_j - u_j) \bmod Q, \qquad j = 0, \dots, D - 2. \tag{Eq. 2}
$$

The Offset Frame $d$ travels inside the Unidirectional Proof Envelope ($\Pi_{\mathrm{1S}}$) alongside the $223$-byte context header. Zero raw witness bytes, zero slopes $u_j$, zero intercepts $\mu_j$, and zero verifier scalars $\Delta$ appear on the channel.

Upon receiving $\Pi_{\mathrm{1S}}$, the validator derives challenge weights $\chi_0, \dots, \chi_{g-1} \in \mathbb{F}_Q$ strictly from public bindings and the Offset Frame $d$ via domain-separated SHA-256 with bitmask-and-reject filtering strictly below $Q$:

$$
H_{i, c} = \operatorname{SHA256}\bigl(\text{"E6CHI\textbackslash x01"} \parallel \mathrm{sid} \parallel \mathrm{BE}_{16}(\mathrm{nonce}) \parallel \mathrm{circuit\_id} \parallel \mathrm{stmt\_bind} \parallel \mathrm{BE}_w(d) \parallel \mathrm{BE}_4(i) \parallel \mathrm{BE}_4(c)\bigr). \tag{Eq. 3}
$$

The validator then performs **silent wire joining** inside ephemeral RAM:

$$
K_j^{\mathrm{dir}} = (k_j + d_j \cdot \Delta) \bmod Q = \bigl((\mu_j + u_j \cdot \Delta) + (v_j - u_j) \cdot \Delta\bigr) \bmod Q = (\mu_j + v_j \cdot \Delta) \bmod Q. \tag{Eq. 5}
$$

The random slope term $u_j \cdot \Delta$ cancels identically, leaving an authenticated affine representation $K_j^{\mathrm{dir}}$ of wire $v_j$ masked by the prover's unknown intercept $\mu_j$.

**Lemma 3 (Post-Join $Q$-to-$1$ Indeterminacy)** guarantees that even inside live validator RAM after joining, $K_j^{\mathrm{dir}}$ preserves exact $Q$-to-$1$ ambiguity over the underlying witness wire $v_j$: for every candidate wire value $\tilde{v}_j \in \mathbb{F}_Q$, there exists a unique intercept $\tilde{\mu}_j = (K_j^{\mathrm{dir}} - \tilde{v}_j \cdot \Delta) \bmod Q$ reproducing the exact same $K_j^{\mathrm{dir}}$. Consequently, verification separates two operations that conventional descriptions conflate:

- Validating the algebraic consistency of the computation.
- Recovering the underlying witness values.

Linear gates preserve this representation identically:

$$
K_a + K_b = (\mu_a + \mu_b) + (v_a + v_b)\Delta, \qquad c \cdot K_a = (c\mu_a) + (cv_a)\Delta \pmod Q.
$$

In Lean 4, these identities are machine-checked by `ITPoK.ManyToOne.offset_bijection_left`, `ITPoK.ManyToOne.silent_join_identity`, `ITPoK.ManyToOne.post_join_q_to_one`, `ITPoK.ManyToOne.linear_add_preserves_join`, and `ITPoK.ManyToOne.linear_scale_preserves_join`.

---

## 5. Step 4: Triangular Closing Blinding and Unconditional Zero Knowledge (Theorem 1)

Multiplication gates require quadratic consistency checks over joined representations. For each multiplication gate $i$ on wires $(a_i, b_i, c_i)$, the prover computes the mask-product and cross-term coefficients:

$$
A_{0,i} = (\mu_{a_i}\mu_{b_i}) \bmod Q, \qquad A_{1,i} = (v_{a_i}\mu_{b_i} + v_{b_i}\mu_{a_i} - \mu_{c_i}) \bmod Q.
$$

Using the reserved blinding row $* = D - 1$ (holding independent uniform elements $u_*, \mu_* \in \mathbb{F}_Q$), the prover aggregates all $g$ gates under weights $\chi_i$ into the closing scalars $(U, V)$ and output closing masks $\tau_\ell$:

$$
U = \Bigl(\mu_* + \sum_{i=0}^{g-1} \chi_i A_{0,i}\Bigr) \bmod Q, \qquad V = \Bigl(u_* + \sum_{i=0}^{g-1} \chi_i A_{1,i}\Bigr) \bmod Q, \qquad \tau_\ell = \mu_{z_\ell} \bmod Q. \tag{Eq. 4}
$$

For fixed direct offsets $d$ and challenge weights $\chi$, the closing map $\Psi_w^{\mathrm{1S}}(u_*, \mu_*, \mu_z) = (U, V, \tau)$ is a **triangular bijection** with explicit inverse:

$$
(\Psi_w^{\mathrm{1S}})^{-1}(U, V, \tau) = \Bigl(V - \sum_{i=0}^{g-1} \chi_i A_{1,i},\;\; U - \sum_{i=0}^{g-1} \chi_i A_{0,i},\;\; \tau\Bigr).
$$

This bijection delivers **Theorem 1 (Unconditional One-Shot Secrecy)**: because $(u_*, \mu_*)$ are independent uniform elements strictly excluded from `Derive_chi`, the joint distribution of the complete verifier view $(\mathsf{sh}_V, \tau_{\mathrm{tr}})$ is **identically distributed** for every valid witness $W$ satisfying the public statement $X$. The witness-free simulator (Algorithm 4) reproduces this exact distribution by sampling uniform $(d, V)$, computing $W(\Delta) = k_* + \sum_{i=0}^{g-1} \chi_i B_i$, and setting:

$$
U = (W(\Delta) - V \cdot \Delta) \bmod Q, \qquad \tau_\ell = (K_{z_\ell} - \mathrm{target}_\ell \cdot \Delta) \bmod Q.
$$

Therefore, the mutual information satisfies exact equality:

$$
I(W; \mathsf{sh}_V, \tau_{\mathrm{tr}} \mid X) = 0.
$$

Notice that the confidentiality theorem holds **independently of any cryptographic assumption on SHA-256**: even an adversary who predicts or inverts `Derive_chi` sees uniform $(u_*, \mu_*)$ absorbing every witness-dependent cross term in Eq. 4.

In Lean 4, this step is machine-checked by `ITPoK.OneShotZK.psi1S_left_inv`, `ITPoK.OneShotZK.psi1S_right_inv`, `ITPoK.OneShotZK.mul_gate_expansion`, and `ITPoK.OneShotZK.simulator_always_accepts`.

---

## 6. Step 5: From Shannon Equality to Quantum Immunity

Once $I(W; T \mid X) = 0$ (where $T = (\mathsf{sh}_V, \tau_{\mathrm{tr}})$ denotes the complete verifier-visible state and channel transcript), three foundational theorems of classical and quantum information theory immediately lift exact secrecy to full immunity against arbitrary quantum adversaries.

### 6.1 Quantum Data Processing Inequality

For any pair of valid witnesses $W_0, W_1$ satisfying statement $X$, let $p_0(t) = \Pr[T = t \mid W = W_0]$ and $p_1(t) = \Pr[T = t \mid W = W_1]$. Theorem 1 establishes exact distributional equality:

$$
p_0(t) = p_1(t) \qquad \text{for every } t \in \mathcal{T}.
$$

Represent any classical transcript $t$ as a computational-basis state $|t\rangle\langle t|$. The corresponding density matrices seen by a quantum adversary are:

$$
\rho_b = \sum_{t \in \mathcal{T}} p_b(t)\,|t\rangle\langle t|, \qquad b \in \{0, 1\}.
$$

Because $p_0(t) = p_1(t)$ identically, $\rho_0 = \rho_1$. By the **quantum Data Processing Inequality** (monotony of trace distance and quantum mutual information under completely positive trace-preserving maps), for **every** CPTP quantum channel $\mathcal{E}$ (including arbitrary fault-tolerant unitary circuits, ancilla registers, coherent superpositions, and adaptive measurements):

$$
I\bigl(W; \mathcal{E}(T) \mid X\bigr) \le I(W; T \mid X) = 0.
$$

### 6.2 Helstrom Trace-Distance Bound (1969)

The maximum distinguishing advantage achievable by any quantum measurement (POVM) between two density matrices $\rho_0$ and $\rho_1$ is governed by Helstrom's theorem:

$$
p_{\mathrm{succ}}^{\max} = \frac{1}{2} + \frac{1}{2} D(\rho_0, \rho_1), \qquad D(\rho_0, \rho_1) = \frac{1}{2}\lVert \rho_0 - \rho_1 \rVert_1.
$$

Since $\rho_0 = \rho_1$, the trace distance equals zero identically ($D(\rho_0, \rho_1) = 0$), fixing the optimal quantum guessing probability at exactly:

$$
p_{\mathrm{succ}}^{\max} = \frac{1}{2}.
$$

### 6.3 Holevo's Bound (1973)

If a quantum adversary encodes an ensemble $\{q_w, \rho_w\}$ of transcripts corresponding to candidate witnesses $w$ and applies any measurement yielding classical outcome $Y$, Holevo's theorem bounds the accessible mutual information by the Holevo quantity $\chi$:

$$
I(W; Y) \le \chi = S\Bigl(\sum_w q_w \rho_w\Bigr) - \sum_w q_w S(\rho_w),
$$

where $S(\rho) = -\operatorname{Tr}(\rho \log_2 \rho)$ is the von Neumann entropy. Because every valid witness generates the identical state $\rho_w = \rho$, the average state equals $\rho$ and every conditional entropy term equals $S(\rho)$, yielding:

$$
\chi = S(\rho) - S(\rho) = 0 \implies I(W; Y) = 0.
$$

### 6.4 Structural Absence of Shor, Grover, and Simon Targets

These bounds clarify the exact operational status of standard quantum algorithms against ITPoK:

- **Shor's Algorithm (Period Finding / Hidden Subgroup):** Operates on algebraic structures carrying hidden periodicity (multiplicative order modulo $N$ or discrete logarithms in cyclic groups). ITPoK contains zero RSA moduli, zero cyclic group generators, and zero elliptic-curve point multiplications; the verifier evaluates only finite-field additions and multiplications over $\mathbb{F}_Q$.
- **Grover's Algorithm (Unstructured Amplitude Amplification):** Achieves quadratic speedup when searching for a **unique** preimage matching a verifying predicate. On any single row of $\mathcal{C}_V$, Lemma 1 yields $Q$ exact solutions $(\bar{u}_j, \bar{\mu}_j)$ satisfying Eq. 1; across $D$ rows, $Q^D$ distinct secrets match the exact same share. Amplifying amplitude over a uniform fiber selects an arbitrary member of the $Q^D$-element equivalence class and leaves the adversary with zero information distinguishing the true witness.
- **Harvest-Now-Decrypt-Later (SNDL):** Archiving every public envelope $\Pi_{\mathrm{1S}}$ yields a permanent record whose mutual information with $W$ equals zero across unbounded future compute.

---

## 7. Step 6: Quadratic Soundness via Finite-Field Root Counting (Theorem 2)

While confidentiality arises from Shannon equivocation, **soundness** arises from finite-field polynomial geometry. For each multiplication gate $i$, expanding $B_i = K_{a_i} K_{b_i} - K_{c_i}\Delta$ yields:

$$
B_i = A_{0,i} + A_{1,i}\Delta + e_i \Delta^2, \qquad e_i = (v_{a_i} v_{b_i} - v_{c_i}) \bmod Q.
$$

Aggregating all $g$ gates with challenge weights $\chi_i$ yields $W(\Delta) = k_* + \sum_{i=0}^{g-1} \chi_i B_i$. The verifier checks:

$$
\mathrm{fg} = \bigl(W(\Delta) - (U + V\Delta)\bigr) \bmod Q, \qquad \mathrm{ds}_\ell = \bigl((K_{z_\ell} - \mathrm{target}_\ell \cdot \Delta) - \tau_\ell\bigr) \bmod Q. \tag{Eq. 6}
$$

When a prover substitutes an invalid witness having at least one nonzero gate error $e_{i^*} \neq 0$, the acceptance condition $\mathrm{fg} = 0$ becomes a quadratic polynomial equation in the verifier's hidden scalar $\Delta \in \mathbb{F}_Q$:

$$
F(\Delta) = E(\chi)\Delta^2 + B_1 \Delta + B_0 = 0 \pmod Q, \qquad E(\chi) = \sum_{i=0}^{g-1} \chi_i e_i.
$$

Two elementary facts over any prime field $\mathbb{F}_Q$ govern the probability that $F(\Delta) = 0$:

1. **Hyperplane Cancellation Probability:** Because $e_{i^*} \neq 0$, for any fixed choice of all other weights $\chi_{i \neq i^*}$, there exists exactly one canceling weight $\chi_{i^*}$ setting $E(\chi) = 0$. Under uniform $\chi$, $\Pr[E(\chi) = 0] = \frac{1}{Q}$.
2. **At Most Two Roots:** Whenever $E(\chi) \neq 0$, the nonzero quadratic $F(\Delta)$ factors as $( \Delta - r ) \bigl( E(\Delta + r) + B_1 \bigr)$ at any root $r$. Because $\mathbb{F}_Q$ has zero nontrivial zero divisors, $F(\Delta)$ possesses at most **two distinct roots** in $\mathbb{F}_Q$, so $\Pr[F(\Delta) = 0 \mid E(\chi) \neq 0] \le \frac{2}{Q}$.

Combining both events yields the exact minimax soundness bound (Eq. 13), completely independent of circuit size $g$:

$$
\kappa_Q = \frac{1}{Q} + \Bigl(1 - \frac{1}{Q}\Bigr)\frac{2}{Q} = \frac{3}{Q} - \frac{2}{Q^2}. \tag{Eq. 13}
$$

- For $Q = 17$: $\kappa_{17} = \frac{49}{289} \approx 0.169550$.
- For $Q_1 = 2^{130} - 5$: $\kappa_{Q_1} \approx 2^{-128.42}$.
- For $Q_2 = 2^{194} - 33$: $\kappa_{Q_2} \approx 2^{-192.42}$.

The bound is tight: the polynomial $F(\Delta) = \chi_0 \Delta (\Delta - 1)$ vanishes at the exact two distinct roots $\Delta = 0$ and $\Delta = 1$ for every nonzero $\chi_0 \in \mathbb{F}_Q$. In Lean 4, this entire argument is machine-checked by `ITPoK.QuadraticSoundness.quad_sub_factor`, `ITPoK.QuadraticSoundness.quadratic_at_most_two_roots`, `ITPoK.QuadraticSoundness.minimax_tightness_witness`, `ITPoK.QuadraticSoundness.kappa_formula_exact`, and `ITPoK.QuadraticSoundness.kappa_17_exact`.

Note the clean separation of cryptographic assumptions: confidentiality (`Theorem 1`) holds unconditionally without any hash assumption, while non-interactive one-shot soundness relies on `Derive_chi` behaving as an unpredictable binding challenge over the masked Offset Frame $d$ (with optional three-move interactivity removing even the hash model from soundness).

---

## 8. Step 7: Burn-Before-Validate Single-Use Enforcement

Shannon's single-use requirement is strictly load-bearing. If a blinding row $(u_*, \mu_*)$ is reused across two distinct messages or witnesses, subtracting the two transcripts cancels the mask and exposes witness-dependent linear combinations.

Our empirical lab demonstrates this exact boundary quantitatively:

- Over $\mathbb{F}_5$ with free single-use blinding ($625$ shares per witness), $L_1 = 0$ and $I(W; \mathsf{sh}_V, \tau_{\mathrm{tr}} \mid X) = 0.000000000000$ bits.
- Over $\mathbb{F}_5$ with the blinder fixed ($u_* = \mu_* = 0$), the shared tuple count drops from $625/625$ to $13/25$, $L_1$ jumps to $24$, and mutual information rises to $0.480000$ bits.

To uphold Shannon's single-use invariant under real-world crashes, power loss, and replay attacks, Algorithm 3 enforces a strict durable sequence before reading $\mathsf{sh}_V$:

1. Replay the append-only SHA-256 hash-chained nonce ledger (`nonce-journal.ndjson`) from genesis `0^64`, validating sequential numbering and every entry digest.
2. Abort immediately on any previously observed nonce with `opened_delta = false` and `circuit_checked = false`.
3. Append `STATE_BURNED` with `fsync` on both the ledger file and its parent directory strictly before opening `sh_V.bin`.
4. Open `E6SHV1` with strict magic, length, and canonical `< Q` checks (`ERR_CUSTODY` on cross-role opens).
5. Perform silent wire joining, check `fg = 0` and every `ds_l = 0`, emit the 1-bit verdict, append `STATE_RETIRED`, zeroize live RAM, and overwrite plus unlink `sh_V.bin`.

---

## 9. Complete Chain of Quantum Immunity

| Layer | Theory / Mechanism | Formal Result | Lean 4 Verification |
|---|---|---|---|
| Setup Custody | Affine line evaluation over $\mathbb{F}_Q$ | Exact $Q$-to-$1$ fiber, $H(u \mid \mathsf{sh}_V) = D \log_2 Q$ | `ITPoK.FieldSetup.unique_intercept_for_slope` |
| Wire Transport | Additive one-time pad over $\mathbb{F}_Q$ | Bijective masking, zero raw witness bytes | `ITPoK.ManyToOne.offset_bijection_left` |
| Live Verification | Silent joining $K_j = k_j + d_j \Delta$ | Post-join $Q$-to-$1$ witness indeterminacy | `ITPoK.ManyToOne.silent_join_identity` |
| Closing Frame | Triangular bijection $\Psi_w^{\mathrm{1S}}$ | $I(W; \mathsf{sh}_V, \tau_{\mathrm{tr}} \mid X) = 0$ | `ITPoK.OneShotZK.psi1S_left_inv` |
| Quantum Channel | Data Processing, Helstrom, Holevo | $D(\rho_0, \rho_1) = 0$, $p_{\mathrm{succ}}^{\max} = 1/2$, $\chi = 0$ | Consequence of `Theorem 1` |
| Soundness | Quadratic root counting over $\mathbb{F}_Q$ | $\kappa_Q = \frac{3}{Q} - \frac{2}{Q^2}$ (tight at roots $0, 1$) | `ITPoK.QuadraticSoundness.quadratic_at_most_two_roots` |
| Lifecycle | Burn-before-validate ledger + wipe | Enforces Shannon single-use discipline | Validated by Lab Exp 4 & 4b |

---

## Appendix A: Lean 4.37.1 Formalization Cross-Reference

The machine-checked Lean 4 formalization resides in the companion build workspace at `quantum-immunity-lab/lean/` (`leanprover/lean4:v4.37.1`, zero external dependencies, zero `sorry` statements):

- `lean/ITPoK/FieldSetup.lean`: `CommRing`, `NoZeroDiv`, `phiSetup`, `phiSetupInv`, `phiSetup_left_inv`, `phiSetup_right_inv`, `unique_intercept_for_slope`.
- `lean/ITPoK/ManyToOne.lean`: `offsetEncode`, `offsetDecodeSlope`, `offset_bijection_left`, `silent_join_identity`, `post_join_q_to_one`, `linear_add_preserves_join`, `linear_scale_preserves_join`.
- `lean/ITPoK/OneShotZK.lean`: `psi1S`, `psi1SInv`, `psi1S_left_inv`, `psi1S_right_inv`, `mul_gate_expansion`, `simulator_always_accepts`.
- `lean/ITPoK/QuadraticSoundness.lean`: `quadEval`, `diff_of_squares`, `quad_sub_factor`, `quadratic_at_most_two_roots`, `minimax_tightness_witness`, `kappa_formula_exact`, `kappa_17_exact`.
- `lean/ITPoK/AppendixAF17.lean`: `appendix_a_witness_valid`, `appendix_a_k_values`, `appendix_a_d_values`, `appendix_a_closing`, `appendix_a_joined_K`, `appendix_a_residuals`, `appendix_a_17_to_1_pre_join`, `appendix_a_17_to_1_post_join`.

To rebuild and verify all 15 Lean jobs from source:

```bash
cd /Users/rosario/work/NIST-ENI6MA/quantum-immunity-lab/lean
lake build
```

Expected result: `Build completed successfully (15 jobs).`

---

## Appendix B: Reproducing the Lab via Public Binaries and Evidence Logs

The standalone binary-only public release resides at `quantum-immunity-public-release/` and publishes stripped `arm64` Mach-O executables with zero source code:

```bash
cd /Users/rosario/work/NIST-ENI6MA/quantum-immunity-public-release
shasum -a 256 -c SHA256SUMS.txt
./run-lab.sh
```

Running `./run-lab.sh` executes four verified stages:

1. **Binary Checksum Verification:** Confirms SHA-256 digests of all 6 binaries (`itpok-deal`, `itpok-prove`, `itpok-verify`, `itpok-simulate`, `itpok-view-law`, `itpok-lab`).
2. **8-Experiment Guided Lab (`itpok-lab --evidence-dir ./evidence`):** Logs 24 SHA-256 hash-chained validation steps to `evidence/evidence-log.ndjson`, preserves the Experiment 4 ledger in `evidence/nonce-journal.ndjson`, writes `evidence/validation-report.md`, and emits `evidence/manifest.json`.
3. **HTTP6.org-Styled PDF Report Generation (`generate-report.py`):** Independently replays both SHA-256 chains from genesis `0^64`, aborts on any mismatch, and renders the 8-page Letter PDF `evidence/ITPOK-LAB-VALIDATION-REPORT.pdf`.
4. **End-to-End CLI Walkthrough:** Executes `itpok-deal --demo-f17`, `itpok-prove`, `itpok-verify` (`ACCEPT`), replay `itpok-verify` (`REJECT` with `opened_delta: false`), `itpok-simulate --field q1`, and `itpok-view-law`.

---

## Appendix C: Verified Empirical Evidence Snapshot

Recorded from the verified release execution of `quantum-immunity-public-release/run-lab.sh`:

- **Total Evidence Steps:** `24 / 24 PASS`
- **Evidence Chain Genesis:** `0000000000000000000000000000000000000000000000000000000000000000`
- **Evidence Chain Tip Hash:** `811da8dd21b0c9439cc1d9af0ae1d812f76505fc92b762718a9011823236608c`
- **Nonce Ledger Replay:** `2` entries (`seq 0: STATE_BURNED`, `seq 1: STATE_RETIRED`, `verdict: ACCEPT`), tip `695f56bc78b1fcabc9672b9775c6d071527d5b5461ed291a87cfb25ae19e2301`
- **Appendix A Exact Trace ($\mathbb{F}_{17}$):** $\Delta = 5$, $k = [15, 5, 2, 3]$, $v = [11, 7, 9]$, $d = [2, 3, 14]$, $\chi_0 = 3$, $(U, V, \tau_0) = (14, 7, 10)$, $K = [8, 3, 4]$, $B_0 = 4$, $W(\Delta) = 15$, $\mathrm{fg} = 0$, $\mathrm{ds}_0 = 0$
- **Pre-Join & Post-Join Ambiguity:** `17/17` unique intercepts pre-join and `17/17` unique intercepts post-join
- **Production Profiles ($g = 3$, $D = 7$):**
  - $Q_1 = 2^{130} - 5$: `E6SHP1` = `246 B`, `E6SHV1` = `144 B`, `Pi_1S` = `378 B`, $\kappa_{Q_1} \approx 2^{-128.42}$, `ACCEPT`
  - $Q_2 = 2^{194} - 33$: `E6SHP1` = `358 B`, `E6SHV1` = `208 B`, `Pi_1S` = `450 B`, $\kappa_{Q_2} \approx 2^{-192.42}$, `ACCEPT`
- **Exhaustive View-Law Audits:**
  - $\mathbb{F}_5$ honest (`625` shares): `L1 = 0`, $I = 0.000000000000$ bits, shared = `625/625`
  - $\mathbb{F}_5$ fixed-blinder control (`25` shares): `L1 = 24`, $I = 0.480000$ bits, shared = `13/25`
  - $\mathbb{F}_{17}$ honest (`4,913` tuples): `L1 = 0`, $I = 0.000000000000$ bits, shared = `289/289`
- **Quadratic Soundness Sweep ($\mathbb{F}_{17}$):** `33/289 = 0.114187 <= kappa_17 = 49/289 = 0.169550`; tightness witness $F(\Delta) = 7\Delta(\Delta - 1)$ has exact roots `[0, 1]`
- **Generated PDF Validation Report:** `ITPOK-LAB-VALIDATION-REPORT.pdf` (`8` pages, Letter `612 x 792 pts`, `892,204` bytes, SHA-256 `b13549191bd99080814175d05e1e2f2ccf1e2b2fff27abaaea226ffee021a830`)

---

## References

1. C. E. Shannon, *Communication Theory of Secrecy Systems*, Bell System Technical Journal, Vol. 28, No. 4, pp. 656 to 715, 1949.
2. C. W. Helstrom, *Quantum Detection and Estimation Theory*, Journal of Statistical Physics, Vol. 1, pp. 231 to 252, 1969.
3. A. S. Holevo, *Bounds for the Quantity of Information Transmitted by a Quantum Communication Channel*, Problems of Information Transmission, Vol. 9, No. 3, pp. 177 to 183, 1973.
4. T. M. Cover and J. A. Thomas, *Elements of Information Theory*, 2nd Edition, Wiley, 2006.
5. M. A. Nielsen and I. L. Chuang, *Quantum Computation and Quantum Information*, Cambridge University Press, 2000.
6. P. W. Shor, *Algorithms for Quantum Computation: Discrete Logarithms and Factoring*, Proceedings of the 35th Annual Symposium on Foundations of Computer Science (FOCS), pp. 124 to 134, 1994.
7. L. K. Grover, *A Fast Quantum Mechanical Algorithm for Database Search*, Proceedings of the 28th Annual ACM Symposium on Theory of Computing (STOC), pp. 212 to 219, 1996.
8. D. R. Simon, *On the Power of Quantum Computation*, Proceedings of the 35th Annual Symposium on Foundations of Computer Science (FOCS), pp. 116 to 123, 1994.
9. Team ENI6MA / Rosario Cybernetics, *Quantum Immunity of Information-Theoretic Proofs of Knowledge*, Companion Pre-Print White Paper, December 2026.
