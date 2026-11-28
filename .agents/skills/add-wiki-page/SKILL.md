---
name: add-wiki-page
description: Add or revise durable repository knowledge, including concise concepts, procedures, gotchas, and dated decision pages linked from the repository wiki.
---

# Add a wiki page

1. Start at the [wiki index](../../../docs/wiki/index.md) and follow [maintenance guidance](../../../docs/wiki/how-to/keep-this-wiki.md). Search for an existing page and revise it if there is already a canonical home.
2. Choose a section by the question it answers. Use the [decision template](../../../docs/wiki/decisions/TEMPLATE.md) when a choice was made. Include boundaries, verification, and sources a reviewer can access. Keep private data out.
3. Use a stable relative Markdown link from the relevant section index. Keep former decisions intact and link replacements, marking a record superseded when needed.
4. Run `sh scripts/check-wiki-links.sh` from the repository root and examine the diff for sensitive data or stale claims. Link the changed page in the PR's Knowledge or Decisions section.
