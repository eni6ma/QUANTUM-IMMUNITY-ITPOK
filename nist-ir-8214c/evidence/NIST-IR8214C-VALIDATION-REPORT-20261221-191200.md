---
geometry: margin=1in
papersize: letter
fontsize: 11pt
colorlinks: true
linkcolor: blue
urlcolor: blue
citecolor: blue
toc: true
toc-depth: 2
header-includes:
  - |
    ```{=latex}
    \usepackage{xurl}
    \usepackage{seqsplit}
    \usepackage{fvextra}
    \usepackage{microtype}
    \usepackage{amsmath}
    \usepackage{hyperref}
    \hypersetup{colorlinks=true,linkcolor=blue,urlcolor=blue,citecolor=blue,breaklinks=true}
    \Urlmuskip=0mu plus 2mu\relax
    \def\UrlBreaks{\do\/\do\-\do\_\do\.\do\?\do\&\do\=\do\#\do\:\do\%}
    \fvset{breaklines=true,breakanywhere=true,fontsize=\small,baselinestretch=1}
    \RecustomVerbatimEnvironment{verbatim}{Verbatim}{breaklines=true,breakanywhere=true,fontsize=\small,baselinestretch=1}
    \DefineVerbatimEnvironment{Highlighting}{Verbatim}{breaklines,breakanywhere,commandchars=\\\{\},fontsize=\small}
    \setlength{\emergencystretch}{4em}
    \tolerance=2000
    \hyphenpenalty=50
    \exhyphenpenalty=50
    \sloppy
    \allowdisplaybreaks
    ```
---

# NIST IR 8214C Filing-Folder Validation Report

