# Keep this wiki up to date

1. Find the best existing page through the [index](../index.md). Update that page rather than starting a duplicate.
2. Record durable facts with the source commit, contract or test that supports them. Make examples reproducible with sample data. Include what was not verified.
3. Add a [dated decision](../decisions/TEMPLATE.md) for a choice, including alternatives, rationale, who decided, how and the consequences. Mark superseded choices and link their successors. Keep live facts in [architecture](../../architecture/index.md).
4. Link each new page from its section index. Prefer relative inline Markdown links, with simple lowercase paths and ASCII heading anchors so the local checker can verify them.
5. Use the [wiki skill](../../../.agents/skills/add-wiki-page/SKILL.md) and run `sh scripts/check-wiki-links.sh` from the root. Include the changed page in the PR's Knowledge or Decisions section.
