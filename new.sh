#!/usr/bin/env bash
# usage: ./new.sh 1 two-sum
set -euo pipefail
cd "$(dirname "$0")"
[[ $# -eq 2 ]] || { echo "usage: $0 <number> <slug>" >&2; exit 1; }

num=$(printf '%04d' "$((10#$1))")
dir="problems/p$num-$2"
[[ -e $dir ]] && { echo "$dir exists" >&2; exit 1; }
mkdir -p "$dir"
printf 'package p%s\n' "$num" > "$dir/solution.go"
printf 'package p%s\n\nimport "testing"\n\nfunc TestExample1(t *testing.T) {\n}\n' "$num" > "$dir/solution_test.go"
echo "created $dir"
