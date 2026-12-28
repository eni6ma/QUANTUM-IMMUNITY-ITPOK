# Proof report: Orthogonal Finish close-out

Date: 2026-12-21  
Plan: `plan file (not included)` (not edited)  
Host: Darwin arm64  
N1.4: OPEN (`NOT_IMPLEMENTED_BAN`)  
ML-DSA: not implemented  
Git: no commit, no push

This report audits sibling claims against files and logs, records the N1.5 paper and specification sync, grades the Ubuntu baseline, and lists remaining package gaps.

## Sibling claim audit

| Claim | Evidence | Result |
| --- | --- | --- |
| Candidate paper contains orthogonal Finish declaration and ML-DSA refusal | `ITPOK-NIST-IR8214C-CANDIDATE.md` Section 4.3; abstract; PDF text `Finish is the designated-verifier Boolean of RW-S6, orthogonal to ML-DSA.Verify` | Confirmed |
| SHA-256 and Ascon relabeled as S6 / B.2.1 under Requirement 11.7 | Candidate slots list; Sections 9 and 10 | Confirmed |
| N1.5 proof gate; N1.4 OPEN | Candidate Sections 11 and 12; Exhibit E11 | Confirmed |
| Lean cited at `github.com/eni6ma/itpok-observation-proof` commit `31ec71d8c09516fe22295d1d9423f7eda3315ac7` | Candidate Section 5.12; GitHub commit page fetch of that SHA | Confirmed |
| Forbidden-string scan zero hits | `forbidden-scan-closeout-20261221-183431.log.txt` markdown and PDF counts all 0 | Confirmed |
| GAP: N1.5 exhibits still transcribed H10 / `approval_record+M_app` | Candidate lines before this close-out named LMS-SHA256-M32-H10-W4 as the current demonstration | Confirmed at audit; synced in this session |
| Twin vendors LMS H15 / XMSS H16; signs every one-shot ACCEPT with 144-byte `M` | `pq_hbs_sign.py`; `sign_gate.rs`; README; `00000.M.bin` length 144 | Confirmed |
| Apache-2.0 on twin and view-law | `Cargo.toml` and `view-law/Cargo.toml` `license = "Apache-2.0"`; both `LICENSE` files carry Apache License 2.0 text | Confirmed |
| `verify-nist-slots.sh` exit 0 | `nist-slots-20261221-181735.log.txt` line 876 `[PASS] verify-nist-slots.sh complete` | Confirmed |
| `run-oneshot-n.sh` 8 PASS with 8/8 `LMS.Verify`; replay `ERR_ALLOCATION_STATE` `opened_delta=0` | `receipt-n8-20261221-181735.log.txt` lines 6–17 | Confirmed |
| Ubuntu 24.04 `linux/amd64` Docker S3 N=8 measured | `docker-ubuntu-amd64-20261221-183124.log.txt`: kernel x86_64; validate-batch 22.12 s; 8/8 `LMS.Verify`; replay refusal | Confirmed for N=8 |
| Ubuntu N=20000 not run; baseline not FULL | No docker log contains N=20000; evaluation note states N=8 | Confirmed |
| Package docs written; no git repo/remote/hash; preview remains human step | Technical specification, patent notes, public-repo inventory, preview-status note exist; inventory records no `.git` | Confirmed |
| `pq_hbs_sign.py` has no `ENI6MA-10777` path | grep of that file returned no match; helper loads `scripts/vendor/` | Confirmed |
| Twin README matches H15 receipt | README lines 8–13 name H15, 144-byte `M`, XMSS-SHA2_16_256 alternate | Confirmed |

## Paper and specification sync

The candidate paper now describes the later public receipt after one-shot `ACCEPT` as LMS-SHA256-M32-H15-W4, with XMSS-SHA2_16_256 as alternate, over

```
M = circuit_id || payload_digest || nonce || stmt_bind || transcript_digest
```

