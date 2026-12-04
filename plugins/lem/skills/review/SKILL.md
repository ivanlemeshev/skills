---
license: MIT
name: review
description: Review pull requests, branches, staged changes, or local changes and return findings supported by code evidence.
---

# Review changes

Keep the review read-only and return the report in the conversation. Get separate authorization before fetching changes, changing repository state, posting to a PR, writing a report file, or using an external review service.

## Resolve the target

Use the target the user specifies. Without one, review the working tree if it has changes. Otherwise use the current branch. Ask for a target if there is no current branch.

- **Pull request number or URL.** Read the PR metadata and diff with read-only `gh` commands. Use the recorded base and head commit.
- **Branch or revision range.** Use `git diff <base>...<head>` for a branch review. For example, `git diff release...feature/auth` shows the feature's changes from the merge base. Preserve a range the user supplies, including an explicit two-dot range.
- **Staged changes.** Use `git diff --cached` to inspect the index.
- **Local changes.** Inspect the staged diff with `git diff --cached` and the unstaged diff with `git diff`. Include relevant untracked files with the unstaged changes.

For a branch without a supplied base, use the base of an open PR whose head branch and repository match. Otherwise use the integration branch the repository specifies. If neither identifies the base, use the applicable remote's default branch when remote HEAD or the host's repository metadata identifies it. Use the feature's remote tracking branch only when the user requests that comparison. Ask if the base is unknown, is the branch under review, or has conflicting candidates.

Record the target and comparison so the user can reproduce the diff.

## Inspect the change

1. Read the request, change metadata, and applicable repository instructions. Use requirements, design records, and issue descriptions when they apply to the change.
2. Read the changed files and their context from the snapshot under review. Use the PR head commit or selected head revision for committed changes. Use the index for staged changes and the files on disk for unstaged and untracked changes, even when the same file has both staged and unstaged changes. For a deletion, read the file from the before side of its diff.
3. Follow relevant callers, consumers, interfaces, configuration, tests, and error paths in the same snapshot. If you skim generated files or large data files after reviewing their source, state that limit. Report any required files you could not inspect.
4. Check the effects that matter for the change. These can include errors, boundary cases, concurrency, security, privacy, compatibility, recovery, performance, and whether tests or documentation cover the new behavior. Consider design or maintenance issues when they cause a concrete risk.

## Write findings

Report a defect when the reviewed change introduces it or makes an existing problem reachable, more severe, or newly relevant. Identify what triggers it and the concrete impact. Support the finding with inspected code or an applicable contract. Investigate plausible problems before reporting them and verify that tool results apply to the change.

Use the narrowest relevant changed line. For an omission or an effect in unchanged code, use the nearest relevant file and line and explain how the diff causes the issue. If the location exists only before the change, identify the revision.

When reviewing both local snapshots, label a finding that applies to one snapshot as `Staged only` or `Working tree only`. Use a location from the affected snapshot. Report a defect that appears in both snapshots once.

State the condition, defect, and impact in a comment the author can understand on its own. Give one specific fix when the evidence supports it. When the fix is uncertain, state the behavior it must achieve.

Assign one severity to each finding.

- **`critical`.** Security compromise, data loss or corruption, or broadly catastrophic failure.
- **`major`.** A correctness, reliability, compatibility, or significant performance defect that normally blocks approval.
- **`minor`.** A localized defect worth fixing that does not normally block approval.

## Assess merge risk

A change with no defects can still have high operational risk. Give each signal a value of `low`, `medium`, or `high`. If you cannot verify a signal, use `high`.

- **Blast radius.** The callers, shared modules, services, and user flows that the change affects indirectly.
- **Behavioral complexity.** Changes to concurrency, the order of operations, state transitions, or core algorithms. Do not use the number of changed lines.
- **Potential damage.** The effect of a failure in production. A one-way door, such as a destructive migration or a breaking change to an external contract, is `high`.

The merge risk is the highest signal value. Use the first review lane that applies.

1. **Red: escalate to human spec and PR review.** The merge risk is `high`, or at least one finding is `critical` or `major`.
2. **Yellow: human PR or work-package review.** The merge risk is `medium`, at least one finding is `minor`, or the review has a material coverage limitation.
3. **Green: eligible for automatic approval.** No other lane applies.

When the merge risk is `medium` or `high`, give one mitigation that decreases the risk and keeps the specified behavior. For example, split a migration into expand and contract steps, or put the change behind a feature flag.

## Return the report

Use ASD-STE100 Simplified Technical English for review prose by default. Follow a house style the user supplies.

Use the following sections in order. List findings by severity and report the checks you ran and their results.

```markdown
# Code Review

- **Target:** `<resolved target>`
- **Verdict:** `<Clean | Non-blocking findings | Changes required | Incomplete review>`
- **Findings:** `<critical count> critical, <major count> major, <minor count> minor`
- **Merge risk:** `<low | medium | high>`
- **Review lane:** `<Green | Yellow | Red>`

## Summary

<One short paragraph describing the change, overall assessment, and merge risk.>

## Merge risk

- **Blast radius (`<low | medium | high>`):** <One sentence about the reach.>
- **Behavioral complexity (`<low | medium | high>`):** <One sentence about the behavior change.>
- **Potential damage (`<low | medium | high>`):** <One sentence about the production impact and reversibility.>
- **Mitigation:** <One mitigation, or `None required.` when the merge risk is `low`.>

## Findings

- `<severity>` `<relative/path:line>` — <Condition, defect, and impact. One supported fix or the required behavior.>

## Validation

- `<check>` — `<result>`

## Coverage limitations

<Material limits on what you could inspect.>

## Decision

`<Approve | Approve with minor findings | Request changes | Review incomplete>`
```

- When there are no findings, write `No actionable findings.`
- When you ran no checks, write `- Not run: <reason>`.
- When there is no material coverage limitation, write `None.`

Use the first verdict and decision that apply.

1. **Incomplete review / Review incomplete.** You could not inspect material changed code or required context, even if you found defects.
2. **Changes required / Request changes.** At least one finding is `critical` or `major`.
3. **Non-blocking findings / Approve with minor findings.** There is at least one finding and all findings are `minor`.
4. **Clean / Approve.** There are no actionable findings or material coverage limitations.
