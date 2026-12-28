# Cryptology ePrint Archive (IACR) Submission Metadata

Paste-ready fields for submission at https://eprint.iacr.org/ (governed by https://eprint.iacr.org/operations.html).

## Title
Quantum Immunity of Information-Theoretic Proofs of Knowledge

## Authors & Affiliations
- Lin Wang (ENI6MA / Rosario Cybernetics)
- Frank Dylan Rosario (ENI6MA / Rosario Cybernetics)
- Dawn Lipscomb (ENI6MA / Rosario Cybernetics)
- Octavia Sulea (ENI6MA / Rosario Cybernetics)
- Francisco Perez (ENI6MA / Rosario Cybernetics)
- Lucas Root (ENI6MA / Rosario Cybernetics)
- Maxwell Calixto (ENI6MA / Rosario Cybernetics)
- Robert Bloodgood III (ENI6MA / Rosario Cybernetics)

*Contact author email:* [INSERT CONTACT AUTHOR EMAIL BEFORE UPLOAD]  
*ORCID identifiers (optional):* [INSERT IF APPLICABLE]

## Primary Category
Cryptographic protocols

## Keywords
information-theoretic proof of knowledge, split-custody half-residue encoding, one-shot verification, public-key inversion elimination, witness-reconstruction avoidance, minimax quadratic soundness, burn-before-validate ledger, post-quantum security, threshold preprocessing, balanced projection binding

## Abstract (Plain-Text / ePrint MathJax-Safe)
We introduce ITPoK (RW-S6 and RW-S6-DV with S7), a freestanding, one-shot proof-of-knowledge architecture that eliminates public-key inversion, cyclic-group trapdoors, lattice norm bounds, and global trusted-setup parameters from its security foundation. Grounded in the construction premise of independent, uniformly distributed elements over a prime finite field F_Q (Q_1 = 2^{130} - 5 or Q_2 = 2^{194} - 33) with enforced custody and nonce isolation, the architecture establishes seven tightly integrated novel primitives: (1) split-custody half-residue encoding, partitioning affine rows k_j = (mu_j + u_j * Delta) mod Q across incompatible binary containers (Prover Share Container holding (u, mu) and Verifier Share Container holding (Delta, k)) so every observed point (Delta, k_j) leaves exactly Q valid coefficient pairs consistent via mu_bar_j = (k_j - u_bar_j * Delta) mod Q; (2) silent authenticated wire joining without witness reconstruction, computing K_j = (k_j + d_j * Delta) mod Q = (mu_j + v_j * Delta) mod Q inside ephemeral RAM while preserving exact Q-to-1 indeterminacy on every wire; (3) one-shot deterministic challenge derivation inside a single Unidirectional Proof Envelope, hashing strictly public metadata and masked offsets d while excluding (W, Delta, u_*) to keep secrecy completely independent of hash hardness; (4) reserved-row minimax quadratic soundness, collapsing all g multiplication gates through closing blinder row * = D - 1 into a single degree-2 residual polynomial with gate-count-independent knowledge error kappa_Q = 3/Q - 2/Q^2 (one-shot Random Oracle bound <= 1 - (1 - kappa_Q)^{q_H} <= q_H * kappa_Q; interactive pure-IT minimax equality via optional three-move mode); (5) a burn-before-validate single-use Hash-Chained Nonce Ledger persisting Burned State with durable file and directory fsync strictly prior to opening the verifier share, followed by Retired State, in-memory field zeroization, and secure disk erasure; (6) distributed S7 full-collusion privacy (f_ZK = n via Round 5 erasure of [u_j]) with one-bit multiplicative rejection masking and decoupled post-ACCEPT SP 800-208 LMS/XMSS receipts over a 144-byte public summary M; and (7) structured balanced-projection circuit binding via the S3 three-projection bijection (50,050 = 70 * 715) and six-zone 782-ring intersection to block credential splicing. Under explicit Axioms 1-4, Lemmas 1-4, and Theorems 1-5, we prove exact unconditional zero mutual information I(W; sh_V, Pi_{1S} | X) = 0 and quantum-independent non-invertibility against Shor's algorithm, Grover's algorithm, quantum parallelism, and store-now-decrypt-later harvesting. The specification includes 43 sequentially numbered illustrated plates, a worked F_{17} arithmetic trace, freestanding nomenclature, equation-operator-parameter, threat-model, algorithm, and parameter appendices, exhaustive small-field enumerations over F_5 (625 shares with fixed-blinder negative control) and F_{17} (4,913 tuples across 289 (Delta, chi) pairs), and a 20,000-execution F_{Q_1} public-channel-only audit confirming zero secret fields emitted.

## License / Copyright Selection
- Copyright retained by the authors (ENI6MA / Rosario Cybernetics).
- Recommended ePrint open-access license option: CC BY 4.0 (or confirm preferred Creative Commons license during upload).

## IACR ePrint Operations Criteria Checklist (`eprint.iacr.org/operations.html`)
- [x] Research directly in cryptology and related fields (proofs of knowledge, threshold protocols, post-quantum security).
- [x] Uploaded file is a cleanly compiled, self-contained PDF (`QUANTUM-IMMUNITY-ITPOK-IACR-EPRINT.pdf`) with embedded fonts and clickable bookmarks/TOC.
- [x] Clear, readable, and freestanding (all objects, nomenclature, equations, operators, parameters, threat model, canonical algorithms, and worked F_{17} trace included inline).
- [x] Complete formal proofs provided for all claims (Axioms 1-4, Lemmas 1-4, Theorems 1-5).
- [x] Abstract and keywords provided separately above in plain, MathJax-safe format.
- [x] Author list and affiliations included accurately; confirm contact email before clicking Submit.
