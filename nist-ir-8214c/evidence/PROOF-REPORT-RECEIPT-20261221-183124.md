# Proof report: post-ACCEPT LMS/XMSS receipt, Apache-2.0, Ubuntu measurements

Date: 2026-12-21  
Crate: `implementation`  
Plan: orthogonal Finish close-out (plan file not edited)  
Host suite: `verify-nist-slots.sh` timestamp `20261221-181735`, exit 0  
Docker suite: `docker-ubuntu-amd64-20261221-183124.log.txt`

Finish remains the designated-verifier verdict. The later public receipt is LMS or XMSS over public `M`. N1.4 remains `NOT_IMPLEMENTED_BAN`. `sh_V`, `W`, and `sh_P` are not written beside the payload.

## Receipt message

```
M = circuit_id || payload_digest || nonce || stmt_bind || transcript_digest
```

Lengths: 32 + 32 + 16 + 32 + 32 = 144 bytes. `payload_digest` is SHA-256 of the payload file. `nonce` is 16-byte big-endian.

Default receipt scheme: LMS-SHA256-M32-H15-W4 (RFC 8554, 32768 leaves). Alternate: XMSS-SHA2_16_256 (RFC 8391, 65536 leaves). Next unused index is persisted. One-time keys are not reused.

## License

| File | `license` field |
| --- | --- |
| `09-rws6-twin-demo/Cargo.toml` | `Apache-2.0` |
| `09-rws6-twin-demo/view-law/Cargo.toml` | `Apache-2.0` |
| `09-rws6-twin-demo/LICENSE` | Apache License 2.0 text |
| `09-rws6-twin-demo/view-law/LICENSE` | Apache License 2.0 text |

## Commands and results

| Check | Result | Evidence |
| --- | --- | --- |
| `cargo build --release --bins` | PASS | `nist-slots-20261221-181735.log.txt` line 65 |
| `./scripts/verify-nist-slots.sh` | PASS exit 0 | master log line 876 |
| N=8 one-shot ACCEPT-sign-verify | PASS 8/8 | `n8-20261221-180805.log.txt`; `receipt-n8-20261221-181735.log.txt` |
| later-reader `LMS.Verify` | PASS | receipt log lines 6–14 |
| replay `ERR_ALLOCATION_STATE` `opened_delta=0` | PASS | receipt log line 16, `replay_exit=1` |
| replay leaves sigma unchanged | PASS | `sig_before` equals `sig_after` |
| SHA-256 REJECT writes no receipt | PASS | `sha256-reject-receipt-20261221-181329.log.txt` |
| H15/H16 keygen materialized | PASS | `hbs-keygen-20261221-180523.log.txt` |
| Ubuntu amd64 Docker N=8 receipts | PASS | `docker-ubuntu-amd64-20261221-183124.log.txt` |
| no `ENI6MA-10777` path in twin scripts/src | PASS | grep returned no match |

Cells log records LMS H15 keygen 14.667 s and XMSS H16 keygen 127.658 s, `"later_reader":true`, `"finish_reopened":false`, `"n1_4_mldsa":"NOT_IMPLEMENTED_BAN"`.

## Re-run

```
cd implementation
./scripts/verify-nist-slots.sh
./scripts/run-oneshot-n.sh 8
python3 scripts/verify-receipt.py --outbox OUTBOX --expect 8
```

## Remaining gaps

- Counted Ubuntu `N=20000` one-shot with receipts was not run. Docker `N=8` measurements exist.
- Interactive Finish does not emit the one-shot receipt; the receipt path is one-shot `validate`.
- Fixture LMS/XMSS seeds remain public constants in the vendored comparator.
- N1.4 remains OPEN.
