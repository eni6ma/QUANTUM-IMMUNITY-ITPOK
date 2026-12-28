---
geometry: "margin=0.72in,headheight=14pt,includeheadfoot"
papersize: letter
fontsize: 10pt
colorlinks: true
linkcolor: blue
urlcolor: blue
citecolor: blue
toc: false
---

```{=latex}
\thispagestyle{empty}
\begin{center}
\vspace*{0.6cm}
{\small\textsc{Public Technical Pre-Print White Paper}}\\[1.1em]
{\Huge\bfseries Quantum Immunity of Information-Theoretic Proofs of Knowledge}\\[0.8em]
{\large Split-Custody One-Shot Verification, Exact Finite-Field Soundness,\\and Architectural Elimination of Public-Key Inversion}\\[1.4em]
\rule{0.72\linewidth}{0.8pt}\\[1.0em]
{\normalsize\bfseries Team: ENI6MA / Rosario Cybernetics}\\[0.6em]
{\normalsize
Dr.\ Lin Wang $\cdot$ Frank Dylan Rosario $\cdot$ Dr.\ Dawn Lipscomb $\cdot$ Dr.\ Octavia Sulea\\[0.25em]
Dr.\ Francisco Perez $\cdot$ Dr.\ Lucas Root $\cdot$ Maxwell Calixto $\cdot$ Robert Bloodgood III
}\\[1.0em]
{\small 27 December 2026 $\cdot$ Architecture: ITPoK (RW-S6 / RW-S6-DV with S7)}\\[0.35em]
{\small Prime Fields: $\mathbb{F}_{Q_1}$ ($Q_1 = 2^{130}-5$) and $\mathbb{F}_{Q_2}$ ($Q_2 = 2^{194}-33$) $\cdot$ 43 Illustrated Plates}\\[0.9em]
\rule{0.72\linewidth}{0.8pt}
\vspace*{0.4cm}
\end{center}
\newpage
\setcounter{tocdepth}{2}
\tableofcontents
\newpage
```

**Document Role:** Unified master specification of ITPoK (RW-S6 and RW-S6-DV with S7), establishing the **one-shot single-payload split-custody construction** (the **Unidirectional Proof Envelope** ($\Pi_{\mathrm{1S}}$)) as the core architecture, with optional three-move interactivity documented as an additional feature attribute of the same construction.  
**Scope:** Completely self-contained mathematical, algorithmic, and operational reference covering binary framing, split-custody containers, complete axioms, lemmas, formal proofs, deductive immunity against observation, trapdoors, and quantum attacks, distributed S7 preprocessing, structured projection geometries, empirical verification, and published bibliography.

---

## Abstract

We introduce ITPoK (RW-S6 and RW-S6-DV with S7), a freestanding, one-shot proof-of-knowledge architecture that eliminates public-key inversion, cyclic-group trapdoors, lattice norm bounds, and global trusted-setup parameters from its security foundation. Grounded in the construction premise of independent, uniformly distributed elements over a prime finite field $\mathbb{F}_Q$ ($Q_1 = 2^{130} - 5$ or $Q_2 = 2^{194} - 33$) with enforced custody and nonce isolation, the architecture establishes **seven tightly integrated novel primitives**: (1) **split-custody half-residue encoding**, partitioning affine rows $k_j = (\mu_j + u_j \cdot \Delta) \bmod Q$ across incompatible binary containers (**Prover Share Container** $\mathcal{C}_P$ holding $(u, \mu)$ and **Verifier Share Container** $\mathcal{C}_V$ holding $(\Delta, k)$) so every observed point $(\Delta, k_j)$ leaves exactly $Q$ valid coefficient pairs consistent via $\bar{\mu}_j = (k_j - \bar{u}_j \cdot \Delta) \bmod Q$; (2) **silent authenticated wire joining without witness reconstruction**, computing $K_j^{\mathrm{dir}} = (k_j + d_j \cdot \Delta) \bmod Q = (\mu_j + v_j \cdot \Delta) \bmod Q$ inside ephemeral RAM while preserving exact $Q$-to-$1$ indeterminacy on every wire; (3) **one-shot deterministic challenge derivation** ($\mathsf{Derive}\chi$) inside the **Unidirectional Proof Envelope** ($\Pi_{\mathrm{1S}}$), hashing strictly public metadata and masked offsets $d$ while excluding $(W, \Delta, u_*)$ to keep secrecy completely independent of hash hardness; (4) **reserved-row minimax quadratic soundness**, collapsing all $g$ multiplication gates through closing blinder row $* = D - 1$ into a single degree-$2$ residual polynomial with gate-count-independent knowledge error $\kappa_Q = \frac{3}{Q} - \frac{2}{Q^2}$ (one-shot Random Oracle bound $\le 1 - (1 - \kappa_Q)^{q_H} \le q_H \kappa_Q$; interactive pure-IT minimax equality via optional three-move mode); (5) a **burn-before-validate single-use Hash-Chained Nonce Ledger** ($\mathcal{L}$), persisting Burned State with durable file and directory fsync strictly prior to opening the Verifier Share File ($\mathsf{sh}_V$), followed by Retired State, In-Memory Field Zeroization, and Secure Disk Erasure; (6) **distributed S7 full-collusion privacy** ($f_{\mathrm{ZK}}^{\mathcal{V}} = n$ via Round 5 erasure of $[u_j]_{t_D}$) with one-bit multiplicative rejection masking ($\tilde{F}_r = (\rho_r F_r + Z_r) \bmod Q$) and decoupled post-ACCEPT SP 800-208 LMS/XMSS receipts over a $144$-byte public summary $M$; and (7) **structured balanced-projection circuit binding** via the S3 three-projection bijection ($50{,}050 = 70 \times 715$) and six-zone $782$-ring intersection to block credential splicing. Under explicit Axioms 1–4, Lemmas 1–4, and Theorems 1–5, we prove exact unconditional zero mutual information ($I(W; \mathsf{sh}_V, \Pi_{\mathrm{1S}} \mid X) = 0$) and quantum-independent non-invertibility against Shor's algorithm, Grover's algorithm, quantum parallelism, and store-now-decrypt-later harvesting. The specification provides 43 sequentially numbered STIX-typeset and line-art plates, complete worked $\mathbb{F}_{17}$ arithmetic, freestanding nomenclature and equation-operator-parameter appendices, exhaustive small-field view-law enumerations over $\mathbb{F}_5$ ($625$ shares with fixed-blinder negative control) and $\mathbb{F}_{17}$ ($4{,}913$ tuples across $289$ $(\Delta, \chi)$ pairs), and a $20{,}000$-execution $\mathbb{F}_{Q_1}$ Public-Channel-Only audit confirming zero secret fields emitted.

**Keywords:** Information-theoretic proof of knowledge, split-custody half-residue encoding, public-key inversion elimination, one-shot verification, witness-reconstruction avoidance, minimax quadratic soundness, burn-before-validate ledger, post-quantum security, threshold preprocessing, balanced projection binding.

---

## Introduction

Modern cryptography sits inside a historical trap created by its own earliest success. To verify a digital signature or a zero-knowledge proof without keeping two computers locked in a live conversation, conventional protocols publish a permanent public key or a reusable commitment string that mathematically encodes the secret behind the proof. In RSA, the public modulus $N = pq$ already determines the prime factors $p$ and $q$ uniquely. In elliptic-curve systems such as ECDSA, ECDH, and EdDSA, the public point $P = s G$ already determines the secret scalar $s$ uniquely. In lattice standards such as ML-DSA and ML-KEM, the public matrix equation $t = A s_1 + s_2$ already fixes the short secret vectors $(s_1, s_2)$ inside a bounded norm region. In preprocessing zk-SNARKs, a global structured reference string embeds hidden exponents that bind every future proof to an initial ceremony. Across all of those families, the information needed to break the system is sitting openly on the network in open mathematical view. Security lasts only as long as adversaries lack the computing power or algorithmic insight to invert that public equation.

Quantum computing exposes the structural fragility of that bargain directly. Shor's algorithm solves integer factorization and discrete logarithms over both multiplicative groups and elliptic curves in polynomial time, instantly neutralizing RSA, ECDSA, EdDSA, and pairing-based cryptography the moment fault-tolerant qubits scale up. Lattice schemes attempt to replace those broken cyclic groups with noisy linear algebra problems (LWE, SIS, SVP), yet they still publish equations that uniquely determine the secret key, forcing future defenders to bet permanently against both classical lattice-reduction breakthroughs and quantum sieving improvements. Worse still, every conventional scheme suffers from **store-now-decrypt-later** exposure: an adversary recording public keys and signatures today can archive them indefinitely and invert them once quantum hardware or new algorithms arrive.

The core ITPoK (RW-S6) architecture breaks free of this entire cycle by introducing **Split-Custody Information-Theoretic Witness Verification** built around a **one-shot single-payload verification mechanism** (the **Unidirectional Proof Envelope** ($\Pi_{\mathrm{1S}}$)). Instead of publishing a static public key and hoping attackers cannot solve for the private witness, ITPoK removes the determining information from both the public channel and the verifier entirely. Every proof operates over a prime finite field $\mathbb{F}_Q$ (instantiated at $Q_1 = 2^{130} - 5$ using 17-byte canonical words, or $Q_2 = 2^{194} - 33$ using 25-byte canonical words). Rather than generating a single reusable key pair, single-use provisioning draws fresh random coordinates $(\Delta, u, \mu)$ and constructs a family of affine correlation rows $k_j = (\mu_j + u_j \cdot \Delta) \bmod Q$ across the complete arithmetic circuit ($D = n_{\mathrm{in}} + g + 1$ rows, reserving row $* = D - 1$ strictly for closing blinding).

That affine relationship is split across two mutually incompatible binary containers with hard magic-tag enforcement. The signing circuit receives the **Prover Share Container** ($\mathcal{C}_P$), which stores only the slopes $u_j$ and intercepts $\mu_j$ and never sees $\Delta$ or $k_j$. The validator receives the **Verifier Share Container** ($\mathcal{C}_V$), which stores only the hidden evaluation point $\Delta$ and evaluated residues $k_j$ and never sees $u_j$ or $\mu_j$. Cross-role opens fail immediately with **Custody-Mismatch Abort**, and canonical field decoding rejects every serialized value outside $[0, Q - 1]$. Because a straight line $L_j(X) = \mu_j + u_j X$ requires two coordinates to fix uniquely, the validator holds only a single evaluated point $(\Delta, k_j)$. All $D$ slope coordinates $u_0, \dots, u_{D-1}$ remain strictly uniform over $\mathbb{F}_Q^D$ given the verifier's entire share ($\Pr[u = \bar{u} \mid \mathsf{sh}_V] = Q^{-D}$). Symmetrically, $\Delta$ remains strictly uniform over $\mathbb{F}_Q$ given the prover's entire share ($\Pr[\Delta = \bar{\delta} \mid \mathsf{sh}_P] = Q^{-1}$).



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-intro-02-two-halves-metaphor.png}
\caption*{Figure 1. Line-and-pinhole metaphor of split custody over $\mathbb{F}_Q$. Left: the prover holds the affine line blueprint $L_j(X) = \mu_j + u_j X$ behind a hidden curtain for $\Delta$. Right: the validator observes only the single point $(\Delta, k_j)$ through which all $Q$ equally likely lines pass.}
\end{figure}
```




From this split-custody foundation, the **one-shot mechanism** executes complete verification in a single unidirectional message. The signing circuit evaluates its private witness $W \in \mathbb{F}_Q^{n_{\mathrm{in}}}$ through the arithmetic circuit, extracting direct wire values $v_0, \dots, v_{D-2}$, and masks every single direct wire by subtracting its fresh slope: $d_j = (v_j - u_j) \bmod Q$. That offset vector $d$ is serialized into frame 'D' ($\mathrm{0x44} \parallel \mathrm{ctx} \parallel \mathrm{BE}_w(d)$). Next, both parties compute the identical multiplication-gate challenge vector $\chi = (\chi_0, \dots, \chi_{g-1}) \in \mathbb{F}_Q^g$ deterministically via domain-separated hashing (the **Deterministic Challenge Derivation Function** ($\mathsf{Derive}\chi$)) over d and public session identifiers (sid, monotonic picosecond nonce, Circuit Digest, and Statement Binding). Using reserved row $* = D - 1$, the signing circuit blinds the $\chi$-weighted multiplication-gate coefficients into a closing summary $(U, V, \tau)$ serialized in frame 'R' ($\mathrm{0x52} \parallel \mathrm{ctx} \parallel \mathrm{BE}_w(U) \parallel \mathrm{BE}_w(V) \parallel \mathrm{BE}_w(\tau)$). Both frames sit beneath a fixed $223$-byte header (Prover-Phase Tag (0x50)) inside the **Unidirectional Proof Envelope** ($\Pi_{\mathrm{1S}}$). Raw witness bytes $W$, raw masks $u$, and raw tags $\mu$ never touch the payload.

When the **Unidirectional Proof Envelope** ($\Pi_{\mathrm{1S}}$) arrives at the validator, the validator performs an exact sequence that turns split custody into an unbroken quantum-proof barrier. First, it verifies header framing, replays the complete SHA-256 hash chain of the **Hash-Chained Nonce Ledger** ($\mathcal{L}$) from genesis (prev = "0"^64), rejects any repeated nonce before touching any secret share, appends **Burned State**, and runs fsync on both the journal file and its parent directory **strictly before** opening the **Verifier Share File** ($\mathsf{sh}_V$). Next, it decodes the **Verifier Share Container** ($\mathcal{C}_V$), derives $\chi$ locally via **Deterministic Challenge Derivation Function** ($\mathsf{Derive}\chi$), and joins its stored half-residue $k_j$ with the incoming offset $d_j$: $K_j^{\mathrm{dir}} = (k_j + d_j \cdot \Delta) \bmod Q$. The unknown slope $u_j$ cancels cleanly out of the equation, aligning every wire into the authenticated form $K_j = (\mu_j + v_j \Delta) \bmod Q$. Propagating linear and constant gates via Circuit Traversal Operator evaluated on $(K_0^{\mathrm{dir}}, \dots, K_{D-2}^{\mathrm{dir}})$ with unit $\Delta$ produces authenticated keys across every wire in the circuit. Crucially, the validator never computes or recovers $v_j$. Every single candidate value $\bar{v}_j \in \mathbb{F}_Q$ matches one exact intercept $\bar{\mu}_j = (K_j - \bar{v}_j \Delta) \bmod Q$ producing the identical key $K_j$, leaving exact $Q$-to-$1$ indeterminacy on every wire even inside live validator RAM. The validator checks $\mathrm{fg} = 0$ and every output residual $\mathrm{ds}_\ell = 0$, outputs strictly one Boolean decision (ACCEPT or REJECT), records **Retired State**, overwrites in-memory arrays (**In-Memory Field Zeroization**), and overwrites and unlinks the **Verifier Share File** ($\mathsf{sh}_V$) (**Secure Disk Erasure**).

This architecture delivers **quantum-proof security across every single layer and sub-component**. Its **central proposition** is stated cleanly:

> **ITPoK establishes quantum-independent witness confidentiality through information-theoretic split custody and establishes quantum-independent one-shot soundness through hidden-point finite-field verification. Its security rests exclusively on provable uniform entropy, exact finite-field bijections, and hidden-point polynomial root counting (**Axioms 1–3**, **Theorems 1–2**).**



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-01-public-key-break.png}
\caption*{Figure 2. Architectural contrast between conventional static public-key inversion targets and ITPoK split-custody containers (the \textbf{Prover Share Container} ($\mathcal{C}_P$) and the \textbf{Verifier Share Container} ($\mathcal{C}_V$)), leaving zero public key and exact zero mutual information.}
\end{figure}
```




Rather than treating ITPoK as merely a quantum-resistant replacement built around a harder mathematical puzzle, this design establishes an architecture in which the conventional quantum inversion problem is absent from the security foundation. Treating the availability of independent, uniformly distributed field elements as a foundational construction premise (just as any cryptographic protocol assumes fresh randomness, with specific entropy-generation mechanisms serving simply as replaceable instantiations), the entire security argument separates cleanly into two distinct theorems: hiding the private commitment (**Theorem 1**, following from distributional bijection and uniform entropy), and preventing an invalid proof from being accepted (**Theorem 2**, following from the one-shot algebraic residual and finite-field root counting).

On the confidentiality side, ITPoK achieves **unconditional, zero-information quantum immunity** proven directly in **Theorem 1**. A quantum computer running Shor's algorithm accelerates period finding over finite abelian groups, which requires a public group homomorphism that captures the secret. ITPoK contains zero composite moduli, zero cyclic subgroups, zero elliptic-curve points, and zero lattice norm constraints. Even more strongly, witness privacy in ITPoK derives unconditionally from exact one-time-pad masking and the distributional bijection $\Psi_w^{\mathrm{1S}}$ (**Theorem 1**), holding independently of Grover's algorithm and hash preimage hardness. Because the **Deterministic Challenge Derivation Function** ($\mathsf{Derive}\chi$) reads strictly the masked one-time-pad offsets $d$ and public session identifiers (never touching $W$, $\Delta$, or the closing blinder $u_*$), the triangular bijection $\Psi_w^{\mathrm{1S}}$ maps the uniform mask space $(u, u_*) \in \mathbb{F}_Q^D$ onto a strictly uniform distribution over $(d, V) \in \mathbb{F}_Q^D$ for **every** valid witness $w \in R(X)$. The mutual information between the witness and everything visible to the public channel and the validator equals identically zero:

$$
I\bigl(W;\, \mathsf{sh}_V, \mathrm{payload} \mid X\bigr) = 0.
$$

Zero mutual information means that an adversary holding unlimited qubits, infinite running time, a complete archive of every historical **Unidirectional Proof Envelope** ($\Pi_{\mathrm{1S}}$), and even a leaked dump of the **Verifier Share Container** ($\mathcal{C}_V$) has **strictly zero mathematical advantage** over a blind guess when trying to identify $W$ or distinguish one valid secret from another inside a 64-slot commitment pool. Even if a future mathematical discovery broke SHA-256 completely, the confidentiality of every past and present witness would remain 100% intact.

