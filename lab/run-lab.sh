#!/usr/bin/env bash
set -euo pipefail

PUB_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$PUB_DIR"

echo "=== [1/4] Verifying Binary SHA-256 Checksums ==="
shasum -a 256 -c SHA256SUMS.txt

echo ""
echo "=== [2/4] Running Full 8-Experiment Guided Lab (with Evidence Bundle) ==="
./bin/itpok-lab --evidence-dir "$PUB_DIR/evidence"

echo ""
echo "=== [3/4] Generating HTTP6-Styled Multi-Page PDF Validation Report ==="
python3 "$PUB_DIR/generate-report.py" --evidence-dir "$PUB_DIR/evidence" --checksums "$PUB_DIR/SHA256SUMS.txt"

echo ""
echo "=== [4/4] Running End-to-End CLI Walkthrough ==="
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT
./bin/itpok-deal --demo-f17 --out-dir "$TMP_DIR"
./bin/itpok-prove --field f17 --dir "$TMP_DIR" --nonce 1001
./bin/itpok-verify --dir "$TMP_DIR"
if ./bin/itpok-verify --dir "$TMP_DIR"; then
  echo "ERROR: replay unexpectedly accepted" >&2
  exit 1
fi
./bin/itpok-simulate --field q1 --trials 2
./bin/itpok-view-law

echo ""
echo "ALL PUBLIC BINARY CHECKS AND LAB EXPERIMENTS PASSED."
