#!/usr/bin/env python3
"""Render the 14-slide 16:9 PDF slide deck using existing line-art plates."""

from __future__ import annotations

import base64
import html
import subprocess
from pathlib import Path

PLATES_DIR = Path("/Users/rosario/work/NIST-ENI6MA/preprint-figures/generated")
OUT_DIR = Path("/Users/rosario/work/NIST-ENI6MA/quantum-immunity-publish-repo/slides")
CHROME = "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"

SLIDES = [
    {
        "num": 1,
        "kicker": "ENI6MA · ROSARIO CYBERNETICS · PUBLIC BRIEFING",
        "title": "Achieving Quantum Immunity Through Information-Theoretic Proofs of Knowledge",
        "subtitle": "Split-custody algebra, Shannon secrecy, Lean 4.37.1 machine-checked proofs, and reproducible binary lab verification.",
        "plate": "itpok-01-public-key-break.png",
        "bullets": [
            "Eliminates the classical public-key inversion problem from the security foundation",
            "Pairs exact information-theoretic confidentiality (I = 0) with finite-field quadratic soundness",
            "Backed by zero-sorry Lean 4.37.1 proofs and a stripped public binary lab (24/24 verified steps)",
        ],
        "meta": "Dr. Lin Wang · Frank Dylan Rosario · Dr. Dawn Lipscomb · Dr. Octavia Sulea · Dr. Francisco Perez · Dr. Lucas Root · Maxwell Calixto · Robert Bloodgood III",
    },
    {
        "num": 2,
        "kicker": "SLIDE 02 · LEARNING OBJECTIVES",
        "title": "What You Will Learn in This Briefing",
        "subtitle": "A step-by-step path from Shannon's 1949 theorem to machine-checked proofs and live evidence.",
        "plate": "itpok-intro-03-two-theorem-separation.png",
        "bullets": [
            "Why separating confidentiality (Theorem 1) from soundness (Theorem 2) yields quantum immunity",
            "How split-custody residues and silent wire joining validate circuits without reconstructing the witness",
            "How Shannon equivocation, Data Processing, Helstrom, and Holevo defeat quantum adversaries",
            "How to reproduce every claim offline using Lean 4.37.1 and the 6 public lab binaries",
        ],
        "eq": "Confidentiality: I(W; sh_V, tau_tr | X) = 0   |   Soundness: kappa_Q = 3/Q - 2/Q^2",
    },
    {
        "num": 3,
        "kicker": "SLIDE 03 · THE ARCHITECTURAL BREAK",
        "title": "Two Halves Instead of a Classical Public Key",
        "subtitle": "Neither party holds the complete line coefficients or the verifier evaluation scalar.",
        "plate": "itpok-intro-02-two-halves-metaphor.png",
        "bullets": [
            "Prover retains the affine line coefficients: sh_P = (u_j, mu_j)",
            "Verifier receives only the evaluated point: sh_V = (Delta, k_j) with k_j = (mu_j + u_j * Delta) mod Q",
            "No classical public key exists anywhere on disk, on the wire, or inside verifier memory",
        ],
        "eq": "k_j = (mu_j + u_j * Delta) mod Q    (Eq. 1)",
    },
    {
        "num": 4,
        "kicker": "SLIDE 04 · ATTACK-SURFACE ELIMINATION",
        "title": "Why Shor, Grover, and SNDL Lose Their Target",
        "subtitle": "Quantum algorithms require algebraic structure or a unique preimage; ITPoK removes both.",
        "plate": "itpok-10-attack-elimination-synthesis.png",
        "bullets": [
            "Shor's algorithm: no RSA modulus, no discrete logarithm, no elliptic curve, no hidden subgroup",
            "Grover's algorithm: every row has Q exact matching solutions (Q^D across the circuit), not one preimage",
            "Harvest-Now-Decrypt-Later (SNDL): archived transcripts carry zero bits of witness information forever",
        ],
        "eq": "Pr[u = u_bar | sh_V = (Delta, k)] = Q^(-D)   (exact uniform fiber)",
    },
    {
        "num": 5,
        "kicker": "SLIDE 05 · PHYSICAL & SYNTACTIC ISOLATION",
        "title": "Hard Split-Custody Containers (E6SHP1 / E6SHV1)",
        "subtitle": "Role separation enforced strictly at decode time before any field arithmetic runs.",
        "plate": "itpok-02-split-custody-containers.png",
        "bullets": [
            "E6SHP1 (prover): exact byte length 8 + 2Dw holding (u, mu); refuses E6SHV1 with ERR_CUSTODY",
            "E6SHV1 (verifier): exact byte length 8 + (1 + D)w holding (Delta, k); refuses E6SHP1 with ERR_CUSTODY",
            "Canonical decoding enforces 0 <= x < Q; Experiment 5b confirms exact rejection when Delta = Q_1",
        ],
        "eq": "Q_1 = 2^130 - 5 (w = 17 B)   |   Q_2 = 2^194 - 33 (w = 25 B)",
    },
    {
        "num": 6,
        "kicker": "SLIDE 06 · SHANNON EQUIVOCATION (1949)",
        "title": "Exact Q-to-1 Ambiguity on Every Wire (Lemma 1)",
        "subtitle": "Every candidate slope pairs with one unique intercept matching the verifier's point.",
        "plate": "itpok-05-q-to-1-ambiguity.png",
        "bullets": [
            "Setup map Phi_setup(u, mu, Delta) = (k, u, Delta) is a bijection with explicit inverse (Eq. 12a)",
            "Appendix A (F_17): for (Delta=5, k_0=15), all 17/17 candidate slopes produce exact valid pairs",
            "Shannon equivocation equals full entropy: H(u | sh_V) = H(u) = D * log_2(Q) bits",
        ],
        "eq": "mu_bar_j = (k_j - u_bar_j * Delta) mod Q    (Eq. 12a)",
    },
    {
        "num": 7,
        "kicker": "SLIDE 07 · WITNESS-RECONSTRUCTION AVOIDANCE",
        "title": "One-Time-Pad Offsets & Silent Wire Joining",
        "subtitle": "The validator evaluates algebraic consistency without ever isolating a witness wire v_j.",
        "plate": "itpok-03-oneshot-silent-join.png",
        "bullets": [
            "Prover sends masked offsets d_j = (v_j - u_j) mod Q; raw witness bytes never leave the signer",
            "Verifier computes K_j = (k_j + d_j * Delta) mod Q = (mu_j + v_j * Delta) mod Q in ephemeral RAM",
            "Post-join Lemma 3: K_0 = 8 in F_17 still matches all 17/17 candidate witness values v_tilde",
        ],
        "eq": "K_j = (k_j + d_j * Delta) mod Q = mu_j + v_j * Delta    (Eq. 5)",
    },
    {
        "num": 8,
        "kicker": "SLIDE 08 · THEOREM 1 (UNCONDITIONAL SECRECY)",
        "title": "Triangular Closing Blinding & Witness-Free Simulation",
        "subtitle": "Confidentiality holds without any computational assumption on SHA-256 or Derive_chi.",
        "plate": "itpok-thm01-unconditional-zk.png",
        "bullets": [
            "Reserved blinding row * = D - 1 supplies independent uniform (u_*, mu_*) excluded from Derive_chi",
            "Closing map Psi_w^1S(u_*, mu_*, mu_z) = (U, V, tau) is a triangular bijection with explicit inverse",
            "Algorithm 4 synthesizes accepting Q_1 envelopes using ONLY (sh_V, sid, nonce) and zero witness",
        ],
        "eq": "U = mu_* + Sum(chi_i * A_0,i),   V = u_* + Sum(chi_i * A_1,i),   tau_l = mu_z_l    (Eq. 4)",
    },
    {
        "num": 9,
        "kicker": "SLIDE 09 · INFORMATION THEORY TO QUANTUM IMMUNITY",
        "title": "Data Processing, Helstrom, and Holevo Bounds",
        "subtitle": "Zero classical mutual information implies zero advantage for any quantum CPTP channel.",
        "plate": "itpok-lem01-dual-uniformity.png",
        "bullets": [
            "Data Processing Inequality: I(W; E(T) | X) <= I(W; T | X) = 0 for every quantum channel E",
            "Helstrom Bound (1969): rho_0 = rho_1 => trace distance D(rho_0, rho_1) = 0 => p_max = 1/2",
            "Holevo Bound (1973): accessible information chi = S(rho) - S(rho) = 0 bits",
        ],
        "eq": "F_5 Honest: L1 = 0, I = 0.000000 bits   |   Fixed-Blinder Control: L1 = 24, I = 0.480000 bits",
    },
    {
        "num": 10,
        "kicker": "SLIDE 10 · THEOREM 2 (EXACT MINIMAX SOUNDNESS)",
        "title": "Quadratic Root Counting Over Finite Field F_Q",
        "subtitle": "Forgery resistance comes from polynomial algebra, completely independent of circuit size g.",
        "plate": "itpok-06-quadratic-soundness.png",
        "bullets": [
            "Any nonzero gate error turns acceptance into F(Delta) = E(chi)*Delta^2 + B_1*Delta + B_0 = 0",
            "Hyperplane cancellation occurs with probability 1/Q; nonzero quadratics have at most 2 roots",
            "F_17 sweep: worst-case 33/289 = 0.114187 <= kappa_17 = 49/289 = 0.169550; tight at roots [0, 1]",
        ],
        "eq": "kappa_Q = 1/Q + (1 - 1/Q)(2/Q) = 3/Q - 2/Q^2    (Eq. 13)",
    },
    {
        "num": 11,
        "kicker": "SLIDE 11 · SHANNON SINGLE-USE ENFORCEMENT",
        "title": "Burn-Before-Validate Ledger Durability & Erasure",
        "subtitle": "Single-use masking is enforced durably on disk before the verifier reads Delta.",
        "plate": "itpok-04-burn-before-validate.png",
        "bullets": [
            "Replay nonce-journal.ndjson from genesis 0^64 checking seq, prev, and SHA-256 entry links",
            "Commit STATE_BURNED with file and parent directory fsync strictly before opening sh_V.bin",
            "After ACCEPT/REJECT: STATE_RETIRED, volatile RAM zeroization, and overwrite+unlink wipe",
        ],
        "eq": "Replay of nonce 9001: REJECT (opened_delta = false, circuit_checked = false)",
    },
    {
        "num": 12,
        "kicker": "SLIDE 12 · SCALING & DOWNSTREAM RECEIPTS",
        "title": "Distributed S7 Custody & Decoupled Receipts",
        "subtitle": "The same split-custody core extends cleanly to multiparty verification and stateful signatures.",
        "plate": "itpok-08-s7-distributed-committee.png",
        "bullets": [
            "S7 preserves full-collusion privacy across committee shares with Round 5 erasure",
            "1-bit multiplicative rejection masking prevents oracle leakage during distributed checks",
            "Post-ACCEPT SP 800-208 (LMS/XMSS) receipts bind only the public summary M, never witness data",
        ],
        "eq": "F_tilde_r = (rho_r * F_r + Z_r) mod Q    (1-bit rejection masking)",
    },
    {
        "num": 13,
        "kicker": "SLIDE 13 · FORMAL VERIFICATION",
        "title": "Machine-Checked Lean 4.37.1 Proofs & Axiom Audit",
        "subtitle": "Zero external dependencies, zero sorry statements, verified offline in seconds.",
        "plate": "itpok-thm02-oneshot-rom-soundness.png",
        "bullets": [
            "5 focused modules: FieldSetup, ManyToOne, OneShotZK, QuadraticSoundness, AppendixAF17",
            "lake build succeeds cleanly across all 15 jobs; AuditAxioms.lean audits 24 key theorems",
            "17/24 theorems depend on ZERO axioms; 7/24 use only propext / Classical.choice / Quot.sound",
        ],
        "eq": "cd lean && lake build && lake env lean AuditAxioms.lean",
    },
    {
        "num": 14,
        "kicker": "SLIDE 14 · REPRODUCIBLE ARTIFACT",
        "title": "Verify Everything Offline With the Public Binary Lab",
        "subtitle": "Stripped arm64 binaries, 24-step hash-chained evidence bundle, and HTTP6.org PDF report.",
        "plate": "itpok-el03-oneshot-derive-chi.png",
        "bullets": [
            "6 pre-compiled binaries in lab/bin/ (0 Rust/Cargo source files shipped in publish repo)",
            "3 consecutive runs produce identical SHA-256 chain tip 811da8dd21b0c943... (24/24 PASS)",
            "generate-report.py rejects tampered logs and renders the 8-page PDF validation report",
        ],
        "eq": "shasum -a 256 -c SHA256SUMS.txt  &&  (cd lab && ./run-lab.sh)",
    },
]