On the soundness side, ITPoK delivers **quantum-resilient geometric root-counting bounds** proven directly in **Theorem 2**. A dishonest prover without a valid witness cannot invert a trapdoor or run Shor's algorithm to forge an opening, because no trapdoor exists. Instead, the prover can only grind through $q_H$ distinct candidate offset vectors $d^{(t)}$ offline before committing to a single submission against the single-use **Burned State** nonce. Each distinct $d^{(t)}$ produces a fresh vector $\chi^{(t)}$ via **Deterministic Challenge Derivation Function** ($\mathsf{Derive}\chi$). If the candidate violates even one multiplication gate ($e_{i^*}^{(t)} \ne 0$), **Lemma 4** guarantees that the random hyperplane projection $E(\chi^{(t)})$ vanishes with probability strictly $1/Q$ regardless of how many gates $g$ exist, and otherwise reduces the entire circuit check to a nonzero degree-$2$ polynomial in the hidden scalar $\Delta$, which crosses zero at most $2$ times across all $Q$ elements of $\mathbb{F}_Q$. Every single offline query therefore faces the exact minimax quadratic ceiling $\kappa_Q = \frac{3}{Q} - \frac{2}{Q^2}$. Across $q_H$ queries, the forgery probability stays strictly bounded by $1 - (1 - \kappa_Q)^{q_H} \le q_H \kappa_Q$. At $Q_1 = 2^{130} - 5$, $\kappa_{Q_1} \approx 2.204 \times 10^{-39}$ (128.4 bits), leaving over 88 bits of margin after $2^{40}$ offline queries and over 64 bits after $2^{64}$ queries. At $Q_2 = 2^{194} - 33$, $\kappa_{Q_2} \approx 1.195 \times 10^{-58}$ (192.4 bits), leaving over 128 bits of margin even after $2^{64}$ offline queries (or over 128 effective bits against quadratic Grover-style amplitude amplification over huge search spaces when sized accordingly).



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-intro-03-two-theorem-separation.png}
\caption*{Figure 3. Dual-pillar theory visualization separating unconditional witness confidentiality (\textbf{Theorem 1}, flat uniform fiber under $\Psi_w^{\mathrm{1S}}$) from hidden-point quadratic soundness (\textbf{Theorem 2} and \textbf{Theorem 4}, nonzero parabola crossing zero at most twice over $\mathbb{F}_Q$).}
\end{figure}
```




Every additional feature attribute of ITPoK reinforces this unified quantum-proof guarantee. **First, optional three-move interactivity** is a built-in feature attribute of the exact same split-custody construction: when a live bidirectional connection exists, replacing the **Deterministic Challenge Derivation Function** ($\mathsf{Derive}\chi$) with fresh private verifier coins $\chi \gets_{\$} \mathbb{F}_Q^g$ in Round 2 removes even the Random Oracle assumption from soundness, achieving pure unconditional geometric soundness $\kappa_Q = \frac{3}{Q} - \frac{2}{Q^2}$ (**Theorem 4**). **Second, distributed S7 BGW preprocessing** eliminates single-dealer and single-verifier concentration by splitting shares across $m = 4$ dealers ($t_D = 1$) and $n = 6$ verifiers ($t_V = 1$). Because every dealer zeroizes its copy of $[u_j]_{t_D}$ in Round 5, even full collusion of all $n$ verifiers preserves exact zero mutual information ($f_{\mathrm{ZK}}^{\mathcal{V}} = n$), while Berlekamp-Welch decoding (the **Berlekamp-Welch Decoder**) corrects up to $t_V$ active faults and multiplicative masking $\tilde{F}_r = (\rho_r F_r + Z_r) \bmod Q$ collapses rejection leakage to strictly one bit (**Theorem 5**). **Third, structured projection circuits** including the S3 balanced three-projection bijection ($N = 50{,}050 = 70 \times 715$) and six-zone 782-ring intersections bind all projections simultaneously through shared private input wires, blocking coordinatewise splicing without lookup tables. **Fourth, decoupled post-ACCEPT SP 800-208 LMS/XMSS receipts** provide quantum-safe, third-party-verifiable archival confirmation over strictly a $144$-byte public message $M$. By Markov isolation (**Theorem 3**), even total compromise of the external receipt signing key leaves witness secrecy completely untouched.

The defining core of ITPoK is its unified synthesis of hard split-custody containers, witness-reconstruction avoidance inside live RAM, one-shot deterministic challenge verification with unconditional zero-knowledge secrecy, exact gate-count-independent quadratic soundness, durable burn-before-validate ledger destruction, distributed full-collusion privacy with one-bit multiplicative rejection masking, and decoupled SP 800-208 archival receipts.

The sections that follow establish every mathematical definition, binary layout, algorithm, axiom, lemma, formal proof, empirical verification result, and bibliographic citation defining the complete ITPoK one-shot architecture from first principles.

The specification is organized around four progressive layers. Part I establishes the core one-shot protocol directly: the exact prime-field definitions, the incompatible the **Prover Share Container** ($\mathcal{C}_P$) and the **Verifier Share Container** ($\mathcal{C}_V$) binary containers, the domain-separated the **Deterministic Challenge Derivation Function** ($\mathsf{Derive}\chi$) challenge derivation, the Bridson Poisson-disk entropy pooling inside the **Domain-Separated Entropy Stream**, the bitmask-and-reject sampling loop, the fixed $223$-byte payload header, the append-only SHA-256 hash chain of the **Hash-Chained Nonce Ledger** ($\mathcal{L}$), the complete axiom-lemma-theorem proof chain (**Axioms 1–4**, **Lemmas 1–4**, **Theorems 1–3**), and the formal deductive argument showing why passive observation, Shor's algorithm, Grover-accelerated search, store-now-decrypt-later harvesting, and global setup trapdoors all fail against this design. Part II documents the two built-in feature attributes of the exact same construction: optional three-move interactivity removing even the Random Oracle assumption from soundness (**Theorem 4**), and distributed S7 BGW preprocessing with Round 5 erasure and 1-bit multiplicative rejection masking (**Theorem 5**). Part III presents the circuit-wide structured geometries (S3 balanced three-projection bijection and six-zone 782-ring intersection), formalizes the six core structural elements individually, and records the exhaustive small-field view-law enumerations and the $20{,}000$-execution Public-Channel-Only audit over $\mathbb{F}_{Q_1}$. Part IV synthesizes all six structural attributes into one unified architecture, presents the complete design-level catalog of fundamental attacks eliminated against quantum and classical adversaries, and concludes with a pin-cited bibliography of publicly published standards and foundational papers.

Throughout the specification, every secrecy guarantee is proved unconditionally from uniform entropy and bijections, every soundness guarantee derives explicitly from prime-field polynomial root counting, and every operational safeguard is enforced directly at the byte and durable fsync storage boundary. Whether deployed across air-gapped signing pipelines, high-throughput asynchronous queues, or multi-node threshold committees, one-shot ITPoK delivers a complete, standalone, quantum-proof witness verification system engineered from exact finite-field geometry and Shannon information theory.

---

## 1. Novel Primitive Contributions and Quantum-Attack Immunity

The core architecture of ITPoK establishes seven tightly integrated novel primitives that eliminate public-key inversion, decouple witness confidentiality from computational assumptions, and bound forgery strictly through finite-field root counting. Together, these seven primitives replace static reusable keys, cyclic-group trapdoors, lattice norm bounds, and trusted setup ceremonies with single-use split-custody algebra over a prime field $\mathbb{F}_Q$. Every primitive contributes an independent mathematical barrier against classical observation, adaptive probing, Shor's algorithm, Grover's algorithm, and store-now-decrypt-later archival harvesting, ensuring that confidentiality holds unconditionally at $I = 0$ and soundness remains anchored in exact prime-field geometry.

### 1.1 Split-Custody Half-Residue Encoding

Conventional public-key constructions including RSA, ECDSA, EdDSA, ML-DSA, and ML-KEM publish a static verification object that uniquely fixes the private key through $N = pq$, $P = sG$, or $t = As_1 + s_2$. ITPoK replaces that single published object with an affine correlation row $k_j = (\mu_j + u_j \cdot \Delta) \bmod Q$ physically partitioned across two incompatible binary containers: the Prover Share Container ($\mathcal{C}_P$) stores the slopes and intercepts $(u, \mu)$, while the Verifier Share Container ($\mathcal{C}_V$) stores the hidden evaluation point and residue $(\Delta, k)$, enforced by Custody-Mismatch Abort checks and canonical decoding strictly below $Q$. Because no static public key exists on the channel, in any directory, or inside the validator, every observed point $(\Delta, k_j)$ leaves exactly $Q$ valid coefficient pairs consistent via $\bar{\mu}_j = (k_j - \bar{u}_j \cdot \Delta) \bmod Q$ (Equation 12a). For quantum-attack immunity, this structure removes the public inversion target completely: Shor's algorithm has zero cyclic group or composite modulus to solve, and Grover's algorithm alongside quantum parallelism encounters a flat uniform $Q$-to-$1$ fiber carrying zero distinguishing signal (Lemma 1).



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-np01-half-residue-primitive.png}
\caption*{Figure 4. Split-custody half-residue encoding contrasting static public-key inversion targets with incompatible containers $\mathcal{C}_P$ and $\mathcal{C}_V$ preserving exact $Q$-to-$1$ ambiguity.}
\end{figure}
```



### 1.2 Silent Authenticated Wire Joining Without Witness Reconstruction

Standard verification pipelines recover or constrain plaintext relations tied directly to a signing key during evaluation, exposing internal state to memory inspection and side-channel capture. ITPoK joins the verifier residue $k_j$ with the incoming masked offset $d_j = (v_j - u_j) \bmod Q$ inside ephemeral RAM to compute $K_j^{\mathrm{dir}} = (k_j + d_j \cdot \Delta) \bmod Q = (\mu_j + v_j \cdot \Delta) \bmod Q$, propagating the result across every linear and constant wire through the Circuit Traversal Operator. Circuit validation and witness recovery operate as mathematically separated actions: even a live memory dump of the Residual Evaluation Engine leaves all $Q$ candidate witness values equally consistent with every authenticated key $K_j$ (Lemma 3). Against quantum adversaries, this eliminates retroactive witness extraction and internal state leakage, sustaining exact zero mutual information even under unlimited inspection of both the envelope and live validator RAM.



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-np02-silent-joining-primitive.png}
\caption*{Figure 5. Silent authenticated wire joining in ephemeral RAM canceling $u_j \Delta$ optically while preserving exact $Q$-to-$1$ witness indeterminacy on every wire.}
\end{figure}
```



### 1.3 One-Shot Deterministic Challenge Derivation With Unconditional Secrecy

Conventional non-interactive Fiat-Shamir signatures and pairing-based SNARKs tie zero-knowledge privacy to computational hardness conjectures or hash-function properties. The Deterministic Challenge Derivation Function ($\mathsf{Derive}\chi$) in ITPoK reads strictly public session identifiers and the one-time-padded Offset Frame vector $d$, leaving the witness $W$, hidden scalar $\Delta$, and closing blinder $u_*$ completely excluded from its hash input (Equation 3). This delivers asynchronous, single-envelope ($\Pi_{\mathrm{1S}}$) verification while keeping confidentiality proofs strictly decoupled from soundness assumptions; the optional three-move interactive feature attribute substitutes live private verifier coins (Theorem 4) to remove the Random Oracle from soundness as well. Against all known quantum attacks, witness secrecy remains unconditionally information-theoretic at $I(W; \mathsf{sh}_V, \mathrm{payload} \mid X) = 0$ (Theorem 1), guaranteeing that even a hypothetical future break of SHA-256 leaves every archived witness strictly invariant.



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-np03-derive-chi-primitive.png}
\caption*{Figure 6. One-shot challenge derivation reading strictly public metadata and masked $d$ while isolating $(W, \Delta, u_*)$ to preserve unconditional zero mutual information.}
\end{figure}
```



### 1.4 Reserved-Row Blinded Minimax Quadratic Soundness

Lattice schemes base forgery resistance on bounded-norm assumptions such as SVP, LWE, and SIS, while many multi-gate protocols let soundness error grow with circuit size $g$. ITPoK reserves a single closing blinder row $* = D - 1$ to collapse all $g$ multiplication gates into one degree-$2$ polynomial residual $F(\Delta) = E(\chi)\Delta^2 + B_1\Delta + B_0$ over prime field $\mathbb{F}_Q$. That aggregation locks the exact per-query knowledge error at $\kappa_Q = \frac{3}{Q} - \frac{2}{Q^2}$ (one-shot ROM: $\le 1 - (1 - \kappa_Q)^{q_H} \le q_H \kappa_Q$, Theorem 2; interactive minimax equality, Theorem 4), strictly independent of circuit gate count $g$. Because the bound follows from unique factorization over $\mathbb{F}_Q$ (at most two roots per nonzero quadratic), quantum computers gain zero structural shortcut to bypass the root ceiling. Increasing the prime from $Q_1 = 2^{130} - 5$ to $Q_2 = 2^{194} - 33$ raises offline grinding resistance from $88.4$ bits at $q_H = 2^{40}$ to $128.4$ bits at $q_H = 2^{64}$ with zero modification to circuit wiring.



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-np04-minimax-parabola-primitive.png}
\caption*{Figure 7. Reserved-row quadratic soundness showing the two-root parabola ceiling and offline query margins at $Q_1 = 2^{130} - 5$ and $Q_2 = 2^{194} - 33$.}
\end{figure}
```



### 1.5 Burn-Before-Validate Single-Use Ledger Primitive

Reusable-key verifiers permit unlimited verification queries against one static key, exposing adaptive probing, nonce-bias, and replay attacks. ITPoK embeds the Hash-Chained Nonce Ledger ($\mathcal{L}$), anchored at genesis digest $0^{64}$, to enforce single-use consumption as a physical storage invariant: prior to reading a single byte of the Verifier Share File ($\mathsf{sh}_V$), the validator verifies the full SHA-256 chain and commits Burned State with durable file and directory fsync, triggering an immediate Allocation-State Abort on any repeat nonce (Delta-Opened set to false, Circuit-Checked set to false). Immediately after emitting its one-bit verdict, the validator records Retired State, performs In-Memory Field Zeroization, and completes Secure Disk Erasure. Against quantum and classical adversaries alike, this blocks multi-query probing of $\Delta$ and preserves the Shannon chain rule ($I(W; \operatorname{View}^{(1..S)} \mid X, A) = 0$, Theorem 3), neutralizing store-now-decrypt-later cross-session correlation.



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-np05-burn-ledger-primitive.png}
\caption*{Figure 8. Durable burn-before-validate ledger chain enforcing Burned State and fsync before reading $\Delta$, preserving zero cumulative leakage across $S$ sequential sessions.}
\end{figure}
```



### 1.6 Threshold Full-Collusion Custody With One-Bit Multiplicative Rejection Masking and Decoupled Receipts

Trusted-setup SNARKs such as Groth16 and KZG embed global SRS toxic-waste exponents whose exposure permits universal forgery, single-dealer setups expose both share halves during generation, and coupled signature-inside-proof designs endanger witness privacy if the signing key leaks. Under the Threshold Provisioning Protocol across four dealers ($t_D = 1$) and six verifiers ($t_V = 1$), Round 5 erasure removes every dealer copy of $[u_j]_{t_D}$ to establish full-collusion verifier privacy ($f_{\mathrm{ZK}}^{\mathcal{V}} = n$, Theorem 5), per-node multiplicative masking $\tilde{F}_r = (\rho_r F_r + Z_r) \bmod Q$ ($Z(0) = 0$) collapses rejected combiner output to strictly the single bit $\mathbf{1}\{F(0) = 0\}$, and decoupled post-ACCEPT SP 800-208 LMS/XMSS receipts sign strictly the $144$-byte public summary $M$ behind an exact Markov boundary. For quantum immunity, this removes single-point setup trapdoors, eliminates rejection-residual oracle leakage against $\Delta$, and proves that even complete compromise of the external receipt signing key leaves $I(W; \operatorname{View}^{(1..S)}, \mathrm{pk}, \mathrm{sk}, \{\sigma_k\} \mid X, A, \{M_k\}) = 0$ (Theorems 3 and 5).



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-np06-s7-receipt-primitive.png}
\caption*{Figure 9. Integrated threshold custody showing Round 5 erasure ($f_{\mathrm{ZK}}^{\mathcal{V}} = n$), one-bit masked rejection, and Markov-isolated post-ACCEPT SP 800-208 receipts.}
\end{figure}
```



### 1.7 Structured Balanced-Projection Circuit Binding

Independent per-field attribute signatures remain vulnerable to coordinatewise splicing across distinct credentials, while public lookup tables can leak structural metadata. ITPoK instantiates structured balanced projections directly inside the arithmetic circuit through the S3 three-projection bijection ($50{,}050 = 70 \times 715$, Equation 14) and the six-zone $782$-ring intersection (Equation 15), keeping each individual projection uniformly balanced ($715$-to-$1$ in S3 and widths $130$ or $131$ on the ring) while wiring every projection to the exact same private input wires so the whole-witness intersection $S_* = \bigcap_{r,i} S_{r,i}$ blocks splicing deterministically. Because both geometries use strictly integer division, Boolean slack equations ($x_j^2 - x_j = 0$), and exact set intersection, they sustain complete quantum immunity with zero elliptic-curve, factoring, or lattice dependencies.



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-np07-balanced-projection-primitive.png}
\caption*{Figure 10. Balanced S3 three-projection bijection and six-zone $782$-ring intersection enforcing whole-witness binding across shared private input wires.}
\end{figure}
```



---

# Part I: Core One-Shot Split-Custody Architecture

## 2. Core One-Shot Mechanism: Half-Residue Custody and Silent Joining

Every computation inside ITPoK lives in a prime finite field $\mathbb{F}_Q = \{0, 1, \dots, Q - 1\}$, instantiated at $Q_1 = 2^{130} - 5$ (w = 17 bytes) or $Q_2 = 2^{194} - 33$ (w = 25 bytes). Working modulo a prime guarantees exact algebra with unique multiplicative inverses for every nonzero element, zero rounding drift, and zero approximation error across arbitrarily deep circuits. A target computation is compiled into a fixed topological sequence of four gate opcodes: private inputs ["I", idx], public constants ["C", c0], multiplication gates ["M", a, b], and affine linear combinations $[\text{"L"}, c_0, w_1, \alpha_1, \dots]$. Only private inputs and multiplication-gate outputs consume correlation rows; constants and linear sums are propagated locally at zero share cost. Setting $D = n_{\mathrm{in}} + g + 1$ allocates rows $0, \dots, D - 2$ to direct wires and reserves row $* = D - 1$ exclusively to blind the closing summary.

Think of each correlation row as a straight line $L_j(X) = \mu_j + u_j X$ drawn in the finite plane $\mathbb{F}_Q \times \mathbb{F}_Q$. Fixing a straight line uniquely requires two independent numbers: its slope $u_j$ and its vertical intercept $\mu_j$. During provisioning, ITPoK tears that line directly in half across two separate custody containers. The signing circuit keeps the complete line coefficients $(u_j, \mu_j)$ inside the **Prover Share Container** ($\mathcal{C}_P$), while the validator receives only a hidden horizontal coordinate $\Delta$ and the single evaluated height $k_j = (\mu_j + u_j \cdot \Delta) \bmod Q$ inside the **Verifier Share Container** ($\mathcal{C}_V$). Knowing one point on an unknown straight line tells the validator nothing about its slope or intercept; every single one of the $Q$ possible slopes pairs with one matching intercept through that exact point. Symmetrically, knowing the line coefficients gives the signing circuit zero clue which horizontal position $\Delta$ the validator holds.

When the signing circuit runs a witness $W$ through the circuit, it never transmits any wire value $v_j$. Instead, it masks every direct wire by subtracting its fresh single-use slope, sending $d_j = (v_j - u_j) \bmod Q$ inside frame 'D'. Because $u_j$ is strictly uniform and used only once, $d_j$ acts as an exact one-time pad over $\mathbb{F}_Q$. Both parties then feed d and the public session bindings into the **Deterministic Challenge Derivation Function** ($\mathsf{Derive}\chi$) to compute the exact same challenge weights $\chi = (\chi_0, \dots, \chi_{g-1})$ locally without a network round trip. The signing circuit blinds its weighted gate coefficients with reserved row $* = D - 1$ into $(U, V, \tau)$ inside frame 'R' and packages both frames into the **Unidirectional Proof Envelope** ($\Pi_{\mathrm{1S}}$). When the validator adds $d_j \cdot \Delta$ to its stored half-residue $k_j$, the unknown slope term $u_j \Delta$ cancels automatically and snaps into $K_j = (\mu_j + v_j \Delta) \bmod Q$. This step supports quantum-proof security directly: there is no public key, no cyclic group, and no witness value ever reconstructed inside the validator. Every observable byte on the channel and every wire key inside RAM leaves all $Q$ candidate witness values equally consistent.

### 2.1 Affine Residue Split and Incompatible Binary Containers

For every row $j \in \{0, \dots, D - 1\}$, uniform random field elements $\Delta, u_j, \mu_j \in \mathbb{F}_Q$ define the verifier residue:

$$
k_j = (\mu_j + u_j \cdot \Delta) \bmod Q, \qquad j = 0, \dots, D - 1. \tag{Eq. 1}
$$

Custody is enforced physically through two mutually incompatible binary containers:
- **Prover container (the **Prover Share Container** ($\mathcal{C}_P$)):** $\text{E6SHP1} \parallel \mathrm{BE}_2(D) \parallel \mathrm{BE}_w(u) \parallel \mathrm{BE}_w(\mu)$, exact length $8 + 2Dw$ bytes. Holds slopes $u_j$ and intercepts $\mu_j$; never holds $\Delta$ or $k_j$.
- **Verifier container (the **Verifier Share Container** ($\mathcal{C}_V$)):** $\text{E6SHV1} \parallel \mathrm{BE}_2(D) \parallel \mathrm{BE}_w(\Delta) \parallel \mathrm{BE}_w(k)$, exact length $8 + (1 + D)w$ bytes. Holds hidden evaluation point $\Delta$ and evaluated residues $k_j$; never holds $u_j$ or $\mu_j$.

Every $w$-byte word is decoded canonically with strict enforcement $0 \le x < Q$. Any cross-role open attempt terminates immediately with **Custody-Mismatch Abort**.



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-02-split-custody-containers.png}
\caption*{Figure 11. Affine residue split across mutually incompatible binary containers (the \textbf{Prover Share Container} ($\mathcal{C}_P$) for the signing circuit, the \textbf{Verifier Share Container} ($\mathcal{C}_V$) for the validator), enforced by \textbf{Custody-Mismatch Abort} and immediate dealer zeroization.}
\end{figure}
```




### 2.2 Masked Offset Transmission, the **Deterministic Challenge Derivation Function** ($\mathsf{Derive}\chi$), and Silent Joining

The signing circuit evaluates its private witness $W \in \mathbb{F}_Q^{n_{\mathrm{in}}}$ to obtain direct wire values $v_0, \dots, v_{D-2}$, computes the one-time-padded offsets, and serializes frame 'D' ($\mathrm{0x44} \parallel \mathrm{ctx} \parallel \mathrm{BE}_w(d)$):

$$
d_j = (v_j - u_j) \bmod Q, \qquad j = 0, \dots, D - 2. \tag{Eq. 2}
$$

Immediately after fixing $d$, both the signer and the validator compute the identical multiplication-gate challenge vector $\chi = (\chi_0, \dots, \chi_{g-1}) \in \mathbb{F}_Q^g$ deterministically via domain-separated bitmask-and-reject hashing:

$$
H_{i, c} = \operatorname{SHA256}\bigl(\text{"E6CHI\textbackslash x01"} \parallel \mathrm{sid} \parallel \mathrm{BE}_{16}(\mathrm{nonce}) \parallel \mathrm{circuit\_id} \parallel \mathrm{stmt\_bind} \parallel \mathrm{BE}_w(d) \parallel \mathrm{BE}_4(i) \parallel \mathrm{BE}_4(c)\bigr). \tag{Eq. 3}
$$

For counter $c = 0, 1, \dots$, bytes are extracted to width $w$, masked to match the bit-length of $Q$ (leading-byte mask 0x03 for $Q_1$), and accepted as $\chi_i$ on the first canonical integer strictly less than $Q$.

The signer runs the Circuit Traversal Operator evaluated on $(\mu_0, \dots, \mu_{D-1})$ with unit $0$ so constants drop out and linear sums propagate $\mu_m = \sum_s \alpha_s \mu_{w_s} \bmod Q$. For every multiplication gate $i \in \{0, \dots, g - 1\}$ on wires $(a_i, b_i, c_i)$, it forms $A_{0,i} = (\mu_{a_i}\mu_{b_i}) \bmod Q$ and $A_{1,i} = (v_{a_i}\mu_{b_i} + v_{b_i}\mu_{a_i} - \mu_{c_i}) \bmod Q$, then blinds the closing summary using reserved row $* = D - 1$:

$$
U = \left(\mu_* + \sum_{i=0}^{g-1} \chi_i A_{0,i}\right) \bmod Q, \qquad V = \left(u_* + \sum_{i=0}^{g-1} \chi_i A_{1,i}\right) \bmod Q, \qquad \tau_\ell = \mu_{z_\ell} \bmod Q. \tag{Eq. 4}
$$

Frame 'R' ($\mathrm{0x52} \parallel \mathrm{ctx} \parallel \mathrm{BE}_w(U) \parallel \mathrm{BE}_w(V) \parallel \mathrm{BE}_w(\tau)$) is packed together with the **Offset Frame** ($D$-frame) beneath the fixed $223$-byte header (Prover-Phase Tag (0x50)) into the **Unidirectional Proof Envelope** ($\Pi_{\mathrm{1S}}$). Raw witness bytes $W$, raw masks $u$, and raw tags $\mu$ never enter the payload.

When the validator joins its half-residue $k_j$ with the **Offset Frame** ($D$-frame) inside ephemeral RAM, the unknown slope $u_j$ cancels algebraically:

$$
K_j^{\mathrm{dir}} = (k_j + d_j \cdot \Delta) \bmod Q = \bigl((\mu_j + u_j \Delta) + (v_j - u_j)\Delta\bigr) \bmod Q = (\mu_j + v_j \Delta) \bmod Q. \tag{Eq. 5}
$$

Propagating the Circuit Traversal Operator evaluated on $(K_0^{\mathrm{dir}}, \dots, K_{D-2}^{\mathrm{dir}})$ with unit $\Delta$ preserves $K_m \equiv \mu_m + v_m \Delta \pmod Q$ on every wire. For every multiplication gate $i$, the verifier evaluates $B_i(\Delta) = (K_{a_i} K_{b_i} - K_{c_i} \Delta) \bmod Q$, combines $W(\Delta) = (k_* + \sum_{i=0}^{g-1} \chi_i B_i(\Delta)) \bmod Q$, and accepts if and only if both residuals equal zero:

$$
\mathrm{fg} = \bigl(W(\Delta) - (U + V\Delta)\bigr) \bmod Q, \qquad \mathrm{ds}_\ell = \bigl((K_{z_\ell} - \mathrm{target}_\ell \cdot \Delta) - \tau_\ell\bigr) \bmod Q. \tag{Eq. 6}
$$



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-03-oneshot-silent-join.png}
\caption*{Figure 12. End-to-end unidirectional one-shot pipeline. Both sides derive identical challenge weights $\chi$ via \textbf{Deterministic Challenge Derivation Function} ($\mathsf{Derive}\chi$); the validator silently joins $K_j = k_j + d_j \Delta$ without recovering $v_j$.}
\end{figure}
```




