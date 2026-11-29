---
license: MIT
name: lem-review-software-complexity
description: Review software complexity in a feature, workflow, or architecture. Apply Out of the Tar Pit to identify essential state and logic and reduce accidental state and control.
---

# Review software complexity

Review one workflow at a time. For existing code, start at its normal entry point. Trace its reads, writes, and effects on external systems. Use requirements, contracts, tests, or code as evidence. State assumptions and identify missing evidence. Make edits only if the user requests implementation.

## Review steps

1. **Define the contract.** List the results and effects that users or other systems must observe. Record any required order of effects and any retention or consistency guarantees. Record performance targets separately.
2. **Identify essential state.** Identify the inputs that the workflow must retain for future use. If the workflow can derive a value from retained inputs, classify its stored copy as accidental state. Include historical inputs when the contract requires the same result for a past event. If users can edit a derived value, check if the edit changes its inputs or supplies an independent input that the workflow must retain.
3. **Identify essential logic.** State the business rules and calculations in terms of their inputs and required results. Locate the code that defines them. Check if the rules can operate independently of storage, cache maintenance, and execution order.
4. **Test accidental state and control.** First assume that the infrastructure can execute the rules without performance limits. Check which stored copies and execution steps this design can omit while preserving the required results and effects. Then check which components the current system needs for performance, infrastructure limits, or simpler logic. For control that enforces a guarantee, state the required outcome and check if a simpler mechanism can preserve it through failures, retries, and concurrent operations.
5. **Propose the smallest change you can verify.** Recommend removal when the evidence shows that the state or control serves no practical purpose. Keep necessary mechanisms separate from the business rules. Give a check for the first proposed change and state the expected result. If the evidence does not support a change, state what to verify first.

## Report

- Summarize the workflow and its guarantees.
- Give a decision table with these columns in order. Use **Item**, **Classification**, **Evidence**, and **Proposed action**. Classify each item as **Essential state**, **Essential logic**, **Useful accidental state or control**, **Unnecessary accidental state or control**, or **Uncertain**. For each useful accidental component, state what it provides in the current system.
- Give the first proposed change and its verification check. Include file locations when you review code.

## Reference

This review adapts sections 6 and 7 of Ben Moseley and Peter Marks’s [Out of the Tar Pit](https://curtclifton.net/papers/MoseleyMarks06a.pdf).
