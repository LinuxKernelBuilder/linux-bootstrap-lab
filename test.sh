#!/usr/bin/env bash
set -euo pipefail
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
./run.sh "$tmp/compiler"
printf '#include <stdio.h>\nint main(void){puts("stage2");}\n' > "$tmp/probe.c"
"$tmp/compiler/bin/tcc" "$tmp/probe.c" -o "$tmp/probe"
test "$("$tmp/probe")" = stage2
