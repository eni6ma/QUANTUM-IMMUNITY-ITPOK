# Complete Usage & Command Reference

This guide documents every script, pre-compiled binary, flag, test command, and expected exit code in `quantum-immunity-publish-repo/`.

## 1. Top-Level Master Verification (`verify-all.sh`)

Runs the entire public verification pipeline in one command: checksum check, zero-source-code audit, binary lab + 8-page PDF report generation, and Lean 4.37.1 build + axiom audit.

```bash
./verify-all.sh
```

Exit code `0` means every check passed.

## 2. Public Pre-Compiled Lab Binaries (`lab/bin/`)

All 6 executables are stripped `arm64` Mach-O binaries with zero runtime dependencies.

| Binary | Usage | Purpose |
|---|---|---|
| `itpok-deal` | `./lab/bin/itpok-deal [--field f5|f17|q1|q2] [--demo-f17] [--out-dir DIR] [--seed N|os]` | Provisions single-use `sh_P.bin` (`E6SHP1`) and `sh_V.bin` (`E6SHV1`) |
| `itpok-prove` | `./lab/bin/itpok-prove [--field f17|q1|q2] [--dir DIR] [--nonce N] [--out FILE]` | Packages `proof.pi1s` (`Pi_1S`) with `Eq. 2–4` trace |
| `itpok-verify` | `./lab/bin/itpok-verify [--dir DIR] [--proof FILE] [--share FILE] [--ledger FILE] [--no-wipe]` | Burn-before-validate ledger commit, silent join, `ACCEPT`/`REJECT`, wipe |
| `itpok-simulate` | `./lab/bin/itpok-simulate [--field f17|q1|q2] [--trials N] [--seed N]` | Witness-free accepting transcript simulation (`Theorem 1`) |
| `itpok-view-law` | `./lab/bin/itpok-view-law` | Exhaustive $\mathbb{F}_5$ / $\mathbb{F}_{17}$ mutual information audits & $\kappa_{17}$ sweep |
| `itpok-lab` | `./lab/bin/itpok-lab [--evidence-dir DIR]` | Complete 8-experiment suite emitting 24-step hash-chained evidence bundle |

### Expected Exit Codes for `itpok-verify`

- `0`: Fresh valid proof (`ACCEPT`, `opened_delta: true`, `circuit_checked: true`).
- `1`: Rejected proof or replay (`REJECT`; on replay, `opened_delta: false`, `circuit_checked: false`).

## 3. Lab Automation & Report Generator (`lab/`)

```bash
cd lab
./run-lab.sh
```

To regenerate only the HTTP6.org-styled 8-page PDF report from an existing evidence directory:

```bash
cd lab
python3 ./generate-report.py --evidence-dir ./evidence --checksums ./SHA256SUMS.txt
```

See `lab/LOGS-AND-REPORTS.md` for full JSON schemas and manual chain-verification scripts.

## 4. Lean 4.37.1 Formalization (`lean/`)

```bash
cd lean
./run-lean.sh
./run-lean.sh --keep-cache
./run-lean.sh --log-dir /tmp/itpok-lean-logs
./run-lean.sh --help
```

Builds all 15 jobs, executes `AuditAxioms.lean`, and writes `lean/logs/lean-verification.log`.

## 5. Slide Deck Generator (`slides/`)

```bash
cd slides
python3 ./build-deck.py
```

Reads the line-art plates and regenerates the 14-slide 16:9 presentation `slides/ITPOK-QUANTUM-IMMUNITY-SLIDE-DECK.pdf`.
