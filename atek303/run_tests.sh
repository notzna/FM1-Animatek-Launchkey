#!/bin/sh
# Wszystkie testy symulatora (app/tests/*.txt): ./run_tests.sh   (kod wyjścia 1, gdy coś nie przechodzi)
set -e
cd "$(dirname "$0")"
./build.sh --host >/dev/null 2>&1
fail=0
for t in app/tests/*.txt; do
    out=$(./app/build/host/atek303_host "$t" app/build/host 2>&1) || true
    n=$(printf '%s\n' "$out" | grep -c '^FAIL' || true)
    ok=$(printf '%s\n' "$out" | grep -c '^  ok' || true)
    printf '%-16s ok %3s  fail %s\n' "$(basename "$t")" "$ok" "$n"
    if [ "$n" != 0 ] || printf '%s\n' "$out" | grep -q 'EXPECTATIONS FAILED'; then
        printf '%s\n' "$out" | grep '^FAIL'
        fail=1
    fi
done
exit $fail
