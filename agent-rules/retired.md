# Retired rules

Rules taken out of `.agents/AGENTS.md` and the skills beside it because agents
seem to follow them without being told. No agent loads this file. Each rule
stays here on trial until its review date:

- **Bring it back** to where it was as soon as an agent does what the rule was
  there to prevent.
- **Delete it** from this file on the review date if that has not happened. If
  the situation hardly came up, set a later date instead: silence is then no
  evidence.

An entry has the rule in its last wording, the date and reason it was retired,
what brings it back, and the review date.

## Force-push with a pinned lease

> **After rewriting a pushed commit**, push with
> `--force-with-lease=<branch>:<the remote commit you rewrote>`, never plain
> `--force`. If the remote has commits you don't have, stop and report.

- **Retired:** 2026-12-25. In the session logs of one machine (November and
  December 2026, almost all before the rule was installed), Claude and Codex
  never used plain `--force`. They used a lease 7 times, 5 of them pinned to a
  commit. The sample is small.
- **Bring it back if:** an agent uses plain `--force`, or a force-push
  overwrites a commit it had not seen.
- **Review:** 2027-03-25. Count the force-pushes in the session logs since the
  rule was retired.

## Length of a pull request title

> **Title:** under 70 characters.

- **Retired:** 2026-12-25, from the `pull-request` skill. Of 75 titles in the
  session logs of one machine (November and December 2026), 6 were longer than
  70 characters.
- **Bring it back if:** long titles become common, or a title is cut off where
  reviewers read it.
- **Review:** 2027-03-25. Count the titles over 70 characters since the rule
  was retired.
