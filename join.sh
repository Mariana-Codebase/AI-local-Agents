#!/bin/sh
set -eu
name="Qwen3.5-4B-Q4_K_M.gguf"
expected="a9d0a3e1d8c91732a3812becd31f8d4a8ff57414903f226306069f0437e2ac50"

for i in 1 2; do
    [ -f "$name.part$i" ] || { echo "Falta $name.part$i" >&2; exit 1; }
done
cat "$name.part1" "$name.part2" > "$name"

if command -v sha256sum >/dev/null 2>&1; then
    got=$(sha256sum "$name" | cut -d' ' -f1)
else
    got=$(shasum -a 256 "$name" | cut -d' ' -f1)
fi
if [ "$got" != "$expected" ]; then
    rm -f "$name"
    echo "SHA-256 no coincide: $got" >&2
    exit 1
fi
echo "OK: $name (SHA-256 verificado)"
