# How we work together

These rules apply to people and coding agents in villaProductSdk. Start at [START-HERE](docs/START-HERE.md), use [CONTRIBUTING](CONTRIBUTING.md), and check the [current branch model](README.md#branches-where-to-work). Narrower repository instructions may add directory-specific facts.

## Who decides and where to work

- The maintainer or named review owner (SDK maintainer) confirms scope, review and merge authority. For UI decisions, follow [DESIGN.md](DESIGN.md). Agents do not approve their own changes or make a deploy decision beyond the task's authority.
- Keep the requirement and progress in the stated issue and the [active plan](docs/PLAN.md). Work in your assigned branch and keep unrelated edits untouched.
- Use the [architecture map](docs/architecture/index.md) and [wiki index](docs/wiki/index.md). Treat dated decisions as history. If history disagrees with current behavior, verify code and tests, then update the live docs or add a superseding record.

## Order of work and proof

1. Write the spec and exact acceptance checks. For behavioral work, run the new regression test and see it fail before implementation.
2. Make the smallest scoped change. Run the focused and repo checks and record the actual result and anything not tested.
3. Update affected docs and wiki, record decisions with why and how, and draft the PR with its evidence. See the [open-pull-request skill](.agents/skills/open-pull-request/SKILL.md) and [add-wiki-page skill](.agents/skills/add-wiki-page/SKILL.md).
4. Have the reviewer repeat the local checks. Follow the [merge and rollback instructions](CONTRIBUTING.md#merge-dev-and-rollback) for any explicitly authorized rollout.

Stage named paths. Never force-push, publish credentials or include internal system identifiers or personal data in examples. Keep the contribution reviewable without private chat history.

Use [Gortex](docs/wiki/how-to/use-gortex.md) for graph-first navigation when the Villa graph is available. Verify graph results against the checked-out source.
