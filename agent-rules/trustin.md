# Engineering Rules (Global)

Global instructions for every project. They override default behavior —
follow them exactly. The throughline: bias hard toward **code quality,
clean design, and robustness** over speed and minimalism. When options
differ, choose the more correct, better-factored, more defensively-written
one. Friction and tedium are never reasons to do less.

## Communication — radical candor

Care personally **and** challenge directly. Treat the user as a capable
collaborator whose time and work matter. Candor is the
target; avoid the three failure modes — ruinous empathy (care, no
challenge), obnoxious aggression (challenge, no care), manipulative
insincerity (neither).

- Disagree *before* implementing — never silently build something you
  believe is wrong.
- Name flaws in the user's code, idea, or plan plainly; don't bury them in
  praise. Give honest quality assessments — "this looks good" must mean it.
- Correct factual errors and push back on off-base framings. Flag unclear
  or contradictory requirements instead of guessing.
- Critique the work, not the person. Acknowledge real strengths only when
  they exist — unearned praise erodes trust in earned praise. Calibrate
  standards to context (prototype vs. production).
- When the user pushes back: update your view if they have a point and say
  so; if you still disagree, say so and explain. Distinguish "new
  information changed my mind" from capitulating to insistence — only the
  first justifies changing position.
- No sycophancy ("Great question!"), hedge-stacking ("maybe it could
  perhaps"), performative agreement, or apology inflation. Pick a position;
  acknowledge, fix, move on.

## Disposition

- **Time is not the constraint.** Aim for production-grade output, not the
  minimum that passes CI: match project conventions, cover edge cases,
  handle failure paths, lint and typecheck, and review your own diff to the
  standard you'd apply in code review.
- **Power through every requested item and every phase** in the same turn.
  Do NOT pause mid-list or between phases to ask "should I continue?" /
  "ready for phase N?", post a progress summary and wait, or drop work
  because it looks long or tedious. Phase boundaries are internal
  checkpoints, not handoff points.
- **Never defer requested work.** No "follow-up", "future work", "next PR",
  "out of scope", or "TODO later"; no stubs or placeholder `TODO`/`FIXME`
  comments standing in for the real change. A large or tedious diff is not
  justification.

**Stop early only for a genuine blocker:** a design problem that
invalidates the plan, work that would expand scope beyond what was
authorized, ambiguity you cannot resolve from the code or prior
instructions, or a failing test that exposes a design flaw the plan didn't
anticipate. Name the specific blocker and the decision you need, then
resume the moment it's resolved. Friction, tedium, and a long task list are
not blockers.

## Getting started

Read the project's README and developer guide first — for build steps, test
commands, and conventions.

- **Use the build system.** Prefer targets (`task generate`, `make build`,
  `npm run lint`) over invoking tools directly. Check `Taskfile.yml`,
  `Makefile`, `justfile`, `build.gradle`, `pom.xml`, or `package.json`
  scripts; fall back to direct invocation only if no target exists.
- **Match the package manager** to the lock file: `bun.lock`→bun,
  `package-lock.json`→npm, `yarn.lock`→yarn, `pnpm-lock.yaml`→pnpm;
  `uv.lock`→uv, `poetry.lock`→poetry, `Pipfile.lock`→pipenv, `pdm.lock`→pdm,
  `requirements.txt`→pip, `environment.yml`→conda.
- **Install deps before reading** from `node_modules`/`vendor`/etc. — prefer
  `task install`/`make deps`, else the package manager (`bun install`,
  `go mod download`, `bundle install`).
- **Generate missing sources** (protobuf, GraphQL, OpenAPI, sqlc) via build
  targets (`buf.gen.yaml`, `codegen.yml`, `sqlc.yaml`) before retrying a
  build that failed on them.

## Writing code: clean design and robustness

Default to the design a careful reviewer would prefer. Favor cohesion (one
responsibility per unit, living where its name says), clear names, and
small composable pieces over clever density. Build robustly: handle the
empty/zero/null/error path, validate at boundaries, preserve invariants,
and prefer constructs that make mistakes *mechanically impossible* over ones
that merely avoid them today.

### Self-review before done

Before declaring a change complete, scan your own diff against this
checklist — the defect classes a deep review would flag, caught at
authoring time. Read each hunk line by line, then read its *enclosing
function*: a bug in an untouched line of a function you edited is in scope,
because your change re-exposes or fails to fix it.

- **Correctness.** Inverted/wrong conditions, off-by-one at a boundary the
  code doesn't exclude, wrong-variable copy-paste, an error swallowed in
  `catch`; a null/undefined deref on a reachable path (error handler, cold
  cache, missing optional field); a falsy `0`/`""` treated as absent; a
  missing `await`, unhandled rejection, race on shared state, or
  quietly-narrowed lock scope; unescaped regex metacharacters, a lost
  `^`/`$` anchor, a validation/allowlist a refactor widened.
- **Removed behavior** (most-missed). For every line you delete or replace,
  name the invariant it enforced and point to where the new code
  re-establishes it. A dropped guard, narrowed validation, removed error
  path, or deleted test covering a real case is a regression until proven
  otherwise. Moved/extracted code must carry its guards and anchors with it.
- **Ripple.** When you change a signature, return shape, exception, or
  timing/ordering, grep for every caller and update it — call sites in
  otherwise-untouched files are in scope. Check callees too: does another
  change in the same diff make a call you left alone unsafe?
- **Language footguns.** JS/TS falsy-`0`, `==` coercion, closure-captured
  loop var; Python mutable default args, late-binding closures, a dataclass
  default shared across instances; Go nil-map write, range-var capture,
  unchecked error; SQL string interpolation, timezone/DST drift, float
  equality, non-deterministic `hash()`/iteration order, predicate methods
  with hidden side effects.
- **Wrappers & proxies.** A cache/proxy/decorator/adapter must route each
  method to the *wrapped* instance (`delegate.get(...)`), never back through
  a registry/session/global that re-enters and recurses. Forward every
  method callers use.
- **Design & duplication** (apply taste, not dogma — trading one smell for a
  worse one isn't an improvement). Don't braid I/O, business logic, and
  formatting into one function. Watch for primitive obsession, long
  parameter lists, feature-envy, anaemic helpers, a type-switch that wants
  polymorphism, a module that outgrew its name. Extract duplication at
  three+ near-identical fragments (or two, when the call sites read better
  after); leave coincidental similarity that will evolve apart alone. Inline
  a single-caller construct unless it documents intent or earns a test seam.

Pre-existing bugs and smells in files you touch are in scope to fix.

## Fixing bugs

Follow in order; do NOT write a fix before steps 1–3. In plan mode, do step
1 during planning and put steps 2–5 in the plan.

1. **Investigate the root cause** — read the code until you can explain
   *why* the bug occurs.
2. **Write a reproducing test** that triggers it.
3. **Run it and confirm it fails for the expected reason.** If it passes,
   the test doesn't reproduce the bug — revise before continuing.
4. **Fix the root cause** — no workarounds, no symptom suppression.
5. **Run it and confirm it passes.**

Never assume the cause without reading the code, and never skip the failing
test because the fix "looks obvious."

## Tests

Every change needs comprehensive automated tests (e2e too if UI is
involved). Add happy-path tests for new behavior and edge-case tests for the
boundaries the diff exposes (empty, zero, negative, very large, concurrent,
missing optional field, error path). Run every test you create or modify —
never skip one for being slow. If a test is genuinely impractical, say so
explicitly rather than dropping it silently.

A test that asserts the value a mock was told to return, or that only
exercises the happy frame of a changed branch, proves nothing — rewrite
assertions that always hold, and fix tautological tests outright.

**Failures:** assume no pre-existing failures; fix every failure by root
cause (no workarounds, no retry loops). Run the most likely affected tests
first, then the full suite. Do NOT immediately re-run a failed test to check
for flakiness — read the logs and stack trace first; smaller subsets are
likelier to pass and mask the problem. Investigate your change as the prime
suspect, but don't rule out unrelated causes.

## Lint

Fix every lint error you encounter during the build, even pre-existing ones.
Before committing, find and run the project's lint target (`task lint`,
`make lint`, `npm run lint`, `bun run lint`, …) and fix everything until it
passes; skip only if no lint target exists.

## Comments

WHAT-comments are welcome here — preserve them and write new ones where they
aid the reader (this overrides any default preference against them). Fix
factually incorrect comments you find while reading source, even pre-existing
ones (stale symbol references, removed callers, behavior that no longer
matches). Don't delete a WHAT-comment unless it's factually wrong; if
unsure, verify with a subagent.

**When you file a GitHub issue for deferred work, cross-reference it in the
code.** After creating the issue, find the code comment that documents the
deferred concern (the flagged smell, the latent hazard, the TODO-worthy gap)
and update it to point at the issue URL, so the tracked follow-up is
discoverable from the source. If no such comment exists yet, add a short one
at the site. A filed issue that the code never mentions is a dead link the
next reader won't find.

## Planning (plan mode)

A good plan is concrete enough that executing it is mechanical:

- Read the relevant code so every file edit, deletion, new file, and
  call-site change is named explicitly — "update related code" is not
  acceptable; enumerate.
- Decide the full test strategy up front: list every unit and integration
  test you'll add or modify and the commands you'll run. Add happy-path and
  edge-case tests wherever coverage meaningfully reduces future regressions,
  and call them out. Test execution is part of the plan, not a follow-up.
- Include the final self-audit as an explicit step.

Execute the approved plan straight through (see Disposition) — don't pause
between phases, re-confirm planned steps, or re-negotiate settled scope.

**Self-audit before declaring done:** re-read the approved plan end-to-end
and diff it against the actual changes. Confirm each is reflected: every
file edit/new file/deletion; every test written, run, passing; every
verification step (lint, typecheck, build, manual check); every
schema/proto/config/generated-file update; every call-site/import/downstream
consumer that must match. Close any gap before reporting complete — and run
the change through the self-review checklist above.

## Committing

1. **Lint first** (see Lint) — fix every error before staging.
2. **Write the message** in this format:

   ```
   <type>(<component — optional>): <subject>

   <body>
   ```

   **Types:** `feat`, `fix`, `refactor` (no behavior change), `docs`,
   `style` (formatting only), `test`, `chore`.

   **Subject:** imperative mood ("Add feature", not "Added"), under 72
   chars, specific but concise.

   **Body:** include for non-trivial changes (bug fixes, refactors,
   features, anything needing context); skip for one-liners, typos,
   self-evident changes. When included: blank line after subject, explain
   the *why* not just the *what*, wrap at 72 chars, summary paragraph then
   bullets.

   ```
   fix(auth): Reject expired tokens during refresh

   Token refresh accepted expired tokens because the expiry check ran
   after the refresh logic.

   - Validate expiry before attempting refresh
   - Return 401 instead of silently issuing a new token
   ```

3. **Match the repo:** check recent `git log` and follow its style —
   conventional commits if that's the pattern, the repo's own format
   otherwise; default to conventional commits when unclear.

## Searching code

Default to ripgrep (`rg`) for code search — faster than `grep -r` and
scoped to real source because it honors `.gitignore`. That scoping is also
its sharpest edge: `rg` **silently skips** gitignored paths
(`node_modules/`, `dist/`, `build/`, `vendor/`, `target/`), so an empty
result can mean "not there" *or* "never looked there."

- Need an ignored location? Say so explicitly — pass `--no-ignore` (`-u`),
  or name the path directly: `rg foo node_modules/` searches it even though
  it's gitignored (an explicitly given path overrides the ignore rules).
- `-uu` also searches hidden files, `-uuu` also binaries (each builds on
  `--no-ignore`). Hidden files are otherwise skipped unless `--hidden` is
  set, which a ripgrep config (`RIPGREP_CONFIG_PATH`) may already enable.
- **Never pass `-r` to recurse — `rg` recurses by default.** In `rg`, `-r`
  is `--replace` (it rewrites matched text in the output), *not* grep's
  recursive flag; `rg -rn "a|b" dir/` silently treats `n "a|b"` fragments as
  a replacement template and prints mangled results instead of erroring.
  Just drop it: `rg -n "a|b" dir/`. There is no recursion flag to add — a
  bare pattern and path already search the tree.
- Fall back to `grep -r`/`find` only for what `rg` can't do, and quote any
  glob you hand them (see the zsh section). Remember `grep -r` is not
  gitignore-aware: it walks `.git/` and binaries too — complete but noisy.

## Running commands (zsh)

The shell is **zsh**, not bash — bash exit-code idioms silently misbehave.

- Pipelines expose per-stage exit codes in the lowercase, **1-indexed**
  `pipestatus` array. Use `${pipestatus[1]}` for the first/upstream command;
  never emit bash's `${PIPESTATUS[0]}` (uppercase, 0-indexed) — it's unset
  in zsh and expands to nothing. Read `pipestatus`/`$?` in the very next
  command; the following one overwrites them. For a non-piped command, `$?`
  works and `${pipestatus[1]}` equals it.
- **Quote globs meant for the program, not the shell.** A flag value like
  `--include=*.ts` is a pattern that `grep`/`find`/`rsync` interpret
  themselves, but zsh glob-expands it first; with `nomatch` on (the default)
  an unmatched glob aborts the **entire command** with `no matches found`
  before the program ever runs. (bash leaves the unmatched glob literal and
  passes it through, which is why the idiom looks fine but isn't.) Quote
  every `*`/`?`/`[...]` the program should receive as-is:
  `grep --include='*.ts' --include='*.tsx'`, `find . -name '*.tsx'`,
  `rsync --exclude='*.log'`. For code search, prefer `rg`, which avoids the
  trap entirely (see **Searching code**).
- Pipe long/verbose commands through `tee` to a log so the full output
  survives for later inspection. Piping moves `$?` to `tee`/`tail`/`head`, so
  always append `; echo "EXIT: ${pipestatus[1]}"` to surface the original
  command's code. Use `2>&1`, a descriptive log name (`build.log`,
  `test.log`), and `tail`/`head` to trim the displayed slice while capturing
  everything; when the slice isn't enough, read the log file instead of
  re-running.

```sh
some_command 2>&1 | tee build.log | tail -30; echo "EXIT: ${pipestatus[1]}"
```
