#!/usr/bin/env bash
# Fast pre-push gate for this branch (well under 15 minutes). Exits non-zero on the first failure.
# The guard-git hook runs it before every push.
set -euo pipefail
cd "$(dirname "$0")/.."
PY=${PYTHON:-python3}
export PYTHONPATH="$PWD${PYTHONPATH:+:$PYTHONPATH}"
BASE=${VERIFY_BASE:-origin/claude/ngp10-byd-4b203ff}

echo "== 1/4 merge markers"
if git grep -nE '^(<<<<<<<|>>>>>>>)( |$)' -- . ':!*.md'; then
  echo "FAIL: merge markers left in the tree"; exit 1
fi

echo "== 2/4 ruff on Python files changed since $BASE"
mapfile -t CHANGED < <(git diff --name-only --diff-filter=ACMR "$BASE"...HEAD -- '*.py' 2>/dev/null || true)
if [ "${#CHANGED[@]}" -gt 0 ]; then ruff check "${CHANGED[@]}"; else echo "no changed Python files"; fi

echo "== 3/4 build (incremental)"
scons -j"$(nproc)" >/tmp/opendbc-verify-build.log 2>&1 || { tail -n 30 /tmp/opendbc-verify-build.log; echo "FAIL: build"; exit 1; }

echo "== 4/4 BYD safety tests and CAN parser tests"
"$PY" -m pytest -q -p no:cacheprovider -o addopts="" opendbc/safety/tests/test_byd.py opendbc/can/tests

echo "verify: PASS"