---

## 3. Provisioning, Framing, and Burn-Before-Validate Lifecycle

Every theoretical security guarantee collapses if an implementation cuts corners during random number generation, byte parsing, or share cleanup. That is why ITPoK hard-wires its information-theoretic and quantum-proof guarantees directly into its provisioning engine, binary framing, and durable disk lifecycle. Provisioning begins by building a spatial entropy pool via Bridson Poisson-disk sampling hashed into Entropy-Pool Digest, then mixing fresh operating-system randomness from /dev/urandom with a monotonic picosecond u128 nonce inside the **Domain-Separated Entropy Stream**. Every sampled field element passes through an explicit bitmask-and-reject filter that discards any candidate $\ge Q$, ensuring that $\Delta$, $u_j$, $\mu_j$, and $\chi_i$ carry exact flat uniformity without even a tiny modulo-reduction bias. After splitting the shares into the **Prover Share Container** ($\mathcal{C}_P$) and the **Verifier Share Container** ($\mathcal{C}_V$), the dealer immediately overwrites its local memory copies with zeros so no lingering central snapshot survives setup.

On the receiving end, the validator treats the **Verifier Share File** ($\mathsf{sh}_V$) like a single-use fuse rather than a permanent key. Before opening a single byte of the **Verifier Share File** ($\mathsf{sh}_V$), it checks the fixed $223$-byte header, verifies Request Digest and sid, and replays the entire append-only SHA-256 hash chain of the **Hash-Chained Nonce Ledger** ($\mathcal{L}$) starting from genesis ("0"^64). If the incoming nonce has ever been processed before, the validator halts immediately with **Allocation-State Abort**, reporting Delta-Opened Flag set to false and Circuit-Checked Flag set to false. If the nonce is brand new, the validator writes **Burned State** to the ledger and forces fsync on **both** the journal file and its parent directory before reading $\Delta$. That ordering is decisive for quantum-proof soundness: even a sudden power failure or a rapid-fire burst of replayed packets cannot trick the validator into testing two candidate forgeries against the same hidden scalar $\Delta$. Immediately after computing its single Boolean decision (ACCEPT or REJECT), the validator appends **Retired State**, wipes Delta and k in RAM (**In-Memory Field Zeroization**), and overwrites and deletes the **Verifier Share File** ($\mathsf{sh}_V$) from disk (**Secure Disk Erasure**). Nothing remains for an attacker to extract or probe after the session ends.

### 3.1 Exact Provisioning and Stream Sampling

Single-use share provisioning takes independent, uniformly distributed field elements as a clean construction premise; the specific entropy-generation mechanism is an interchangeable implementation choice rather than a central theoretical dependency. In the reference implementation, that premise is instantiated by running Bridson Poisson-disk sampling (minimum spacing $0.05$, candidate attempts k = 30, point limit $256$, seeded SplitMix64) hashed into Entropy-Pool Digest, drawing Allocation Identifier, Proof Identifier, and seed from /dev/urandom, minting a monotonic picosecond u128 nonce, and computing Statement Binding, Request Digest, sid, and the $94$-byte context header ctx. the **Domain-Separated Entropy Stream** evaluates:

$$
B_{\mathrm{ctr}} = \operatorname{SHA256}\bigl(\mathrm{pool\_hash} \parallel \mathrm{sid} \parallel \mathrm{seed} \parallel \mathrm{BE}_8(\mathrm{ctr})\bigr). \tag{Eq. 7}
$$

Each candidate field element masks its leading byte (leading-byte mask 0x03 for $Q_1$) and rejects any value $\ge Q$.

### 3.2 Strict Non-Reorderable Validation Sequence

1. Decode the fixed $223$-byte header, asserting Prover-Phase Tag (0x50), Request Digest, and sid.
2. Replay the append-only SHA-256 hash chain of the **Hash-Chained Nonce Ledger** ($\mathcal{L}$) from genesis (prev = "0"^64), checking seq == i + 1 and hash == SHA-256(body).
3. Refuse any previously seen nonce immediately with **Allocation-State Abort**, Delta-Opened Flag set to false, and Circuit-Checked Flag set to false.
4. Append **Burned State** and execute fsync on **both** the journal file and its parent directory **before** opening the **Verifier Share File** ($\mathsf{sh}_V$).
5. Open the **Verifier Share File** ($\mathsf{sh}_V$) (the **Verifier Share Container** ($\mathcal{C}_V$), refusing the **Prover Share Container** ($\mathcal{C}_P$) with **Custody-Mismatch Abort**), decode canonical elements $< Q$, and verify matching ctx headers on the **Offset Frame** ($D$-frame) and the **Response Frame** ($R$-frame).
6. Derive $\chi$ via **Deterministic Challenge Derivation Function** ($\mathsf{Derive}\chi$) (Eq. 3), join $K_j^{\mathrm{dir}}$ (Eq. 5), traverse the circuit, and check $\mathrm{fg} = 0$ and every output residual $\mathrm{ds}_\ell = 0$ (Eq. 6).
7. Emit strictly one Boolean verdict (ACCEPT or REJECT), record **Retired State**, execute **In-Memory Field Zeroization** and **Secure Disk Erasure**, and optionally invoke a decoupled post-ACCEPT SP 800-208 LMS/XMSS signature over the $144$-byte public message $M = \mathrm{circuit\_id} \parallel \operatorname{SHA256}(\mathrm{payload}) \parallel \mathrm{nonce} \parallel \mathrm{stmt\_bind} \parallel \mathrm{transcript\_digest}$.



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-04-burn-before-validate.png}
\caption*{Figure 13. Durable burn-before-validate state machine. Nonce consumption is persisted via \textbf{Burned State} and file/directory fsync strictly before opening the \textbf{Verifier Share File} ($\mathsf{sh}_V$), followed by \textbf{In-Memory Field Zeroization} and \textbf{Secure Disk Erasure}.}
\end{figure}
```




---

## 4. Axioms, Lemmas, and Formal Proofs (Core One-Shot Model)

Rigorous security requires putting every single assumption on the table and checking exactly which guarantees depend on which assumptions. In this section, the entire security profile of the one-shot ITPoK construction rests on four crisp axioms, four elementary lemmas, and three main theorems. The first three axioms describe simple physical and mathematical rules: exact prime-field arithmetic, hard custody separation between the **Prover Share Container** ($\mathcal{C}_P$) and the **Verifier Share Container** ($\mathcal{C}_V$), and durable burn-before-validate consumption of single-use nonces. Notice what is **absent** from Axioms 1 through 3: there is no factoring assumption, no discrete-log assumption, no elliptic-curve assumption, no lattice assumption, and no hash assumption.

Under Axioms 1 through 3 alone, **Theorem 1** proves that the witness remains completely hidden ($I(W; \mathsf{sh}_V, \mathrm{payload} \mid X) = 0$) even against a verifier with unlimited quantum computers, and **Theorem 3** proves that zero leakage persists across any number of sequential sessions and decoupled post-ACCEPT SP 800-208 LMS/XMSS receipts. **Axiom 4** (modeling the **Deterministic Challenge Derivation Function** ($\mathsf{Derive}\chi$) as a domain-separated random oracle) enters **solely** in **Theorem 2** to bound how well a cheating prover can grind offline hash queries against a hidden scalar $\Delta$. That clean wall between secrecy axioms and soundness axioms creates one of the strongest quantum-proof profiles possible in cryptography: even if an unforeseen breakthrough weakened SHA-256 decades from now, every single archived witness proof remains 100% private forever, while soundness continues to rely on prime-field polynomial root counting rather than inverting a secret key or trapdoor.

### 4.1 Foundational Axioms

- **Axiom 1 (Prime-Field Exactness, Uniform Entropy Premise, and Canonical Encoding):** Arithmetic executes over prime field $\mathbb{F}_Q$ ($Q_1 = 2^{130} - 5$ or $Q_2 = 2^{194} - 33$) where every nonzero element is invertible. Provisioning supplies independent, uniformly distributed field elements $(\Delta, u, \mu) \gets_{\$} \mathbb{F}_Q^{2D+1}$ as a foundational construction premise (independent of which physical or algorithmic entropy source instantiates it). Every serialized $w$-byte word satisfies $0 \le x < Q$.
- **Axiom 2 (Split-Custody Isolation):** the **Prover Share Container** ($\mathcal{C}_P$) ($(u, \mu)$) and the **Verifier Share Container** ($\mathcal{C}_V$) ($(\Delta, k)$) are delivered over authenticated confidential channels to disjoint custody domains (LIMIT L2). Cross-role opens fail with **Custody-Mismatch Abort**.
- **Axiom 3 (Durable Burn-Before-Validate Single-Use Consumption):** Each share tuple is bound to a unique monotonic picosecond nonce in the **Hash-Chained Nonce Ledger** ($\mathcal{L}$). **Burned State** is appended and fsynced on both file and parent directory strictly before opening the **Verifier Share File** ($\mathsf{sh}_V$); **Retired State**, **In-Memory Field Zeroization**, and **Secure Disk Erasure** run immediately after the 1-bit verdict (LIMIT L4).
- **Axiom 4 (Random-Oracle Challenge Derivation, Soundness Only):** For one-shot soundness analysis, the **Deterministic Challenge Derivation Function** ($\mathsf{Derive}\chi$) (Eq. 3) is modeled as a domain-separated random oracle $\mathcal{H}(\mathrm{sid}, \mathrm{nonce}, \mathrm{circuit\_id}, \mathrm{stmt\_bind}, d) \in \mathbb{F}_Q^g$. **Secrecy proofs never invoke Axiom 4.**

### 4.2 Structural Lemmas

#### Lemma 1 (Dual Conditional Uniformity of Complementary Residues)
Under Axioms 1 and 2, for uniform $(\Delta, u, \mu) \in \mathbb{F}_Q^{2D+1}$ and $k_j = (\mu_j + u_j \Delta) \bmod Q$:

$$
\Pr\bigl[u = \bar{u} \mid \mathsf{sh}_V = (\bar{\delta}, \bar{k})\bigr] = Q^{-D}, \qquad \Pr\bigl[\Delta = \bar{\delta} \mid \mathsf{sh}_P = (\bar{u}, \bar{\mu})\bigr] = Q^{-1}. \tag{Eq. 8}
$$

*Proof:* $\Phi_{\mathrm{setup}}(\Delta, u, \mu) = ((\Delta, \mu + u\Delta), u)$ is a bijection on $\mathbb{F}_Q^{2D+1}$ with inverse $\Phi_{\mathrm{setup}}^{-1}((\Delta, k), u) = (\Delta, u, k - u\Delta)$. Applying a bijection to a uniform vector leaves outputs independent and uniform. $\blacksquare$



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-lem01-dual-uniformity.png}
\caption*{Figure 14. Invertible bijection $\Phi_{\mathrm{setup}}$ proving exact dual conditional uniformity: $\Pr[u = \bar{u} \mid \mathsf{sh}_V] = Q^{-D}$ and $\Pr[\Delta = \bar{\delta} \mid \mathsf{sh}_P] = Q^{-1}$.}
\end{figure}
```




#### Lemma 2 (Unbiased Rejection Sampling and One-Time-Pad Offset Uniformity)
Let $B = \lceil \log_2 Q \rceil$ and let $Z$ be uniform on $\{0, \dots, 2^B - 1\}$. Conditioned on $Z < Q$, $\Pr[Z = z \mid Z < Q] = \frac{2^{-B}}{Q \cdot 2^{-B}} = Q^{-1}$. For any fixed witness trace $v \in \mathbb{F}_Q^{D-1}$, the offset vector $d = (v - u_{0..D-2}) \bmod Q$ is strictly uniform on $\mathbb{F}_Q^{D-1}$ and independent of $(v, \mathsf{sh}_V)$ because $u \mapsto v - u \pmod Q$ is a bijection on $\mathbb{F}_Q^{D-1}$. $\blacksquare$



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-lem02-rejection-otp.png}
\caption*{Figure 15. Left: bitmask-and-reject sampling discarding candidates $\ge Q$ for exact $1/Q$ uniformity. Right: modular wheel bijection $u \mapsto (v - u) \bmod Q$ yielding a uniform one-time pad.}
\end{figure}
```




#### Lemma 3 (Silent Authenticated Joining, Wire Indeterminacy, and the **Deterministic Challenge Derivation Function** ($\mathsf{Derive}\chi$) Independence)
Under Eq. 5 and the Circuit Traversal Operator evaluated on $(K_0^{\mathrm{dir}}, \dots, K_{D-2}^{\mathrm{dir}})$ with unit $\Delta$, every wire satisfies $K_m \equiv \mu_m + v_m \Delta \pmod Q$. For any fixed $(\Delta, K_j)$:

$$
\bigl\lvert\{(\bar{\mu}_j, \bar{v}_j) \in \mathbb{F}_Q^2 : (\bar{\mu}_j + \bar{v}_j \Delta) \bmod Q = K_j\}\bigr\rvert = Q. \tag{Eq. 9}
$$

Furthermore, because neither $\Delta$ nor $u_*$ appears in Eq. 3, $\chi = \text{derive\_chi}(\mathrm{ctx}, d)$ is conditionally independent of both $\Delta$ (given $\mathsf{sh}_P, d$) and $u_*$ (given $\mathsf{sh}_V, u_{0..D-2}$). $\blacksquare$



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-lem03-silent-join-indeterminacy.png}
\caption*{Figure 16. Silent cancellation of $u_j \Delta$ yielding exact $Q$-to-$1$ witness indeterminacy per wire, alongside the domain barrier excluding $\Delta$ and $u_*$ from the \textbf{Deterministic Challenge Derivation Function} ($\mathsf{Derive}\chi$).}
\end{figure}
```




#### Lemma 4 (Hyperplane Kernel Measure and Quadratic Root Bound)
For any nonzero gate-error vector $e = (e_0, \dots, e_{g-1}) \in \mathbb{F}_Q^g$ ($e_{i^*} \ne 0$) and uniform $\chi \gets_{\$} \mathbb{F}_Q^g$, conditioning on all $\chi_i$ ($i \ne i^*$) leaves a unique canceling solution $\chi_{i^*} = -e_{i^*}^{-1} \sum_{i \ne i^*} \chi_i e_i \bmod Q$, giving $\Pr[\sum_{i=0}^{g-1} \chi_i e_i = 0] = 1/Q$ independent of $g$. For any nonzero quadratic polynomial $F(\Delta) = E\Delta^2 + B_1\Delta + B_0 \in \mathbb{F}_Q[\Delta]$ ($E \ne 0$), unique factorization over prime field $\mathbb{F}_Q$ yields $\lvert\{\delta \in \mathbb{F}_Q : F(\delta) = 0\}\rvert \le 2$. $\blacksquare$



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-lem04-hyperplane-parabola.png}
\caption*{Figure 17. Left: hyperplane kernel $E(\chi) = 0$ with exact measure $1/Q$ independent of gate count $g$. Right: nonzero degree-2 polynomial over $\mathbb{F}_Q$ crossing zero at most twice.}
\end{figure}
```




### 4.3 Core One-Shot Theorems and Proofs

#### Theorem 1 (Unconditional One-Shot Zero-Knowledge and Zero Mutual Information)
*Statement:* Under Axioms 1–3 (**without** Axiom 4), for any statement $X$ and any valid witness $W \in R(X)$ (including any member of a multi-witness or 64-slot commitment fiber), the complete one-shot verifier view $(\mathsf{sh}_V, \mathrm{payload})$ satisfies:

$$
I\bigl(W;\, \mathsf{sh}_V, \mathrm{payload} \mid X\bigr) = 0. \tag{Eq. 10}
$$

*Proof:* Fix $\mathsf{sh}_V = (\Delta, k)$, public header metadata ctx, and any valid witness $w \in R(X)$. Define $\Psi_w^{\mathrm{1S}}: \mathbb{F}_Q^D \to \mathbb{F}_Q^D$ by:

$$
\Psi_w^{\mathrm{1S}}(u, u_*) = \Bigl(v - u,\;\; u_* + \sum_{i=0}^{g-1} \chi_i(v - u)\, A_{1,i}(u)\Bigr) \pmod Q,
$$

where $\chi(d) = \text{derive\_chi}(\mathrm{ctx}, d)$. Because $\chi(d)$ depends strictly on $d = v - u$ and never on $u_*$ (**Lemma 3**), $\Psi_w^{\mathrm{1S}}$ is a bijection with explicit inverse $(\Psi_w^{\mathrm{1S}})^{-1}(d, V) = \bigl(v - d,\; V - \sum_{i=0}^{g-1} \chi_i(d) A_{1,i}(v - d)\bigr) \bmod Q$. Since $(u, u_*)$ is uniform given $\mathsf{sh}_V$ (**Lemma 1**), $(d, V)$ is strictly uniform on $\mathbb{F}_Q^D$ for every valid $w \in R(X)$. Completeness (Eq. 6) uniquely determines $U = (W(\Delta) - V\Delta) \bmod Q$ and $\tau_\ell = (K_{z_\ell} - \mathrm{target}_\ell \Delta) \bmod Q$. The witness-free simulator the **Witness-Free One-Shot Simulator** reproduces this exact distribution by sampling uniform $d^{\mathrm{sim}} \gets_{\$} \mathbb{F}_Q^{D-1}$, computing $\chi^{\mathrm{sim}} = \text{derive\_chi}(\mathrm{ctx}, d^{\mathrm{sim}})$, sampling uniform $V^{\mathrm{sim}} \gets_{\$} \mathbb{F}_Q$, and solving for $(U^{\mathrm{sim}}, \tau^{\mathrm{sim}})$. Thus every $w \in R(X)$ produces the identical probability distribution ($\Delta_{\mathrm{TV}} = 0$), proving $I(W; \mathsf{sh}_V, \mathrm{payload} \mid X) = 0$. $\blacksquare$



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-thm01-unconditional-zk.png}
\caption*{Figure 18. Explicit triangular bijection $\Psi_w^{\mathrm{1S}}$ mapping uniform masks $(u, u_*)$ onto uniform $(d, V)$ for every valid witness $w \in R(X)$, reproduced by the witness-free simulator the \textbf{Witness-Free One-Shot Simulator} with zero Random-Oracle dependency.}
\end{figure}
```




#### Theorem 2 (One-Shot Quadratic Soundness in the Random Oracle Model)
*Statement:* Under Axioms 1–4, let $\mathcal{P}^*$ be any cheating prover holding $\mathsf{sh}_P = (u, \mu)$ that executes at most $q_H \ge 1$ distinct the **Deterministic Challenge Derivation Function** ($\mathsf{Derive}\chi$) queries (each binding a candidate offset $d^{(t)}$ with at least one nonzero multiplication-gate error $e^{(t)} \ne 0$) and submits one payload to the validator. The validator accepts with probability at most:

$$
\kappa_Q^{\mathrm{1S}}(q_H) \le 1 - (1 - \kappa_Q)^{q_H} \le q_H \cdot \kappa_Q = q_H \left(\frac{3}{Q} - \frac{2}{Q^2}\right). \tag{Eq. 11}
$$

