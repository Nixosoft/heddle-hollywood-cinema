#!/usr/bin/env bash
# Validate every .heddle file in the repository with the heddle CLI.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if ! command -v heddle >/dev/null 2>&1; then
  echo "error: heddle CLI not found on PATH" >&2
  echo "Install from https://heddle.hiradnikoo.com/install/ or the Nixosoft/setup-releases heddle-v* GitHub release." >&2
  exit 127
fi

mapfile -t FILES < <(find "$ROOT" -type f -name '*.heddle' | sort)
TOTAL=${#FILES[@]}
PASS=0
FAIL=0
WARN=0
FAILED_FILES=()

echo "heddle $(heddle --version | head -n 1)"
echo "Validating ${TOTAL} .heddle file(s) under ${ROOT}"
echo

for f in "${FILES[@]}"; do
  rel="${f#"$ROOT"/}"
  set +e
  OUT="$(heddle validate "$f" 2>&1)"
  CODE=$?
  set -e
  if [[ $CODE -eq 0 ]]; then
    PASS=$((PASS + 1))
    if echo "$OUT" | grep -qiE '[1-9][0-9]* warning'; then
      WARN=$((WARN + 1))
      echo "WARN  $rel"
      echo "$OUT" | sed 's/^/      /'
    else
      echo "PASS  $rel"
    fi
  else
    FAIL=$((FAIL + 1))
    FAILED_FILES+=("$rel")
    echo "FAIL  $rel"
    echo "$OUT" | sed 's/^/      /'
  fi
done

echo
echo "----------------------------------------"
echo "Total:    $TOTAL"
echo "Passed:   $PASS"
echo "Failed:   $FAIL"
echo "Warnings: $WARN"

if [[ $FAIL -ne 0 ]]; then
  echo
  echo "Failed files:"
  for f in "${FAILED_FILES[@]}"; do
    echo "  - $f"
  done
  exit 1
fi

exit 0
