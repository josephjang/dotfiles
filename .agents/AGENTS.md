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

## Skills to read first

Each line gives the moment, the core of the rule, and the skill with the rest.

- **Before creating or editing a pull request:** follow the format the
  repository defines. Where it leaves that open, use three sections,
  Motivation, Modifications and Result, with any Jira key at the end of the
  title. Read the `pull-request` skill.
- **Before writing or editing a document others will read** (a report, a
  proposal, an issue, a PR description): leave out what means something only
  to the user or this machine. In Korean, keep terms in English and write
  whole Korean sentences. Read the `writing-documents` skill.
