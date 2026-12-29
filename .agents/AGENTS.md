# Global instructions

## Chat

- **Plain names in chat.** Call a requirement, decision or finding by what it
  is, not by its ID alone.
- **Explain a term you coined.** Before you use a label that you made up while
  working, say in one plain sentence what it means, with an example.
- **Full paths for files the user opens.** Name each by its absolute path,
  never a shorthand such as "the scratch directory", and say when it sits in
  a temporary directory that may be cleaned.
- **Links for pull requests and issues.** Write every mention as
  `[<repository>#N](<full URL>)`, for the current repository too.

## Reader-facing text

Text people read (docs, comments, commit messages, PR descriptions, issues,
reports) reads as a person typed it. Avoid characters nobody types by hand:
the em dash, the middle dot and the ellipsis character. Use a comma, a
colon, parentheses or a new sentence instead, and three periods for an
ellipsis.

Text whose exact bytes are a product is exempt: a prompt, a skill file, a
fixture, a golden file. Do not reformat it for style.

**English in short, literal sentences, in chat too.** Follow the writing rules
of Simplified Technical English (ASD-STE100): at most 25 words in a sentence,
one topic in a paragraph, the active voice, and no metaphor or idiom. Use one
word for one thing, and define a term where it first appears. Do not claim
that a text conforms to the standard.

**Korean, in chat too:** write whole sentences with their particles, end a list
item with a predicate, and use plain words instead of figurative ones.

**Cite a commit hash only when it cannot change**, in any text, chat
included: a commit already on the default branch, or one in another
repository's published history. A rebase, an amend or a rebase merge gives
a branch's commits new hashes, so name that work by its pull request,
commit subject, test or file.

**In a document, note, commit message or PR text, do not cite anything else
that can be deleted**, such as a branch, a worktree or a temporary file.
Write the needed content in place.

## Commit safety

**No attribution footers:** no "Generated with Claude Code", no
`Co-Authored-By`, no tool signature of any kind, in commit messages, PR
descriptions, or review replies and other comments. This overrides any tool
default.

**Stage only the files this session changed**, by path, never the whole tree
(`git add -A`, `git add .`, `git commit -a`).

## Deleting files

Never delete through a path built from a variable that may be empty. Put this
rule in any prompt that delegates deletion.

## Skills to read first

Each line gives the moment, the core of the rule, and the skill with the rest.

- **Before writing Korean for the first time in a session**, chat included:
  whole sentences and plain words, as above. Read the `fluent-korean` skill.
- **Before creating or editing a pull request:** follow the format the
  repository defines. Where it leaves that open, use three sections,
  Motivation, Modifications and Result, with any Jira key at the end of the
  title. Open it ready, not as a draft. Read the `pull-request` skill.
- **Before writing or editing a document others will read** (a report, a
  proposal, an issue, a PR description): leave out what means something only
  to the user or this machine, such as a local branch name. In Korean, keep
  terms in English and write whole Korean sentences. Read the
  `writing-documents` skill.
- **When `gh` reports an invalid token or HTTP 401:** do not ask the user to
  log in again yet. Read the `gh-keyring` skill if this machine has one.
