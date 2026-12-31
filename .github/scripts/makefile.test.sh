#!/usr/bin/env bash
set -euo pipefail

bin=$(mktemp -d)
trap 'rm -rf "$bin"' EXIT
cat > "$bin/npm" <<'STUB'
#!/bin/sh
echo "$*" >> "$0.log"
STUB
chmod +x "$bin/npm"
export PATH="$bin:$PATH"

make | grep -q 'make test-file'
make teardown
make teardown
for file in '' src --help src/index.ts src/__tests__/missing.test.ts; do
  if make test-file FILE="$file" 2>/dev/null; then
    echo "Unexpected success for FILE=$file" >&2
    exit 1
  fi
done
test ! -e "$bin/npm.log"

make setup
make test-file FILE=src/__tests__/index.test.ts
diff -u "$bin/npm.log" - <<'EXPECTED'
ci --engine-strict --include=dev
run build
test -- src/__tests__/index.test.ts
EXPECTED
