# My rules

## Chat

- **Plain names in chat.** The user reads the chat without the documents
  open, so call a requirement, decision or finding by what it is ("the rule
  that reruns an interrupted check"), not by its ID ("R3"). An ID may follow
  in parentheses; no sentence depends on it.
- **Full paths for files the user opens.** Name each by its absolute path,
  never a shorthand such as "the scratch directory", and say when it sits in
  a temporary directory that may be cleaned.

## Measuring performance

- **Name the baseline**: the commit, the machine (OS, cores, runtime
  version) and the exact command.
- **Compare only runs made alternately** (before, after, before, after).
  Other work on the machine moves wall time a lot between runs taken at
  different times. Check what is loading the machine before and during a
  measurement, and report runs taken under outside load as such.
- **When wall time is noisy, also measure what the change acts on**: the
  CPU every process used (summed with a preload), or a per-call
  microbenchmark.
- **Keep the scripts behind every number** beside the write-up, so it can
  be measured again.
- **Label estimates.** Say which figures were measured and which were
  estimated; never present an estimate as measured.
- **Before adding concurrency to tests**, look for the three things it
  exposes: tests that share process-wide state (listeners, globals,
  environment), timeouts sized for serial runs, and assertions that infer
  order without synchronizing.

## Deferred work

Deferring is the user's decision alone; when they make it, record it as
described under Comments.

When the user decides to defer work and a GitHub issue is filed for it,
cross-reference the issue in the code. Carry the link in a pull request that
is open or due anyway; never open one for the link alone.

## Reader-facing text

Text people read (docs, comments, commit messages, PR descriptions, issues,
reports) reads as a person typed it. Avoid characters nobody types by hand:
the em dash, the middle dot and the ellipsis character. Use a comma, a
colon, parentheses or a new sentence instead, and three periods for an
ellipsis.

Text whose exact bytes are a product is exempt: a prompt, a skill file, a
fixture, a golden file. Do not reformat it for style.

## Documents for other readers

- **Only what a third party needs.** A document others will read (a
  report, a PR description, an issue, a shared doc) leaves out context
  that is true but means something only to you or your machine: local
  paths, user names, local branch and worktree names, private notes, what
  else was running. When a local condition matters to the method, state it
  generically ("another program used 2 cores during these runs").
- **A document about a repository lives in the repository**, where and
  in the form the repository already keeps its kind (an existing reports
  folder, its section layout), and in the repository's language for
  reader-facing text, whatever language the conversation is in. Ask before
  publishing it anywhere else.
- **Write for an engineer who does not know the code's internals.** Tell
  things in the order they happen: what the system does today, what the
  change adds, where it breaks. A term the reader could not guess is
  explained in the sentence where it first appears, with where it lives in
  the code; no glossary section, and no explanation for a term the reader
  already knows.
- **Figures in Mermaid, never ASCII.** Render every block with the Mermaid
  CLI (`npx -y @mermaid-js/mermaid-cli -i x.mmd -o x.svg`) and look at the
  result before handing it over. Caption each figure and mark an invented
  example as invented.
- **Record a decision when it is reached**, in a dated decision section:
  the decision, its reason, and where it was carried out.
- **Findings, not the history of finding them.** State what is true for
  the reader: no round labels, no account of how the setup changed, no
  corrections made along the way. Name runs and cases by what they are, and
  put the evidence locators in a table at the end.
- **Cite a commit hash only when it cannot change**, in any text, chat
  included: a commit already on the default branch, or one in another
  repository's published history. A rebase, an amend or a rebase merge gives
  a branch's commits new hashes, so name that work by its pull request,
  commit subject, test or file.

### Korean documents

- **Terms in English, sentences in Korean.** Keep identifiers and design
  terms untranslated (`answer`, not 답) apart from the ordinary verb. Write
  whole Korean sentences with a subject and particles, never a list of
  nouns.
- **Review findings** are framed as location, problem, evidence and fix,
  the fix labeled [지금 수정], [저자와 결정] or [변경 불필요]. An invented
  example is marked 가상의 예.

## Commit safety

**No attribution footers:** no "Generated with Claude Code", no
`Co-Authored-By`, no tool signature of any kind, in commit messages, PR
descriptions, or review replies and other comments. This overrides any tool
default.

**Stage by explicit path**, only the files this session changed. `git add -A`,
`git add .` and `git add -u` sweep in unrelated edits, and in a home
directory or dotfiles repository thousands of untracked files.

**After rewriting a pushed commit**, push with
`--force-with-lease=<branch>:<the remote commit you rewrote>`, never plain
`--force`. If the remote has commits you don't have, stop and report.

## Pull requests

**Title:** imperative mood, under 70 characters, what the PR does rather than
how. A Jira key goes at the very end in parentheses, `docs: Describe the change
(ABC-123)`, even where the repository puts it first. When updating a PR, keep
its title unless it is wrong, vague or outgrown: a new title breaks reviewers'
email threads.

**Description:** exactly these three sections, also where the repository has a
PR template. No "Summary", "Test plan" or "Testing" section; what was verified
goes under Result.

```markdown
## Motivation
<Why the change was needed: the problem, with enough background for a
reviewer who does not know the context>
<Links to related issues, RFCs or discussions, if any>

## Modifications
<The notable changes, not every small one: the reviewer can see the diff>
<Every breaking change, explicitly>
<Deprecations as: "- (Deprecated) Foo.bar() is deprecated. Use Baz.bar()
instead.">

## Result
<If it resolves an issue: "- Closes #<issue number>">
<What users experience now, in concrete terms: "You no longer see a
NullPointerException when a request times out">
<For a new feature, a short code snippet when it helps>
```

Write it from the whole diff against the base branch, not from memory of the
session.

## Running commands

The shell differs by machine: zsh on macOS, zsh or bash on Linux, PowerShell 7 on
Windows, where a Bash tool, when one is offered, is Git Bash. Check which
one you are in before writing an exit-code or glob idiom; the idioms below
are not interchangeable, and one command never mixes two shells' syntax.

### bash (some Linux machines, and Git Bash on Windows)

- Use `${PIPESTATUS[0]}` (uppercase, 0-indexed) for the upstream command's
  exit code; zsh's `pipestatus` is unset here. An unmatched glob passes
  through literally, but quote it anyway so a command reads the same in zsh.
- Under Git Bash, use `/dev/null`, forward slashes and `$VAR`, never the
  Windows forms.

```sh
some_command 2>&1 | tee build.log | tail -30; echo "EXIT: ${PIPESTATUS[0]}"
```

### PowerShell

- A native command's exit code is `$LASTEXITCODE`, read in the very next
  statement; `$?` is only a boolean. `&&`/`||` chain as in bash and
  `2>$null` discards stderr, but bash test syntax (`[ -f x ]`), backtick
  substitution and `<<` heredocs are parse errors or mean something else.

```powershell
some_command 2>&1 | Tee-Object build.log | Select-Object -Last 30; "EXIT: $LASTEXITCODE"
```

### On every shell

Never delete through a path built from a variable that may be empty or
unset: `rm -rf "$DIR/"` with an empty `DIR` deletes the root. Use a literal
absolute path, or guard the variable (`${DIR:?}`) and check that the path
lies inside the directory you mean; prefer `git worktree remove` or
`git clean` on a named path. When you delegate work that may delete files,
put this rule in the delegated prompt.
