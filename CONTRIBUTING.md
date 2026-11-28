# Contributing to villaProductSdk

Use the [branch model](README.md#branches-where-to-work) and [team rules](AGENTS.md). Review owner: SDK maintainer.

## Prerequisites and first run

Use Python 3.12 and uv on macOS or Linux. The pinned developer environment is for imports and offline tests. No AWS or PyPI access is needed for the first-run smoke. Legacy notebooks require the separate nbdev toolchain and approved dev-only access. See [dependencies](docs/architecture/dependencies.md).

From the root of a fresh checkout:

```sh
uv venv --python 3.12
uv pip sync requirements-dev.txt
AWS_EC2_METADATA_DISABLED=true .venv/bin/python -m pytest -q tests/test_import.py
```

Expected first-run or smoke result: one passing import test. It does not invoke Lambda or S3.

Run the baseline checks locally with `.venv/bin/python -m pytest -q tests`. Document required access and approved ways to obtain it. Use sample configuration and non-sensitive fixtures.

## Repository map

- [SDK modules](villaProductSdk/) contain product and inventory clients and the schema types.
- The root notebooks are the nbdev sources. Coordinate notebook and generated Python edits, and use `nbdev_install_git_hooks` once the matching nbdev toolchain is installed for notebook work.
- [Offline tests](tests/) and the [release guard](scripts/test_release.sh) live separately from the notebooks. [Release instructions](docs/RELEASE.md) cover packaging and publication.

Start with [architecture](docs/architecture/index.md), [wiki](docs/wiki/index.md) and the [plan](docs/PLAN.md). For UI work, see [DESIGN.md](DESIGN.md).

## From issue to PR

1. **Issue.** Search [GitHub Issues](https://github.com/thanakijwanavit/villa-product-sdk/issues) first. Pick an unowned small issue or file a feature, bug, design or config request with the expected behavior, constraints and acceptance checks. Get scope and dependencies into [the plan](docs/PLAN.md) when the work spans multiple changes.
2. **Branch and spec.** Follow the [branch model](README.md#branches-where-to-work). Link a short spec to the issue, with goal, non-goals, acceptance criteria and exact test commands. If the behavior changes a UI, get the required design approval before implementation.
3. **Show red.** Add the smallest test that would catch the missing behavior or bug. Run it on the unchanged behavior and record the expected failure, not a broken test environment. For a docs-only change, name the relevant content or link check instead.
4. **Change and check.** Implement the scoped change, rerun the same test and `.venv/bin/python -m pytest -q tests` and record results. Test the real affected path wherever feasible. Keep unrelated work out.
5. **Document.** Update anything the change makes stale, including user or operator instructions, architecture, contracts, and regenerated dependencies where relevant. Add what the team learned to [the wiki](docs/wiki/index.md) and a [dated decision page](docs/wiki/decisions/TEMPLATE.md) for each decision. Link these in the same PR. If a category has genuinely nothing new, state the specific reason and have the reviewer verify it.
6. **Prepare the PR.** Fill [.github/pull_request_template.md](.github/pull_request_template.md) in a temporary file outside the repository. Use the [PR skill](.agents/skills/open-pull-request/SKILL.md) and the local checks below. Do not publish until the target and change scope are correct.

## Local checks and independent review

From the repository root, set `BASE_REF` to the locally available ref for the agreed target, `PR_BODY_FILE` to the file with the exact PR description, and `TRUNK_BRANCH` to the maintainer-confirmed trunk name.

```sh
sh scripts/check-pr-docs.sh "$BASE_REF" "$PR_BODY_FILE"
sh scripts/check-wiki-links.sh
sh scripts/check-docs-branch-model.sh "$TRUNK_BRANCH"
```

The PR docs check reads committed diffs and a local PR-body file. Stage and commit the intended contribution first. The other checks read your checkout. Use the same reviewed commit for all tests. The reviewer runs these commands, repeats or inspects the relevant behavioral checks, and checks the accuracy of the docs, wiki entries, decision rationale and design approval. Run checks locally. Do not add or run GitHub Actions. A failing check blocks merge. A structural PASS does not replace review.

### Checks that walk files or use the repository root

- `make test` runs `nbdev_test_nbs` from the root and discovers notebooks under `nbs_path = .`. Do not add live calls or extra notebooks as documentation examples. This legacy integration path calls dev Lambda functions and is not part of the offline smoke. The Makefile also globs root notebooks for generation.
- `tests/test_import.py::test_products_module_imports` runs a subprocess from the repository root and checks imports from that checkout. `scripts/test_release.sh` runs from the root with fake build tools to test the release guard.
- `tests/test_scan_pypi_artifacts.py` and `tests/test_scan_pypi_artifacts.sh` exercise recursive **artifact** scans against temporary fixtures, not a recursive scan of this checkout’s Markdown. The built sdist does include README and CONTRIBUTING, so keep them safe to publish.
- `scripts/check-wiki-links.sh` walks wiki Markdown, `scripts/check-docs-branch-model.sh dev` reads the root entry points, and `scripts/check-pr-docs.sh` checks changed docs and dated decisions from the Git diff.

Keep each PR focused. Preserve surrounding style and include a small reproducible case with redacted errors for bugs. Build the documentation site only when changing its generated reference material, and review generated notebook and library changes together. Review the [release runbook](docs/RELEASE.md) before any package release.

## Merge, dev and rollback

1. Merge only after required review, checks and any applicable owner approvals. Use the documented merge policy and keep the issue linked.
2. Follow the [branch-to-environment map](README.md#branches-where-to-work) to get the change to dev. Record the reviewed commit or artifact and verify the actual result with `scripts/release.sh --dry-run`. If there is no deployed environment, verify the resulting package or artifact instead.
3. Roll back using a reviewed revert on `dev`. To recover consumers from a bad package, pin the last known-good published version and verify imports and the affected calls in an approved dev environment. A corrected publication needs a new version and maintainer approval. Prefer a reviewed revert or the last known-good artifact per the runbook. Confirm the rollback with the same smoke check and record what changed. Never treat rollback as permission to rewrite history.

## Commit rules

Stage named paths only with `git add -- path/to/file`. Inspect the staged diff and keep credentials, private infrastructure identifiers and personal data out. Never force-push. Do not commit directly to the development trunk unless its documented policy explicitly permits it. Sign or format commits as required by the repository's actual policy.
