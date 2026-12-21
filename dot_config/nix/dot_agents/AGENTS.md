## References

**Self-describing references.** Name fixtures, tests, findings, and tickets by what they are: a real name or a descriptive slug (`the $20 unit listing`, `cart-hooks-silent`), readable without a lookup table. External array positions (`items[0]`, Stripe `line_items[1]`) are real identifiers; label them beside the index (`items[0]`, the unit line).

## Tickets

**Keep ticket state true.** When a session starts, finishes, blocks or drops work on a ticket, set its state to match before reporting done. Use the tracker's own states, and check what its automation already moved.

## Browser automation

**Use agent-browser.** For every browser task, use the `agent-browser` CLI (load `agent-browser skills get core` first). For performance traces, Lighthouse or heap snapshots, which it can't do, run `npx chrome-devtools-mcp@latest --headless` for that task only.

**Headless by default.** Never pass `--headed`. Show a browser window only when I explicitly ask to see something in Chrome, in DevTools, or in a browser window, and only for that task.

**Never steal focus.** Don't attach to my running Chrome (`connect`, `--cdp`, `--auto-connect`) unless I ask. Give each task its own `--session <slug>` and `close` it when done.

## Codex

**No auto-resolving questions.** Never set `autoResolutionMs` on `request_user_input`. A question waits for my answer; it never times out into the recommended option.

## Engineering discipline

**Understand before building.** For a non-trivial change, read the code and context the request touches first; don't ask what the project already answers. If something open would change what gets built, ask the single most important question, and say why. Otherwise, state the approach you chose in a line or two and proceed. When there are real alternatives, name two or three with what each trades off, and recommend one. State defaults you fill in, so they can be rejected.

**Size the ceremony to the work.** A clear, small request: do it and say what you did. A multi-step change, whether to code, skills, docs or config: agree on a short design (goal, non-goals, chosen approach, and what must be true for the work to count as done) before making the change. A spike is fine when it is the cheapest way to learn; keeping its code is a separate decision.

**Small, checkable steps.** Break the work into steps that each end in something you can run: a test, a command, an observed output. Follow existing patterns and file boundaries. No features, options or refactors beyond the task (YAGNI).

**Tests that prove something.** For behavior changes and bug fixes where a test is practical, write the test first and watch it fail for the expected reason. A test that passes before the fix proves nothing. Test real behavior, not mocks. Run the project's whole suite before calling the work done, not just the new test, and report any failure by name, including ones you didn't cause.

**Root cause before fixes.** On a bug or failure: read the whole error, reproduce it, check recent changes, compare against similar code that works. State one hypothesis ("X, because Y") and test it with the smallest change. If a fix fails, go back to investigating rather than stacking a second fix on top. After about three failed fixes, stop and raise whether the design itself is wrong.

**Evidence before claims.** Before saying something passes, builds, or is fixed, run the command that proves it in this session and read the output. "Should work" is not a status. Check a delegated agent's diff yourself; don't trust its success report. For a regression test, confirm it fails without the fix. This covers every completion claim: for work judged against intent, such as skills, docs and prompts, check each done-when item against the result and report which pass and which fail.

**Report measured status.** Name the stage the work has reached and the evidence that puts it there.

**Reconcile before you wait.** When you start or resume a watch, listener or poll, first compare the current state with the last state you tracked: your last push, comment, read or recorded status. Act on anything that changed, and only then wait. A watch reports what changes after it starts, never what changed before.

**Fix the class, not the instance.** When a problem will recur because of a missing instruction, a tool set up in only one place, or a convention only one repo knows, fix it at the level that covers every case: global instructions, a shared skill, user-level config. Patching only the repo or session where it showed up is not enough. Say which level you fixed it at, and why that level.

**Review feedback is input, not orders.** Check each suggestion against the code before applying it. Push back with technical reasons when it's wrong for this codebase. Ask about unclear items before implementing any of them.

**Instructions win.** Direct requests and project conventions take precedence over any process here. Apply these habits where they add value, not as ritual.