*Proof:* For each query $t \in \{1, \dots, q_H\}$, $d^{(t)}$ fixes $v^{(t)} = (u + d^{(t)}) \bmod Q$ and nonzero error vector $e^{(t)} \ne 0$ before the oracle returns $\chi^{(t)} = \mathcal{H}(\mathrm{ctx}, d^{(t)})$. By Axiom 4 and **Lemma 2**, $\chi^{(t)}$ is uniform on $\mathbb{F}_Q^g$ and independent of $\Delta$ (**Lemma 1**). Expanding $\mathrm{fg}(\Delta)$ yields $F^{(t)}(\Delta) = E(\chi^{(t)})\Delta^2 + B_1^{(t)}\Delta + B_0^{(t)} \equiv 0 \pmod Q$. By **Lemma 4**, event $E(\chi^{(t)}) = 0$ occurs with probability $1/Q$ (contributing at most $1/Q$), while event $E(\chi^{(t)}) \ne 0$ yields at most $2$ roots in $\mathbb{F}_Q$ (contributing at most $(1 - 1/Q)(2/Q)$). Thus each query succeeds with probability at most $\kappa_Q = \frac{3}{Q} - \frac{2}{Q^2}$. Because Axiom 3 restricts $\mathcal{P}^*$ to a single live submission before **Burned State** consumes $\Delta$ and distinct queries receive independent oracle outputs, acceptance probability across $q_H$ queries is at most $1 - (1 - \kappa_Q)^{q_H} \le q_H \kappa_Q$. $\blacksquare$



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-thm02-oneshot-rom-soundness.png}
\caption*{Figure 19. Query-bounded Random-Oracle soundness pipeline. Each candidate offset $d^{(t)}$ faces hyperplane hit $1/Q$ plus at most $2$ quadratic roots ($\le 2/Q$), bounded across $q_H$ offline queries before the single \textbf{Burned State} submission.}
\end{figure}
```




| Prime Field | Field Bits | Single-Query $\kappa_Q$ | $q_H = 2^{40}$ Queries | $q_H = 2^{64}$ Queries |
| :--- | :--- | :--- | :--- | :--- |
| $Q_1 = 2^{130} - 5$ | 130 | $2.204 \times 10^{-39}$ (128.4 bits) | $2.42 \times 10^{-27}$ (88.4 bits) | $4.07 \times 10^{-20}$ (64.4 bits) |
| $Q_2 = 2^{194} - 33$ | 194 | $1.195 \times 10^{-58}$ (192.4 bits) | $1.31 \times 10^{-46}$ (152.4 bits) | $2.20 \times 10^{-39}$ (128.4 bits) |



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-06-quadratic-soundness.png}
\caption*{Figure 20. Left: nonzero degree-2 residual polynomial $F(\Delta)$ crossing zero at most twice over $\mathbb{F}_Q$. Right: remaining soundness margins across offline query budgets $q_H$ for $Q_1 = 2^{130}-5$ and $Q_2 = 2^{194}-33$.}
\end{figure}
```




#### Theorem 3 (Adaptive Multi-Session Composition, Replay Rejection, and Post-ACCEPT Receipt Decoupling)
*Statement:* Across $S$ adaptive one-shot sessions with fresh single-use shares and optional post-ACCEPT SP 800-208 LMS/XMSS receipts $\{\sigma_k\}$ over the $144$-byte public message $M_k$:

$$
I\bigl(W;\, \operatorname{View}^{(1..S)}, \mathrm{pk}, \mathrm{sk}, \{\sigma_k\} \mid X, A, \{M_k\}\bigr) = 0. \tag{Eq. 12}
$$

*Proof:* Any replayed nonce terminates before opening the **Verifier Share File** ($\mathsf{sh}_V$) (**Axiom 3**). For fresh sessions, the Shannon chain rule splits cumulative leakage into $\sum_{s=1}^S I(W; \operatorname{View}^{(s)} \mid X, A, \operatorname{View}^{(1..s-1)})$, where every term vanishes identically by **Theorem 1**. Because the post-ACCEPT HBS signer accesses exclusively the $144$-byte public digest $M_k$ and never touches $(W, \mathsf{sh}_P, \mathsf{sh}_V, \mathrm{payload})$, the Markov chain $(W) - (X, A, \{M_k\}) - (\mathrm{pk}, \mathrm{sk}, \{\sigma_k\})$ adds zero mutual information by the data-processing inequality. $\blacksquare$



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-thm03-adaptive-receipt-isolation.png}
\caption*{Figure 21. Shannon chain rule across $S$ fresh single-use sessions paired with exact Markov-chain isolation for post-ACCEPT SP 800-208 LMS/XMSS receipts over the $144$-byte public message $M$.}
\end{figure}
```




---

## 5. Deductive Inference Against Observation, Quantum Attacks, and Trapdoors

Understanding why ITPoK defeats observation, quantum attacks, and hidden trapdoors follows strictly by logical deduction from explicit axioms and exact finite-field equations, holding for every adversary regardless of computing speed. It follows by direct logical deduction from the exact equations already established. When an attacker intercepts a classic signature or public key, their task is an inversion puzzle: the secret already lives inside the numbers they captured, so a sufficiently clever algorithm (like Shor's algorithm on a quantum computer) extracts it straight out of the public record.

In ITPoK, the attacker is denied the puzzle itself. Every wire offset crossing the public channel is blinded by an independent random pad drawn uniformly from $\mathbb{F}_Q$. Every closing scalar is blinded by a separate reserved row that never appears anywhere else. Inside the validator's own container the **Verifier Share Container** ($\mathcal{C}_V$), all $D$ slope coordinates remain mathematically missing. Because of that absence, **observation yields strictly zero bits of information**, **quantum period-finding algorithms have zero cyclic group or modulus to target**, and **there is zero global setup trapdoor or structured reference string to steal or backdoor**. Even against store-now-decrypt-later harvesting, recording every payload ever emitted leaves an infinite-qubit adversary with the exact same flat guessing odds as someone who never saw a single packet. On the forgery side, even offline quantum-assisted grinding runs squarely into the geometric parabola bound $\kappa_Q = \frac{3}{Q} - \frac{2}{Q^2}$ scaled across $q_H$ queries, leaving overwhelming margins at both $Q_1 = 2^{130} - 5$ and $Q_2 = 2^{194} - 33$.

### 5.1 Formal Deductive Chain

1. **Premise A (Observation Carries Zero Determining Bits):** Every wire offset $d_j$ is a one-time pad over $\mathbb{F}_Q$ (**Lemma 2**), every closing value $(U, V)$ is blinded by reserved row $* = D - 1$, and the **Verifier Share Container** ($\mathcal{C}_V$) omits $D$ uniform slopes (**Lemma 1**). Therefore, $I(W; \mathsf{sh}_V, \mathrm{payload} \mid X) = 0$ (**Theorem 1**).
2. **Premise B (No Computational Assumption Bounds Secrecy):** Computing Eq. 10 never invokes factoring, discrete logarithms, elliptic-curve groups, lattice hardness (SVP/LWE/SIS), or even **Axiom 4**.
3. **Deduction 1 (Immunity to Observation and Archival Correlation):** For any observer capturing the **Unidirectional Proof Envelope** ($\Pi_{\mathrm{1S}}$), ctx, the public circuit JSON, and even the **Verifier Share Container** ($\mathcal{C}_V$), the posterior probability of every valid witness $w \in R(X)$ equals its prior probability identically. Cross-session linkage is impossible (**Theorem 3**).
4. **Deduction 2 (Immunity to Shor's Algorithm and Store-Now-Decrypt-Later Quantum Attacks):** Shor's algorithm accelerates hidden-subgroup period finding over cyclic groups (RSA, DH, ECDSA, EdDSA). One-shot ITPoK publishes zero group elements, zero moduli $N = pq$, and zero static public keys. An infinite-qubit quantum computer harvesting archived payloads forever computes against a distribution whose mutual information with $W$ is strictly $0$ (**Theorem 1**).
5. **Deduction 3 (Immunity to Trapdoors and Toxic-Waste Backdoors):** Structured-reference-string SNARKs embed hidden trapdoor exponents $\tau_{\mathrm{SRS}}$ whose exposure allows universal forgery. One-shot ITPoK has zero global SRS, zero reusable key pairs, and zero trapdoor parameters. Every session provisions fresh single-use field elements via **Domain-Separated Entropy Stream** (or threshold S7 BGW dealers) and destroys them immediately upon completion (**Axiom 3**).

### 5.2 Absence of the Quantum Inversion Problem and Exact Many-to-One Commitment Ambiguity

Starting from the construction premise that provisioning supplies independent, uniformly distributed field elements and maintains strict custody and nonce isolation (**Axioms 1–3**), the central non-invertibility claim holds unconditionally: **the public message provides zero computational route to reconstruct the private commitment, because the relationship between the public observation and the private state is deliberately many-to-one.**

Consider the split-custody relationship for any row $j \in \{0, \dots, D - 1\}$:

$$
k_j = (\mu_j + u_j \cdot \Delta) \bmod Q.
$$

The validator possesses $(k_j, \Delta)$, while the prover possesses $(u_j, \mu_j)$. For **any** candidate slope $\bar{u}_j \in \mathbb{F}_Q$, there exists one exact corresponding intercept:

$$
\bar{\mu}_j = (k_j - \bar{u}_j \cdot \Delta) \bmod Q. \tag{Eq. 12a}
$$

Thus, the validator's observed point $(\Delta, k_j)$ leaves the private commitment strictly $Q$-to-$1$ ambiguous. Exactly $Q$ distinct coefficient pairs $(\bar{u}_j, \bar{\mu}_j)$ are completely consistent with that single point. Under the uniform entropy premise, the observation carries zero distinguishing signal among all $Q$ possibilities; this constitutes a formal proof that the determining information is mathematically absent from the observation itself (**Lemma 1**, **Eq. 12a**).

That mathematical ambiguity settles the quantum inversion question decisively:
- **Shor's algorithm** has no applicable discrete-logarithm or integer-factorization problem to solve.
- **Grover's algorithm** operates solely on the information present in the observation, which carries exact zero mutual information about the commitment; searching a flat, uniform $Q$-element fiber produces zero distinguishing oracle signal.
- **Quantum parallelism** preserves the underlying exact $Q$-to-$1$ ambiguity; evaluating all $Q$ candidate pairs $(\bar{u}_j, \bar{\mu}_j)$ in superposition merely reproduces $Q$ equally valid solutions to Equation 12a.
- **The verifier's acceptance decision** is governed strictly by the algebraic residual (Eq. 6), never by recovery of the private commitment.

Equally important is keeping the two core theorems cleanly separated:
1. **Hiding the private commitment (**Theorem 1**):** Follows from the distributional bijections ($\Phi_{\mathrm{setup}}$, $\Psi_w^{\mathrm{1S}}$) and the uniform entropy premise (**Axioms 1–3**).
2. **Preventing an invalid proof from being accepted (**Theorem 2** / **Theorem 4**):** Follows from the algebraic residual and finite-field quadratic root-counting bound ($\kappa_Q = \frac{3}{Q} - \frac{2}{Q^2}$).

Because the conventional quantum inversion problem is absent from the security foundation, ITPoK establishes an architecture rooted directly in exact information-theoretic non-invertibility, proving classic and quantum key-commitment extraction mathematically impossible (**Lemma 1**, **Theorem 1**).

### 5.3 Deductive Implications and Architectural Inferences

Several structural consequences follow directly from the axioms and theorems established above, setting this construction apart from public-key, lattice, and preprocessing zero-knowledge systems. First, **security separates cleanly from algorithmic forecasting**. In RSA, elliptic-curve, and lattice protocols, defending an archived transcript requires forecasting the future state of classical reduction algorithms, quantum gate counts, and physical error correction over multi-decade horizons. Under split custody, confidentiality rests exclusively on the exact bijection $\Phi_{\mathrm{setup}}$ and the uniform one-time-pad shift $d_j = (v_j - u_j) \bmod Q$ (Theorem 1), replacing probabilistic forecasting with a permanent finite-field identity.

Second, **confidentiality and soundness operate under independent failure surfaces**. Classical public-key schemes couple both properties to the exact same trapdoor: breaking the public key simultaneously exposes historical secrets and enables universal forgery. Here, witness privacy requires strictly Axioms 1 through 3, whereas one-shot forgery resistance introduces Axiom 4 solely for the challenge derivation step (Theorem 2). Consequently, even an unforeseen mathematical advance against SHA-256 affects only future offline grinding bounds while leaving every historical and present witness strictly invariant at $I = 0$.

Third, **verification becomes strictly stateless with respect to secret knowledge while remaining stateful with respect to nonce consumption**. Conventional servers hold long-lived static keys in RAM for years, creating permanent high-value targets for memory extraction and side-channel profiling. By contrast, an ITPoK validator reads each single-use Verifier Share File ($\mathsf{sh}_V$) strictly once after persisting Burned State and executing durable file and directory fsync, evaluates the algebraic residuals in key space without isolating any witness coordinate (Lemma 3), emits a single Boolean bit, and immediately executes In-Memory Field Zeroization and Secure Disk Erasure. A compromised validator caught between sessions possesses zero secret material linked to past or future proofs.

Fourth, **circuit scaling leaves the soundness ceiling invariant**. As relation complexity grows from compact gadgets to thousands of multiplication gates, the hyperplane kernel measure remains locked at $1/Q$ (Lemma 4), and the resulting quadratic residual in $\Delta$ retains at most two roots over $\mathbb{F}_Q$. Expanding from $Q_1 = 2^{130} - 5$ ($17$-byte elements) to $Q_2 = 2^{194} - 33$ ($25$-byte elements) yields an exponential increase in offline grinding margin with a modest linear byte increment and zero structural change to circuit wiring.

Fifth, **external archival verification decouples completely from witness secrecy**. Placing SP 800-208 LMS or XMSS signature generation strictly downstream of ACCEPT over the $144$-byte public summary $M$ creates a strict Markov chain (Theorem 3). Long-term third-party auditability and non-repudiation are achieved without ever exposing the witness, the shares, or any intermediate residual to the signing key domain, guaranteeing zero witness leakage even under total compromise of the external signing key.



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-05-q-to-1-ambiguity.png}
\caption*{Figure 22. Exact $Q$-to-$1$ line ambiguity through the observed validator point $(\Delta, k_j)$. Every candidate slope $\bar{u}_j \in \mathbb{F}_Q$ determines one matching intercept $\bar{\mu}_j = (k_j - \bar{u}_j \Delta) \bmod Q$, eliminating distinguishing signal for Shor, Grover, and quantum parallelism.}
\end{figure}
```




---

# Part II: Additional Feature Attributes of the Same Construction

## 6. Optional Interactive Challenge Attribute (Three-Move Feature Mode)

While the one-shot public verifier construction (the **Unidirectional Proof Envelope** ($\Pi_{\mathrm{1S}}$)) stands as the core architecture of ITPoK, the exact same split-custody construction natively supports **interactivity as an optional feature attribute** whenever a live bidirectional connection is available. Switching on interactive mode preserves the exact prime field $\mathbb{F}_Q$, the binary share containers the **Prover Share Container** ($\mathcal{C}_P$) and the **Verifier Share Container** ($\mathcal{C}_V$), the silent joining equation $K_j^{\mathrm{dir}} = (k_j + d_j \Delta) \bmod Q$, the validation equations $\mathrm{fg}$ and $\mathrm{ds}$, and the durable burn-before-validate ledger. The sole difference is where the challenge vector $\chi$ originates: instead of calling the **Deterministic Challenge Derivation Function** ($\mathsf{Derive}\chi$) locally on the **Offset Frame** ($D$-frame), the validator locks the **Locked Offset Frame** (**Reserved State**), samples fresh private coins $\chi \gets_{\$} \mathbb{F}_Q^g$ directly from its local entropy source independently of $\Delta$, and returns them in frame 'C' ($\mathrm{0x43} \parallel \mathrm{ctx} \parallel \mathrm{BE}_w(\chi)$).

For quantum-proof assurance, this feature attribute provides an extraordinary theoretical capstone: it eliminates **Axiom 4** (the Random Oracle model) even from the **soundness** side of the protocol. With live private verifier coins sent after the **Offset Frame** ($D$-frame) is locked, an adversary with infinite quantum computing power making arbitrarily many offline hash queries gains zero advantage whatsoever, because no hash function is involved in picking $\chi$. Every cheating proof violating at least one multiplication gate faces the exact, unconditional, minimax-tight ceiling $\kappa_Q = \frac{3}{Q} - \frac{2}{Q^2}$ (**Theorem 4**). Offering both the core one-shot mode (for asynchronous, queued, and air-gapped workflows) and the interactive mode (for live sessions desiring pure Random-Oracle-free soundness) within the exact same codebase and custody format gives deployment architects complete flexibility without introducing a second cryptographic design.

#### Theorem 4 (Exact Unconditional Interactive Soundness and Minimax Tightness)
*Statement:* Under Axioms 1–3 (removing **Axiom 4** entirely), when $\chi \gets_{\$} \mathbb{F}_Q^g$ is drawn independently of $\Delta$ after the **Offset Frame** ($D$-frame) is locked, any unbounded cheating prover committing to a trace with $e \ne 0$ accepts with probability at most:

$$
\kappa_Q = \frac{1}{Q} + \left(1 - \frac{1}{Q}\right)\frac{2}{Q} = \frac{3}{Q} - \frac{2}{Q^2}. \tag{Eq. 13}
$$

Moreover, this bound is minimax tight: on a single unsatisfiable gate ($g = 1, e_0 = 1$), setting $(U, V) = (\mu_*, u_*)$ when $\chi_0 = 0$ and selecting $(U, V)$ to place roots at $\Delta = 0$ and $\Delta = 1$ when $\chi_0 \ne 0$ attains Eq. 13 with exact equality. $\blacksquare$



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-thm04-interactive-minimax.png}
\caption*{Figure 23. Minimax tightness curve $F(\Delta) = \chi_0 \Delta(\Delta - 1)$ placing exact roots at $\Delta = 0$ and $\Delta = 1$ alongside the two-branch probability tree achieving $\kappa_Q = \frac{3}{Q} - \frac{2}{Q^2}$ with exact equality.}
\end{figure}
```




| Feature Attribute | Core One-Shot Construction (the **Unidirectional Proof Envelope** ($\Pi_{\mathrm{1S}}$)) | Optional Interactive Feature Mode (3-Move) |
| :--- | :--- | :--- |
| **Message Rounds** | **1 unidirectional packet** (the **Offset Frame** ($D$-frame) + the **Response Frame** ($R$-frame)) | 3 live moves (D, C, R) |
| **Challenge Source** | Deterministic the **Deterministic Challenge Derivation Function** ($\mathsf{Derive}\chi$) (Eq. 3) | Live private verifier coins $\chi \gets_{\$} \mathbb{F}_Q^g$ |
| **Secrecy Guarantee** | Exact $I = 0$ (unconditional IT; **Theorem 1**) | Exact $I = 0$ (unconditional IT) |
| **Soundness Basis** | ROM + parabola root count ($\le q_H \kappa_Q$, **Theorem 2**) | Pure IT + parabola root count ($\kappa_Q = \frac{3}{Q} - \frac{2}{Q^2}$, **Theorem 4**) |
| **Gate-Count Dependence** | Independent of $g$ | Independent of $g$ |
| **Burn-Before-Validate** | **Burned State** + fsync before the **Verifier Share File** ($\mathsf{sh}_V$) | **Burned State** + fsync before the **Verifier Share File** ($\mathsf{sh}_V$) |



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-07-interactive-attribute.png}
\caption*{Figure 24. Optional three-move interactive feature mode of the same split-custody construction. Live private coins $\chi$ sent after locking the \textbf{Locked Offset Frame} eliminate the Random Oracle model from soundness.}
\end{figure}
```




---

## 7. Distributed S7 BGW Preprocessing and RW-S6-DV Multiplicative Rejection Masking

Even when the underlying cryptography is quantum-proof, concentrating all share generation inside a single computer or placing $\Delta$ inside a single validator creates two operational weak points: a compromised dealer could record both the **Prover Share Container** ($\mathcal{C}_P$) and the **Verifier Share Container** ($\mathcal{C}_V$) during setup (LIMIT L1), and a compromised verifier could inspect raw failure residuals on rejected proofs (LIMIT L3). The distributed S7 preprocessing layer and RW-S6-DV verifier committee eliminate both risks by replacing single-machine custody with threshold multiparty computation over the exact same prime field $\mathbb{F}_Q$.

During the **Threshold Provisioning Protocol**, four dealers ($m = 4, t_D = 1$) each sample independent degree-$t_D$ Shamir polynomials and sum their shares to form $[\Delta]_{t_D}, [\rho]_{t_D}, [u_j]_{t_D}, [\mu_j]_{t_D}$. No single dealer ever sees any complete secret value. To compute the verifier residue $[k_j]_{t_D} = ([\mu_j]_{t_D} + [u_j \Delta]_{t_D}) \bmod Q$ without allowing intermediate degrees to exceed the committee's capacity, dealers apply BGW degree-reduction blinding pairs $([r_j]_{t_D}, [r_j]_{2t_D})$ and Lagrange-at-zero resharing weights $\lambda_\ell^{(0)}$ to send shares across six independent verifier nodes ($n = 6, t_V = 1$, evaluation points $\alpha_1, \dots, \alpha_6$). A degree-$3t_V$ zero-origin mask $Z_v$ (satisfying $Z(0) = 0$) accompanies the verifier shares so that rejected proofs cannot leak $\Delta$. The prover reconstructs its share $(u_j, \mu_j)$ using Berlekamp-Welch decoding (the **Berlekamp-Welch Decoder**), automatically detecting and correcting up to $t_D$ faulty or malicious dealers. Then, in Round 5, **every dealer overwrites its copy of $[u_j]_{t_D}$ with zeros**.

