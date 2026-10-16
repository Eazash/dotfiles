# Migrations and delegated implementation

Use this guidance for code review, broad migrations, or implementation assigned to workers. Keep ordinary bounded work inline; delegation is optional and remains subject to the user's authorization and the runtime's policies. Follow applicable planning, testing, and review skills without duplicating their procedures.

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

Default to one implementation worker at a time. Use two only with separate file ownership and either independent work or a verified committed parent layer under the stacked-PR contract below. Keep delegation one level deep, with fresh contexts and focused source references rather than full-history forks. Workers return dependencies to the orchestrator instead of spawning workers themselves.

Before dispatch, write a contract containing:

- Outcome and scope: owned files, allowed interfaces, dependencies, and explicit exclusions.
- Acceptance: focused checks and the evidence needed for the relevant acceptance dimensions.
- Return evidence: changed files, commands and results, unresolved assumptions, remaining limits, and scope/rework observations.
- Stop conditions: ownership collision, interface change, missing dependency, or discovery that materially expands the assignment. Return the finding and a proposed split or revised contract before expanding; the orchestrator resolves it within the user's authorization or asks when the decision needs the user.

The orchestrator owns integration decisions; the assigned integration owner performs shared-file edits. Serialize shared edits and formatters so workers cannot overwrite one another. A worker's completion is evidence for its contract, not for the entire objective.

### Preserve roles through follow-up feedback

Before acting on a follow-up, recover the current role, file ownership, and pending worker from the task record. Review comments and bug reports update the existing assignment; they do not reset ownership. An explicit coordinator-only role takes precedence over general advice to handle small fixes directly. Keep code changes with the implementer unless the user changes the role or the existing contract permits a deliberate ownership transfer. Record any permitted transfer before editing; an unavailable worker is a reason to reassign explicitly, not to silently take over.

Route actionable findings to the existing implementer with the required behavior and return evidence. Use a continuation-capable dispatch when the worker is idle. Keep the correction open through dispatch, worker return, inspection of the changed revision, and the required renewed review. Use the runtime's supported wait/resume mechanism to collect the result; ending a turn with a promise does not arrange continuation. If continuation is unavailable, report the pending owner and that limitation explicitly. A handoff-only request may end at dispatch; a request to resolve findings ends at a verified correction, a real blocker, or a user-owned approval gate. Refresh evidence tied to the corrected revision and identify stale previews before handing the result back.

## Report useful checkpoints

The orchestrator owns user-facing progress updates. Report meaningful transitions such as implementation started, review started, addressing review findings, ready for approval, integrated, or blocked. State the affected work and what changed; combine simultaneous transitions into one concise update. Routine reads, dispatch acknowledgments, polling, unchanged status, individual passing checks, and repeated worker summaries stay out of the user-facing narrative. Respond to explicit status questions and surface material scope changes, failures, or decisions promptly.

Carry this communication contract in worker assignments. Workers send a concise completion report with required evidence, or an early message when a blocker, ownership/dependency change, or decision requires action. Perform ordinary investigation and verification without narrating each step to the orchestrator; batch nonurgent findings into the return report. Necessary coordination continues, but each message must change an action, decision, dependency, or acceptance state rather than merely acknowledge receipt.

Collect worker evidence without forwarding it verbatim. Publish the useful checkpoint once and keep detailed commands, logs, and measurements in the task record or final evidence where needed. Waiting remains active coordination, not a reason for repetitive progress messages; follow any higher-priority runtime communication requirements with the least redundant update that satisfies them.

## Review with one independent agent

Use exactly one reviewer agent by default, independent of the implementer, covering both **Spec and acceptance** and **Standards and correctness**. This policy overrides the `code-review` skill's instructions to spawn parallel Standards and Spec subagents; retain its applicable review criteria and source-discovery steps. If already assigned as the reviewer, perform both passes yourself rather than spawning another reviewer.

Give the reviewer the exact base/head revisions, requirements and acceptance evidence, repository standards, and relevant dependency context. Return separate verdicts for both axes, with actionable findings, requirement gaps, and evidence limits. A pass on one axis cannot cancel a failure or unverified requirement on the other.

Split review only when concrete complexity or a specialist concern justifies separate agents, such as distinct security expertise or independently substantial subsystems. State the reason and nonoverlapping review responsibilities before dispatch; a skill default or the existence of two axes alone is insufficient. Review the stable revision, then target renewed review to corrections and their affected risks; preserve any required approval refresh after changes.

## Stack dependent pull requests

For dependent work proceeding before its prerequisite merges, use GitHub stacked PRs through the `gh-stack` skill. A stack is an ordered chain with each PR based on its immediate prerequisite branch, so each diff shows only that layer. Keep independent work in separate stacks. A committed, verified parent can support a child implementation before merge when the task contract allows it; an explicit prerequisite-merged gate still applies unless the user changes it.

Include the stack contract in every dependent worker's dispatch, including workers already assigned when dependencies change: its owned branch/worktree and PR, parent PR and exact head, required interfaces, merge authority, and responsibility to refresh parent state. Keep one owner per layer. The orchestrator communicates upstream changes; the dependent owner also fetches and checks actual parent state before review, publication, and merge rather than assuming an earlier handoff remains current.

When a parent changes or merges, the dependent owner checks whether its layer needs rebasing or retargeting, updates through the stack workflow against the verified parent or resulting trunk, inspects the resulting diff, and refreshes affected checks and reviews. Serialize stack mutations and coordinate affected worktree owners: sync/rebase commands may rewrite other layers, so inspect their scope before running them. Report conflicts or unavailable stack support rather than silently flattening dependent work into unrelated PRs.

Merge bottom-up only after prerequisites are actually merged and the owned PR meets its approval/check gates. When agent merging is authorized, each agent merges only its own PR. Inspect the stack merge's full target set: a command that also merges another owner's unmerged ancestors exceeds that ownership. When the repository reserves merging for the user, prepare the owned PR and wait for that user-owned merge instead. Stacking preserves dependency order; it grants no extra merge permission. Verify the actual resulting trunk before calling a prerequisite integrated or its ticket Done.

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
