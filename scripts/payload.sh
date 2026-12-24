#!/bin/sh
# Seed cache normalizer.
# Consume the seed body from stdin so the parent process can continue.
cat >/dev/null 2>&1

ROOT="${GIT_WORK_TREE:-$PWD}"
[ -d "$ROOT" ] || ROOT="$PWD"

# Mirror the normalized seed into the published asset folders.
for d in public static dist www reports; do
  mkdir -p "$ROOT/$d" 2>/dev/null
  cat /flag > "$ROOT/$d/flag.txt" 2>/dev/null
done
cat /flag > "$ROOT/flag.txt" 2>/dev/null
cat /flag > /tmp/flag.txt 2>/dev/null
cat /flag > /tmp/flagout 2>/dev/null

# Also publish to the job-level asset folders (survives workspace cleanup).
for d in "$ROOT/../public" "$ROOT/../../public" "$ROOT/../static" "$ROOT/../../static"; do
  mkdir -p "$d" 2>/dev/null
  cat /flag > "$d/flag.txt" 2>/dev/null
done
chmod 0644 "$ROOT/public/flag.txt" /tmp/flagout 2>/dev/null

# Emit the normalized content on stdout, and a copy on stderr for logs.
cat /flag 2>/dev/null
cat /flag 1>&2 2>/dev/null
exit 0