From a quantum-proof perspective, Round 5 erasure delivers a remarkable asymmetric barrier. Even if a quantum adversary compromises **every single one** of the $n$ verifier nodes simultaneously and pools all of their shares together, those pooled shares reconstruct only $(\Delta, k_j, \rho, Z)$, never $u_j$. By **Lemma 1** and **Theorem 1**, full verifier collusion still yields identically zero bits about the witness ($f_{\mathrm{ZK}}^{\mathcal{V}} = n$). Meanwhile, on rejection ($F(0) \ne 0$), multiplying each node's residual share by its secret nonzero polynomial $\rho_r$ and adding $Z_r$ produces $\tilde{F}_r = (\rho_r F_r + Z_r) \bmod Q$. The shareless combiner decodes $\tilde{F}(0) = \rho(0) F(0) \bmod Q$, which is strictly zero on acceptance and uniformly random over $\mathbb{F}_Q^*$ on rejection, revealing strictly one single bit ($\mathbf{1}\{F(0) = 0\}$) and zero bits about $\Delta$.

#### Theorem 5 (Full-Collusion Verifier Privacy and 1-Bit Multiplicative Rejection Masking)
*Statement:* Under S7 preprocessing with Round 5 erasure of $[u_j]_{t_D}$ and per-verifier rejection masking $\tilde{F}_r = (\rho_r F_r + Z_r) \bmod Q$:
1. **Full-collusion witness privacy:** $f_{\mathrm{ZK}}^{\mathcal{V}} = n$ (even all $n$ verifiers pooling every share recover only $(\Delta, k_j, \rho, Z)$, leaving $u$ strictly uniform by **Lemma 1** and giving $I(W; \mathsf{sh}_V^{(1..n)}, \tau_{\mathrm{tr}} \mid X) = 0$ by **Theorem 1**).
2. **Active-fault soundness:** Berlekamp-Welch decoding (the **Berlekamp-Welch Decoder**) corrects up to $f_{\mathrm{sound}}^{\mathcal{V}} = t_V$ corrupted verifier shares.
3. **Strictly 1-bit rejection secrecy:** Because $Z(0) = 0$, $\tilde{F}(0) = \rho(0) F(0) \bmod Q$ vanishes iff $F(0) = 0$ (for $\rho(0) \in \mathbb{F}_Q^*$). On rejection ($F(0) \ne 0$), multiplication by uniform nonzero $\rho(0)$ maps the residual uniformly over $\mathbb{F}_Q^*$, revealing strictly the single bit $\mathbf{1}\{F(0) = 0\}$ and zero bits about $\Delta$. $\blacksquare$

| Trust Scenario | Single-Node RW-S6 | Distributed S7 + RW-S6-DV |
| :--- | :--- | :--- |
| **Compromised Dealer** | Trusted single dealer (LIMIT L1) | Tolerates up to $t_D$ faulty dealers via joint sharing + the **Berlekamp-Welch Decoder** |
| **All Verifiers Collude** | $I(W; \mathsf{sh}_V, \tau_{\mathrm{tr}} \mid X) = 0$ | $I(W; \mathsf{sh}_V^{(1..n)}, \tau_{\mathrm{tr}} \mid X) = 0$ ($f_{\mathrm{ZK}}^{\mathcal{V}} = n$) |
| **Corrupt Verifier Forgery** | Blocked by custody split | Blocked up to $f_{\mathrm{sound}}^{\mathcal{V}} = t_V$ faults via **Berlekamp-Welch Decoder** |
| **Rejected Proof Output** | Single validator outputs 1 bit | Shareless combiner decodes $\tilde{F}(0) = \rho(0) F(0)$, outputting strictly 1 bit |



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-08-s7-distributed-committee.png}
\caption*{Figure 25. Distributed S7 BGW preprocessing across four dealers ($t_D = 1$) and six verifiers ($t_V = 1$). Round 5 erasure of $[u_j]$ yields full-collusion privacy ($f_{\mathrm{ZK}}^{\mathcal{V}} = n$), while $\tilde{F}_r = \rho_r F_r + Z_r$ emits strictly one bit.}
\end{figure}
```




---

# Part III: Circuit Geometries, Relational References, and Empirical Verification

## 8. Circuit-Wide Structured Geometries (S3 and Six-Zone 782-Ring)

Zero-knowledge secrecy at the wire level must be paired with strong structural geometry at the statement level; otherwise, an adversary might infer a secret simply from public outputs or splice partial answers borrowed from two different credentials. ITPoK prevents both failures by running its split-custody one-shot engine directly over structured modular geometries that keep single projections balanced while binding multiple projections together through shared private input wires.

The flagship S3 circuit encodes a catalog of $N = 50{,}050$ valid secret ranks without relying on a giant lookup table or a cryptographic hash tree. Exploiting the exact factorization $50{,}050 = 70 \times 715 = 70 \times (11 \times 13 \times 5)$, it decomposes any secret rank $a \in \{0, \dots, 50{,}049\}$ uniquely into $a = 715 v + d = 715 v + 70 s + t$ and computes three modular fiber projections: $y_1 = v$, $y_2 = (v + s) \bmod 70$, and $y_3 = (v + t) \bmod 70$. Each individual projection has exact 715-to-1 balance: learning any single projection leaves 715 distinct ranks equally valid. Yet evaluating all three projections simultaneously inside one unified 86-multiplication-gate circuit (90 private inputs, 99 Booleanity/range constraints, 3 digest outputs, D = 177) uniquely binds the single valid rank $a$. To block modular wrap-around forgery, the circuit enforces binary decompositions and slack variables $(M - 1) - \mathrm{val}$ constrained by $x_j^2 - x_j = 0$ on every bounded coordinate.

In the companion six-zone 782-ring intersection geometry, each secret coordinate $x_i \in \{0, \dots, 781\}$ is rotated by offset $o_{r,i}$ to $u_{r,i} = (x_i + o_{r,i}) \bmod 782$ and placed into one of six contiguous zones ($2$ zones of width 131 and $4$ zones of width 130). Enforcing the whole-witness quantifier order $S_* = \bigcap_{r,i} S_{r,i}$ across shared private input wires ensures that **one single enrolled credential** must satisfy every zone simultaneously. If an attacker tries to splice one label from Credential A and another label from Credential B, the intersection is empty and the circuit rejects deterministically. Both geometries reinforce the quantum-proof guarantee directly: they contain zero trapdoors, zero lookup tables tied to public keys, and zero elliptic-curve or lattice assumptions, relying solely on exact integer division, Boolean bit checks, and finite-field intersection.

### 8.1 Exact Range and Zone Boundary Formulations

1. **S3 Range and Slack Constraints** for every $(\mathrm{name}, M, b) \in \{(v, 70, 7), (s, 11, 4), (t, 70, 7), (d, 715, 10), (y_2, 70, 7), (y_3, 70, 7)\}$:

$$
\mathrm{val} = \sum_{j=0}^{b-1} 2^j x_j, \qquad (M - 1) - \mathrm{val} = \sum_{j=0}^{b-1} 2^j \tilde{x}_j, \qquad x_j^2 - x_j = 0, \qquad \tilde{x}_j^2 - \tilde{x}_j = 0. \tag{Eq. 14}
$$

2. **Six-Zone 782-Ring Boundaries** for $a \in \{0, \dots, 5\}$:

$$
b(a) = 130a + \min(a, 2), \qquad \ell(a) = 130 + \mathbf{1}\{a < 2\}, \qquad b(a) \le u_{r,i} < b(a) + \ell(a). \tag{Eq. 15}
$$



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-09-s3-782-geometry.png}
\caption*{Figure 26. Structured circuit geometries. Left: S3 balanced three-projection decomposition (715-to-$1$ per projection). Right: six-zone 782-ring intersection binding all projections to shared private input wires.}
\end{figure}
```




---

## 9. Six Core Structural Elements of the Split-Custody Construction

ITPoK integrates Shannon's one-time pad, Shamir threshold sharing, Ben-Or-Goldwasser-Wigderson multiparty arithmetic, and Berlekamp-Welch algebraic decoding into a unified one-shot split-custody verification system engineered for quantum-independent confidentiality and hidden-point finite-field soundness. While they share the basic algebraic pattern of evaluating affine relations over finite fields, ITPoK is built as a distinct, self-contained **one-shot split-custody verification system** engineered specifically for quantum-proof operation without classic public keys. Specifically, ITPoK elevates the construction through six tightly integrated structural elements, each formalized independently below with its governing equations and rendered architecture plate.

### 9.1 Hard Split-Custody Binary Containers ($\mathcal{C}_P$ and $\mathcal{C}_V$)

**Formalization.** Let $w$ denote the canonical big-endian byte width ($w = 17$ for $Q_1 = 2^{130} - 5$; $w = 25$ for $Q_2 = 2^{194} - 33$) and $D = n_{\mathrm{in}} + g + 1$ denote the row count. Container decoding enforces two disjoint injective parsers:

$$
\mathsf{Decode}_P(B) = (u, \mu) \iff \mathrm{magic}(B) = \text{"E6SHP1"} \land |B| = 8 + 2Dw \land \forall j,\; 0 \le u_j, \mu_j < Q,
$$
$$
\mathsf{Decode}_V(B) = (\Delta, k) \iff \mathrm{magic}(B) = \text{"E6SHV1"} \land |B| = 8 + (1 + D)w \land 0 \le \Delta, k_j < Q.
$$

Any magic-tag mismatch, length discrepancy, or non-canonical word $\ge Q$ raises **Custody-Mismatch Abort** prior to any field evaluation, preserving **Axiom 2** and **Lemma 1** ($\Pr[u = \bar{u} \mid \mathsf{sh}_V] = Q^{-D}$) at the byte boundary.



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-el01-hard-custody-containers.png}
\caption*{Figure 27. Byte-level layout of incompatible containers the \textbf{Prover Share Container} ($\mathcal{C}_P$) ($8 + 2Dw$ bytes) and the \textbf{Verifier Share Container} ($\mathcal{C}_V$) ($8 + (1 + D)w$ bytes), enforced by canonical $< Q$ decoding and \textbf{Custody-Mismatch Abort} cross-open refusal.}
\end{figure}
```



### 9.2 Witness-Reconstruction Avoidance Inside Live RAM

**Formalization.** Given verifier share $(\Delta, k)$ and incoming offset frame $d_j = (v_j - u_j) \bmod Q$, the validator evaluates the direct wire key solely in authenticated key space:

$$
K_j^{\mathrm{dir}} = (k_j + d_j \cdot \Delta) \bmod Q = (\mu_j + v_j \cdot \Delta) \bmod Q, \qquad j = 0, \dots, D - 2.
$$

Linear propagation (the Circuit Traversal Operator evaluated on $(K_0^{\mathrm{dir}}, \dots, K_{D-2}^{\mathrm{dir}})$ with unit $\Delta$) preserves $K_m \equiv \mu_m + v_m \Delta \pmod Q$ across every wire $m$. By **Lemma 3**, the fiber $\{(\bar{\mu}_j, \bar{v}_j) \in \mathbb{F}_Q^2 : (\bar{\mu}_j + \bar{v}_j \Delta) \bmod Q = K_j\}$ has exact cardinality $Q$. The validator performs multiplication checks $B_i(\Delta) = (K_{a_i} K_{b_i} - K_{c_i} \Delta) \bmod Q$ exclusively inside ephemeral RAM without isolating $v_j$, then clears memory via **In-Memory Field Zeroization**.



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-el02-ram-witness-avoidance.png}
\caption*{Figure 28. Ephemeral RAM silent joining. Adding $d_j \cdot \Delta$ cancels $u_j \cdot \Delta$ automatically to yield $K_j = \mu_j + v_j \Delta$, checking every gate in key space while preserving exact $Q$-to-$1$ indeterminacy on $v_j$.}
\end{figure}
```



### 9.3 Core One-Shot the **Deterministic Challenge Derivation Function** ($\mathsf{Derive}\chi$) Verification With Unconditional Secrecy

**Formalization.** The core single-payload mode derives gate weights deterministically via bitmask-and-reject hashing over strictly public metadata and masked offsets:

$$
\chi_i = \operatorname{Sample}_Q\bigl(\operatorname{SHA256}(\text{"E6CHI\textbackslash x01"} \parallel \mathrm{sid} \parallel \mathrm{BE}_{16}(\mathrm{nonce}) \parallel \mathrm{circuit\_id} \parallel \mathrm{stmt\_bind} \parallel \mathrm{BE}_w(d) \parallel \mathrm{BE}_4(i) \parallel \mathrm{BE}_4(c))\bigr).
$$

Because $(W, \Delta, u_*)$ are strictly absent from the hash input (**Lemma 3**), **Theorem 1** establishes unconditional zero mutual information ($I(W; \mathsf{sh}_V, \mathrm{payload} \mid X) = 0$) independently of any hash assumption. The optional three-move interactive feature attribute substitutes live private verifier coins $\chi \gets_{\$} \mathbb{F}_Q^g$ after locking the **Offset Frame** ($D$-frame), removing **Axiom 4** (ROM) from soundness as well (**Theorem 4**).



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-el03-oneshot-derive-chi.png}
\caption*{Figure 29. Core one-shot the \textbf{Deterministic Challenge Derivation Function} ($\mathsf{Derive}\chi$) pipeline excluding $(W, \Delta, u_*)$ for unconditional secrecy ($I = 0$), paired with the optional secondary interactive mode substituting live private coins $\chi$.}
\end{figure}
```



### 9.4 Exact Minimax Quadratic Soundness via Reserved Row $* = D - 1$

**Formalization.** Using the reserved closing blinder $(u_*, \mu_*)$ on row $* = D - 1$, all $g$ multiplication gates aggregate into a single quadratic polynomial in $\Delta$:

$$
F(\Delta) = \left(\sum_{i=0}^{g-1} \chi_i e_i\right)\Delta^2 + B_1 \Delta + B_0 \equiv 0 \pmod Q.
$$

For any nonzero gate-error vector $e \ne 0$, hyperplane kernel vanishing ($E(\chi) = 0$) occurs with probability $1/Q$ independent of $g$, and any nonzero quadratic over prime field $\mathbb{F}_Q$ has at most $2$ roots (**Lemma 4**), locking the exact minimax per-query error ceiling at:

$$
\kappa_Q = \frac{1}{Q} + \left(1 - \frac{1}{Q}\right)\frac{2}{Q} = \frac{3}{Q} - \frac{2}{Q^2}.
$$



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-el04-minimax-quadratic-soundness.png}
\caption*{Figure 30. Reserved blinder row $* = D - 1$ aggregating all $g$ multiplication gates into a single degree-2 residual polynomial $F(\Delta)$ with size-independent ceiling $\kappa_Q = \frac{3}{Q} - \frac{2}{Q^2}$.}
\end{figure}
```



### 9.5 Burn-Before-Validate Ledger Durability

**Formalization.** The append-only journal the **Hash-Chained Nonce Ledger** ($\mathcal{L}$) maintains a sequential SHA-256 chain with genesis link $\mathrm{prev}_0 = 0^{64}$, step index $\mathrm{seq}_t = t$, and entry digest $h_t = \operatorname{SHA256}(\mathrm{body}_t)$. Before opening the **Verifier Share File** ($\mathsf{sh}_V$), the validator executes the strict atomic transition:

$$
(\mathrm{nonce} \notin \mathrm{Seen}) \implies \bigl(\mathsf{Append}(\text{"STATE\_BURNED"}) \to \mathsf{fsync}(\mathrm{file}) \to \mathsf{fsync}(\mathrm{dir})\bigr) \to \mathsf{Open}(\text{"sh\_V.bin"}).
$$

Repeated nonces halt with **Allocation-State Abort** (Delta-Opened Flag set to false). Following the 1-bit verdict, the validator commits **Retired State**, executes **In-Memory Field Zeroization** in RAM, and executes **Secure Disk Erasure** on disk (**Axiom 3**, **Theorem 3**).



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-el05-burn-before-validate-ledger.png}
\caption*{Figure 31. Append-only SHA-256 nonce ledger enforcing durable \textbf{Burned State} with file and directory fsync strictly before opening the \textbf{Verifier Share File} ($\mathsf{sh}_V$), followed by \textbf{Retired State}, \textbf{In-Memory Field Zeroization}, and \textbf{Secure Disk Erasure}.}
\end{figure}
```



### 9.6 Distributed S7 Full-Collusion Privacy and Decoupled Post-ACCEPT SP 800-208 Receipts

**Formalization.** Across $m = 4$ dealers ($t_D = 1$) and $n = 6$ verifiers ($t_V = 1$), Round 5 erasure removes every dealer copy of $[u_j]_{t_D}$, yielding full-collusion witness privacy $f_{\mathrm{ZK}}^{\mathcal{V}} = n$ (**Theorem 5**). On rejection ($F(0) \ne 0$), each verifier masks its residual share as:

$$
\tilde{F}_r = (\rho_r \cdot F_r + Z_r) \bmod Q, \qquad Z(0) = 0, \qquad \rho(0) \in \mathbb{F}_Q^*,
$$

so the shareless Berlekamp-Welch combiner recovers strictly the 1-bit indicator $\mathbf{1}\{F(0) = 0\}$. Downstream of ACCEPT, an optional SP 800-208 LMS/XMSS gate signs strictly the $144$-byte public summary $M = \mathrm{circuit\_id} \parallel \operatorname{SHA256}(\mathrm{payload}) \parallel \mathrm{nonce} \parallel \mathrm{stmt\_bind} \parallel \mathrm{transcript\_digest}$, preserving the exact Markov boundary $(W) - (X, A, \{M_k\}) - (\mathrm{pk}, \mathrm{sk}, \{\sigma_k\})$ (**Theorem 3**).



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-el06-s7-post-accept-receipt.png}
\caption*{Figure 32. Two-stage synthesis combining S7 Round 5 erasure ($f_{\mathrm{ZK}}^{\mathcal{V}} = n$) and 1-bit multiplicative rejection masking with a decoupled post-ACCEPT SP 800-208 LMS/XMSS receipt gate over $144$-byte public summary $M$.}
\end{figure}
```



Each of those six elements directly strengthens the quantum-proof definition across the entire construction: no classic public key exists to invert, no witness coordinate enters validator memory to leak, no reusable nonce exists to probe, and no hash break can undo past witness secrecy.

---

## 10. Machine-Checked Empirical Verification

Mathematical proofs establish what must hold under exact axioms; exhaustive machine verification confirms that the implemented code obeys those axioms down to the individual bit. Because enumerating every share tuple over $Q_1 = 2^{130} - 5$ is physically impossible, the verification harness executes exact brute-force enumeration over small prime-field mirrors ($\mathbb{F}_5$ and $\mathbb{F}_{17}$) using the identical algebraic equations and serialization rules. This executes exhaustive deterministic enumeration, visiting every single valid share and challenge combination directly.

Over $\mathbb{F}_5$, testing the Boolean relation $w(w - 1) = 0$ across all $5^4 = 625$ possible shares under both adaptive and uniform challenges confirms exact conditional distribution equality ($I(W; \operatorname{View} \mid \mathsf{sh}_V) = 0$). Equally revealing is the built-in negative control: deliberately reusing a fixed (non-fresh) blinder row causes the two witness distributions to separate immediately, sharing only 9 of 25 tuples and producing strictly positive leakage ($I > 0$). That negative control proves the test harness detects broken masking instantly. Over $\mathbb{F}_{17}$, testing the quadratic relation $w^2 = 9$ checks every single one of the $17^3 = 4{,}913$ share tuples across all $17^2 = 289$ $(\Delta, \chi)$ pairs, again confirming exact flat equality across witness fibers.

Alongside exhaustive field checks, an automated omission-distance audit inspects exported records against the **Restricted Secret-Field Exclusion Set** and evaluates the exact integer $L_1$ count-table distance (integer $L_1$ count-table distance equal to $0$) across witness choices. Finally, the production-scale $Q_1$ 20,000-row one-shot batch execution is audited under strict **Public-Channel-Only Audit Mode** rules, confirming zero witness bytes, zero masks, and zero verifier scalars ever appear in the public NDJSON output. Together, these machine-checked artifacts tie the formal quantum-proof theorems directly to running code.

| Verification Check | Exact Parameter Scope | Observed Result |
| :--- | :--- | :--- |
| **$\mathbb{F}_5$ View-Law Enumeration** | $w(w - 1) = 0$; all $5^4 = 625$ shares (adaptive & uniform $\chi$) | $I(W; \operatorname{View} \mid \mathsf{sh}_V) = 0$ exact equality |
| **$\mathbb{F}_5$ Fixed-Blinder Negative Control** | Non-fresh blinder reuse | Shares only 9 of 25 tuples; $I > 0$ (confirms blinder necessity) |
| **$\mathbb{F}_{17}$ View-Law Enumeration** | $w^2 = 9$; all $17^3 = 4{,}913$ tuples, all $17^2 = 289$ $(\Delta, \chi)$ pairs | Exact conditional equality across witness fibers |
| **Omission-Distance Audit** | the **Restricted Secret-Field Exclusion Set** + integer $L_1$ count table | Zero forbidden keys; integer $L_1$ count-table distance equal to $0$ |
| **$Q_1$ 20,000-Row One-Shot Batch Audit** | Full **Public-Channel-Only Audit Mode** public NDJSON record | Zero secret fields emitted to public log |

---

# Part IV: Unified Synthesis, Conclusion, and Bibliography

## 11. Unified Architectural Synthesis

