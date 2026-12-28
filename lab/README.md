# Quantum Immunity Lab: Public Binary Release

Standalone pre-compiled binary release accompanying *Quantum Immunity of Information-Theoretic Proofs of Knowledge*. This distribution publishes only the stripped release executables, integrity checksums, and guided usage documentation.

## Platform

- Architecture: `arm64` (`macOS` Mach-O 64-bit executable)
- Runtime dependencies: none (statically linked core logic)

## Quick Start

Verify binary checksums and run the complete guided demonstration:

```bash
shasum -a 256 -c SHA256SUMS.txt
./run-lab.sh
```

Or run the all-in-one 8-experiment lab directly:

```bash
./bin/itpok-lab
```

## Contents

- `bin/itpok-deal`: Algorithm 1 single-use split-custody share provisioning (`E6SHP1` and `E6SHV1`).
- `bin/itpok-prove`: Algorithm 2 one-shot envelope packaging ($\Pi_{\mathrm{1S}}$) with `Eq. 2` through `Eq. 4` trace.
- `bin/itpok-verify`: Algorithm 3 burn-before-validate ledger commit, custody-checked open, silent joining, algebraic validation (`fg = 0` and `ds = 0`), zeroization, and secure file erasure.
- `bin/itpok-simulate`: Algorithm 4 (`Theorem 1`) witness-free accepting transcript simulation.
- `bin/itpok-view-law`: Exhaustive $\mathbb{F}_5$ / $\mathbb{F}_{17}$ mutual information audits and $\mathbb{F}_{17}$ quadratic soundness sweep.
- `bin/itpok-lab`: Complete 8-experiment guided demonstration runner emitting a hash-chained evidence bundle (`--evidence-dir DIR`, default `./evidence`).
- `generate-report.py`: Secondary script that independently replays both SHA-256 chains (`evidence-log.ndjson` and `nonce-journal.ndjson`) from genesis `0^64` and renders an HTTP6.org-styled multi-page PDF report.
- `evidence/` (generated on run):
  - `evidence-log.ndjson`: SHA-256 hash-chained log pairing every runtime step to its white paper equation and Lean 4 theorem identifier.
  - `validation-report.md`: Human-readable cross-reference report of all 24 logged steps, observed values, and `PASS`/`FAIL` status.
  - `ITPOK-LAB-VALIDATION-REPORT.pdf`: Multi-page visual PDF validation report with SVG hash-chain topology, view-law charts, soundness chart, and container footprints.
  - `manifest.json`: Summary manifest with total/passed step counts, chain tip hash, and artifact SHA-256 digests.
  - `nonce-journal.ndjson`: Preserved burn-before-validate ledger from Experiment 4.
- `SHA256SUMS.txt`: SHA-256 digests of every executable in `bin/`.
- `LAB-GUIDE.md`: Step-by-step binary walkthrough mapping each command to the paper equations.
- `run-lab.sh`: Automated binary-only runner.

## Integrity Check

```bash
shasum -a 256 -c SHA256SUMS.txt
```
