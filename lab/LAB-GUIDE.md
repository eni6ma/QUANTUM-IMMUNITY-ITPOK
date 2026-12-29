# Guided Cryptographic Lab Walkthrough (Binary Release)

This guide walks step by step through the one-shot split-custody Information-Theoretic Proof of Knowledge (ITPoK) construction using the pre-compiled public binaries in `./bin/`.

## Step 1: Provision Single-Use Split-Custody Shares (Algorithm 1, Eq. 1)

Provision the Appendix A session over $\mathbb{F}_{17}$ ($Q = 17$, circuit $w_2 = w_0 \cdot w_1$, target $w_2 = 9$, $D = 4$, reserved blinding row $* = 3$):

```bash
./bin/itpok-deal --demo-f17 --out-dir /tmp/itpok-walkthrough
```

The dealer computes:

$$
k_j = (\mu_j + u_j \cdot \Delta) \bmod Q, \qquad j = 0, \dots, D - 1.
$$

With $\Delta = 5$, $u = (9, 4, 12, 6)$, and $\mu = (4, 2, 10, 7)$, the verifier receives `sh_V.bin` (`E6SHV1`, $13$ bytes) holding $\Delta = 5$ and $k = (15, 5, 2, 3)$, while the prover receives `sh_P.bin` (`E6SHP1`, $16$ bytes) holding $(u, \mu)$.

Cross-role container opens abort with `ERR_CUSTODY`, and any byte representation at or above $Q$ aborts canonical decoding.

## Step 2: Package the Unidirectional Proof Envelope (Algorithm 2, Eq. 2 to Eq. 4)

Generate the single-message proof envelope `proof.pi1s` from `sh_P.bin` for witness $v = (11, 7, 9)$:

```bash
./bin/itpok-prove --field f17 --dir /tmp/itpok-walkthrough --nonce 1001
```

The signing circuit masks every direct wire via one-time-pad subtraction:

$$
d_j = (v_j - u_j) \bmod Q, \qquad j = 0, \dots, D - 2.
$$

It derives challenge weights $\chi_i$ strictly from public bindings and the Offset Frame $d$ via `SHA-256("E6CHI\x01" || ...)` (`Eq. 3`), computes the closing scalars $(U, V, \tau)$ (`Eq. 4`), and writes the $223$-byte header plus `'D'` and `'R'` frames.

## Step 3: Burn-Before-Validate Verification and Replay Refusal (Algorithm 3, Eq. 5 to Eq. 6)

Execute one-shot verification:

```bash
./bin/itpok-verify --dir /tmp/itpok-walkthrough
```

The validator performs the strict sequence:

1. Replay `ledger/nonce-journal.ndjson` from genesis digest `0^64`, validating sequential numbering and every SHA-256 link.
2. Append `STATE_BURNED` with file and parent directory `fsync` strictly before opening `sh_V.bin`.
3. Decode `E6SHV1` canonically below $Q$.
4. Derive $\chi$ from public headers and $d$.
5. Silently join each direct wire in ephemeral RAM:

$$
K_j^{\mathrm{dir}} = (k_j + d_j \cdot \Delta) \bmod Q \equiv \mu_j + v_j \cdot \Delta \pmod Q.
$$

6. Compute gate residuals $B_i = K_{a_i} K_{b_i} - K_{c_i} \Delta$, closing residual $\mathrm{fg} = W(\Delta) - (U + V\Delta)$, and output residual $\mathrm{ds}_\ell = (K_{z_\ell} - \mathrm{target}_\ell \cdot \Delta) - \tau_\ell$.
7. Emit `ACCEPT` iff $\mathrm{fg} = 0$ and every $\mathrm{ds}_\ell = 0$, record `STATE_RETIRED`, zeroize live RAM, and overwrite plus unlink `sh_V.bin`.

Re-run the exact same command to observe replay refusal strictly before reading `sh_V.bin` (`opened_delta: false`, `circuit_checked: false`):

```bash
./bin/itpok-verify --dir /tmp/itpok-walkthrough || true
```

## Step 4: Witness-Free Simulation (Algorithm 4, Theorem 1)

Run the simulator over both $\mathbb{F}_{17}$ and production $\mathbb{F}_{Q_1}$ ($Q_1 = 2^{130} - 5$):

```bash
./bin/itpok-simulate --field f17 --trials 5
./bin/itpok-simulate --field q1 --trials 5
```

Using only $(\mathsf{sh}_V, \mathrm{sid}, \mathrm{nonce})$ and zero witness values, the simulator samples uniform $d$ and $V$, computes $W(\Delta)$, and solves uniquely for $U = W(\Delta) - V\Delta$ and $\tau_\ell = K_{z_\ell} - \mathrm{target}_\ell \Delta$.

## Step 5: Exhaustive View-Law Audits and Quadratic Soundness (Theorem 2)

```bash
./bin/itpok-view-law
```

This verifies:

1. $\mathbb{F}_5$ honest blinding ($625$ shares per witness): `L1 count distance = 0` and zero leakage:

$$
I(W; \mathsf{sh}_V, \tau_{\mathrm{tr}} \mid X) = 0 \text{ bits.}
$$
2. $\mathbb{F}_5$ fixed-blinder negative control ($u_* = \mu_* = 0$): strictly positive mutual information.
3. $\mathbb{F}_{17}$ ($4{,}913$ tuples per witness over $w_0^2 = 9$): `L1 count distance = 0`, zero leakage.
4. $\mathbb{F}_{17}$ quadratic soundness sweep over all $289$ $(\Delta, \chi_0)$ pairs confirming empirical cheating probability stays bounded by:

$$
\kappa_{17} = \frac{3}{17} - \frac{2}{289} = \frac{49}{289} \approx 0.169550.
$$

## Step 6: Full 8-Experiment Suite

```bash
./bin/itpok-lab
```
