---
name: open-pull-request
description: Prepare or open a reviewable pull request with a linked requirement, local test results, updated repository docs and wiki, plus dated decisions when applicable.
---

# Open a pull request

1. Read [CONTRIBUTING](../../../CONTRIBUTING.md), [AGENTS](../../../AGENTS.md) and the [branch model](../../../README.md#branches-where-to-work). Confirm issue, scope, base and intended head. Avoid unrelated edits.
2. Verify the required behavior with the exact local commands. Keep the test's expected failure before implementation and observed result afterward. Say what was not run. For design changes, include recorded owner approval and visual evidence.
3. Update relevant documentation, link durable [wiki](../../../docs/wiki/index.md) updates and cite [dated decisions](../../../docs/wiki/decisions/TEMPLATE.md). Explain any genuinely inapplicable section.
4. Make scoped commits with named paths, then draft the description from [the template](../../../.github/pull_request_template.md). Run the three local checks in the contributing guide on the exact commit and PR body.
5. When authorized, open the PR against the confirmed target. Link the issue and request the appropriate review. Otherwise, return the draft and test evidence. Never force-push or treat a local PASS as merge authorization.
