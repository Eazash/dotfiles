## Output style

Follow the `adhd-output` skill for every response: read `~/.agents/skills/adhd-output/SKILL.md` at session start unless its rules are already in context.

## References

**Self-describing references.** Name fixtures, tests, findings, and tickets by what they are: a real name or a descriptive slug (`the $20 unit listing`, `cart-hooks-silent`), readable without a lookup table. External array positions (`items[0]`, Stripe `line_items[1]`) are real identifiers; label them beside the index (`items[0]`, the unit line).

## Chrome DevTools MCP

**Headless by default.** Use the headless Chrome server for every browser task. Launch a visible Chrome window only when I explicitly ask to see something in Chrome, in DevTools, or in a browser window, and only for that task.

**Never steal focus.** Browser tool calls must not bring Chrome or a tab to the front. Reuse the already-selected tab with `navigate_page`; when a new tab is unavoidable, call `new_page` with `background: true`; never pass `bringToFront: true` to `select_page`. Screenshots and snapshots do not need a foreground tab.

## Codex

**No auto-resolving questions.** Never set `autoResolutionMs` on `request_user_input`. A question waits for my answer; it never times out into the recommended option.

## Migrations and delegation

For code review, broad migrations, or delegated implementation, read `~/.config/nix/.agents/orchestration.md` before selecting reviewers, choosing slices, or assigning workers, and when handling follow-up feedback. Its reviewer-count policy takes precedence over the `code-review` skill’s parallel-reviewer default.
