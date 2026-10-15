# Migrations and delegated implementation

Use this guidance for broad migrations or implementation assigned to workers. Keep ordinary bounded work inline; delegation is optional and remains subject to the user's authorization and the runtime's policies. Follow applicable planning, testing, and review skills without duplicating their procedures.

## Establish one slice

Before expanding a migration, complete one representative end-to-end slice: its owning component/module, interfaces, state or lifecycle, user-visible output, and application tests. Inspect existing maintained utilities before adding generic browser or lifecycle helpers; test the application's integration rather than retesting the dependency.

Record the slice's acceptance evidence across the dimensions below. Resolve unclear ownership or failed acceptance before copying the pattern broadly. Surface newly discovered requirements separately from original defects; later user-requested scope changes are not evidence that the original implementation failed its contract.

| Dimension | Evidence to collect when relevant |
| --- | --- |
| Behavior | Observable user flows and important regressions, including error and lifecycle paths. |
| Architecture | Actual ownership, dependency direction, and interface boundaries against the agreed design. Passing tests or matching file counts cannot establish these. |
| Presentation | Rendered output in representative states, including offscreen content after scrolling, canvas drawing, and overlays. Text and bounding boxes alone cannot establish visual parity. |
| Portability | Environment-sensitive behavior and assertions: browser, platform, font metrics, timing, and sample rate. Investigate differences before changing tolerances. |
| Cleanup | A concrete legacy-deletion checklist covering executable code, callers, entrypoints, dependencies, fixtures, and migration-only scaffolding. Verify removal with searches and relevant checks; identify anything intentionally retained and why. |

Mark irrelevant dimensions with a reason. The slice is ready to expand only when its applicable dimensions have evidence, or the user explicitly accepts a named limitation.

## Bound each worker

Default to one worker at a time. Use two only when both assignments have independent file ownership and neither depends on the other's unfinished interfaces. Keep delegation one level deep, with fresh contexts and focused source references rather than full-history forks. Workers return dependencies to the orchestrator instead of spawning workers themselves.

Before dispatch, write a contract containing:

- Outcome and scope: owned files, allowed interfaces, dependencies, and explicit exclusions.
- Acceptance: focused checks and the evidence needed for the relevant acceptance dimensions.
- Return evidence: changed files, commands and results, unresolved assumptions, remaining limits, and scope/rework observations.
- Stop conditions: ownership collision, interface change, missing dependency, or discovery that materially expands the assignment. Return the finding and a proposed split or revised contract before expanding; the orchestrator resolves it within the user's authorization or asks when the decision needs the user.

The orchestrator owns integration decisions; the assigned integration owner performs shared-file edits. Serialize shared edits and formatters so workers cannot overwrite one another. A worker's completion is evidence for its contract, not for the entire objective.

### Preserve roles through follow-up feedback

Before acting on a follow-up, recover the current role, file ownership, and pending worker from the task record. Review comments and bug reports update the existing assignment; they do not reset ownership. An explicit coordinator-only role takes precedence over general advice to handle small fixes directly. Keep code changes with the implementer unless the user changes the role or the existing contract permits a deliberate ownership transfer. Record any permitted transfer before editing; an unavailable worker is a reason to reassign explicitly, not to silently take over.

Route actionable findings to the existing implementer with the required behavior and return evidence. Use a continuation-capable dispatch when the worker is idle. Keep the correction open through dispatch, worker return, inspection of the changed revision, and the required renewed review. Use the runtime's supported wait/resume mechanism to collect the result; ending a turn with a promise does not arrange continuation. If continuation is unavailable, report the pending owner and that limitation explicitly. A handoff-only request may end at dispatch; a request to resolve findings ends at a verified correction, a real blocker, or a user-owned approval gate. Refresh evidence tied to the corrected revision and identify stale previews before handing the result back.

## Choose settings and control rework

Apply model and effort selection to the orchestrator as well as workers. Use available lightweight settings for bounded, well-understood work; use stronger settings for complex integration or a diagnosed failure that requires deeper reasoning. Respect explicit user choices and tool restrictions. If settings cannot be changed here, report the limitation instead of claiming a switch.

When an assignment grows or retries repeat, first recheck the boundary and consider splitting it. Escalate for an identified reasoning need rather than compensating for an oversized assignment. Reuse gathered evidence; explore again only to resolve a named gap or changed state.

In the existing task record, track scope additions, retries, integration repairs, and user-discovered defects beside available model/effort and token usage. Distinguish measured usage from unavailable data. Compare equivalent scopes before drawing model conclusions; raw request counts across different tasks do not rank models or establish monetary savings.

## Integrate and report evidence

Use fail-fast verification commands: stop on the first failed required check so a later success cannot hide it. Workers run focused checks; the orchestrator runs one integration gate per unchanged chunk. Repeat broader checks only after changes, failures, or a newly identified risk justify them. A worker handoff does not by itself require another full-suite run.

For each accepted chunk, record what changed, which checks ran, their results, and remaining limits. Distinguish:

- **Implemented:** the change exists; verification may remain.
- **Locally verified:** named checks passed for the identified local revision.
- **CI verified:** required hosted checks passed for that revision. If CI was not run, is pending, or failed, state that explicitly.

Before declaring the objective complete, reconcile every acceptance dimension and legacy-deletion item against the final integrated state. Report retained legacy code, failed checks, and unavailable verification honestly. When a Goal is active, mark it complete only when evidence covers its entire objective; passing a chunk does not complete the Goal.
