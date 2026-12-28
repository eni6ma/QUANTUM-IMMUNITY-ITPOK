# System Requirements & Tooling Matrix

| Component | Requirement | Notes |
|---|---|---|
| Repository Disk Footprint | ~`30 MB` | Includes 3 white papers, 14-slide deck, Lean proofs, 6 binaries, and evidence report |
| Pre-Compiled Lab Binaries (`lab/bin/`) | macOS `arm64` (Apple Silicon) | Stripped Mach-O 64-bit executables; zero Rust/Cargo source code included |
| Checksum Verification | `shasum` (POSIX / macOS) | Verify all files with `shasum -a 256 -c SHA256SUMS.txt` |
| Report Generator (`lab/generate-report.py`) | Python `3.9+` (stdlib only) | Zero `pip` dependencies required |
| PDF Rendering (`generate-report.py`, `build-deck.py`) | Google Chrome or Chromium | Headless `--print-to-pdf` mode; pre-rendered PDFs are already included |
| Lean 4 Formalization (`lean/`) | `leanprover/lean4:v4.37.1` + `lake` | Cross-platform (macOS, Linux, Windows); zero Mathlib download required |
| LaTeX Rebuild (optional, `papers/`) | `pandoc` + `xelatex` | Pre-rendered PDFs are already included in `papers/` |
| Network Access | **None required** | Fully offline reproducible |
| Typical Runtime | `verify-all.sh`: `< 25 s` | Lab + PDF report `< 10 s`; Lean 4 fresh build `< 15 s` |