Height-10 exhibits remain only as the earlier proof-gate demonstration. The receipt is not Finish and not ML-DSA. `sh_V` remains private.

PDF rebuild: `pdf-build-orthogonal-finish-closeout-20261221-183431.log.txt` records `pandoc_exit=0` and `Pages: 37`.

Technical specification N1.5 section already named H15. The earlier-exhibit paragraph now states that the candidate paper labels H10 as the earlier proof-gate demonstration only.

## Receipt leaf re-check

Code was unchanged. Existing n=8 artifacts were re-verified. N=20000 was not reminted.

| Check | Result | Log |
| --- | --- | --- |
| Host n=8 outbox `receipt-n8-20261221-181735` | 8/8 `LMS.Verify=true`; `finish_reopened=0`; `mldsa=0`; exit 0 | `receipt-recheck-n8-20261221-183431.log.txt` lines 3–13 |
| Docker n=8 outbox `docker-ubuntu-amd64-20261221-183124` | 8/8 `LMS.Verify=true`; exit 0 | same log lines 14–25 |

## License

| File | Observation |
| --- | --- |
| `09-rws6-twin-demo/Cargo.toml` | `license = "Apache-2.0"` |
| `09-rws6-twin-demo/view-law/Cargo.toml` | `license = "Apache-2.0"` |
| `09-rws6-twin-demo/LICENSE` | Apache License Version 2.0 text |
| `09-rws6-twin-demo/view-law/LICENSE` | Apache License Version 2.0 text |

## Ubuntu grade

**PARTIAL.**

Evidence for the N=8 Docker run: `docker-ubuntu-amd64-20261221-183124.log.txt`.

- Host Darwin arm64
- Container kernel x86_64; Python 3.12.3
- Measurement log does not transcribe `/etc/os-release`
- Later probe `ubuntu-os-release-probe-20261221-183431.log.txt`: `PRETTY_NAME="Ubuntu 24.04.5 LTS"`, `x86_64`
- Interactive steps 0.01 s; N=8 deal 0.02 s; prove-batch 0.02 s; validate-batch with H15 receipts 22.12 s, max RSS 40556 KiB
- Public bytes 64328; 8 receipts; replay `opened_delta=0`

N=20000 Ubuntu was not run. Host N=20000 without receipts previously took 494.49 s for `validate-batch` (`n20000-20261221-144656.log.txt`). Docker N=8 with H15 receipts took 22.12 s. Scaling that receipt path to N=20000 sits outside a reasonable close-out window. The baseline is not graded FULL.

## Package docs

| File | Present |
| --- | --- |
| `ITPOK-NIST-IR8214C-TECHNICAL-SPECIFICATION.md` | yes |
| `ITPOK-NIST-IR8214C-PATENT-NOTES.md` | yes |
| `ITPOK-NIST-IR8214C-PUBLIC-REPO-INVENTORY.md` | yes |
| `PREVIEW-STATUS.md` | yes |
| `EXPERIMENTAL-EVALUATION.md` | yes; Ubuntu grade PARTIAL |

## Remaining gaps

- Public repository, remote, and commit hash remain absent.
- Preview writeup and preview talk remain a human NIST step.
- LaTeX package template is not claimed as submitted.
- N1.4 remains OPEN. ML-DSA is not implemented.
- Counted Ubuntu N=20000 with H15 receipts was not run.
- Interactive Finish does not emit the one-shot receipt.
- Fixture LMS/XMSS seeds remain public constants in the vendored comparator.

## Re-run

```
python3 implementation/scripts/verify-receipt.py \
  --outbox work/receipt-n8-20261221-181735/outbox \
  --expect 8

cd paper
pandoc ITPOK-NIST-IR8214C-CANDIDATE.md \
  --from=markdown+tex_math_dollars+pipe_tables+yaml_metadata_block \
  --pdf-engine=xelatex --standalone \
  -o ITPOK-NIST-IR8214C-CANDIDATE.pdf
```
