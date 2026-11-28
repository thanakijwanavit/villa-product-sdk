# Environments

| Artifact or check | Source | Verification | Recovery |
|---|---|---|---|
| Local Python environment | Task checkout from `dev` | [First-run import smoke](../../CONTRIBUTING.md#prerequisites-and-first-run) | Recreate from the committed Python 3.12 pins. |
| Dev SDK integration | Task checkout from `dev` against existing dev AWS services | `make test` only with approved dev access, or a narrower dev contract check | Stop live tests on error and verify remote state before repeating writes. |
| PyPI distribution | Reviewed checkout from `dev`, then version tag | `scripts/release.sh --dry-run` builds and validates artifacts before a maintainer publishes | Pin the last known good version and use a new version for a replacement. |

See the [branch model](../../README.md#branches-where-to-work) and [release runbook](../RELEASE.md). There is no SDK-hosted web app.