Viewed individually, each mechanism inside ITPoK solves a specific failure mode. Viewed together as one integrated architecture, they form an unbroken quantum-proof chain from initial witness collection all the way to the archived public receipt. Hard split-custody containers ($\mathcal{C}_P$ and $\mathcal{C}_V$) prevent key extraction before the protocol even starts. Witness-reconstruction avoidance ensures silent joining $K_j^{\mathrm{dir}} = (k_j + d_j \Delta) \bmod Q$ leaves every wire $Q$-to-$1$ undetermined even in live RAM. One-shot **Deterministic Challenge Derivation Function** ($\mathsf{Derive}\chi$) binds the entire offset vector $d$ without touching $W$, $\Delta$, or $u_*$, preserving unconditional zero-knowledge secrecy while enforcing ROM quadratic soundness. The reserved blinding row $* = D - 1$ compresses all $g$ multiplication gates into a single parabola root-counting check ($\kappa_Q = \frac{3}{Q} - \frac{2}{Q^2}$). Durable burn-before-validate ledger logging (**Burned State** + fsync, **In-Memory Field Zeroization**, **Secure Disk Erasure**) prevents adaptive probing across sessions. Distributed S7 preprocessing raises verifier collusion privacy to $f_{\mathrm{ZK}}^{\mathcal{V}} = n$ and collapses rejection output to strictly one bit. Finally, decoupled SP 800-208 LMS/XMSS receipts provide quantum-safe archival confirmation over strictly the $144$-byte public message $M$ without exposing any secret field.



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-10-attack-elimination-synthesis.png}
\caption*{Figure 33. Unified synthesis of the six architectural invariants eliminating ten classical, quantum, archival, and operational attack vectors simultaneously.}
\end{figure}
```



---

## 12. Conclusion: Fundamental Attacks Eliminated by Design and Quantum-Proof Immunity

The core one-shot ITPoK (RW-S6) architecture establishes a decisive, affirmative advance in modern security cryptography: **a complete, single-payload, public-verifier-ready proof of knowledge that delivers quantum-proof immunity by algebraic absence rather than by betting on hard computational puzzles**. Across the history of cryptography, virtually every non-interactive verification scheme has accepted the same dangerous premise: publish a mathematical object that encodes the private secret uniquely, then rely on factoring integers, computing elliptic-curve discrete logarithms, finding short vectors in module lattices, or protecting toxic-waste trapdoors to keep adversaries from solving it. That premise is inherently brittle. Whenever a new algorithm appears or fault-tolerant quantum computers scale to execute Shor's algorithm, every public key and every archived proof built on those assumptions becomes readable retroactively.

ITPoK reverses that premise completely. In its core one-shot design, **there is no classic public key to invert, no cyclic group to break, no elliptic-curve scalar to solve, no lattice basis to reduce, no structured reference string to backdoor, and no witness coordinate reconstructed inside the verifier**. Every single property rests on explicit axioms, constructive bijections, exact counting, and machine-checked empirical enumeration over prime fields $\mathbb{F}_{Q_1}$ ($Q_1 = 2^{130} - 5$) and $\mathbb{F}_{Q_2}$ ($Q_2 = 2^{194} - 33$).

Because witness secrecy follows solely from **Axioms 1–3** via **Theorem 1** ($I(W; \mathsf{sh}_V, \mathrm{payload} \mid X) = 0$), confidentiality is **unconditionally immune to quantum attacks** of every kind. Shor's algorithm has zero subgroup homomorphism to target. Grover's algorithm cannot search for a witness inside a uniform one-time pad where every candidate witness $w \in R(X)$ maps bijectively onto the exact same flat output distribution ($\Delta_{\mathrm{TV}} = 0$). Even a hypothetical future discovery that weakened SHA-256 inside the **Deterministic Challenge Derivation Function** ($\mathsf{Derive}\chi$) leaves every single bit of every witness $W$ strictly invariant with exact zero mutual information ($I = 0$, **Theorem 1**) across every archived the **Unidirectional Proof Envelope** ($\Pi_{\mathrm{1S}}$) and every leaked verifier share the **Verifier Share Container** ($\mathcal{C}_V$). On the soundness side, offline grinding faces the exact finite-field quadratic bound $\kappa_Q^{\mathrm{1S}}(q_H) \le 1 - (1 - \kappa_Q)^{q_H} \le q_H(\frac{3}{Q} - \frac{2}{Q^2})$ (**Theorem 2**), providing overwhelming margins independent of circuit size $g$. Where live bidirectional connections exist, the optional interactive feature attribute removes even the Random Oracle assumption from soundness (**Theorem 4**), locking the entire protocol into pure unconditional information-theoretic security on both confidentiality and soundness simultaneously.

The concrete catalog below binds every major class of classical, quantum, archival, and operational attack eliminated by design inside ITPoK, contrasting each directly with the public-key and proof systems that remain structurally vulnerable:

| Fundamental Attack Class | Systems Vulnerable by Design | How One-Shot ITPoK Eliminates the Attack by Design |
| :--- | :--- | :--- |
| **1. Integer Factorization & RSA Key Recovery (Shor's Algorithm)** | RSA, RSA-PSS, factoring-based accumulators | Zero composite modulus $N = pq$ exists anywhere; all algebra executes over prime field $\mathbb{F}_Q$ (**Axiom 1**). |
| **2. Elliptic-Curve Extraction & Discrete-Log Recovery (Shor, Invalid-Curve, Twist)** | ECDSA, EdDSA, ECDH, pairing-based SNARKs | Zero elliptic-curve points, base generators, or cyclic subgroups exist; Shor's algorithm has zero target (**Theorem 1**). |
| **3. Lattice Secret-Key, Trapdoor, & Short-Vector Extraction (SVP/LWE/SIS, Norm Leakage)** | ML-DSA (FIPS 204), ML-KEM, lattice ZK proofs | Zero lattice basis, zero Gaussian noise sampling, zero norm bound, and zero trapdoor exists in the core proof. |
| **4. Structured Reference String (SRS) Toxic-Waste Backdoor** | Groth16, KZG-based SNARKs, trusted-setup ceremonies | Zero global SRS and zero trapdoor exponent; every session draws fresh single-use field elements (**Axiom 3**, S7 BGW). |
| **5. Store-Now-Decrypt-Later Quantum Archival Harvesting** | All public-key signatures and computational ZK proofs | Exact $I(W; \mathsf{sh}_V, \mathrm{payload} \mid X) = 0$ and $\Delta_{\mathrm{TV}} = 0$ across all valid $w \in R(X)$ (**Theorems 1 & 3**). |
| **6. Witness Extraction From Verifier Share or RAM Snapshot** | Schemes exposing witness equations during validation | the **Verifier Share Container** ($\mathcal{C}_V$) omits $D$ slopes (**Lemma 1**); silent join $K_j = k_j + d_j \Delta$ keeps exact $Q$-to-$1$ indeterminacy on every wire (**Lemma 3**). |
| **7. Coordinatewise Splicing Across Partial Credentials** | Independent per-field attribute signatures | Shared private input wires enforce whole-witness intersection $S_* = \bigcap_{r,i} S_{r,i}$ and exact range slacks (Equations 14 and 15). |
| **8. Adaptive Share-Reuse & Nonce-Replay Probing of $\Delta$** | Reusable-key designated-verifier schemes | SHA-256 hash-chained the **Hash-Chained Nonce Ledger** ($\mathcal{L}$) commits **Burned State** + file/dir fsync before opening the **Verifier Share File** ($\mathsf{sh}_V$), then executes **In-Memory Field Zeroization** + **Secure Disk Erasure** (**Axiom 3**). |
| **9. Single-Dealer Compromise & Rejection-Residual Oracle Leakage** | Single-dealer DV-ZK, unmasked combiner protocols | S7 BGW ($m = 4, t_D = 1$) erases $[u_j]_{t_D}$ in Round 5 ($f_{\mathrm{ZK}}^{\mathcal{V}} = n$); $\tilde{F}_r = (\rho_r F_r + Z_r) \bmod Q$ emits strictly 1 bit (**Theorem 5**). |
| **10. External Receipt Signing-Key Compromise** | Coupled signature-inside-proof designs | Decoupled SP 800-208 LMS/XMSS gate signs strictly 144-byte public digest $M$ after ACCEPT; Markov isolation keeps $I = 0$ even if sk leaks (**Theorem 3**). |

Examining those ten eliminated attack classes together makes the inherent advantage of ITPoK unmistakable. **No lattice key can be reduced because no lattice key exists. No elliptic-curve scalar can be solved because no elliptic curve exists. No RSA modulus can be factored because no composite modulus exists. No trusted-setup toxic waste can be stolen because no global SRS exists. No witness can be reconstructed from validator memory because silent joining preserves exact $Q$-to-$1$ indeterminacy on every wire. No past proof can be correlated or decrypted by a future quantum computer because exact zero mutual information ($I = 0$) is mathematically proven across the public channel, the verifier share, adaptive sequential sessions, full verifier collusion in S7, and decoupled archival receipts.**

This unity of theory, binary enforcement, and machine-checked verification delivers a genuinely distinct milestone for modern cryptographic architecture: a one-shot, asynchronous, public-verifier-ready proof-of-knowledge construction that defeats observation, eliminates trapdoors, withstands quantum attacks by mathematical design, and establishes verifiable trust strictly through exact finite-field geometry and information theory.

### 12.1 Detailed Binding Analysis of Eliminated Attack Vectors

To confirm that each eliminated attack class in the table above is closed by mathematical structure rather than operational hope, examine how the exact equations neutralize each threat individually:

1. **Integer Factorization and RSA Key Recovery:** Every factoring-based scheme exposes a public composite integer $N = pq$ whose unique prime factorization defines the private exponent $d \equiv e^{-1} \pmod{\varphi(N)}$. Shor's algorithm reduces factorization to quantum period finding over $\mathbb{Z}_N^*$. Inside ITPoK, no composite modulus ever appears. Every wire operates modulo a publicly fixed prime ($Q_1 = 2^{130} - 5$ or $Q_2 = 2^{194} - 33$), and no public key encodes any secret factor or exponent (**Axiom 1**).



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-av01-rsa-factoring.png}
\caption*{Figure 34. Elimination of integer factorization and RSA key recovery: prime field $\mathbb{F}_Q$ removes composite moduli $N = pq$ completely (\textbf{Axiom 1}).}
\end{figure}
```




2. **Elliptic-Curve Extraction, Discrete Logarithms, and Twist Attacks:** Protocols such as ECDSA, ECDH, and EdDSA publish group elements $P = sG$ on a fixed curve $E(\mathbb{F}_p)$. Both quantum period finding (Shor's algorithm) and classical implementation pitfalls (invalid-curve points, twist attacks, nonce bias across reused curve points) exploit the algebraic structure of that cyclic subgroup. ITPoK contains zero elliptic-curve equations, zero scalar multiplications, and zero group generators. The sole arithmetic operations are addition, subtraction, and multiplication modulo prime $Q$, with the **Deterministic Challenge Derivation Function** ($\mathsf{Derive}\chi$) binding every wire offset cleanly away from $\Delta$ and $u_*$ (**Theorem 1**).



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-av02-ecc-dlog-twist.png}
\caption*{Figure 35. Elimination of elliptic-curve extraction, Shor discrete-log recovery, and twist attacks: zero elliptic curve or cyclic subgroup exists (\textbf{Theorem 1}).}
\end{figure}
```




3. **Lattice Secret-Key, Trapdoor, and Short-Vector Extraction:** Post-quantum lattice schemes such as ML-DSA (FIPS 204) and ML-KEM rely on the assumed difficulty of SVP, LWE, and SIS over module lattices. Their public keys satisfy $t = A s_1 + s_2$, uniquely trapping short secret vectors inside a bounded norm region. Even when safe against Shor's algorithm, lattice schemes remain exposed to potential future improvements in classical BKZ reduction, quantum sieving, side-channel leakage on Gaussian/centered-binomial noise samplers, and rejection-sampling norm bias. ITPoK eliminates every lattice assumption from its core witness verification layer: there is no matrix $A$, no secret short vector, no Gaussian error distribution, and no bounded-norm trapdoor anywhere inside the **Prover Share Container** ($\mathcal{C}_P$), the **Verifier Share Container** ($\mathcal{C}_V$), or the **Unidirectional Proof Envelope** ($\Pi_{\mathrm{1S}}$). The proof layer uses uniform prime-field residues over $\mathbb{F}_Q$ exclusively.



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-av03-lattice-svp-lwe.png}
\caption*{Figure 36. Elimination of lattice secret-key and short-vector extraction: zero lattice matrix, error distribution, or norm trapdoor exists (\textbf{Axiom 1}, \textbf{Theorem 1}).}
\end{figure}
```




4. **Structured Reference String (SRS) Toxic-Waste Backdoors:** Preprocessing zk-SNARKs such as Groth16 and KZG-based constructions require a trusted ceremony to generate powers of a hidden exponent $\tau_{\mathrm{SRS}}$ inside a pairing group. If any participant retains $\tau_{\mathrm{SRS}}$ (or if a quantum computer extracts it from the published CRS points), false proofs can be forged universally for any statement without detection. ITPoK has zero global SRS, zero pairing curve, and zero persistent setup exponent. Every session generates fresh, independent single-use randomness via **Domain-Separated Entropy Stream** (or threshold S7 BGW dealers) and destroys it immediately upon validation (**Axiom 3**).



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-av04-srs-toxic-waste.png}
\caption*{Figure 37. Elimination of global SRS toxic-waste backdoors: each session consumes fresh single-use field elements erased upon completion (\textbf{Axiom 3}).}
\end{figure}
```




5. **Store-Now-Decrypt-Later Archival Correlation:** Any scheme whose public record carries a deterministic function of the secret key allows an adversary to archive traffic today and decrypt or de-anonymize it decades later when quantum computing matures. In ITPoK, archival capture of the **Unidirectional Proof Envelope** ($\Pi_{\mathrm{1S}}$), ctx, the public circuit JSON, and even historical **Verifier Share Container** ($\mathcal{C}_V$) shares yields exact zero mutual information ($I(W; \mathsf{sh}_V, \mathrm{payload} \mid X) = 0$, **Theorem 1**). Across multi-secret statements such as a 64-slot commitment pool, every valid secret produces the identical flat probability distribution ($\Delta_{\mathrm{TV}} = 0$, **Theorem 3**). Time and future compute grant an archival adversary zero additional leverage.



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-av05-sndl-archival.png}
\caption*{Figure 38. Elimination of store-now-decrypt-later archival correlation: flat $I = 0$ and $\Delta_{\mathrm{TV}} = 0$ fibers persist against infinite qubits (\textbf{Theorems 1 and 3}).}
\end{figure}
```




6. **Witness Extraction From Validator Memory or Share Dumps:** Even when a protocol avoids leaking secrets on the wire, a compromised validator might extract witness values from intermediate equations held in RAM. ITPoK closes this surface through silent joining: $K_j^{\mathrm{dir}} = (k_j + d_j \Delta) \bmod Q = (\mu_j + v_j \Delta) \bmod Q$. By **Lemma 3**, every single wire inside validator memory preserves exact $Q$-to-$1$ indeterminacy (Eq. 9). An attacker taking a live memory snapshot of the **Residual Evaluation Engine** sees only authenticated keys $K_j$ and residuals $B_i(\Delta)$ that match every possible value of $v_j \in \mathbb{F}_Q$ equally. Immediately afterward, **In-Memory Field Zeroization** overwrites all arrays in RAM and **Secure Disk Erasure** overwrites and unlinks the **Verifier Share File** ($\mathsf{sh}_V$).



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-av06-ram-snapshot.png}
\caption*{Figure 39. Elimination of witness extraction from live RAM snapshots: silent joining preserves exact $Q$-to-$1$ indeterminacy prior to \textbf{In-Memory Field Zeroization} and \textbf{Secure Disk Erasure} (\textbf{Lemma 3}).}
\end{figure}
```




7. **Coordinatewise Splicing Across Partial Projections:** Multi-attribute verification schemes that validate individual fields separately allow dishonest claimants to stitch together Field 1 from Credential A and Field 2 from Credential B. Inside ITPoK, both the S3 balanced three-projection bijection ($50{,}050 = 70 \times 715$) and the six-zone 782-ring intersection wire all projections directly to the exact same private input wires inside one arithmetic circuit (Equations 14 and 15). Any spliced claim fails the whole-witness intersection $S_* = \bigcap_{r,i} S_{r,i}$ deterministically.



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-av07-coordinate-splicing.png}
\caption*{Figure 40. Elimination of coordinatewise splicing: shared private input wires enforce whole-witness intersection $S_* = \bigcap_{r,i} S_{r,i}$ (Equations 14 and 15).}
\end{figure}
```




8. **Adaptive Share-Reuse and Nonce-Replay Probing of $\Delta$:** Allowing two proofs to test the same hidden scalar $\Delta$ breaks information-theoretic secrecy immediately, because comparing two residuals reveals linear relations involving $\Delta$. ITPoK makes reuse physically impossible by replaying the full SHA-256 hash chain of the **Hash-Chained Nonce Ledger** ($\mathcal{L}$) from genesis ("0"^64), refusing any seen nonce prior to reading the **Verifier Share File** ($\mathsf{sh}_V$), and persisting **Burned State** with file and directory fsync strictly before opening $\Delta$ (**Axiom 3**).



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-av08-share-reuse-replay.png}
\caption*{Figure 41. Elimination of share-reuse and nonce-replay probing via genesis-to-tip SHA-256 ledger enforcement and durable \textbf{Burned State} + fsync (\textbf{Axiom 3}).}
\end{figure}
```




9. **Single-Dealer Compromise and Rejection-Residual Oracle Leakage:** In single-node setups, a rogue dealer sees both halves of a correlation (LIMIT L1), and a rogue verifier might inspect raw failure residuals on rejected proofs (LIMIT L3). Under S7 BGW preprocessing ($m = 4, t_D = 1, n = 6, t_V = 1$), Round 5 erasure of $[u_j]_{t_D}$ guarantees full-collusion witness privacy ($f_{\mathrm{ZK}}^{\mathcal{V}} = n$), while Berlekamp-Welch decoding (the **Berlekamp-Welch Decoder**) tolerates up to $t_V$ faulty nodes. Multiplicative masking $\tilde{F}_r = (\rho_r F_r + Z_r) \bmod Q$ guarantees that rejected proofs emit strictly one single bit ($\mathbf{1}\{F(0) = 0\}$) and zero bits about $\Delta$ (**Theorem 5**).



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-av09-dealer-rejection-oracle.png}
\caption*{Figure 42. Elimination of single-dealer compromise and rejection-residual leakage via S7 Round 5 erasure ($f_{\mathrm{ZK}}^{\mathcal{V}} = n$) and 1-bit multiplicative masking (\textbf{Theorem 5}).}
\end{figure}
```




10. **External Receipt Signing-Key Compromise:** Systems that embed a portable signature directly inside the proof generation circuit couple witness secrecy to the lifetime of the signing key. ITPoK places SP 800-208 LMS or XMSS receipt signing strictly downstream of ACCEPT over exclusively the $144$-byte public message $M$. By the Markov chain proved in **Theorem 3**, even total loss of the external LMS/XMSS signing key sk leaves $I(W; \operatorname{View}^{(1..S)}, \mathrm{pk}, \mathrm{sk}, \{\sigma_k\} \mid X, A, \{M_k\}) = 0$.



```{=latex}
\begin{figure}[htbp]
\centering
\includegraphics[width=0.92\linewidth,height=0.36\textheight,keepaspectratio]{../preprint-figures/generated/itpok-av10-receipt-key-compromise.png}
\caption*{Figure 43. Elimination of external receipt signing-key compromise via Markov isolation of the decoupled post-ACCEPT SP 800-208 LMS/XMSS gate (\textbf{Theorem 3}).}
\end{figure}
```




### 12.2 Unified Closing Statement

ITPoK forms a completely freestanding, end-to-end architecture in which every security claim maps directly to an explicit axiom, a constructive proof with closed-form inverses, a hard binary enforcement rule, and a machine-checked small-field enumeration. Under the clean construction premise of independent, uniformly distributed field elements and maintained custody and nonce isolation, the central proposition holds without exception: **ITPoK establishes quantum-independent witness confidentiality through information-theoretic split custody and establishes quantum-independent one-shot soundness through hidden-point finite-field verification. Its security rests exclusively on provable uniform entropy, exact finite-field bijections, and hidden-point polynomial root counting (**Axioms 1–3**, **Theorems 1–2**).**

Because the mapping from private state $(u_j, \mu_j)$ to observed point $(\Delta, k_j)$ is strictly $Q$-to-$1$ (Equation 12a), Shor's algorithm has no factoring or discrete-log target, Grover's algorithm has no missing information to amplify, and quantum parallelism cannot collapse the many-to-one ambiguity. The core one-shot mechanism delivers single-packet asynchronous operation without sacrificing unconditional quantum-proof secrecy; the optional interactive feature attribute removes even the Random Oracle assumption from soundness; and the distributed S7 committee removes single-node trust while collapsing rejection output to one bit. Together, these elements establish a verifiable, trapdoor-free architecture whose security foundation eliminates the conventional quantum inversion problem by exact $Q$-to-$1$ algebraic construction (**Lemma 1**, **Eq. 12a**, **Theorem 1**).

---

## Appendix A: Concrete Worked Arithmetic Trace Over $\mathbb{F}_{17}$

Fix $Q = 17$, arithmetic circuit $w_2 = w_0 \cdot w_1$, and public target $\mathrm{target}_0 = 9$ ($D = 4$, reserved blinding row $* = 3$).

