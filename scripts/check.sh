#!/bin/sh

set -u

PASSED=0
SKIPPED=0
FAILED=0

echo "OctoPrint-OctoEverywhere K1C-2025 local checks"
echo

check() {
    NAME="$1"
    shift

    printf '%-24s' "$NAME"

    if "$@"; then
        echo "PASS"
        PASSED=$((PASSED + 1))
    else
        echo "FAIL"
        FAILED=$((FAILED + 1))
    fi
}

check "Jinja templates" python3 scripts/check_jinja_templates.py
check "YAML lint" yamllint .github/workflows/*.yml

if command -v npm >/dev/null 2>&1 && [ -x node_modules/.bin/eslint ]; then
    check "JavaScript/CSS lint" npm run lint
else
    echo "JavaScript/CSS lint     SKIP (npm/dependencies unavailable)"
    SKIPPED=$((SKIPPED + 1))
fi

echo
echo "RESULT: $PASSED passed, $SKIPPED skipped, $FAILED failed"

[ "$FAILED" -eq 0 ]