def img_data_uri(name: str) -> str:
    p = PLATES_DIR / name
    b64 = base64.b64encode(p.read_bytes()).decode("ascii")
    return f"data:image/png;base64,{b64}"


def build_html() -> str:
    e = html.escape
    cards = []
    for s in SLIDES:
        uri = img_data_uri(s["plate"])
        bullets = "\n".join(f"<li>{e(b)}</li>" for b in s["bullets"])
        eq_box = (
            f'<div class="eq-box">{e(s["eq"])}</div>'
            if "eq" in s
            else f'<div class="meta-line">{e(s["meta"])}</div>'
        )
        cards.append(f"""
<section class="slide">
  <div class="top-bar">
    <span class="kicker">{e(s["kicker"])}</span>
    <span class="slide-num">{s["num"]:02d} / {len(SLIDES):02d}</span>
  </div>
  <div class="grid">
    <div class="col-text">
      <h1>{e(s["title"])}</h1>
      <p class="subtitle">{e(s["subtitle"])}</p>
      <ul>{bullets}</ul>
      {eq_box}
    </div>
    <div class="col-plate">
      <div class="plate-frame">
        <img src="{uri}" alt="{e(s['title'])}"/>
      </div>
      <div class="plate-cap">Line-Art Plate: {e(s["plate"])}</div>
    </div>
  </div>
  <div class="foot-bar">
    <span>Achieving Quantum Immunity Through Information-Theoretic Proofs of Knowledge</span>
    <span>ENI6MA / Rosario Cybernetics · December 2026</span>
  </div>
</section>""")

    return f"""<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8"/>
<title>ITPoK Quantum Immunity Slide Deck</title>
<style>
  @page {{
    size: 13.333in 7.5in;
    margin: 0;
  }}
  * {{ box-sizing: border-box; }}
  body {{
    margin: 0;
    padding: 0;
    background: #ffffff;
    font-family: "IBM Plex Sans", "Helvetica Neue", Arial, sans-serif;
    color: #174ea6;
  }}
  .slide {{
    width: 13.333in;
    height: 7.5in;
    padding: 0.42in 0.55in 0.34in 0.55in;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    page-break-after: always;
    break-after: page;
    background: #ffffff;
    border-top: 7px solid #174ea6;
  }}
  .slide:last-child {{ page-break-after: auto; break-after: auto; }}
  .top-bar {{
    display: flex;
    justify-content: space-between;
    align-items: center;
    border-bottom: 1.5px solid #d2e3fc;
    padding-bottom: 8px;
  }}
  .kicker {{
    font-family: "IBM Plex Mono", Menlo, monospace;
    font-size: 10pt;
    font-weight: 700;
    letter-spacing: 0.08em;
    color: #155ab4;
  }}
  .slide-num {{
    font-family: "IBM Plex Mono", Menlo, monospace;
    font-size: 10pt;
    font-weight: 700;
    background: #e8f0fe;
    color: #174ea6;
    border: 1px solid #d2e3fc;
    border-radius: 6px;
    padding: 2px 10px;
  }}
  .grid {{
    display: grid;
    grid-template-columns: 0.96fr 1.04fr;
    gap: 0.42in;
    align-items: center;
    flex: 1;
    padding: 0.16in 0;
  }}
  h1 {{
    margin: 0 0 10px;
    font-size: 25pt;
    line-height: 1.16;
    color: #174ea6;
    font-weight: 700;
  }}
  .subtitle {{
    margin: 0 0 18px;
    font-size: 12.8pt;
    line-height: 1.4;
    color: #3c5fa8;
  }}
  ul {{
    margin: 0 0 18px;
    padding-left: 20px;
    font-size: 12.1pt;
    line-height: 1.52;
    color: #1d355e;
  }}
  li {{ margin-bottom: 8px; }}
  .eq-box {{
    font-family: "IBM Plex Mono", Menlo, monospace;
    font-size: 10.1pt;
    font-weight: 600;
    color: #174ea6;
    background: #e8f0fe;
    border: 1px solid #155ab4;
    border-left: 4px solid #174ea6;
    border-radius: 8px;
    padding: 10px 14px;
  }}
  .meta-line {{
    font-size: 9.8pt;
    color: #3c5fa8;
    border-top: 1px solid #d2e3fc;
    padding-top: 10px;
    line-height: 1.45;
  }}
  .plate-frame {{
    background: #f8fbff;
    border: 1.5px solid #d2e3fc;
    border-radius: 12px;
    padding: 10px;
    display: flex;
    align-items: center;
    justify-content: center;
  }}
  .plate-frame img {{
    width: 100%;
    max-height: 4.55in;
    object-fit: contain;
    display: block;
    border-radius: 6px;
  }}
  .plate-cap {{
    margin-top: 6px;
    text-align: right;
    font-family: "IBM Plex Mono", Menlo, monospace;
    font-size: 8.2pt;
    color: #3c5fa8;
  }}
  .foot-bar {{
    display: flex;
    justify-content: space-between;
    font-size: 8.4pt;
    color: #3c5fa8;
    border-top: 1px solid #d2e3fc;
    padding-top: 7px;
  }}
</style>
</head>
<body>
{''.join(cards)}
</body>
</html>
"""


def main() -> None:
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    html_path = OUT_DIR / "ITPOK-QUANTUM-IMMUNITY-SLIDE-DECK.html"
    pdf_path = OUT_DIR / "ITPOK-QUANTUM-IMMUNITY-SLIDE-DECK.pdf"
    html_path.write_text(build_html(), encoding="utf-8")

    res = subprocess.run(
        [
            CHROME,
            "--headless=new",
            "--disable-gpu",
            "--no-pdf-header-footer",
            f"--print-to-pdf={pdf_path.resolve()}",
            html_path.resolve().as_uri(),
        ],
        capture_output=True,
        text=True,
    )
    if res.returncode != 0 or not pdf_path.exists():
        raise SystemExit(f"PDF render failed: {res.stderr}")
    # Remove intermediate huge HTML once PDF is rendered cleanly
    html_path.unlink(missing_ok=True)
    print(f"WROTE {pdf_path} ({pdf_path.stat().st_size:,} bytes)")


if __name__ == "__main__":
    main()
