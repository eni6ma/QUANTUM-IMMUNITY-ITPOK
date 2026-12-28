# Experimental evaluation: Ubuntu x86-64 Docker twin measurements

Date: 2026-12-21  
Host that launched the container: Darwin arm64  
Container: Ubuntu 24.04.5 LTS, `linux/amd64`, kernel `Linux 6a4f70dc7abd 7.0.14-linuxkit ... x86_64`  
Log: `work/docker-ubuntu-amd64-20261221-183124.log.txt`  
Binaries: `bin/linux-amd64/{deal,signer,verifier}` from `implementation/scripts/cross-build.sh`

## Scope

The measurements record wall time, maximum resident set size, public communication bytes, and round counts for the S3 geometry circuit. Counted one-shot `N` is 8. Default package `N=20000` was not reminted on Ubuntu in this run. LMS H15 keygen is included in the first `validate-batch` of a fresh work directory.

The container identity line is:

```
Linux 6a4f70dc7abd 7.0.14-linuxkit #1 SMP PREEMPT Sun Sep 20 16:14:09 UTC 2026 x86_64 x86_64 x86_64 GNU/Linux
```

Binary hashes at measurement time:

```
8a28ffb4af668258437bfe932c225199efeba0daaeaf93e97c30065f04499c43  linux-amd64/deal
1aec4a1ff347bc4fa0c770ba557cb71c9daba189a26074e5c1a7339a6c79577f  linux-amd64/signer
5351b2c17e2d6094dbe7aad3559392fbce1a9b8edf055fc62ec55b352cdde99e  linux-amd64/verifier
```

## Time, memory, communication, rounds

| Step | Wall time | Max RSS | Rounds | Evidence |
| --- | --- | --- | --- | --- |
| interactive `deal` | 0.01 s | 3732 KiB | | log lines after ISSUED |
| interactive `commit` | 0.01 s | 3720 KiB | | RESERVED |
| interactive `challenge` | 0.01 s | 3840 KiB | | CHALLENGE |
| interactive `respond` | 0.01 s | 3720 KiB | | RESPONDED |
| interactive `finish` | 0.01 s | 3840 KiB | 3 | ACCEPT |
| one-shot `deal --count 8` | 0.02 s | 3732 KiB | | DEALT count 8 |
| one-shot `prove-batch` | 0.02 s | 3720 KiB | | PROVED count 8 |
| one-shot `validate-batch` with H15 receipts | 22.12 s | 40556 KiB | 1 | VALIDATED rows=8 accept=8 |

Public communication for the eight one-shot payloads and receipts:

| Object | Bytes |
| --- | --- |
| `*.payload` | 41384 |
| `*.M.bin` | 1152 |
| `*.lms.pk` | 448 |
| `*.lms.sig` | 21344 |
| total public bytes | 64328 |

Each receipt message `M` is 144 bytes. Each LMS H15 W4 signature is 2668 bytes. Each LMS public key is 56 bytes.

Later-reader `LMS.Verify` returned true for all eight receipts. Replay of `00000.payload` returned `ERR_ALLOCATION_STATE` with `opened_delta=0` and `replay_exit:1`.

## Keygen

Host measurements of full tree materialization, Python 3.13.7:

| Scheme | Height | Leaves | Keygen time | Log |
| --- | --- | --- | --- | --- |
| LMS-SHA256-M32-H15-W4 | 15 | 32768 | 15.176 s | `hbs-keygen-20261221-180523.log.txt` |
| XMSS-SHA2_16_256 | 16 | 65536 | 143.020 s | same log |

Both heights cover `N=20000`. Height 10 is not used on the ACCEPT receipt path.

## Grade

Ubuntu x86-64 Docker ran. The S3 `N=8` measurement set is complete for time, memory, communication, and rounds. A counted Ubuntu `N=20000` one-shot with receipts was not executed in this session. The call baseline is therefore not graded FULL.

## Re-run

```
docker run --rm --platform linux/amd64 -e RWS6_HBS_SCRIPT=/crate/scripts/pq_hbs_sign.py \
  -v implementation:/crate:ro \
  -v /tmp/rws6-ubuntu-measure:/work ubuntu:24.04 ...
```

The captured command and `/usr/bin/time -v` output occupy `docker-ubuntu-amd64-20261221-183124.log.txt`.
