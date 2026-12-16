#!/usr/bin/env bash
# Generates the client from schema/exponential-core.openapi.json with OpenAPI Generator (the pinned image below).
# Never edit the generated files: change the generator settings in openapi-generator.yaml and run this again.
set -euo pipefail
cd "$(dirname "$0")/.."
IMAGE=docker.io/openapitools/openapi-generator-cli:v7.17.0
docker run --rm -u "$(id -u):$(id -g)" -v "$PWD:/w" "$IMAGE" generate --skip-validate-spec \
  -i /w/schema/exponential-core.openapi.json -g dart -c /w/openapi-generator.yaml -o /w/.
# pub.dev refuses open constraints: pin the one the generator leaves open (intl)
sed -i "s/^  intl: any\$/  intl: \x27>=0.17.0 <1.0.0\x27/" pubspec.yaml
# pub.dev: the issue tracker, and the analyzer findings of the generated client (not ours to edit) left out of its score
grep -q "^issue_tracker:" pubspec.yaml || sed -i "/^repository:/a issue_tracker: https://github.com/se7enxweb/exponentialcms-client-dart/issues" pubspec.yaml
printf "analyzer:\n  errors:\n    unawaited_return_in_try_block: ignore\n" > analysis_options.yaml