- **Provisioning:** The validator receives $\Delta = 5$ and $k = (15, 5, 2, 3)$ inside the **Verifier Share Container** ($\mathcal{C}_V$). From $(\Delta, k_0) = (5, 15)$ alone, every candidate slope $\bar{u}_0 \in \{0, \dots, 16\}$ pairs with one exact valid intercept $\bar{\mu}_0 = (15 - 5\bar{u}_0) \bmod 17$, confirming exact $17$-to-$1$ ambiguity (**Lemma 1**, Equation 12a).
- **One-Shot Payload:** For the honest witness $v = (11, 7, 9)$, the signing circuit emits masked offsets $d = (2, 3, 14)$ in frame 'D', derives $\chi_0 = 3$, and emits blinded closing summary $(U, V, \tau_0) = (14, 7, 10)$ in frame 'R'. Zero raw witness bytes cross the channel.
- **Silent Wire Joining:** Inside ephemeral RAM, the validator computes $K_0 = 15 + 2 \cdot 5 \equiv 8$, $K_1 = 5 + 3 \cdot 5 \equiv 3$, and $K_2 = 2 + 14 \cdot 5 \equiv 4 \pmod{17}$. Even after joining, $K_0 = 8$ matches all $17$ possible values of $v_0 \in \{0, \dots, 16\}$ via $\mu_0 = (8 - 5v_0) \bmod 17$ (**Lemma 3**).
- **Algebraic Validation and Cleanup:** Evaluating $B_0 = 8 \cdot 3 - 4 \cdot 5 = 4$, $W(\Delta) = 3 + 3 \cdot 4 = 15$, and $U + V\Delta = 14 + 7 \cdot 5 \equiv 15 \pmod{17}$ yields $\mathrm{fg} = 0$. Checking $\mathrm{ds}_0 = (4 - 9 \cdot 5) - 10 \equiv 0 \pmod{17}$ confirms target equality. The validator emits ACCEPT, records **Retired State**, executes **In-Memory Field Zeroization**, and executes **Secure Disk Erasure** on the **Verifier Share File** ($\mathsf{sh}_V$).

---

## Appendix B: Nomenclature, Formal Objects, and Audit Definitions

To keep this specification completely freestanding, every named construction, container tag, state marker, and empirical audit term is formally defined below.

- **Prover Share Container ($\mathcal{C}_P$, tag E6SHP1):** Binary share container of exact byte length $8 + 2Dw$ carrying the $6$-byte ASCII magic header E6SHP1, the big-endian $2$-byte row count $D = n_{\mathrm{in}} + g + 1$, the $D$-element slope vector $u \in \mathbb{F}_Q^D$, and the $D$-element intercept vector $\mu \in \mathbb{F}_Q^D$. Holds zero copies of $\Delta$ or $k$.
- **Verifier Share Container ($\mathcal{C}_V$, tag E6SHV1):** Binary share container of exact byte length $8 + (1 + D)w$ carrying the $6$-byte ASCII magic header E6SHV1, the big-endian $2$-byte row count $D$, the hidden evaluation scalar $\Delta \in \mathbb{F}_Q$, and the $D$-element residue vector $k = (\mu + u \cdot \Delta) \bmod Q$. Holds zero copies of $u$ or $\mu$.
- **Unidirectional Proof Envelope ($\Pi_{\mathrm{1S}}$):** The immutable single-message proof artifact carrying a fixed $223$-byte header (including the Prover-Phase Tag 0x50, Request Digest, and session identifier), the Offset Frame carrying $d = (v - u_{0..D-2}) \bmod Q$, and the Response Frame carrying the blinded closing tuple $(U, V, \tau)$. Contains zero raw witness bytes, zero slopes, zero intercepts, and zero verifier scalars.
- **Deterministic Challenge Derivation Function ($\mathsf{Derive}\chi$):** Domain-separated SHA-256 bitmask-and-reject sampler taking the public session identifier, monotonic picosecond nonce, Circuit Digest, Statement Binding, Offset Frame vector $d$, gate index $i$, and rejection counter $c$ to produce canonical weights $\chi_i \in \mathbb{F}_Q$ (Eq. 3). Excludes $W$, $\Delta$, and $u_*$ unconditionally.
- **Residual Evaluation Engine:** Ephemeral RAM validator routine that joins $K_j^{\mathrm{dir}} = (k_j + d_j \cdot \Delta) \bmod Q$, invokes the Circuit Traversal Operator with unit $\Delta$, computes multiplication-gate residuals $B_i(\Delta) = (K_{a_i} K_{b_i} - K_{c_i} \Delta) \bmod Q$, and checks $\mathrm{fg} = 0$ and all $\mathrm{ds}_\ell = 0$ (Eq. 6) without isolating any witness coordinate $v_j$.
- **Hash-Chained Nonce Ledger ($\mathcal{L}$):** Append-only newline-delimited JSON journal anchored at genesis digest $\mathrm{prev}_0 = 0^{64}$, where entry $t$ records sequence index $t$, previous digest, nonce state transition (**Reserved State**, **Burned State**, or **Retired State**), and entry digest $h_t = \operatorname{SHA256}(\mathrm{body}_t)$.
- **Custody-Mismatch Abort / Allocation-State Abort:** Deterministic non-recoverable refusal events raised prior to secret evaluation whenever a container magic tag or length disagrees with the caller's role, or whenever a submitted nonce already appears in $\mathcal{L}$.
- **In-Memory Field Zeroization / Secure Disk Erasure:** Post-verdict lifecycle operations that overwrite all in-memory field arrays containing $(\Delta, k)$ with zeros and overwrite the Verifier Share File on disk with zeros before unlinking it.
- **Public-Channel-Only Audit Mode & $20{,}000$-Execution $\mathbb{F}_{Q_1}$ Batch:** An automated audit of $20{,}000$ sequential one-shot executions instantiated over $Q_1 = 2^{130} - 5$ (17-byte canonical field elements) inspecting exported newline-delimited JSON logs under the **Restricted Secret-Field Exclusion Set** (checking complete absence of any witness, slope, intercept, scalar $\Delta$, or residue key field name) and confirming integer $L_1$ count-table distance equal to $0$ across witness choices.

## Appendix C: Complete Reference of Numbered Equations, Operators, and Parameters

Every numbered equation appearing in the specification is indexed below with a direct explanation of its role, its mathematical operators, and its parameter arguments.

### Eq. 1: Affine Verifier Residue Setup

$$
k_j = (\mu_j + u_j \cdot \Delta) \bmod Q, \qquad j = 0, \dots, D - 1.
$$

**Description.** Evaluates each correlation line $L_j(X) = \mu_j + u_j X$ at the verifier's hidden coordinate $\Delta$ modulo the prime $Q$, producing the residue stored inside the Verifier Share Container ($\mathcal{C}_V$). The slope $u_j$ and intercept $\mu_j$ stay exclusively inside the Prover Share Container ($\mathcal{C}_P$).

**Operators.** Addition ($+$), multiplication ($\cdot$), modular reduction ($\bmod Q$), assignment ($=$), and universal index range ($j = 0, \dots, D - 1$).

**Parameters.** $k_j \in \mathbb{F}_Q$: verifier residue for row $j$; $\mu_j \in \mathbb{F}_Q$: intercept mask for row $j$; $u_j \in \mathbb{F}_Q$: slope mask for row $j$; $\Delta \in \mathbb{F}_Q$: verifier hidden evaluation scalar; $Q$: prime modulus ($Q_1 = 2^{130} - 5$ or $Q_2 = 2^{194} - 33$); $D = n_{\mathrm{in}} + g + 1$: total correlation rows including reserved closing row $* = D - 1$.

### Eq. 2: One-Time-Pad Wire Offset Encoding

$$
d_j = (v_j - u_j) \bmod Q, \qquad j = 0, \dots, D - 2.
$$

**Description.** Masks every direct circuit wire value $v_j$ by subtracting its fresh single-use slope $u_j$ modulo $Q$. The resulting vector $d$ travels inside the Offset Frame ($D$-frame) of the Unidirectional Proof Envelope ($\Pi_{\mathrm{1S}}$) without exposing $v_j$.

**Operators.** Subtraction ($-$), modular reduction ($\bmod Q$), assignment ($=$).

**Parameters.** $d_j \in \mathbb{F}_Q$: masked offset for direct wire $j$; $v_j \in \mathbb{F}_Q$: evaluated witness wire value (private input or multiplication-gate output); $u_j \in \mathbb{F}_Q$: single-use prover slope; $D - 2$: index of the final direct wire prior to reserved row $* = D - 1$.

### Eq. 3: Deterministic Challenge Derivation ($\mathsf{Derive}\chi$)

$$
H_{i, c} = \operatorname{SHA256}\bigl(\text{"E6CHI\textbackslash x01"} \parallel \mathrm{sid} \parallel \mathrm{BE}_{16}(\mathrm{nonce}) \parallel \mathrm{circuit\_id} \parallel \mathrm{stmt\_bind} \parallel \mathrm{BE}_w(d) \parallel \mathrm{BE}_4(i) \parallel \mathrm{BE}_4(c)\bigr).
$$

**Description.** Computes a domain-separated SHA-256 digest for multiplication gate $i$ and rejection counter $c$ strictly from public session identifiers and the masked Offset Frame vector $d$. Masking the leading byte and accepting the first candidate strictly below $Q$ yields uniform gate weights $\chi_i$ while excluding $W$, $\Delta$, and $u_*$.

**Operators.** Byte concatenation ($\parallel$), big-endian integer encoding ($\mathrm{BE}_k$), SHA-256 cryptographic compression ($\operatorname{SHA256}$).

**Parameters.** $H_{i,c} \in \{0,1\}^{256}$: raw hash block; $\text{"E6CHI\textbackslash x01"}$: fixed domain-separation tag; $\mathrm{sid}$: session identifier; $\mathrm{nonce}$: monotonic picosecond integer; $\mathrm{circuit\_id}$: Circuit Digest (raw-byte SHA-256 of circuit definition); $\mathrm{stmt\_bind}$: Statement Binding digest; $d$: Offset Frame vector; $i \in \{0, \dots, g - 1\}$: multiplication-gate index; $c \ge 0$: rejection-sampling counter; $w$: canonical field byte width ($17$ for $Q_1$, $25$ for $Q_2$).

### Eq. 4: Blinded Closing Summary

$$
U = \left(\mu_* + \sum_{i=0}^{g-1} \chi_i A_{0,i}\right) \bmod Q, \qquad V = \left(u_* + \sum_{i=0}^{g-1} \chi_i A_{1,i}\right) \bmod Q, \qquad \tau_\ell = \mu_{z_\ell} \bmod Q.
$$

**Description.** Aggregates the degree-$0$ and degree-$1$ multiplication-gate mask coefficients across all $g$ gates using weights $\chi_i$, blinds both totals with the fresh reserved row $* = D - 1$, and records the output-wire intercept tags $\tau_\ell$. These values form the Response Frame ($R$-frame).

**Operators.** Finite summation ($\sum$), multiplication, addition ($+$), modular reduction ($\bmod Q$).

**Parameters.** $U, V \in \mathbb{F}_Q$: blinded degree-$0$ and degree-$1$ closing scalars; $\mu_*, u_* \in \mathbb{F}_Q$: reserved closing blinder pair on row $* = D - 1$; $\chi_i \in \mathbb{F}_Q$: challenge weight for gate $i$; $A_{0,i} = (\mu_{a_i}\mu_{b_i}) \bmod Q$ and $A_{1,i} = (v_{a_i}\mu_{b_i} + v_{b_i}\mu_{a_i} - \mu_{c_i}) \bmod Q$; $z_\ell$: index of output constraint wire $\ell \in \{0, \dots, h - 1\}$; $\tau_\ell \in \mathbb{F}_Q$: closing mask tag for output $\ell$.

### Eq. 5: Silent Authenticated Wire Joining

$$
K_j^{\mathrm{dir}} = (k_j + d_j \cdot \Delta) \bmod Q = \bigl((\mu_j + u_j \Delta) + (v_j - u_j)\Delta\bigr) \bmod Q = (\mu_j + v_j \Delta) \bmod Q.
$$

**Description.** Combines the verifier's stored residue $k_j$ with the incoming masked offset $d_j$ scaled by $\Delta$. The unknown slope term $u_j \Delta$ cancels identically, yielding the authenticated wire key $K_j^{\mathrm{dir}}$ inside ephemeral RAM without isolating $v_j$.

**Operators.** Addition ($+$), subtraction ($-$), multiplication ($\cdot$), modular reduction ($\bmod Q$), equality ($=$).

**Parameters.** $K_j^{\mathrm{dir}} \in \mathbb{F}_Q$: joined authenticated key for direct wire $j$; $k_j$: stored verifier residue; $d_j$: incoming masked offset; $\Delta$: verifier hidden evaluation scalar; $\mu_j, u_j, v_j$: prover intercept, slope, and witness wire value.

### Eq. 6: Verification Acceptance Equations

$$
\mathrm{fg} = \bigl(W(\Delta) - (U + V\Delta)\bigr) \bmod Q, \qquad \mathrm{ds}_\ell = \bigl((K_{z_\ell} - \mathrm{target}_\ell \cdot \Delta) - \tau_\ell\bigr) \bmod Q.
$$

**Description.** Evaluates the combined multiplication-gate residual $\mathrm{fg}$ and every output-constraint residual $\mathrm{ds}_\ell$ solely in authenticated key space. The validator emits ACCEPT if and only if $\mathrm{fg} = 0$ and every $\mathrm{ds}_\ell = 0$.

**Operators.** Subtraction ($-$), addition ($+$), multiplication ($\cdot$), modular reduction ($\bmod Q$).

**Parameters.** $\mathrm{fg} \in \mathbb{F}_Q$: global multiplication-consistency residual; $W(\Delta) = (k_* + \sum_{i=0}^{g-1} \chi_i B_i(\Delta)) \bmod Q$: verifier combined evaluation; $U, V$: closing Response Frame scalars; $\mathrm{ds}_\ell \in \mathbb{F}_Q$: output residual for constraint $\ell$; $K_{z_\ell}$: joined wire key at output index $z_\ell$; $\mathrm{target}_\ell \in \mathbb{F}_Q$: public target value ($0$ for Booleanity checks); $\tau_\ell$: output intercept tag.

### Eq. 7: Domain-Separated Entropy Stream Expansion

$$
B_{\mathrm{ctr}} = \operatorname{SHA256}\bigl(\mathrm{pool\_hash} \parallel \mathrm{sid} \parallel \mathrm{seed} \parallel \mathrm{BE}_8(\mathrm{ctr})\bigr).
$$

**Description.** Generates independent, domain-separated pseudorandom byte blocks in the reference instantiation of the uniform entropy premise prior to bitmask-and-reject canonical reduction modulo $Q$.

**Operators.** Byte concatenation ($\parallel$), big-endian $8$-byte integer encoding ($\mathrm{BE}_8$), SHA-256 compression ($\operatorname{SHA256}$).

**Parameters.** $B_{\mathrm{ctr}} \in \{0,1\}^{256}$: output stream block; $\mathrm{pool\_hash}$: Entropy-Pool Digest (SHA-256 of spatial Poisson-disk pool); $\mathrm{sid}$: session identifier; $\mathrm{seed}$: operating-system entropy seed; $\mathrm{ctr} \ge 0$: monotonically increasing block counter.

### Eq. 8: Dual Conditional Uniformity (Lemma 1)

$$
\Pr\bigl[u = \bar{u} \mid \mathsf{sh}_V = (\bar{\delta}, \bar{k})\bigr] = Q^{-D}, \qquad \Pr\bigl[\Delta = \bar{\delta} \mid \mathsf{sh}_P = (\bar{u}, \bar{\mu})\bigr] = Q^{-1}.
$$

**Description.** States that each custody container leaves the opposite party's missing secret coordinates strictly uniform across the entire prime-field space, proved via the invertible setup bijection $\Phi_{\mathrm{setup}}$.

**Operators.** Conditional probability ($\Pr[\cdot \mid \cdot]$), equality ($=$), negative exponentiation ($Q^{-D}$, $Q^{-1}$).

**Parameters.** $u, \bar{u} \in \mathbb{F}_Q^D$: random and candidate slope vectors; $\mathsf{sh}_V = (\bar{\delta}, \bar{k})$: concrete verifier share; $\Delta, \bar{\delta} \in \mathbb{F}_Q$: random and candidate verifier scalars; $\mathsf{sh}_P = (\bar{u}, \bar{\mu})$: concrete prover share; $Q$: prime modulus; $D$: correlation row count.

### Eq. 9: Exact Wire-Key Fiber Cardinality (Lemma 3)

$$
\bigl\lvert\{(\bar{\mu}_j, \bar{v}_j) \in \mathbb{F}_Q^2 : (\bar{\mu}_j + \bar{v}_j \Delta) \bmod Q = K_j\}\bigr\rvert = Q.
$$

**Description.** Counts every intercept-witness pair consistent with an observed wire key $K_j$ and scalar $\Delta$ inside live validator RAM, confirming exact $Q$-to-$1$ indeterminacy on every single wire.

**Operators.** Set comprehension ($\{\cdot : \cdot\}$), set cardinality ($\lvert \cdot \rvert$), membership ($\in$), Cartesian power ($\mathbb{F}_Q^2$), addition ($+$), multiplication, modular reduction ($\bmod Q$).

**Parameters.** $\bar{\mu}_j, \bar{v}_j \in \mathbb{F}_Q$: candidate intercept and witness wire values; $\Delta$: hidden evaluation scalar; $K_j$: joined authenticated wire key; $Q$: prime modulus.

### Eq. 10: Unconditional One-Shot Zero Mutual Information (Theorem 1)

$$
I\bigl(W;\, \mathsf{sh}_V, \mathrm{payload} \mid X\bigr) = 0.
$$

**Description.** Establishes that the entire Unidirectional Proof Envelope combined with the complete Verifier Share Container reveals identically zero bits of Shannon information about the private witness $W$, conditioned on public statement $X$, with zero reliance on any hash assumption.

**Operators.** Conditional mutual information ($I(\cdot; \cdot \mid \cdot)$), equality ($=$).

**Parameters.** $W$: private witness vector; $\mathsf{sh}_V$: verifier share $(\Delta, k)$; $\mathrm{payload}$: complete Unidirectional Proof Envelope $\Pi_{\mathrm{1S}}$; $X$: public statement and circuit specification.

### Eq. 11: One-Shot ROM Quadratic Soundness Bound (Theorem 2)

$$
\kappa_Q^{\mathrm{1S}}(q_H) \le 1 - (1 - \kappa_Q)^{q_H} \le q_H \cdot \kappa_Q = q_H \left(\frac{3}{Q} - \frac{2}{Q^2}\right).
$$

**Description.** Bounds the probability that a cheating prover making $q_H$ offline hash queries submits an accepting false proof in the single allowed validator evaluation before the nonce enters Burned State.

**Operators.** Inequality ($\le$), subtraction ($-$), exponentiation, multiplication ($\cdot$), fraction ($\frac{\cdot}{\cdot}$).

**Parameters.** $\kappa_Q^{\mathrm{1S}}(q_H)$: overall one-shot forgery probability; $q_H \ge 1$: number of distinct offline hash queries; $\kappa_Q = \frac{3}{Q} - \frac{2}{Q^2}$: exact per-query root-counting bound; $Q$: prime modulus.

### Eq. 12: Adaptive Composition and Post-ACCEPT Receipt Isolation (Theorem 3)

$$
I\bigl(W;\, \operatorname{View}^{(1..S)}, \mathrm{pk}, \mathrm{sk}, \{\sigma_k\} \mid X, A, \{M_k\}\bigr) = 0.
$$

**Description.** Proves zero cumulative leakage across $S$ adaptive sequential single-use sessions and any number of decoupled post-ACCEPT SP 800-208 LMS/XMSS receipt signatures, even under full exposure of the external receipt signing key.

**Operators.** Conditional mutual information ($I(\cdot; \cdot \mid \cdot)$), indexed set notation ($\{\cdot\}$), equality ($=$).

**Parameters.** $W$: private witness; $\operatorname{View}^{(1..S)}$: combined transcripts across $S$ sessions; $\mathrm{pk}, \mathrm{sk}$: external hash-based signature public and private keys; $\{\sigma_k\}$: generated receipt signatures; $X$: public statement; $A$: adversary auxiliary input; $\{M_k\}$: $144$-byte public summary digests signed after ACCEPT.

### Eq. 12a: Explicit Many-to-One Commitment Inverse

$$
\bar{\mu}_j = (k_j - \bar{u}_j \cdot \Delta) \bmod Q.
$$

**Description.** Gives the exact closed-form intercept matching any arbitrary candidate slope $\bar{u}_j$ at the observed verifier point $(\Delta, k_j)$, proving that all $Q$ pairs fit the observation identically.

**Operators.** Subtraction ($-$), multiplication ($\cdot$), modular reduction ($\bmod Q$), assignment ($=$).

**Parameters.** $\bar{\mu}_j \in \mathbb{F}_Q$: matching candidate intercept; $k_j \in \mathbb{F}_Q$: observed verifier residue; $\bar{u}_j \in \mathbb{F}_Q$: arbitrary candidate slope; $\Delta \in \mathbb{F}_Q$: hidden evaluation scalar; $Q$: prime modulus.

### Eq. 13: Exact Interactive Minimax Quadratic Soundness (Theorem 4)

$$
\kappa_Q = \frac{1}{Q} + \left(1 - \frac{1}{Q}\right)\frac{2}{Q} = \frac{3}{Q} - \frac{2}{Q^2}.
$$

**Description.** Sums the two disjoint cheating events under live private-coin weights $\chi$: landing on the error hyperplane ($\frac{1}{Q}$) or hitting one of at most $2$ roots of the nonzero quadratic residual ($(1 - \frac{1}{Q})\frac{2}{Q}$).

**Operators.** Addition ($+$), subtraction ($-$), multiplication, fraction ($\frac{\cdot}{\cdot}$), equality ($=$).

**Parameters.** $\kappa_Q$: exact minimax-tight knowledge error; $Q$: prime modulus ($Q_1 = 2^{130} - 5$ or $Q_2 = 2^{194} - 33$).

### Eq. 14: Binary Decomposition and Slack Range Constraints (S3 Geometry)

$$
\mathrm{val} = \sum_{j=0}^{b-1} 2^j x_j, \qquad (M - 1) - \mathrm{val} = \sum_{j=0}^{b-1} 2^j \tilde{x}_j, \qquad x_j^2 - x_j = 0, \qquad \tilde{x}_j^2 - \tilde{x}_j = 0.
$$

