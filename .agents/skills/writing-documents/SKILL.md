---
name: writing-documents
description: The user's rules for documents other people will read, and for Korean documents. Use before writing or editing a report, a proposal, an issue, a pull request description, a review finding or a shared document.
---

# Documents for other readers

- **Only what a third party needs.** Leave out what means something only to
  the user or this machine, above all local branch and worktree names. When a
  local condition matters to the method, state it generically ("another
  program used 2 cores during these runs").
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
- **Proposals in short, literal sentences.** Write a proposal with the writing
  rules of Simplified Technical English (ASD-STE100): at most 25 words in a
  sentence, one topic in a paragraph, the active voice, and no metaphor or
  idiom. Use one word for one thing in the whole document, and define a term
  in one literal sentence where it first appears. Do not claim that the
  document conforms to the standard.
- **Figures in Mermaid, never ASCII.** Render every block with the Mermaid
  CLI (`npx -y @mermaid-js/mermaid-cli -i x.mmd -o x.svg`) and look at the
  result before handing it over. Keep it under about 780 by 600 pixels, so
  that GitHub shows it whole; split a larger one. Caption each figure and mark
  an invented example as invented.
- **Record a decision when it is reached**, in a dated decision section:
  the decision, its reason, and where it was carried out.
- **Findings, not the history of finding them.** No discarded runs, wrong
  first guesses or corrections made along the way. Name runs and cases by
  what they are, and put the evidence locators in a table at the end.

## Korean documents

- **Terms in English, sentences in Korean.** Keep identifiers and design
  terms untranslated (`answer`, not 답) apart from the ordinary verb. Write
  whole Korean sentences with a subject and particles, never a list of
  nouns.
- **Review findings** are framed as location, problem, evidence and fix,
  the fix labeled [지금 수정], [저자와 결정] or [변경 불필요]. An invented
  example is marked 가상의 예.
