---
name: pull-request
description: The user's format for a pull request title and description, and when a pull request is a draft. Use before creating a pull request or editing its title or description, in any repository.
---

# Pull requests

**The repository's format comes first.** Where the repository defines one (a PR
template, a contribution guide, its agent instructions), follow it for the
title and the description. The format below fills in what it leaves open.

**Open it ready, not as a draft**, unless the user asks for a draft. Say in the
description what is still pending. When the work that a draft waits for is done,
mark it ready in the same step.

**Title:** imperative mood, what the PR does rather than how. A Jira key goes at
the very end in parentheses, `docs: Describe the change (ABC-123)`. When
updating a PR, keep its title unless it is wrong, vague or outgrown: a new
title breaks reviewers' email threads.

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
