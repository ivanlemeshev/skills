# Verification checklists

Use the general checks and the sections for the document types in scope. If a reader could expect a check that does not apply, give the reason.

## General checks

- Check claims against the sources. Mark assumptions and open questions. Check that the evidence supports each guarantee and its limits.
- Check that names, facts, and values agree wherever they appear in text, tables, diagrams, or examples.
- Check that each example follows the rules for its format and shows the behavior the text describes. Use available tools to validate it.
- Check the basis, units, and assumptions of each estimate. Check its calculation when possible.

## API design

- Check the resource model, operations, and lifecycle against the interface contract and the protocol it uses.
- Check requests, responses, errors, and the steps consumers can take after a failure.
- Check authentication, permissions, and isolation between consumers.
- Check how consumers handle data formats, result ordering, and limits.
- Check behavior during retries, concurrent requests, and delayed results when the API supports them.
- Check compatibility, versioning, and the steps consumers need to adopt changes.

## System design

- Check that the design meets its requirements under the stated load and constraints.
- Check who owns each component and its data. Check how components communicate and what they guarantee about state and delivery.
- Follow the main flows through normal operation and failure. Check how the system detects problems, limits their effects, and recovers.
- Check data protection, access controls, and trust boundaries.
- Check that the design accounts for capacity, growth, and cost.
- Check how the team will test, deploy, operate, and roll back the change.

## Architecture decision record

- Check that the record covers one decision and identifies its status and owner.
- Check that the context explains why the decision is needed.
- Check the reasons for the choice and the trade-offs of the alternatives the team considered.
- Check the consequences, follow-up work, and links to related or superseded decisions when they exist.

## Plan

- Check that the result, scope, and acceptance criteria are clear.
- Check that the work, owners, dependencies, and order support the result.
- Check that milestones have dates or conditions the team can verify.
- Check how the team will handle risks, unresolved decisions, and changes to assumptions.
- Check how the team will verify completion and recover if the change fails.
