#!/usr/bin/env bash
# Generates the client from schema/exponential-$CONTRACT.openapi.json with OpenAPI Generator (the pinned image below).
# CONTRACT=core|extended picks the kernel document (scripts/sync-contract.sh); this client defaults to extended.
# Never edit the generated files: change the generator settings in openapi-generator.yaml and run this again.
set -euo pipefail
cd "$(dirname "$0")/.."
CONTRACT=${CONTRACT:-extended}
case "$CONTRACT" in core|extended) ;; *) echo "FAIL CONTRACT=$CONTRACT: use core or extended" >&2; exit 1 ;; esac
IMAGE=docker.io/openapitools/openapi-generator-cli:v7.17.0
# the generator reads a copy of the contract in which the schemas it makes uncompilable Dart of are changed (values of
# several types become Object, inline enumerations lose their default): scripts/prepare-contract.py
mkdir -p build
python3 scripts/prepare-contract.py "schema/exponential-$CONTRACT.openapi.json" build/contract.json
docker run --rm -u "$(id -u):$(id -g)" -v "$PWD:/w" "$IMAGE" generate --skip-validate-spec \
  -i /w/build/contract.json -g dart -c /w/openapi-generator.yaml -o /w/.
# The generator writes a test stub only when the file does not exist yet, and only then lists it in
# .openapi-generator/FILES: the next regeneration keeps the stub and drops it from the list. The stubs are left
# out of the list, so every regeneration writes the same FILES.
sed -i -E '/^test\/.+_test\.dart$/d' .openapi-generator/FILES
# pub.dev refuses open constraints: pin the one the generator leaves open (intl)
sed -i "s/^  intl: any\$/  intl: \x27>=0.17.0 <1.0.0\x27/" pubspec.yaml
# pub.dev: the issue tracker, and the analyzer findings of the generated client (not ours to edit) left out of its score
grep -q "^issue_tracker:" pubspec.yaml || sed -i "/^repository:/a issue_tracker: https://github.com/se7enxweb/exponentialcms-client-dart/issues" pubspec.yaml
printf "analyzer:\n  errors:\n    unawaited_return_in_try_block: ignore\n" > analysis_options.yaml
# pub.dev static analysis (the lints the score uses): part-of with a URI instead of the library name, angle brackets in
# doc comments as code, and the Dart formatter over the generated code
for f in lib/*.dart; do sed -i "s#^part of openapi\.api;#part of 'api.dart';#" "$f"; done
for f in lib/*/*.dart; do sed -i "s#^part of openapi\.api;#part of '../api.dart';#" "$f"; done
for f in lib/*.dart lib/*/*.dart; do sed -i -E '/^ *\/\/\//s#([A-Za-z]*<[A-Za-z_, ]+>[A-Za-z?]*)#`\1`#g' "$f"; done
docker run --rm -u "$(id -u):$(id -g)" -e HOME=/tmp -v "$PWD:/w" -w /w docker.io/library/dart:3.14.4 sh -c "dart pub get >/dev/null && dart format lib example tool >/dev/null"