**Construction:** Information-Theoretic Proof of Knowledge (`ITPoK` / `RW-S6`)  
**Package:** `ITPOK-NIST-IR8214C-FILING`  
**Date:** 21 December 2026  
**Host of this run:** Darwin arm64  
**Candidate paper:** `paper/ITPOK-NIST-IR8214C-CANDIDATE.pdf` (37 letter pages)  
**Call:** NIST IR 8214C, *First Call for Multi-Party Threshold Schemes*  
Publication: [https://csrc.nist.gov/pubs/ir/8214/c/final](https://csrc.nist.gov/pubs/ir/8214/c/final).  
DOI: [https://doi.org/10.6028/NIST.IR.8214C](https://doi.org/10.6028/NIST.IR.8214C).  
PDF: [https://nvlpubs.nist.gov/nistpubs/ir/2026/NIST.IR.8214C.pdf](https://nvlpubs.nist.gov/nistpubs/ir/2026/NIST.IR.8214C.pdf).

This report grades the candidate demonstration of the slots named in the filing paper. Satisfaction here is the observed demonstration on the packaged binaries. Satisfaction is not a NIST award. N1.4 remains OPEN. Finish is the designated-verifier Boolean of `RW-S6`. Finish is not `ML-DSA.Verify`.

---

## 1. Claim boundary

Finish accepts only when $U+V\Delta\equiv W(\Delta)\pmod{Q}$ and $K_{z_\ell}-\mathrm{target}_\ell\Delta\equiv\tau_\ell\pmod{Q}$. After the verdict, $\mathsf{sh}_V$ is retired. Live authorization ends at Finish, then the approval record.

After each one-shot `ACCEPT`, the twin writes a later public receipt over

```
M = circuit_id || payload_digest || nonce || stmt_bind || transcript_digest
```

LMS-SHA256-M32-H15-W4 signs `M`. XMSS-SHA2_16_256 is the alternate height. Later readers run `LMS.Verify` or `XMSS.Verify`. The receipt is not Finish and not ML-DSA.

Counted one-shot $\chi$ on this host uses `derive_chi` from frozen offsets. That path is not Theorem 6.1. Finite logs marked `CHANNEL_ONLY` do not establish $I=0$.

---

## 2. Method

Commands ran from the filing folder with precompiled native binaries.

- Integrity: `shasum -a 256 -c SHA256SUMS` (13 of 13 OK).
- Slot suite: `EVIDENCE=<log-root> ./implementation/scripts/verify-nist-slots.sh`
- One-shot receipts: `./implementation/scripts/run-oneshot-n.sh 8`
- Ubuntu baseline: Docker `--platform linux/amd64` image `ubuntu:24.04` with `bin/linux-amd64/{deal,signer,verifier}`

Each timed stage emits a `[PERF]` line: `stage`, optional `n`, `wall_s`, `max_rss_kb`, `proofs_per_s`, `s_per_proof`, `exit`.

Master log: `nist-slots-20261221-185931.log.txt`  
One-shot log: `n8-20261221-191044.log.txt`  
Ubuntu log: `docker-ubuntu-amd64-20261221-191200.log.txt`

---

## 3. Integrity and binary inventory

`SHA256SUMS` matched the candidate PDF and every packaged binary.

| Target | deal | signer | verifier |
| --- | ---: | ---: | ---: |
| darwin-arm64 | 669104 B | 669152 B | 791184 B |
| darwin-amd64 | 659720 B | 667944 B | 805840 B |
| linux-amd64 | 818752 B | 827696 B | 995264 B |
| linux-arm64 | 829296 B | 830312 B | 1001192 B |

This run executed `bin/darwin-arm64` on Darwin arm64. The Ubuntu measurement executed `bin/linux-amd64` under `linux/amd64` emulation. Kernel `x86_64`. `/etc/os-release` recorded `PRETTY_NAME="Ubuntu 24.04.5 LTS"`.

---

## 4. Slot grades from this run

**S6 / Appendix B.2.2.** Section 11.6; Requirement 11.6; Appendix B.2.2. Interactive deal, commit, challenge, respond, Finish. Markers: `ERR_CUSTODY` twice; `ACCEPT`; replay `ERR_ALLOCATION_STATE` `circuit_check_skipped=1`. Grade: CLOSED (candidate demonstration). Log: `interactive-20261221-185931.log.txt`.

**S6 / Appendix B.2.3.** Appendix B.2.3; Requirement 9.9. Multiprocess DV-1 $n=6$ and DV-2 $n=8$. Markers: `[PASS] DV-1 and DV-2 multiprocess`; `distinct_local_pids=60`. Grade: CLOSED (candidate demonstration). Log: `dv-s7-20261221-185931.log.txt`.

**S7.** Section 11.7; Requirement 11.8. Online DV-1 consumes six committee shares. Markers: `[PASS] S7 honest + corrupt dealer`; `consumed_committee_shares=6`. Grade: CLOSED, scoped to the cells committee. Log: `dv-s7-20261221-185931.log.txt`.

**SHA-256 as S6 / B.2.1.** Requirement 11.7; Appendix B.2.1; Table 16. One-shot honest ACCEPT and digest-bit-flip REJECT. Markers: `verdict=ACCEPT`; `verdict=REJECT`; REJECT produced no receipt. Grade: DEMONSTRATED (S6 relation; Class N CLOSED withdrawn). Logs: `sha256-smoke-20261221-185931.log.txt`; `sha256-reject-20261221-185931.log.txt`.

**Ascon as S6 / B.2.1.** Requirement 11.7; Appendix B.2.1; Table 16. Key-knowledge ACCEPT and wrong-statement REJECT. Markers: `ascon ACCEPT path verdict=ACCEPT`; `ascon wrong-statement verdict=REJECT`. Grade: DEMONSTRATED (S6 relation; Class N CLOSED withdrawn). Log: `cells-20261221-185931.log.txt`.

**N1.5.** Table 6; Appendix A.1.5; SP 800-208. Later public LMS/XMSS receipt after ACCEPT. Markers: `LMS-SHA256-M32-H15-W4`; `XMSS-SHA2_16_256`; 8/8 `LMS.Verify=true`; `finish_reopened=0`; `mldsa=0`. Grade: DEMONSTRATED as proof gate and later receipt; Class N CLOSED withdrawn. Logs: `receipt-n8-20261221-185931.log.txt`; `n8-20261221-191044.log.txt`.

**N1.4.** Requirement 10.1; Table 6; Appendix A.1.4; FIPS 204. No ML-DSA path. Marker: `NOT_IMPLEMENTED_BAN`. Grade: OPEN by design. Log: `cells-20261221-185931.log.txt`.

**Algebraic KAT 14/14.** Baseline crate outside this folder. Marker: `[SKIP] kat-verify requires the algebraic baseline crate`. Grade: SKIP. Log: `nist-slots-20261221-185931.log.txt`.

**Ubuntu x86-64 baseline.** Requirement 8 experimental evaluation. Docker `linux/amd64` S3 $N=8$. Markers: deal 0.03 s; prove 0.03 s; validate-batch 22.63 s; 8/8 LMS.Verify; replay `opened_delta=0`. Grade: PARTIAL ($N=20000$ not run). Log: `docker-ubuntu-amd64-20261221-191200.log.txt`.

**Preview writeup and talk.** Requirement 4.3. ITPoK / RW-S6 is not among the 60 presented previews. Grade: OPEN. File: `paper/PREVIEW-STATUS.md`.

**Public repository hash.** Inventory probe found no git remote in this package. Grade: OPEN. File: `paper/ITPOK-NIST-IR8214C-PUBLIC-REPO-INVENTORY.md`.

**LaTeX call template.** Requirement 6.1. Markdown specification only. Grade: NOT_RUN. File: `paper/ITPOK-NIST-IR8214C-TECHNICAL-SPECIFICATION.md`.

Official NIST PDF anchors used in the candidate paper: Requirement 10.1 page 59; Table 8 page 63; Section 11.6 page 74; Requirements 11.6 and 11.7 page 75; Section 11.7 page 76; A.3.3 page 93; B.2.2/B.2.3 page 103.

---

## 5. Performance log

Wall times are `/usr/bin/time` measurements. Darwin RSS is converted from bytes to KiB. Linux RSS is the `time -v` maximum resident set size in KiB. `proofs_per_s` uses the stage `n` and wall time. Stages that finish in under 0.01 s report `wall_s=0.00` on Darwin.

### 5.1 Interactive Finish (S3, Darwin arm64)

| Stage | n | Wall | Max RSS | Rate |
| --- | ---: | ---: | ---: | --- |
| deal | 1 | 0.01 s | 2608 KiB | 100 proofs/s |
| commit | 1 | under 0.01 s | 2480 KiB | -- |
| challenge | 1 | under 0.01 s | 2608 KiB | -- |
| respond | 1 | under 0.01 s | 2448 KiB | -- |
| finish | 1 | 0.01 s | 2704 KiB | 100 proofs/s |

Interactive Finish uses three rounds: commit, challenge, respond, then the verdict. Replay of Finish after retirement returned `ERR_ALLOCATION_STATE`.

### 5.2 One-shot S3 with H15 receipts (Darwin arm64, N=8)

| Stage | n | Wall | Max RSS | Rate | Seconds per proof |
| --- | ---: | ---: | ---: | ---: | ---: |
| deal | 8 | 0.09 s | 2816 KiB | 88.9 proofs/s | 0.011 |
| prove-batch | 8 | 0.08 s | 2832 KiB | 100 proofs/s | 0.010 |
| validate-batch (Finish + LMS H15 receipts) | 8 | 18.64 s | 34560 KiB | 0.429 proofs/s | 2.330 |
| later-reader LMS.Verify | 8 | 0.15 s | 23088 KiB | 53.3 receipts/s | 0.019 |

Public bytes for eight payloads plus receipts: 66592. Per proof: payload 5173 B, receipt 3151 B, total 8324 B.

One-shot delivery uses one validate round after the payload is written. Validate-batch wall time is dominated by LMS H15 tree materialization on a fresh work directory (cells log: `keygen_s=14.707`, 32768 leaves). Subsequent later-reader verify of the eight signatures took 0.15 s.

### 5.3 SHA-256 relation (Darwin arm64, N=1)

| Stage | Wall | Max RSS |
| --- | ---: | ---: |
| deal | 0.34 s | 71488 KiB |
| prove | 100.38 s | 79632 KiB |
| validate (Finish + receipt) | 117.05 s | 77072 KiB |

The SHA-256 circuit is the large S6 / B.2.1 relation. Wrong-statement REJECT also burned the nonce (`verdict=REJECT`) and wrote no receipt.

### 5.4 Distributed verifier and Ascon cells (Darwin arm64)

- `cells --stage dv-s7`: 0.11 s, 3968 KiB (binary already built).
- Full cells (Ascon ACCEPT/REJECT plus LMS H15 and XMSS H16 receipts): 217.91 s, 54880 KiB. LMS keygen inside that stage: 14.707 s.
- View-law enumerator: 0.45 s, 3952 KiB.

### 5.5 Ubuntu 24.04.5 LTS `linux/amd64` (S3, N=8)

| Stage | Wall | Max RSS |
| --- | ---: | ---: |
| deal | 0.03 s | 3548 KiB |
| prove-batch | 0.03 s | 3720 KiB |
| validate-batch (Finish + LMS H15 receipts) | 22.63 s | 40800 KiB |

Later-reader: 8/8 `LMS.Verify=true`. Replay: `ERR_ALLOCATION_STATE`, `opened_delta=0`. Public bytes: 66592.

**Ubuntu grade: PARTIAL.** The N=8 measurement set records time, memory, communication, and rounds. Counted Ubuntu N=20000 with H15 receipts was not executed in this session.

---

## 6. Receipt leaf

Signed message $M$ is 144 bytes: 32-byte `circuit_id`, 32-byte payload digest, 16-byte nonce, 32-byte `stmt_bind`, 32-byte `transcript_digest`. Files beside each payload: `NNNNN.M.bin`, `NNNNN.lms.pk`, `NNNNN.lms.sig`, `NNNNN.receipt.json`. $\mathsf{sh}_V$, $W$, and $\mathsf{sh}_P$ are not written.

Replay of `outbox/00000.payload` after `ACCEPT` returned `ERR_ALLOCATION_STATE` with `opened_delta=0` and left the LMS signature bytes unchanged.

---

## 7. Standing limits

- `derive_chi` is not Theorem 6.1.
- `CHANNEL_ONLY` does not establish $I=0$. Exact small-field view-law evidence is the F5 and F17 enumerator.
- Finish does not reopen from circuit plus payload after $\mathsf{sh}_V$ retirement.
- Combiner `rs_decode` is Reed-Solomon decoding, not consensus.
- Bulk dealing remains single-dealer.
- Algebraic KAT 14/14 is SKIP inside this folder because the baseline crate is outside the package.
- Preview talk, public repository hash, and the LaTeX call template remain open package items.

---

## 8. Non-claims

This report does not claim a NIST package award. N1.4 remains OPEN. `NOT_IMPLEMENTED_BAN` is the intended status. The construction does not emit an ML-DSA signature. Class N threshold-hash, threshold-AEAD, and N1.5 CLOSED grades are withdrawn.

---

## 9. Re-run

From the filing folder:

```
shasum -a 256 -c SHA256SUMS
./implementation/scripts/verify-nist-slots.sh
./implementation/scripts/run-oneshot-n.sh 8
```

Python 3 is required for LMS/XMSS receipts. Native binaries are selected from `uname`. `[PERF]` lines appear in the suite and one-shot logs.

---

## 10. Close-out status

| Item | Status |
| --- | --- |
| Orthogonal Finish | Declared: designated `RW-S6` Finish |
| ML-DSA branch | Unnecessary for live authorization; unimplemented |
| N1.4 | OPEN, disclosed |
| S6 B.2.2 / B.2.3 | Candidate demonstration CLOSED, with standing limits |
| SHA-256 / Ascon as Class N | Relabeled as S6 relations; demonstrated on this host |
| N1.5 | Proof gate and later public receipt only |
| Later public recompute of Finish from circuit + payload | Not claimed |
| Ubuntu N=8 performance | Recorded; baseline PARTIAL |
| NIST package award | Not claimed |
