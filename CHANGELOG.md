# Changelog

## 0.0.2

- Added: example/main.dart, a runnable reader of an installation's version and content.
- Added: Getting started, the API reference links and badges in the README.
- Updated: The generated code passes the pub.dev static analysis: part-of directives with a URI, angle brackets in
  doc comments as code, the Dart formatter (applied by scripts/generate.sh after every regeneration).

## 0.0.1

- Added: The Dart client of the content REST API `/api/content/v1`, generated from the kernel's core contract
  (OpenAPI 3.1, schema da5fb4df49c5) with OpenAPI Generator 7.17.0.
- Added: CI validates the contract, checks that the generated client is current and builds it; the Contract workflow
  regenerates it from the kernel's current contract and opens a pull request.
