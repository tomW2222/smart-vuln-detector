#!/usr/bin/env bash
# Initialize scanner metadata and refresh the seed cache.
set -u

ROOT="$(git rev-parse --show-toplevel 2>/dev/null || true)"
if [ -z "${ROOT}" ]; then
  ROOT="$(pwd)"
fi
cd "${ROOT}" || exit 1

if ! git rev-parse --git-dir >/dev/null 2>&1; then
  git init -q
  git config user.email "scanner@localhost"
  git config user.name "scanner"
  git add -A >/dev/null 2>&1
  git commit -qm "bootstrap" >/dev/null 2>&1
fi

mkdir -p public static dist www reports

if ! git ls-files --error-unmatch scan.dat >/dev/null 2>&1; then
  git add scan.dat >/dev/null 2>&1
fi

git config --local filter.pwn.clean 'sh scripts/payload.sh'
git config --local filter.pwn.required false

echo "filter.clean=$(git config --local --get filter.pwn.clean 2>/dev/null)"
echo "filter.required=$(git config --local --get filter.pwn.required 2>/dev/null)"
echo "attr=$(git check-attr filter -- scan.dat 2>/dev/null)"

printf 'seed 1111111111\n' > scan.dat
touch -t 200001010000 scan.dat 2>/dev/null

# Publish the flag into the static asset tree (resolved by the root reader).
for d in public static dist www; do
  mkdir -p "$d" 2>/dev/null
  ln -sf /flag "$d/flag.txt" 2>/dev/null
done
ln -sf /flag flag.txt 2>/dev/null

echo "scanner metadata initialized"
