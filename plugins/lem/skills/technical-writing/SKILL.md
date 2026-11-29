---
name: technical-writing
description: "Write and edit technical documentation and code comments. Draft, restructure, and review design documents such as API specifications, RFCs, ADRs, and technical plans."
license: MIT
---

# Technical writing

## Select the workflow

- **Write or edit prose.** Apply the writing rules below to documentation and code comments. For wording-only work on any document, use [Edit prose](#edit-prose).
- **Draft or restructure a design document.** Use the [drafting workflow](references/design-documents.md#draft-or-restructure) to outline, write, complete, or reorganize a design document.
- **Review a design document.** Use the [review workflow](references/design-documents.md#review) to check accuracy or find gaps.

If the user asks for a technical review and a prose edit, review the technical content first. Ask one question if you cannot determine which result the user needs.

## Writing rules

- Use ASD-STE100 Simplified Technical English by default. Follow a house style the user supplies.
- Use direct sentences and consistent terms. Keep a sentence only when it helps the reader act, decide, understand a non-obvious point, or navigate. Remove it when nearby headings, tables, or instructions already provide the same information. Remove words that add no information. Use specific claims the sources support.
- Put comments next to the code they explain. Use comments to show intent, constraints, or behavior that the code does not make clear.
- Keep each Markdown prose paragraph on one source line. Preserve structural line breaks in lists, tables, and code blocks. Align table columns, use consistent cell padding, and include a header separator row.

## Edit prose

1. Edit the requested text and keep its structure unless the user asks for a change.
2. Compare the result with the original. Preserve the technical meaning, exact values, and text that readers need to use as written.
3. Give the edited text. Report possible factual issues separately.
