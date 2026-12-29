# NIST IR 8214C Validation Package (Binaries & Reports Only)

The fundamental advantage of ITPoK, is that security rests on mathematical properties rather than an assumption about how much computation an attacker can perform. Computational-hardness cryptography assumes that an adversary cannot solve a particular mathematical problem within feasible computational limits. Its security therefore depends on the continued difficulty of that problem, including against future algorithms and quantum computers. By contrast, grounding confidentiality in Shannon's exact equivocation means establishing that the observable transcript carries zero information about the secret, expressed as $I(W; T_n \mid B) = 0$. Soundness grounded in finite-field polynomial root counting establishes a mathematical bound on the probability that an invalid witness can satisfy the verification condition. These are fundamentally different foundations: confidentiality follows from information-theoretic independence, while soundness follows from an algebraic bound, rather than the attacker's computational limitations. The advantage is that increasing computational power does not, by itself, weaken a guarantee that is mathematically established. The strength of that conclusion depends on proving that the actual construction satisfies these properties under its stated assumptions.

Pre-compiled multi-platform binaries, formal validation reports, candidate filing PDF, and raw verification logs for the **NIST IR 8214C** split-custody ITPoK submission. Zero source code is included in this folder.

## Reports & PDFs

- [NIST-IR8214C-VALIDATION-REPORT-20261221-191200.pdf](evidence/NIST-IR8214C-VALIDATION-REPORT-20261221-191200.pdf) — Official NIST IR 8214C validation report PDF ([Markdown](evidence/NIST-IR8214C-VALIDATION-REPORT-20261221-191200.md)).
- [ITPOK-NIST-IR8214C-CANDIDATE.pdf](reports/ITPOK-NIST-IR8214C-CANDIDATE.pdf) — Candidate filing specification PDF.
- [ITPOK-NIST-IR8214C-TECHNICAL-SPECIFICATION.md](reports/ITPOK-NIST-IR8214C-TECHNICAL-SPECIFICATION.md) — Technical specification.
- [EXPERIMENTAL-EVALUATION-20261221-183124.md](evidence/EXPERIMENTAL-EVALUATION-20261221-183124.md) — Experimental evaluation report.
- [PROOF-REPORT-ORTHOGONAL-FINISH-CLOSEOUT-20261221-183431.md](evidence/PROOF-REPORT-ORTHOGONAL-FINISH-CLOSEOUT-20261221-183431.md) — Orthogonal finish closeout proof report.
- [PROOF-REPORT-RECEIPT-20261221-183124.md](evidence/PROOF-REPORT-RECEIPT-20261221-183124.md) — Decoupled receipt proof report.

## Pre-Compiled Binaries (`bin/`)

Each platform directory contains the 5 pre-compiled executables (`cells`, `deal`, `signer`, `verifier`, `view-law`):

- `bin/darwin-arm64/` — macOS Apple Silicon
- `bin/darwin-amd64/` — macOS Intel
- `bin/linux-arm64/` — Linux ARM64
- `bin/linux-amd64/` — Linux x86_64

## Verification Logs (`evidence/logs/`)

- [docker-ubuntu-amd64-20261221-191200.log.txt](evidence/logs/docker-ubuntu-amd64-20261221-191200.log.txt)
- [interactive-20261221-185931.log.txt](evidence/logs/interactive-20261221-185931.log.txt)
- [n8-20261221-191044.log.txt](evidence/logs/n8-20261221-191044.log.txt)
- [nist-slots-20261221-185931.log.txt](evidence/logs/nist-slots-20261221-185931.log.txt)
- [preflight-validation-20261221-184648.log.txt](evidence/logs/preflight-validation-20261221-184648.log.txt)
- [receipt-n8-20261221-185931.log.txt](evidence/logs/receipt-n8-20261221-185931.log.txt)
- [sha256-reject-20261221-185931.log.txt](evidence/logs/sha256-reject-20261221-185931.log.txt)
- [sha256-smoke-20261221-185931.log.txt](evidence/logs/sha256-smoke-20261221-185931.log.txt)

Original filing checksum manifest is preserved at [FILING-SHA256SUMS.txt](FILING-SHA256SUMS.txt).
