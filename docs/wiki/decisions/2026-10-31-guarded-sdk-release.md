# Publish SDK releases from a guarded local command

## Date and status

2026-10-31. Implemented on the maintained branch.

## Context

The old hosted check relied on a legacy Python runner and exercised real dev Lambdas. The release path needed a locally reviewable build and an intentional publish step.

## Options considered

Keep the old workflow, update the hosted runner, or remove the workflow and centralize the release checks in a terminal command.

## Decision

Remove the hosted workflow from `dev`. Use `scripts/release.sh --dry-run` to build and validate distributions and let a maintainer publish using the guarded mode.

## Why

An offline guard test can cover refusal behavior without ever calling build or publish tools. A real package dry run validates the distribution without uploading it.

## How and who

The repository maintainers landed the guarded release on `dev` in commit [14fae94](https://github.com/thanakijwanavit/villa-product-sdk/commit/14fae945cac8651fc0705c614bbdd8e63fd93ed7). The commit records the retired workflow, the selected release mechanism and its original validation.

## Consequences

Package checks are run locally and publishing requires a clean checkout, interactive confirmation and separate maintainer authority. Historical branches do not define the release process.

## Verification

The landing commit records passing release-guard, shell lint and release dry-run checks. Follow the [release runbook](../../RELEASE.md) for new releases.
