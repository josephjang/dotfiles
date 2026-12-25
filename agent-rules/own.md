# My rules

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
