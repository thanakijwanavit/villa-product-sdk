# Document dev as the SDK trunk and keep intake on the default branch

## Date and status

2026-11-28. Proposed contribution policy.

## Context

GitHub defaults to `master`, which predates the Python 3.12 developer pins and guarded release. The integration branch carries staged changes, not the release entry point.

## Options considered

Target the GitHub default, target the integration branch, or document `dev` and place a separate copy of the intake templates on the GitHub default.

## Decision

Use `dev` for SDK contributions and verified releases. Keep GitHub intake available on `master` with a separate forms-only change.

## Why

The maintained branch is the only candidate with both the guarded release command and the current developer environment. The separate intake change keeps the SDK diff off the historical branch and does not change repository settings.

## How and who

The contribution-kit author compared the three branch histories, read the release landing commit and checked the GitHub default metadata. The SDK maintainer reviews the proposed contribution workflow and verification before merge.

## Consequences

Open normal SDK PRs against `dev`. Do not treat issue and PR template changes on `master` as a release or a branch migration.

## Verification

Run the three local contribution checks in [CONTRIBUTING](../../../CONTRIBUTING.md#local-checks-and-independent-review) and compare the branch declaration to the release history.
