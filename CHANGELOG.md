# Changelog

## 0.0.3

- Updated: The client is generated from the kernel's extended contract `share/api/exponential-extended.openapi.json`
  (schema `50720e4973cc`, se7enxweb/exponential `d867300022`), every kernel feature set, instead of the core document
  (schema `da5fb4df49c5`). The scripts take `CONTRACT=core|extended`; this client defaults to extended.
- Added: The operations of the editorial, media and access feature sets (drafts, versions, diff, locks, locations,
  translations, approval, scheduling, preview tokens, uploads, image aliases and focal points, access checks) and every
  other kernel feature set of the extended contract.
- Updated: `GET /resolve` takes `urlAlias`; `path` is deprecated and still accepted. In Dart that parameter is called
  `urlPath` (`parameterNameMappings` in openapi-generator.yaml).
- Updated: `Content` is one object schema instead of an `allOf`, every cacheable GET takes `If-None-Match`, and eztags
  fields carry `<field>_tags`.
- Updated: Values of several types (the view parameters of `ViewResolution`, the value of `SitesSetting`) are `Object`,
  and inline enumerations with a default (`EditorialField.format` and two request bodies) have no client-side default:
  `scripts/prepare-contract.py` changes those schemas in the copy the generator reads, because OpenAPI Generator makes
  code of them that does not compile in Dart. The property `override` of `ViewResolution` is `overrideRule` in Dart.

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
