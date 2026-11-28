# Start here

1. Read [Branches: where to work](../README.md#branches-where-to-work) and [team rules](../AGENTS.md).
2. Use [Gortex](wiki/how-to/use-gortex.md) for code navigation and confirm it uses the Villa-only socket.
3. Run [first-time setup](../CONTRIBUTING.md#prerequisites-and-first-run) and confirm the documented smoke result.
4. Choose a scoped issue in [GitHub Issues](https://github.com/thanakijwanavit/villa-product-sdk/issues). Start with a small unowned issue labelled good first issue or ask the review owner for the smallest verified next step.
5. Check the [plan](PLAN.md), [architecture](architecture/index.md) and [wiki](wiki/index.md) before writing the spec.

## Copy this brief into your issue or coding agent

```text
Work in villaProductSdk on the linked issue only. Read AGENTS.md, CONTRIBUTING.md,
README.md (Branches: where to work), docs/PLAN.md and the relevant architecture
and wiki pages. Confirm the current branch and intended PR target.

Issue and outcome: [link and the result someone should see]
Scope and non-goals: [where changes stop]
Acceptance criteria and exact checks: [commands and expected outcomes]
Evidence: [where to record the test's failure before the fix, then the passing
result and anything you could not check]
Review and rollout: [reviewer, target and rollback if relevant]

Before implementation, write or confirm the spec, run the new behavioral test
and record the expected failure. Follow the design approval process if relevant.
Make the smallest scoped change. Update affected docs, the wiki and dated
decisions in the same PR. Use the repository PR template and report the
observed test results. Do not merge or deploy unless the task authorizes it.
```
