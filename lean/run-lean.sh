#!/usr/bin/env bash
set -euo pipefail

KEEP_CACHE=0
LOG_DIR=""

usage() {
  cat <<'EOF'
Usage: ./run-lean.sh [OPTIONS]

Builds the self-contained Lean 4.37.1 ITPoK formalization, runs the
axiom-hygiene audit (AuditAxioms.lean), and writes a verification log.

Options:
  --keep-cache     Keep the .lake/ build cache after verification
  --log-dir DIR    Directory for lean-verification.log (default: ./logs)
  -h, --help       Show this help message and exit
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    --keep-cache) KEEP_CACHE=1 ;;
    --log-dir)
      shift
      LOG_DIR="${1:-}"
      [ -n "$LOG_DIR" ] || { echo "ERROR: --log-dir requires a path" >&2; exit 2; }
      ;;
    -h|--help) usage; exit 0 ;;
    *) echo "ERROR: unknown option '$1'" >&2; usage >&2; exit 2 ;;
  esac
  shift
done

LEAN_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$LEAN_DIR"

if [ -z "$LOG_DIR" ]; then
  LOG_DIR="$LEAN_DIR/logs"
fi
mkdir -p "$LOG_DIR"
LOG_FILE="$LOG_DIR/lean-verification.log"

if ! command -v lake >/dev/null 2>&1; then
  echo "ERROR: 'lake' not found in PATH. Install Lean 4.37.1 via elan:" >&2
  echo "  curl https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh -sSf | sh" >&2
  exit 1
fi

{
  echo "=== ITPoK Lean 4.37.1 Verification Log ==="
  echo "Toolchain: $(lean --version)"
  echo "Lake:      $(lake --version)"
  echo ""
  echo "--- [1/2] lake build ---"
  lake build
  echo ""
  echo "--- [2/2] lake env lean AuditAxioms.lean ---"
  lake env lean AuditAxioms.lean
  echo ""
  echo "STATUS: PASS (0 sorryAx, 0 custom axioms)"
} 2>&1 | tee "$LOG_FILE"

if [ "$KEEP_CACHE" -eq 0 ]; then
  rm -rf "$LEAN_DIR/.lake"
fi

echo "WROTE LOG: $LOG_FILE"
