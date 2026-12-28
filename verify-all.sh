#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$REPO_DIR"

echo "=== [1/4] Verifying Repository SHA-256 Checksums ==="
shasum -a 256 -c SHA256SUMS.txt

echo ""
echo "=== [2/4] Verifying Zero Rust/Cargo Source Files ==="
RS_HITS="$(find "$REPO_DIR" \( -name '*.rs' -o -name 'Cargo.toml' -o -name 'Cargo.lock' \))"
if [ -n "$RS_HITS" ]; then
  echo "ERROR: Unexpected Rust/Cargo source files found: $RS_HITS" >&2
  exit 1
fi
echo "OK: 0 Rust/Cargo source files present."

echo ""
echo "=== [3/4] Running Binary Lab & HTTP6-Styled PDF Report ==="
(cd "$REPO_DIR/lab" && ./run-lab.sh)

echo ""
echo "=== [4/4] Verifying Lean 4.37.1 Formalization & Axiom Hygiene ==="
if command -v lake >/dev/null 2>&1; then
  (cd "$REPO_DIR/lean" && ./run-lean.sh)
else
  echo "SKIPPED: 'lake' not found in PATH. Install Lean 4.37.1 via elan to rebuild lean/ proofs."
fi

echo ""
echo "ALL REPOSITORY VERIFICATION CHECKS COMPLETED SUCCESSFULLY."
