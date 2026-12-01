#!/usr/bin/env bash
set -euo pipefail
out=$(realpath -m "${1:?new result directory}")
[[ ! -e $out ]]
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
git init -q src
git -C src fetch --depth 1 https://github.com/TinyCC/tinycc 79ba990875c3c316f8cd06672896063e38f40887
git -C src checkout -q --detach FETCH_HEAD
test "$(git -C src rev-parse HEAD)" = 79ba990875c3c316f8cd06672896063e38f40887
for phase in 1 2; do
  mkdir "build$phase"
  cc=${CC:-cc}
  [[ $phase == 1 ]] || cc="$tmp/first/bin/tcc"
  prefix="$tmp/first"
  [[ $phase == 1 ]] || prefix="$out"
  (cd "build$phase" && ../src/configure --cc="$cc" --prefix="$prefix" && make -j2 && make install)
done
"$out/bin/tcc" -v