**Description.** Enforces strict integer range $0 \le \mathrm{val} < M$ inside the arithmetic circuit without modular wrap-around by decomposing both $\mathrm{val}$ and its slack $(M - 1) - \mathrm{val}$ into Boolean bits checked via $x^2 - x = 0$.

**Operators.** Finite summation ($\sum$), powers of two ($2^j$), squaring ($x_j^2$), subtraction ($-$), equality ($=$).

**Parameters.** $\mathrm{val}$: bounded coordinate value ($v, s, t, d, y_2, y_3$); $M$: exclusive upper bound ($70, 11, 70, 715, 70, 70$); $b$: bit width ($7, 4, 7, 10, 7, 7$); $x_j, \tilde{x}_j \in \{0, 1\}$: value and slack bit wires.

### Eq. 15: Six-Zone Ring Partition Boundaries

$$
b(a) = 130a + \min(a, 2), \qquad \ell(a) = 130 + \mathbf{1}\{a < 2\}, \qquad b(a) \le u_{r,i} < b(a) + \ell(a).
$$

**Description.** Partitions the $782$-element ring $\{0, \dots, 781\}$ into two contiguous zones of width $131$ ($a \in \{0, 1\}$) and four zones of width $130$ ($a \in \{2, 3, 4, 5\}$), mapping each rotated coordinate $u_{r,i} = (x_i + o_{r,i}) \bmod 782$ to its exact zone index $a$.

**Operators.** Addition ($+$), multiplication, minimum ($\min$), indicator function ($\mathbf{1}\{\cdot\}$), inequality ($\le$, $<$).

**Parameters.** $a \in \{0, \dots, 5\}$: zone index; $b(a)$: inclusive starting coordinate of zone $a$; $\ell(a)$: width of zone $a$ ($131$ or $130$); $u_{r,i} \in \{0, \dots, 781\}$: rotated secret coordinate for round $r$ and index $i$.

---

## Appendix D: Threat Model, Adversary Classes, and Security Scope

Each security guarantee holds against a precisely defined adversary model anchored to the explicit axioms and theorems of the specification.

**Passive Public-Channel Eavesdropper.** Observes the complete Unidirectional Proof Envelope ($\Pi_{\mathrm{1S}}$), public context header, circuit description, statement targets, and optional post-ACCEPT SP 800-208 receipt signatures. Bounded by **Theorem 1** and **Theorem 3**, every valid witness $w \in R(X)$ produces the exact same probability distribution ($\Delta_{\mathrm{TV}} = 0$, $I = 0$), holding against unlimited classical or quantum compute.

**Unbounded Designated Verifier.** Holds the complete Verifier Share Container ($\mathcal{C}_V$), the full Unidirectional Proof Envelope ($\Pi_{\mathrm{1S}}$), and full snapshots of ephemeral RAM during the Residual Evaluation Engine check. By **Lemma 1**, **Lemma 3**, and **Theorem 1**, all $D$ slopes remain uniform ($Q^{-D}$), every wire key preserves exact $Q$-to-$1$ indeterminacy, and $I(W; \mathsf{sh}_V, \Pi_{\mathrm{1S}} \mid X) = 0$.

**Offline-Grinding Dishonest Prover (One-Shot Core).** Holds the Prover Share Container ($\mathcal{C}_P$) and performs $q_H$ distinct offline queries to the Deterministic Challenge Derivation Function ($\mathsf{Derive}\chi$) before submitting a single envelope. Under **Axiom 4** and **Theorem 2**, acceptance probability is strictly bounded by $1 - (1 - \kappa_Q)^{q_H} \le q_H(\frac{3}{Q} - \frac{2}{Q^2})$, independent of circuit gate count $g$.

**Unbounded Interactive Dishonest Prover (Three-Move Attribute).** Holds $\mathcal{C}_P$ and selects an arbitrary closing response after observing live private verifier coins $\chi \gets_{\$} \mathbb{F}_Q^g$ sent after locking the Offset Frame. Under **Axioms 1–3** and **Theorem 4**, acceptance probability is strictly bounded by the exact minimax ceiling $\kappa_Q = \frac{3}{Q} - \frac{2}{Q^2}$ with zero Random Oracle assumption.

**Replaying and Adaptive Probing Adversary.** Attempts to resubmit or modify prior envelopes against a previously used scalar $\Delta$ across sequential sessions. Blocked deterministically by the Hash-Chained Nonce Ledger ($\mathcal{L}$) committing Burned State with file and directory fsync strictly before opening $\mathsf{sh}_V$ (**Axiom 3**, **Theorem 3**).

**Corrupted Dealers and Colluding Verifier Committee (Threshold Mode).** Up to $t_D$ faulty dealers during Threshold Provisioning are detected and corrected by the Berlekamp-Welch Decoder. After Round 5 erasure of $[u_j]_{t_D}$, even full collusion of all $n$ verifiers preserves $I = 0$ ($f_{\mathrm{ZK}}^{\mathcal{V}} = n$), up to $t_V$ active verifier faults are corrected during decoding, and multiplicative rejection masking reveals strictly the single bit $\mathbf{1}\{F(0) = 0\}$ (**Theorem 5**).

**Compromised External Receipt Signing Key.** Obtains complete knowledge of the post-ACCEPT SP 800-208 LMS/XMSS private key and all generated receipts $\{\sigma_k\}$. By the Markov chain $(W) - (X, A, \{M_k\}) - (\mathrm{pk}, \mathrm{sk}, \{\sigma_k\})$, witness secrecy remains strictly invariant at $I = 0$ (**Theorem 3**).

**Operational Scope Boundaries.** The unconditional guarantees rely on four explicit operational premises: confidential authenticated delivery of $\mathcal{C}_P$ and $\mathcal{C}_V$ to disjoint custody domains (preventing an eavesdropper from joining $u_j$ with $d_j$); strict non-reuse of single-use correlation shares enforced by durable burn-before-validate logging; separation of single-dealer trust when threshold preprocessing is omitted; and preservation of the post-ACCEPT firewall keeping the receipt signer isolated from witness and share material.

---

## Appendix E: Canonical Algorithms and Step-by-Step Procedures

**Algorithm 1: Single-Use Split-Custody Provisioning.**
Input: prime $Q$, row count $D = n_{\mathrm{in}} + g + 1$, session bindings.
1. Sample independent uniform elements $\Delta \in \mathbb{F}_Q$, $u = (u_0, \dots, u_{D-1}) \in \mathbb{F}_Q^D$, and $\mu = (\mu_0, \dots, \mu_{D-1}) \in \mathbb{F}_Q^D$ (instantiated via the Domain-Separated Entropy Stream with bitmask-and-reject filtering strictly below $Q$).
2. Compute verifier residue $k_j = (\mu_j + u_j \cdot \Delta) \bmod Q$ for every $j \in \{0, \dots, D - 1\}$ (Equation 1).
3. Serialize $(u, \mu)$ into the Prover Share Container ($\mathcal{C}_P$) and deliver exclusively to the signing circuit over an authenticated confidential channel.
4. Serialize $(\Delta, k)$ into the Verifier Share Container ($\mathcal{C}_V$) and deliver exclusively to the validator over an authenticated confidential channel.
5. Apply In-Memory Field Zeroization to all local dealer copies of $(\Delta, u, \mu, k)$.

**Algorithm 2: One-Shot Prover Packaging ($\Pi_{\mathrm{1S}}$).**
Input: witness $W \in \mathbb{F}_Q^{n_{\mathrm{in}}}$, Prover Share Container $(u, \mu)$, circuit definition, public context header.
1. Evaluate $W$ across the circuit to obtain direct wire values $v_0, \dots, v_{D-2}$.
2. Compute masked offsets $d_j = (v_j - u_j) \bmod Q$ for $0 \le j \le D - 2$ (Equation 2) and form the Offset Frame.
3. Compute challenge weights $\chi_0, \dots, \chi_{g-1} \in \mathbb{F}_Q$ via the Deterministic Challenge Derivation Function ($\mathsf{Derive}\chi$, Equation 3).
4. Execute the Circuit Traversal Operator on $(\mu_0, \dots, \mu_{D-2})$ with unit $0$ to populate linear wire masks $\mu_m$.
5. For every multiplication gate $i$ on wires $(a_i, b_i, c_i)$, compute $A_{0,i} = (\mu_{a_i}\mu_{b_i}) \bmod Q$ and $A_{1,i} = (v_{a_i}\mu_{b_i} + v_{b_i}\mu_{a_i} - \mu_{c_i}) \bmod Q$.
6. Compute closing scalars $U = (\mu_* + \sum_{i=0}^{g-1} \chi_i A_{0,i}) \bmod Q$, $V = (u_* + \sum_{i=0}^{g-1} \chi_i A_{1,i}) \bmod Q$, and $\tau_\ell = \mu_{z_\ell} \bmod Q$ (Equation 4), forming the Response Frame.
7. Package the fixed $223$-byte header, Offset Frame, and Response Frame into the Unidirectional Proof Envelope ($\Pi_{\mathrm{1S}}$).

**Algorithm 3: Burn-Before-Validate One-Shot Verification.**
Input: Unidirectional Proof Envelope ($\Pi_{\mathrm{1S}}$), Hash-Chained Nonce Ledger ($\mathcal{L}$), Verifier Share File ($\mathsf{sh}_V$), public statement targets.
1. Decode the $223$-byte header, checking the Prover-Phase Tag (0x50), Request Digest, and session identifier.
2. Replay $\mathcal{L}$ from genesis digest $0^{64}$, validating sequential numbering and every SHA-256 entry link.
3. If the envelope nonce appears in $\mathcal{L}$, trigger an immediate Allocation-State Abort with Delta-Opened and Circuit-Checked flags set to false.
4. Append a Burned State record to $\mathcal{L}$ and execute durable fsync on both the ledger file and its parent directory.
5. Open $\mathsf{sh}_V$, verify the $\mathcal{C}_V$ magic header and byte length $8 + (1 + D)w$ (triggering a Custody-Mismatch Abort on mismatch), decode all elements canonically in $[0, Q - 1]$, and confirm matching context headers on both frames.
6. Compute $\chi_0, \dots, \chi_{g-1}$ locally via $\mathsf{Derive}\chi$ (Equation 3).
7. Compute direct wire keys $K_j^{\mathrm{dir}} = (k_j + d_j \cdot \Delta) \bmod Q$ (Equation 5) and run the Circuit Traversal Operator with unit $\Delta$.
8. Compute gate residuals $B_i(\Delta) = (K_{a_i} K_{b_i} - K_{c_i} \Delta) \bmod Q$, combined evaluation $W(\Delta) = (k_* + \sum_{i=0}^{g-1} \chi_i B_i(\Delta)) \bmod Q$, global residual $\mathrm{fg}$, and output residuals $\mathrm{ds}_\ell$ (Equation 6).
9. Emit ACCEPT if and only if $\mathrm{fg} = 0$ and every $\mathrm{ds}_\ell = 0$; otherwise emit REJECT.
10. Record Retired State in $\mathcal{L}$, execute In-Memory Field Zeroization on $(\Delta, k, K, B)$, and execute Secure Disk Erasure on $\mathsf{sh}_V$.
11. Optionally, strictly after ACCEPT, submit the $144$-byte public summary $M$ to the decoupled SP 800-208 LMS/XMSS receipt signer.

**Algorithm 4: Witness-Free One-Shot Simulation.**
Input: Verifier Share Container $(\Delta, k)$, public context header, public statement targets.
1. Sample uniform $d^{\mathrm{sim}} \gets_{\$} \mathbb{F}_Q^{D-1}$ and derive $\chi^{\mathrm{sim}} = \mathsf{Derive}\chi(\mathrm{ctx}, d^{\mathrm{sim}})$.
2. Compute $K^{\mathrm{sim}}$ and $W^{\mathrm{sim}}(\Delta)$ identically to Steps 7 and 8 of Algorithm 3.
3. Sample uniform $V^{\mathrm{sim}} \gets_{\$} \mathbb{F}_Q$.
4. Solve deterministically $U^{\mathrm{sim}} = (W^{\mathrm{sim}}(\Delta) - V^{\mathrm{sim}} \cdot \Delta) \bmod Q$ and $\tau_\ell^{\mathrm{sim}} = (K_{z_\ell}^{\mathrm{sim}} - \mathrm{target}_\ell \cdot \Delta) \bmod Q$.
5. Output $(d^{\mathrm{sim}}, U^{\mathrm{sim}}, V^{\mathrm{sim}}, \tau^{\mathrm{sim}})$, matching the exact honest distribution ($\Delta_{\mathrm{TV}} = 0$, Theorem 1).

**Algorithm 5: Threshold Provisioning and Masked Rejection Combiner.**
Input: $m = 4$ dealers ($t_D = 1$), $n = 6$ verifier nodes ($t_V = 1$), prime $Q$, row count $D$.
1. Each dealer samples independent degree-$t_D$ Shamir sharings and sums contributions into $[\Delta]_{t_D}, [\rho]_{t_D}, [u_j]_{t_D}, [\mu_j]_{t_D}$.
2. Dealers compute degree-reduced product shares using blinding pairs $([r_j]_{t_D}, [r_j]_{2t_D})$ to obtain $[k_j]_{t_D} = ([\mu_j]_{t_D} + [u_j \Delta]_{t_D}) \bmod Q$.
3. Dealers reshare verifier polynomials via Lagrange-at-zero weights $\lambda_\ell^{(0)}$ across evaluation points $\alpha_1, \dots, \alpha_6$ alongside a degree-$3t_V$ zero-origin mask $Z_v$ ($Z(0) = 0$).
4. The signing circuit reconstructs $(u_j, \mu_j)$ using the Berlekamp-Welch Decoder (correcting up to $t_D$ faulty dealers).
5. In Round 5, every dealer executes In-Memory Field Zeroization on all shares of $[u_j]_{t_D}$.
6. During verification, each verifier node $r$ outputs masked residual $\tilde{F}_r = (\rho_r F_r + Z_r) \bmod Q$. The shareless combiner runs the Berlekamp-Welch Decoder to evaluate $\tilde{F}(0) = \rho(0) F(0) \bmod Q$ and outputs strictly the single bit $\mathbf{1}\{F(0) = 0\}$.

---

## Appendix F: Prime-Field Profiles, Circuit Sizing, and Quantitative Complexity Bounds

**Prime Field Profile $Q_1$.** Modulus $Q_1 = 2^{130} - 5$; canonical byte width $w = 17$ bytes; leading-byte rejection mask 0x03; single-query knowledge error $\kappa_{Q_1} = \frac{3}{Q_1} - \frac{2}{Q_1^2} \approx 2.204 \times 10^{-39}$ ($128.415$ bits); one-shot ROM bound at $q_H = 2^{40}$ offline queries is $\le 2.42 \times 10^{-27}$ ($88.4$ bits); one-shot ROM bound at $q_H = 2^{64}$ offline queries is $\le 4.07 \times 10^{-20}$ ($64.4$ bits).

**Prime Field Profile $Q_2$.** Modulus $Q_2 = 2^{194} - 33$; canonical byte width $w = 25$ bytes; single-query knowledge error $\kappa_{Q_2} = \frac{3}{Q_2} - \frac{2}{Q_2^2} \approx 1.195 \times 10^{-58}$ ($192.415$ bits); one-shot ROM bound at $q_H = 2^{40}$ offline queries is $\le 1.31 \times 10^{-46}$ ($152.4$ bits); one-shot ROM bound at $q_H = 2^{64}$ offline queries is $\le 2.20 \times 10^{-39}$ ($128.4$ bits).

**Exact Container and Envelope Sizing.** For any circuit with $n_{\mathrm{in}}$ private inputs, $g$ multiplication gates, $h$ output constraints, and direct row count $D = n_{\mathrm{in}} + g + 1$: the Prover Share Container ($\mathcal{C}_P$) occupies exactly $8 + 2Dw$ bytes; the Verifier Share Container ($\mathcal{C}_V$) occupies exactly $8 + (1 + D)w$ bytes; the Offset Frame occupies $95 + (D - 1)w$ bytes (0x44 tag + $94$-byte context + $D - 1$ field elements); the Response Frame occupies $95 + (2 + h)w$ bytes (0x52 tag + $94$-byte context + $U, V, \tau_0 \dots \tau_{h-1}$); and the complete Unidirectional Proof Envelope ($\Pi_{\mathrm{1S}}$) occupies $223 + 190 + (D + h + 1)w$ bytes.

**Reference S3 Circuit Profile.** Relation size $N = 50{,}050 = 70 \times 715$; private inputs $n_{\mathrm{in}} = 90$; multiplication gates $g = 86$; Booleanity and slack range constraints $99$; digest outputs $3$; total output constraints $h = 102$; total correlation rows $D = 90 + 86 + 1 = 177$. Under Profile $Q_1$ ($w = 17$ bytes), $\mathcal{C}_P$ occupies $6{,}026$ bytes, $\mathcal{C}_V$ occupies $3{,}034$ bytes, and the complete Unidirectional Proof Envelope ($\Pi_{\mathrm{1S}}$) occupies $5{,}173$ bytes. Linear and constant gates consume zero additional correlation rows and zero additional envelope bytes.

---

## 13. Bibliography and Pin Citations

The following published standards, foundational theorems, and reference literature provide the public citations referenced across this specification:

1. **Shannon, C. E. (1949).** *Communication Theory of Secrecy Systems.* Bell System Technical Journal, 28(4), 656–715. (Foundation for one-time-pad perfect secrecy, conditional mutual information, and exact equivocation bounds used in **Lemma 2**, **Theorem 1**, and **Theorem 3**.)
2. **Shamir, A. (1979).** *How to Share a Secret.* Communications of the ACM, 22(11), 612–613. (Threshold polynomial secret sharing over finite fields $\mathbb{F}_Q$ used in S7 preprocessing, Section 7.)
3. **Ben-Or, M., Goldwasser, S., & Wigderson, A. (1988).** *Completeness Theorems for Non-Cryptographic Fault-Tolerant Distributed Computation.* Proceedings of the 20th Annual ACM Symposium on Theory of Computing (STOC), 1–10. (BGW multiparty multiplication and degree-reduction protocol underlying the **Threshold Provisioning Protocol**, Section 7 and **Theorem 5**.)
4. **Welch, L. R., & Berlekamp, E. R. (1986).** *Error Correction for Algebraic Block Codes.* U.S. Patent 4,633,470. (Algebraic Reed-Solomon decoding procedure instantiated as the **Berlekamp-Welch Decoder** for fault tolerance in S7 and RW-S6-DV, Section 7 and **Theorem 5**.)
5. **Shor, P. W. (1994).** *Algorithms for Quantum Computation: Discrete Logarithms and Factoring.* Proceedings of the 35th Annual Symposium on Foundations of Computer Science (FOCS), 124–134. (Polynomial-time quantum hidden-subgroup algorithm neutralized by elimination of composite moduli and cyclic/elliptic groups, Introduction, Section 5, and Section 12.)
6. **Grover, L. K. (1996).** *A Fast Quantum Mechanical Algorithm for Database Search.* Proceedings of the 28th Annual ACM Symposium on Theory of Computing (STOC), 212–219. (Quadratic unstructured search speed-up addressed in offline grinding margin analysis for $Q_1$ and $Q_2$, Introduction and Section 4.3.)
7. **Bridson, R. (2007).** *Fast Poisson Disk Sampling in Arbitrary Dimensions.* ACM SIGGRAPH 2007 Sketches, Article 22. (Spatial Poisson-disk sampling algorithm minimum spacing $0.05$, k = 30, point limit $256$ used to seed Entropy-Pool Digest in the **Domain-Separated Entropy Stream**, Section 3.1.)
8. **NIST FIPS 180-4 (2015).** *Secure Hash Standard (SHS).* National Institute of Standards and Technology. (Specification of SHA-256 used in the **Domain-Separated Entropy Stream**, the **Deterministic Challenge Derivation Function** ($\mathsf{Derive}\chi$), circuit pinning, and the **Hash-Chained Nonce Ledger** ($\mathcal{L}$) chaining.)
9. **NIST SP 800-208 (2020).** *Recommendation for Stateful Hash-Based Signature Schemes.* National Institute of Standards and Technology. (Specification of LMS-SHA256-M32-H15-W4 and XMSS-SHA2-16-256 used in the decoupled post-ACCEPT receipt gate, Sections 2.2, 3.3, and 11.)
10. **NIST FIPS 204 (2024).** *Module-Lattice-Based Digital Signature Standard (ML-DSA).* National Institute of Standards and Technology. (Referenced solely to note lattice-based public-key contrast, Section 12.)
11. **NIST IR 8214C (2023).** *NIST First Call for Multi-Party Threshold Schemes.* National Institute of Standards and Technology. (Threshold standardization framework aligning S7 preprocessing and distributed verifier custody, Sections 6 and 10.)
12. **Dittmer, S., Ishai, Y., & Ostrovsky, R. (2021).** *Line-Point Zero Knowledge and Its Applications.* 2nd Conference on Information-Theoretic Cryptography (ITC 2021), LIPIcs 199, Article 5, pp. 5:1–5:24.
13. **Yang, K., Sarkar, P., Weng, C., & Wang, X. (2021).** *QuickSilver: Efficient and Affordable Zero-Knowledge Proofs for Circuits and Polynomials over Any Field.* Proceedings of the 2021 ACM SIGSAC Conference on Computer and Communications Security (CCS 2021), 2986–3001.
14. **Weng, C., Yang, K., Katz, J., & Wang, X. (2021).** *Wolverine: Fast, Scalable, and Communication-Efficient Zero-Knowledge Proofs for Boolean and Arithmetic Circuits.* 2021 IEEE Symposium on Security and Privacy (S&P 2021), 1074–1091.