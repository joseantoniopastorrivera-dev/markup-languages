#!/usr/bin/env bash
# Transform XSLT exercises 5 to 16 with xsltproc. An exercise fails when
# xsltproc exits with an error, writes to stderr (some runtime errors keep
# exit code 0) or produces no output. Run it from the repository root.
set -uo pipefail

base=ecosistema-xml-xsd-xslt
failures=0

for n in $(seq 5 16); do
  dir="$base/ejercicio-$n-xslt"
  out=$(mktemp)
  err=$(mktemp)
  xsltproc "$dir/ejercicio$n.xsl" "$dir/ejercicio$n.xml" >"$out" 2>"$err"
  code=$?
  if [ "$code" -ne 0 ] || [ -s "$err" ] || [ ! -s "$out" ]; then
    echo "FAIL $dir (exit code $code)"
    cat "$err"
    failures=$((failures + 1))
  else
    echo "ok   $dir ($(wc -c <"$out") bytes)"
  fi
  rm -f "$out" "$err"
done

if [ "$failures" -ne 0 ]; then
  echo "$failures transformation(s) failed"
  exit 1
fi
echo "All transformations succeeded"
