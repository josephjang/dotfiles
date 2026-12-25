# Global instructions

## Chat

- **Plain names in chat.** The user reads the chat without the documents
  open, so call a requirement, decision or finding by what it is ("the rule
  that reruns an interrupted check"), not by its ID ("R3"). An ID may follow
  in parentheses; no sentence depends on it.
- **Full paths for files the user opens.** Name each by its absolute path,
  never a shorthand such as "the scratch directory", and say when it sits in
  a temporary directory that may be cleaned.

## Reader-facing text

Text people read (docs, comments, commit messages, PR descriptions, issues,
reports) reads as a person typed it. Avoid characters nobody types by hand:
the em dash, the middle dot and the ellipsis character. Use a comma, a
colon, parentheses or a new sentence instead, and three periods for an
ellipsis.

Text whose exact bytes are a product is exempt: a prompt, a skill file, a
fixture, a golden file. Do not reformat it for style.

**Cite a commit hash only when it cannot change**, in any text, chat
included: a commit already on the default branch, or one in another
repository's published history. A rebase, an amend or a rebase merge gives
a branch's commits new hashes, so name that work by its pull request,
commit subject, test or file.

## Commit safety

**No attribution footers:** no "Generated with Claude Code", no
`Co-Authored-By`, no tool signature of any kind, in commit messages, PR
descriptions, or review replies and other comments. This overrides any tool
default.

**Stage only the files this session changed**, by path, never the whole tree
(`git add -A`, `git add .`, `git commit -a`).

## Deleting files

Never delete through a path built from a variable that may be empty or
unset: `rm -rf "$DIR/"` with an empty `DIR` deletes the root. Use a literal
absolute path, or guard the variable (`${DIR:?}`) and check that the path
lies inside the directory you mean; prefer `git worktree remove` or
`git clean` on a named path. When you delegate work that may delete files,
put this rule in the delegated prompt.

## Pull requests

**The repository's format comes first.** Where the repository defines one (a PR
template, a contribution guide, its agent instructions), follow it for the
title and the description. The format below fills in what it leaves open.

**Title:** imperative mood, under 70 characters, what the PR does rather than
how. A Jira key goes at the very end in parentheses, `docs: Describe the change
(ABC-123)`. When updating a PR, keep its title unless it is wrong, vague or
outgrown: a new title breaks reviewers' email threads.

**Description:** exactly these three sections. No "Summary", "Test plan" or
"Testing" section; what was verified goes under Result.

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
