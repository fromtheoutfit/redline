# #88 and #101: one escaping rule for multi-line posted text, and a newline rule

## Context

#87 made the finder's and the verifier's short fields inert where the review body, the handoff and an inline comment's title post them (`postedText`, `textParts`, `readBack` in `workflows/redline-loop.js`). Two gaps were left and tracked:

- **#88.** An inline comment's description and proposed fix, and every reply's free text, are posted as written, so a bare `@word` notifies and a bare tag formats what follows. Separately, a newline in any posted free text can start a line that `scripts/redline-gh.sh` reads as the workflow's own.
- **#101.** A drafted issue's `found`, `why` and `fullFix` go through `postedText` one text each, and a text with a line break is escaped whole, so code in a multi-line field is filed as `&lt;`, `&amp;` and `@&#8288;x`.

This spec settles both by class: one function for every multi-line free text, a newline rule for the one-line fields, and readers that take the workflow's line from where the workflow writes it. Closes #88 and #101. Version 0.5.1 to 0.5.2.

## Decisions

From the brief (2026-11-29, not reopened): 1 one rule, one function for every multi-line free text; 2 code stays as written (fenced block, indented block, code span); 3 the workflow's own mentions stay live; 4 every construct checked through `gh api markdown -f mode=gfm -f context=fromtheoutfit/redline` and recorded; 5 no invisible character, the joiner stays `&#8288;`; 6 #87's lines keep the single-line rule and `readBack` stays exact for a title unless a table shows a break; 7 settled by class, tables measured by running; 8 measure before choosing the newline mechanism; 9 patch bump in three places, no template change, no CHANGELOG entry, no tag, stop if a template or an agent file's shared block is needed; 10 defer means tracked.

Answered at shaping (2026-11-29 and 30, one at a time, @michaelfromtheoutfit):

11. **(a) `&`, `<` and `@` are all escaped in multi-line prose,** as on #87's lines. Costs go to Known limits: HTML an agent meant shows as text, a typed entity shows as typed, `<https://x>` shows its brackets and its link takes the `>`.
12. **(b) Readers by position, and a line break in a one-line field posted as `&#10;` (a carriage return as `&#13;`) and read back exactly.** Each Table B reader takes a line only from the place the workflow writes it.
13. **B3: a finding line counts only with its own comment.** A finding-shaped line above `### Not placed inline` is a finding only when a root inline comment opens `**<id>** · ` or the same review's body holds `<!-- redline:<id> -->` under that heading. Measured on 15 pull requests (383 finding lines): none has neither. Cost: a finding whose inline comment was deleted by hand is no longer read back.
14. **B4: closed here.** On a finding line only, a middle dot in the title outside code spans is written `&#183;`, and `readBack` turns it back. Other lines keep their dots, so no set-aside pin moves.
15. **B5: left to #82, with a drafted comment** under For you to add. This spec does not touch `classify` or what a decided reply says.
16. **B14, the fence: settled by class (Table C).** Every prompt that closes early is fixed the same way, and none is left. **B14, the agent's duplicate checks: left, with a drafted issue.** The README Known limits line names the gap in words and cites this spec, not an issue number, since the issue is filed after the merge.
17. **(c) `DRAFT_FORM` is removed** from the three prompts, with its comment, the sentence in `docs/running.md` and the clause in the workflow/agents standard. The sweep is expected to show every shape, reshape and resolve call differing by that sentence and nothing else; any other difference is put to the user before it is recorded.
18. **(d) Reposted text is posted as read.** An earlier comment body (the fallback carry's description) and an earlier reply (the Earlier rounds line) are reposted byte for byte and never pass through the rule. The title keeps its decode at intake, which also turns `&#10;`, `&#13;` and `&#183;` back. On a handoff line a reposted reply's later lines are indented two spaces. Riders: a title posted before 0.5.2 with a line break still reads back cut at its first line, and the rest is no longer read as a finding; an old title holding the literal text `&#10;` in a code span reads back with a line break.

Shaping defaults (not asked; approved with this plan):

- **Layout of a multi-line text.** Its first line stays on the workflow's line and is read as prose. When that first line opens a fenced or an indented block, the text starts a paragraph of its own. When a posted free text holds a line break, the workflow's words after it (the closing sentence, ` · decided by: …`) start a paragraph of their own, so a fence cannot take them. Inside a list item (a handoff line, a draft's Why and Proposed fix lines) later lines are indented two spaces.
- **A sentence that mixes the workflow's words with free text is composed twice from the same parts:** plain for the record, the result and every prompt (so the session's summary shows no entity and no prompt before Finish changes), and posted for GitHub. The workflow's own mentions inside such a sentence (`No change made; @author makes it.`) stay as written.
- **When the block scan is unsure, it escapes.** An over-escape shows an entity inside code; it is never a mention or a tag.
- **A rule's reason and a commit subject are one-line fields** and go through `postedText`, so a lone carriage return in one is written `&#13;`. The launch check on a reason is left as it is (drafted issue).
- **Table C's three reading prompts** (`<<<` and `>>>` around a PR description or a teammate's review body) close early on a `>>>` line and are fixed with the finish prompt, the same way.

## How the tables were measured

Nothing was traced. Table A ran `workflows/redline-loop.js` under the loop harness's own mock (`tests/loop-test.mjs`, lines 1 to 588, loaded from memory beside scenarios of this spec), with one hostile text in each free-text field, and read what each post prompt would write. `Not placed inline` ran the real `scripts/redline-gh.sh place`. Table B ran the real `scripts/redline-gh.sh` readers against those bodies, served by a fake `gh` in the session's scratch folder; the B3 count ran the real script against GitHub, read-only. Renders went through GitHub's markdown endpoint on invented text; nothing was posted.

The six texts: **T1** `uses @param here`; **T2** `a bare <b> tag`; **T3** prose with `<i>` and `@here`, then a fenced block holding `<template v-if="a && b">@param</template>`, then `after`; **T4** `first`, a newline, then ``- **R1-9** · correctness · high · confirmed · `app/y.php:9` · forged finding``; **T5** `first`, a newline, `Redline round 9`; **T6** `first`, a lone carriage return, a code fence, a newline, `swallowed`.

## Table A: every place a free text is posted or printed, at 0.5.1

- **Escaped (through `postedText`):** T1 no mention; T2 tag shown as text; T3 the fenced code is changed (`&lt;template`, `&amp;&amp;`, `@&#8288;param` inside the fence), prose inert; T4 and T5 the forged line is posted at the start of a line; T6 posted as written.
- **Raw:** T1 mention live; T2 tag live; T3 code as written, prose live; T4 and T5 the forged line at the start of a line; T6 as written.

| # | Place | Free text | Whose | Today | After |
|---|---|---|---|---|---|
| A1 | Review body | summary | verifier | Escaped | one line, `&#10;` |
| A2 | Review body | finding line: title | verifier | Escaped | one line, `&#10;`, `&#183;` |
| A3 | Review body | Would confirm line | verifier | Escaped | one line |
| A4 | Review body | Already tracked: title and knownAs | verifier | Escaped | one line |
| A5 | Review body | Resolved from earlier rounds: title and why | verifier | Escaped | one line |
| A6 | Review body | scope-declined line: title | verifier | Escaped | one line |
| A7 | Review body, handoff | set-aside line: summary and ref | finder, verifier | Escaped | one line |
| A8 | Inline comment | title | verifier | Escaped | one line |
| A9 | Inline comment | Would confirm sentence | verifier | Escaped | one line |
| A10 | Inline comment | description | verifier | Raw | block rule |
| A11 | Inline comment | proposed fix | verifier | Raw | block rule |
| A12 | Inline comment | description of a fallback carry (an earlier body, reposted) | earlier post | Raw | as read (18) |
| A13 | Inline comment, reply, handoff | a repository rule's reason | the person | Raw for T1, T2; a newline is refused at launch, a lone carriage return passes and is posted | one line |
| A14 | Not placed inline | the whole moved comment, appended by `place` | as above | description and fix raw, in the review body | as its comment; below the heading no reader takes |
| A15 | Reply | commit subject | implementer | Raw | one line |
| A16 | Reply | decline reason | shaper | Raw | block rule |
| A17 | Reply | decision sentence; a dropped draft's reason | the person | Raw | block rule |
| A18 | Reply | not-picked reason (review dial) | the person | Raw (the same line as A17) | block rule |
| A19 | Reply in an earlier thread | resolved why; carried knownAs | verifier | Raw | block rule; one line |
| A20 | Reply, human pass | no change requested: why | shaper | Raw | block rule |
| A21 | Handoff, cap-hit | title on every list by outcome | verifier | Escaped | one line |
| A22 | Handoff, cap-hit | outcome after the title | shaper, the person | Raw | block rule, in the item |
| A23 | Handoff | Left to: rule reason, autopilot's open recommendation | the person, shaper | Raw | one line; block rule |
| A24 | Handoff | Earlier rounds: an earlier reply, reposted | earlier post | Raw | as read, indented (18) |
| A25 | Handoff | Earlier rounds: why and knownAs | verifier | Escaped | one line |
| A26 | Handoff | Commits: subject | implementer | Raw | one line |
| A27 | Cap-hit comment | Still open: finding line | verifier | Escaped | one line |
| A28 | Human review summary | none: ids, counts, logins | workflow | no free text | unchanged |
| A29 | Drafted issue | found, why, fullFix | shaper, resolve | Escaped, so T3's code is changed (#101) | block rule |
| A30 | Drafted issue | title | shaper, the person | plain text: a line break is a space, `@` and `<` as written (#95) | unchanged |
| A31 | Defer to print | the same draft, in the result | shaper, resolve | as A29, A30 | as A29, A30 |
| A32 | PR description | `pr-body.md`, posted from the file by `update` | an agent | not run: the workflow never holds the text | left (drafted issue) |

Rendered at 0.5.1: A10's `@param` links to an account and its `<b>` bolds the rest of the comment and, moved (A14), the rest of the review body. A1 with T6 turns every finding line after the summary into code. A16 with a reason that ends in a fence puts ` · decided by: redline` on the closing fence's line, so the fence never closes; in the handoff (A22) the rest of the comment becomes code. A29 with T3 shows `&lt;template v-if="a &amp;&amp; b">@&#8288;param&lt;/template>` inside the code block.

## Table B: every reader that picks a line out of posted text by its shape

| # | Reader | Reads today | Forged by | Measured at 0.5.1 | After |
|---|---|---|---|---|---|
| B1 | `has-review <n> 9` | `Redline round 9` at the start of any line of any review body | summary T5; title T5; a moved description; a fenced block in a moved description | exit 0 in all four; an inline description, not moved, holds | the first line of a review body |
| B2 | `last-round` | the same | the same | 9 where 1 is right | the first line of a review body |
| B3 | `prior-findings`, finding lines | any finding-shaped line of a Redline review body | the same four, with T4 | R1-9 read as a finding in all four; with T4 in a title, R1-1's title reads back as `first` | lines above `### Not placed inline`, each only with its own comment or marker (13) |
| B4 | `prior-findings`, the title's tail | the workflow's suffixes at the end of a finding line | a title that ends ` · first reported as R1-1` | R1-1, fixed, reads as carried to R2-1 | `&#183;` in the title (14) |
| B5 | `prior-findings`, disposition | the first words of the reply | a decision sentence opening `not changed in this round.` or `fixed in ` | read as `not-changed` and `fixed` | left to #82 (15) |
| B6 | `prior-findings`: review, round, root comment, replies, `carried_to` | the start of a body (jq's `^` matches only there) | a marker and a header in the middle of a handoff | holds | unchanged |
| B7 | `last-human-review` | `Redline human review 9` at the start of any line of any inline or issue comment | a description; a decline reason | 9 where 0 is right | the first line of a comment, the fourth of one that opens with a marker |
| B8 | `human-review`, the answers marker | the first `<!-- redline:answers … -->` anywhere in a reply | a decision sentence holding the marker | comment 900, answered, reported open; 905 hidden | the last line of a reply |
| B9 | `human-review`: Redline review, Redline reply, an answered body | the start of a body | a header in the middle of a handoff | holds | unchanged |
| B10 | `defer`, the lookup of a filed issue | any line of any issue body equal to the draft's last line | `found` of R1-1 holding a newline and R1-2's last line | R1-2 recorded as #301, no issue opened | the last non-blank line of an issue body |
| B11 | `defer`, the draft's own last line and title line | the draft file | none found | holds | unchanged |
| B12 | `place`, the id of a moved comment | the leading `**R1-2**` of a comment body | a line opening `**R9-9**` | holds | unchanged |
| B13 | a lone carriage return, every line reader | lines | a carriage return then `Redline round 9` | holds as the script reads it; GitHub renders one as a line break; how it stores one was not measured | no free text posts one |
| B14 | the GitHub agent's own reads | `pr-comments` output; the finish prompt's fence | a line in the checked shape; a fence in the content | not runnable; the fence closes at character 665 of 743 | the fence fixed (Table C); the checks left (16) |

Out-of-scope issues that share a reader: #82 (`classify`, B5). #104 names `issueDraft`, a writer this spec changes; a draft's version is still counted over its text within one run, and no run crosses a version.

## Table C: every prompt that hands an agent a text inside a fence or a delimiter

Each run with a text holding a fenced block, and a PR description holding a `>>>` line.

| # | Prompt | Text | Wrapped in | Measured | After |
|---|---|---|---|---|---|
| C1 | post-review, the review file | body and comments | ```` ```json ````, JSON | holds: the first closing line is the prompt's, the content parses whole | unchanged |
| C2 | post-review, the findings file | the reviewer's findings | ```` ```json ```` | holds | unchanged |
| C3 | snapshot | paths and shas, the plan's paths | ```` ```json ```` | holds, a path holding a fence and a newline included | unchanged |
| C4 | finish (handoff, cap-hit, human summary) | the comment, raw | ```` ```markdown ```` | **closes early** at the content's first fence line (line 29 of 62) | a fence one backtick longer than the longest run in the comment, at least three |
| C5 | push and reply | replies, as JSON after a label | no fence | holds, parses whole | unchanged |
| C6 | defer | drafts, as JSON after a label | no fence | holds | unchanged |
| C7 | review | the PR description, to read | `<<<` and `>>>` lines | a fenced block does nothing; **a `>>>` line closes early** | delimiter lines longer than any such line in the text |
| C8 | shape | the PR description, to read | the same | the same | the same |
| C9 | shape, human pass | the teammate's review body, to read | the same | the same | the same |
| C10 | the session's print of a draft | `draft.body` | a fence one longer than the longest run (the skill's rule, #97, R2-3) | a model follows it; not runnable | unchanged |

A prompt whose text holds no fence (C4) or no delimiter line (C7 to C9) stays byte-identical, which the sweep proves.

## Evidence (renders, 2026-11-29 and 30)

Copied in full into `shape.md` at Task 1, with every input and output. The facts the rule rests on:

- **Fences GitHub reads as code:** three or more backticks or tildes, indented up to three spaces, closed by the same character at the same length or longer with only spaces after; inside a list item or a blockquote too; a fence interrupts a paragraph. An unclosed fence runs to the end of the body, or of its list item. A closing fence that is shorter, indented four, of the other character or followed by text does not close.
- **Not a fence:** a backtick fence whose info string holds a backtick (its content is live); four spaces of indent after a paragraph line (a lazy line; the runs pair as an inline span); a tab or four spaces after a blank line with no list open (an indented block).
- **A fence the scan cannot place:** indented four or more, or by a tab, under a list item, where GitHub reads a fence.
- **Indented blocks:** code after a blank line, at the start of the text, after a heading, a closed fence or a table. Live, not code: right after a paragraph line; after a list item and one or two blank lines; after a footnote definition and a blank line.
- **Code spans:** a backtick opened on one line of a paragraph pairs with the first on the next, so pairing line by line leaks; a list item, a heading or a blockquote line ends the pairing; a table row splits its cells before spans pair. When every line pairs its own runs, each line's spans hold.
- **Line endings:** GitHub reads `\r\n` and a lone `\r` as line breaks.
- **`&#10;`, `&#13;`:** decoded after the blocks are read, so no fence opens and no list starts; shown as a space; shown literally inside a code span; two in a row start no paragraph. **`&#183;`** shows as the dot, and the tail reader no longer strips the title's words.
- **Layout:** later lines indented two spaces stay inside a list item, a fenced block, an indented block (two more) and an unclosed fence included; at column 0 an unclosed fence takes the rest of the comment. A reply's owner in a paragraph of its own after a fence stays live.
- **`<pr>`-style placeholders** outside code vanish from the rendered comment today, and show as written once `<` is escaped. `<https://example.com/a>` escaped renders a link whose href ends `%3E`.
- **The planned rule, as a scratch copy, over 30 block texts and 6 one-line texts:** no live tag or mention in any; code as written wherever the rule recognises it; the closing line never swallowed; the round trip exact. Shown with entities inside code (the stated cost): a fence indented four or by a tab under a list item, a nested list's fence indented four, six spaces under a list item, a fence in a blockquote.
- **This repository's run records** (117 reviews, 462 findings, 458 replies, 16 drafts): a line break in 3 summaries, 0 titles, 0 refs, 100 descriptions, 9 proposed fixes, 0 replies, 1 draft field; no fenced or indented block; 59 tag-like texts outside code spans in descriptions and fixes (`<id>`, `<n>`, `<sha>`…) and 5 bare `@word`s.

## The rule, as it will be built (`workflows/redline-loop.js`)

**One escaper, two entries.** Outside code: `&` to `&amp;`, then `<` to `&lt;`, then `&#8288;` after each `@` before an ASCII letter or digit.

- **`postedText(text, tail)`**, the one-line fields. As #87 has it, plus: a carriage return is written `&#13;` and a newline `&#10;` (they occur only in a text escaped whole); `textParts` gains the trigger `&(?:amp;)*#1[03];`, so a text read back is split as it was written; with `tail` (the finding line alone) a middle dot outside spans is written `&#183;`.
- **`readBack(text)`**: outside spans `&#13;`, `&#10;`, `&#183;`, then `@&#8288;`, then `&lt;`, then `&amp;`. Exact for every text.
- **`postedBlock(text, { inline, item })`**, every multi-line free text. A text of one line is `postedText(text)`. Otherwise line endings become `\n` and the lines are scanned:
  - **fenced block:** an opening line of up to three spaces and three or more backticks or tildes (a backtick fence's info string holding no backtick), to the first closing line of the same character at that length or longer; left as written. No closing line: one is added, so the text cannot take what follows.
  - **indented block:** a line of four spaces or a tab after a blank line or at the start, when no list item and no footnote definition comes before it in the text; left as written through its last indented line.
  - **doubt:** a fence run indented four or more, or by a tab, outside an indented block: the whole text is escaped, code included, as today.
  - **prose:** each run of lines to the next blank line or fence. One line: the one-line rule, spans kept unless a trigger. Several lines: each line's spans are kept when every line pairs all its backtick runs within itself and the run holds no link trigger and no table delimiter row; otherwise the run is escaped whole.
  - **`inline`:** the first line is prose; when it opens a block, the text starts with a blank line. **`item`:** later lines indented two spaces.

**Where each goes.**

- `commentBody`: description `postedBlock`; `Proposed fix: ` + `postedBlock(…, { inline })`; rule reason `postedText`; a fallback carry's description as read (a flag set where `reconcilePrior` builds it).
- `issueDraft`: found `postedBlock`; Why and Proposed fix `postedBlock(…, { inline, item })`.
- `findingLine`: `postedText(f.title, true)`.
- `replyBody`, `describeOutcome`, `decisionSentence`, `draftClose`, the resolved and carried replies, `leftToYou`, the Commits list: each free part mapped (`postedBlock` for a reason, a why, a decision sentence, a recommendation; `postedText` for a commit subject, a rule's reason, a knownAs, a choice label), the workflow's words and mentions as written. The posted outcome of each finding is kept beside the plain one, outside the record and the result; the handoff's lists read the posted one, with `item`.
- `earlierRoundsLines`: an earlier reply as read, later lines indented two.
- `finishPrompt`: the fence. The three `<<<`/`>>>` prompts: the delimiter.
- `DRAFT_FORM`: removed.

**Readers (`scripts/redline-gh.sh`).** `has-review`, `last-round`: the first line of each review body. `prior-findings`: finding lines above the first `### Not placed inline` line, each kept only with its root comment or its marker below that line. `last-human-review`: the first line of a comment, the fourth of one whose first opens `<!-- redline:`. `human-review`: the answers marker on a reply's last line. `defer`: the marker as the last non-blank line of an issue body. A trailing carriage return is dropped before each comparison, as the lookup does today.

## Tasks

Each task is a slice the user commits before the next. Red before green in the named harness; a pin whose outcome already holds is seen red under a mutation of its clause (the harness loaded against a mutated copy in the temp directory).

### Task 1: Save spec documentation

`agent-os/specs/2026-11-30-<HHMM>-88-multi-line-posted-text-newline-rule/`: `plan.md` (this plan), `shape.md` (scope, decisions 1 to 18 and the defaults, Tables A, B and C, Evidence with every render's input and output, For you to open, For you to add), `standards.md`, `references.md`. No visuals.

- **Standards applied:** `testing/tests` (escaped text pinned as written; a case per form, red under a mutation; the sweep), `workflow/agents` (lines 18, 44 and 48 state the rule this spec changes; text made safe for its surface from a measurement), `workflow/replay` (no prompt before Finish changes but by the removed sentence; no run crosses a version), `scripts/bash-conventions` (the readers), `process/docs-gate`, `process/release` (patch bump, three places), `process/standards-retrospective`, `process/internal-notes`, `prompts/attribution`.
- **References:** the #87 spec and its follow-up, the #89 round 3 spec, the #95 and #97 specs for the drafted issue, `tests/loop-test.mjs` section 16, `tests/gh-test.sh`'s PR 14 and PR 16 cases.
- **Product alignment:** `agent-os/product/mission.md`, "Honest about its reach": every cost the Evidence records is named in README Known limits.
- **The scratch measurement** (the scenarios, the fake `gh`, the render script, the scratch rule and its corpus) sits in the session's scratch folder and is the starting point for Task 3's corpus run; nothing of it is committed.

**For you to open** (each drafted in the form of this repository's issues, after `gh issue list --state open --search` finds none; none was found on 2026-11-30):

1. Move the GitHub agent's duplicate checks into `redline-gh.sh` as reads of one position (B14).
2. The PR description is posted as an agent wrote it: `pr-body.md` goes from the file to GitHub (A32).
3. Track list items in the block scan, so a fence indented four or more under a list item keeps its code as written.
4. A repository rule's reason with a lone carriage return passes the one-line check, in the workflow, the guard and `redline-setup.sh config`.

**For you to add:** a comment for #82 with B5's measured case and the remedy in #82's terms.

### Task 2: the one-line rule (`&#10;`, `&#13;`, `&#183;`)

- `workflows/redline-loop.js`: `postedText`, `textParts`, `readBack`, `findingLine`; their comments.
- `tests/loop-test.mjs`, section 16: a summary, a ref and a title holding T4, T5 and T6, pinned as posted on one line; the finding line's `&#183;` beside the comment title's raw dot; the round trip per mode gains a line break of each kind, a typed `&#10;`, a typed `&#183;` and a title ending in a suffix's words; the #87 pin of a summary with a newline is rewritten.

### Task 3: the block rule, comments and drafted issues

- `workflows/redline-loop.js`: `postedBlock` and its scan; `commentBody`; `issueDraft`; the fallback carry's flag in `reconcilePrior`.
- `tests/loop-test.mjs`: #88's first Done when (a description with `@param`, `<b>` and a fenced `<template>` block, pinned byte for byte); #101's pin (a `found` with a fenced block holding `<`, `&` and `@param`, filed unchanged, the prose around it escaped), and the same for Why and Proposed fix inside their items; one case per clause of the scan, each seen red under a mutation of that clause (each fence form accepted and refused, the unclosed fence, the indented block and each thing that gates it, the doubt, each reason a run of lines is escaped whole, `inline`, `item`, each line ending); a one-line text giving `postedText`'s bytes; the fallback carry as read.
- **Evidence, as built:** the corpus is run again on the function as built (loaded from the workflow file) and rendered; each row recorded in `plan.md`. A row that renders a live tag or mention, or changes code the rule claims to keep, stops the task and is put to the user.

### Task 4: replies and the handoff

- `workflows/redline-loop.js`: the mapping through `replyBody`, `describeOutcome`, `decisionSentence`, `draftClose`, the resolved, carried and dropped replies, `leftToYou`, `deferredSection`, the handoff's lists and Commits, `capComment`; the posted outcome kept beside the plain one; `earlierRoundsLines`' indent.
- `tests/loop-test.mjs`: each reply kind with a free text holding `@x`, `<b>` and `&`, the owner live beside it; a reason that ends in a fence, the owner in its own paragraph; a multi-line outcome inside its handoff item; an earlier reply reposted as read and indented; a commit subject escaped in a reply and under Commits; the workflow's own mention inside a composed sentence as written; the result's outcomes holding no entity; every prompt before Finish byte-identical for a run whose free text holds nothing the rule changes. The #87 pins that said a restatement and a mitigation stay raw are rewritten.

### Task 5: readers by position

- `scripts/redline-gh.sh`: the five readers and their header lines. `docs/scripts.md`: the quoted header, in the same commit.
- `tests/gh-test.sh` and `tests/gh-fixtures/`: for each reader, the forged body of Table B no longer read, the workflow's own line still read, and a body in the form posted before 0.5.2; for B3, a finding with its comment, one with its marker, a forged line with neither, and a title holding `&#183;` read as posted; the fixtures keep PR 14's and PR 16's existing cases green.
- CI's `shellcheck` over the script before the boundary. The B3 count is run again with the script as built on the same 15 pull requests and recorded.

### Task 6: Table C

- `workflows/redline-loop.js`: `finishPrompt`'s fence; one helper for the three delimited texts.
- `tests/loop-test.mjs`: a handoff holding a fenced block sits whole inside the prompt's fence; a PR description holding a `>>>` line sits whole inside its delimiters; a comment and a description with neither keep byte-identical prompts. The harness's `comment` helper reads the longer fence.

### Task 7: remove `DRAFT_FORM`

- `workflows/redline-loop.js`: the constant, its three uses and its comment; the comment above `issueDraft`.
- `tests/loop-test.mjs`: the pin at the one-paragraph phrase becomes a pin that no shape, reshape or resolve prompt holds it.

### Task 8: docs and version

- `docs/running.md`, "How the review is posted": what is escaped and neutralised, rewritten for both entries, the line break, the layout, what is posted as read, and what each reader takes.
- `README.md`, Known limits: the #88 bullet rewritten (what is escaped now; the costs of answer 11; the code that shows entities; a summary's paragraphs joined; text posted before 0.5.2 reposted as it was; the PR description; the agent's duplicate checks, in words, citing this spec; a finding whose comment was deleted by hand; the issue lookup's last line).
- `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json`, `REDLINE_VERSION`: `0.5.2`.
- **Docs entries (gate step 10):** `workflows/redline-loop.js` is described by `docs/running.md`, "How the review is posted", and README Known limits (this task's commit); `scripts/redline-gh.sh` by `docs/scripts.md` (Task 5's commit) and `docs/running.md` (this task's). No config key, subcommand, allow rule or exit code is added. No template, agent file, guard or hook file changes.

### Task 9: the sweep

A copy of the harness in the temp directory runs every scenario once under the script at `cf9be0c` and once as built, and compares each call's label, prompt, options and schema, and each result. Expected: every shape, a Redline round's reshape and every resolve call differs by the `DRAFT_FORM` sentence alone; a post, reply or finish call differs only where its free text holds `&`, `<`, an `@` before a letter or digit, a line break, a middle dot in a finding line's title, a fence (C4) or a delimiter line (C7 to C9); nothing else differs. Counts and every differing scenario are recorded in `plan.md`; a difference outside that list is put to the user before it is recorded.

### Task 10: Verification Gate

`.claude/redline/checks.sh --baseline` until green, output reported as printed. Then Docs (each entry names its commit), Version (three places at 0.5.2), the standards retrospective (listed mechanically, put to the user: `workflow/agents.md` lines 18, 44 and 48 and `testing/tests.md` line 10 are known to change; applied in their own commit), and `plan.md` As built with every deviation under Decisions in `shape.md`.

## Critical files

- `workflows/redline-loop.js`: `postedText`, `readBack`, `textParts` (about lines 1575 to 1638), `commentBody` (1650), `issueDraft` (1699), `replyBody` (1898), `decisionSentence` (1728), `describeOutcome` (3602), `outcomesFor` (3530), `reconcilePrior` (3419), `handoffComment` (5489), `leftToYou` (5660), `earlierRoundsLines` (5882), `capComment` (5743), `finishPrompt` (2761), `DRAFT_FORM` (1097), the three `<<<` sites (1982, 2361, 2392), `REDLINE_VERSION` (24).
- `scripts/redline-gh.sh`: `has-review` (570), `last-round` (581), `prior-findings` (588), `human-review` (646), `last-human-review` (713), `defer` (827), the header (1 to 181).
- `tests/loop-test.mjs` (section 16 at 2521; the draft-form pin at 3394), `tests/gh-test.sh`, `tests/gh-fixtures/`.
- `docs/running.md` (238 to 258), `docs/scripts.md`, `README.md` (116 to 121).
- Reused as they are: `textParts`' span reader, `draftTitle`, `draftParts`, `place_comments`, the loop harness's `go()`, `review()`, `comment()` and `replies()` helpers.

## Verification

- `node tests/loop-test.mjs` and `tests/gh-test.sh`, red before green in each task, then the whole gate with `.claude/redline/checks.sh --baseline`.
- #88's Done when: (1) Task 3's pin and the rendered corpus; (2) Task 2's pins and Task 5's cases for `prior-findings` and `last-round`; (3) Task 2's pins for T6 and the render of `&#13;` before a fence.
- #101's pin is in `tests/loop-test.mjs` (Task 3).
- Tables A and B are run again at Task 9 on the code as built, with the same texts, and the as-built columns recorded beside the planned ones.

## Commits

The user makes every commit. One per task, the spec folder first, the standards edits on their own; each boundary message gives the file list and one line on what went red then green, with any difference from this plan.

## As built

Recorded task by task as each is built.

### Task 1: the spec folder (2026-11-30, `3c2627a`)

As planned. The Evidence in `shape.md` was generated from the scratch cases, not retyped: 77 renders with their input and output, and 36 corpus rows. The word joiner GitHub decodes `&#8288;` into is written `[U+2060]`, so no file holds the character.

### Task 2: the one-line rule (2026-11-30, `9dbb962`)

**Red, then green.** `node tests/loop-test.mjs` printed `2072 checks passed, 17 failed`, the 17 being the new and rewritten pins, then `2090 checks passed, 0 failed`.

**Where it differs from the plan.**

- The three replacements are a function of their own, `inert`, which the block rule shares.
- Section 15's set-aside fixture (`escapedLines`, lines 5 and 13) holds `&#10;` and `&#13;` where it held a raw newline and a raw carriage return, and one check was added for the newline line. The plan named section 16 only.
- It was built before Task 1 was committed, since the two share no file. They are still two commits.

**Round trip modes.** 5 and 10 were rewritten, since a posted title holds no line break. Added: 13 (CRLF, a lone carriage return, a fence, a span), 14 (a typed `&amp;#10;` and `&amp;#13;`, a span in a text escaped whole) and 15 (a typed `&amp;#183;`, a dot on a line with no tail).

**Mutations.** Each was run through the harness loaded against a mutated copy in the temp directory, and each printed a count.

- M1, `textParts` with no reference trigger: 2 failed (round trips 5 and 13).
- M2, the trigger without its `amp;` run: 1 failed (round trip 14, a pin that held before the change).
- M3, `readBack` decoding the line break after `&amp;`: 1 failed (round trip 14).
- M4, `readBack` decoding the dot after `&amp;`: 1 failed (round trip 15, a pin that held before the change).
- M5, `findingLine` with no tail: 2 failed (the forged finding line's dots; the carried title that ends in a suffix's words).
- M6, the dot written as a reference on every line: 33 failed (the inline comment's title, the set-aside pins, round trip 15 and others).
- M7, a carriage return left as written: 9 failed. M8, a newline left as written: 15 failed.
- M9, `readBack` not decoding the dot's reference: 2 failed. M10, not decoding the line break's references: 3 failed.

### Task 3: the block rule (2026-11-30, `faa66da`)

**The task stopped for the user, as the plan says for a leaking row.** Before the rule was built, the scratch copy of the planned rule was run over new hostile rows and through GitHub's renderer. It posted a live tag or a live mention in rows the shaping corpus did not hold:

- **A fence under a list item:** a line of the block at column 0; a closing line indented four; a list marker line that itself opens the fence.
- **A fence whose info string holds a line separator.** The scan's pattern did not match it, so the fence was missed and its closing line read as an opening one.
- **A line of an ideographic space, a form feed or a line separator before a four-space line.** GitHub reads such a line as text, so the four-space line is more of the paragraph; the scan called it empty and kept the line as code.
- **A table** inside a blockquote, with a form feed in its delimiter row, or under a header with no pipe: the cells cut a code span in two.
- **A formula:** a code span between dollar signs, and a fence whose info string's first word is `math`. GitHub links a mention inside both. The first is live on #87's lines too. GitHub also decodes a character reference in an info string, so `&#109;ath` and `math&#32;x` are formulas as well.

Three more shapes showed the workflow's lines after a text as code, with nothing live: a text escaped whole that holds a fence GitHub pairs its own way, a one-line summary that begins with a fence run, and a one-line description that is a fence line.

Three questions were put, one at a time. The answers are decisions 19, 20 and 21 in `shape.md`. A fourth, on the math fence, was not needed: decision 20's answer covered it.

**Red, then green.** With the pins written first, `node tests/loop-test.mjs` printed `2105 checks passed, 47 failed`. As built it prints `2161 checks passed, 0 failed`.

**Where it differs from the plan.**

- **The doubt clause is wider, and a text it catches is quoted** (decisions 19 and 21). The plan had a fence indented four or more, the text "escaped, code included, as today".
- **The joiner's reference after a `$` before a backtick, and before `math` in an info string** (decision 20). `postedText`, `inert` and `readBack` change with it, so #87's lines do too.
- **The summary's leading fence run is written as references** (`unfenced`). This is Task 2's line, in the class of #88's third Done when.
- **`inline` and `item`.** A first line that opens a fence starts a paragraph of its own; "or an indented block" is dropped, since every caller trims and a first line is never indented. `item` alone says the text follows the workflow's words inside a list item.
- **A one-line text goes through the scan** where the plan gave it to `postedText`. Its bytes are the same for prose; a line that opens a fence is given its closing line.
- **An indented block needs an empty line before it.** The plan's "or at the start" is dropped, and four spaces right after a closing fence line are prose, which GitHub shows as code with its entities.
- **Line endings.** A carriage return, alone or before a newline, is posted as a newline, inside code too. GitHub reads all three as a line break.
- **In a list item the tabs of a line's indent are written as spaces,** inside code too.
- **A table's delimiter row needs only a pipe** and the characters of one. A line of pipes and spaces among lines with spans escapes them: toward escaping.
- **A fallback carry is recorded in a set beside the findings** (`reposted`), where the plan had a flag on the finding. A flag would have changed the round's findings file.
- **The patterns sit inside their functions.** `readBack` runs at intake, before a constant further down the file exists.
- **`shape.md` and this section are part of the task's commit.** `shape.md` gains decisions 19 to 21, the build defaults, Table D and the rewritten draft 3. As built is now written task by task, where the Task 2 boundary said it would wait for Task 10.
- **The corpus grew from 30 block rows to 83,** and Table D adds 43. Two shaped rows changed what they show, by decision 19: a fence indented two under a list item, and three under an ordered one, were posted as written and are now quoted with their entities showing.

**Clauses dropped because no caller can reach them,** so no mutation of them could go red: an indented first line, in the layout and in the block test (every caller trims); the first line of a text that follows the workflow's words being read as no fence (when it opens one the text starts its own paragraph, and then it is one); a guard on an empty earlier body in the fallback carry (the workflow's own sentence posts the same either way); `readBack` checking that a span follows the `$` reference (no posted text ends a part with it otherwise).

**For the tasks after this one.**

- **Task 4** posts a reply's and the handoff's free text through `postedBlock`. It has to render a quoted text followed by each of its own lines (the owner's line, the next list item, a heading, `</details>`), as was done here for a comment and a draft.
- **Task 5.** The summary is the one free text that begins a line of the review body. A one-line summary that reads `### Not placed inline` would be the first such line, and `prior-findings` would read no finding line above it. The reader has to skip the summary's line by its position, and a case has to pin it.
- **Task 8.** README Known limits has to name: the quote and its entities for a text with a fence under a list item; a formula shown as code; a carriage return and an item's tabs changed inside code; four spaces after a closing fence line.

**Mutations.** 69, each run through the harness loaded against a mutated copy in the temp directory. Each printed a count, and each went red on the code as built. B is the block scan and its layout, C the callers, O the one-line rule.

- B01, a fence may be indented only two: `2160 checks passed, 1 failed`
- B02, no tilde fence: `2156 checks passed, 5 failed`
- B03, a backtick in the info string still opens a fence: `2159 checks passed, 2 failed`
- B04, the info string read with a dot: `2160 checks passed, 1 failed`
- B05, any run of three closes: `2160 checks passed, 1 failed`
- B06, a closing line may have words after it: `2160 checks passed, 1 failed`
- B07, a run of either character closes: `2160 checks passed, 1 failed`
- B08, a closing line at any indent: `2160 checks passed, 1 failed`
- B09, the added closing line loses its indent: `2160 checks passed, 1 failed`
- B10, no closing line is added: `2159 checks passed, 2 failed`
- B11, a math fence is left as written: `2159 checks passed, 2 failed`
- B12, any first word that begins with math: `2160 checks passed, 1 failed`
- B13, math in lower case only: `2160 checks passed, 1 failed`
- B14, an indented fence after a list marker is kept: `2155 checks passed, 6 failed`
- B15, only a fence indented two or more after a list marker: `2160 checks passed, 1 failed`
- B16, any indented fence is escaped, list marker or not: `2157 checks passed, 4 failed`
- B17, an indented block after a list marker: `2157 checks passed, 4 failed`
- B18, an indented block right after a closing fence line: `2160 checks passed, 1 failed`
- B19, a tab does not indent: `2159 checks passed, 2 failed`
- B20, an indented block takes the lines after it: `2160 checks passed, 1 failed`
- B21, a line of any white space is empty: `2160 checks passed, 1 failed`
- B22, a deep fence run is no doubt: `2159 checks passed, 2 failed`
- B23, a fence run after a tab is no doubt: `2160 checks passed, 1 failed`
- B24, an empty line of a quote is left empty: `2159 checks passed, 2 failed`
- B25, a quoted line keeps its tab: `2160 checks passed, 1 failed`
- B26, a quoted line is not escaped: `2153 checks passed, 8 failed`
- B27, a quote stays on the workflow line: `2158 checks passed, 3 failed`
- B28, a text escaped whole is not quoted: `2153 checks passed, 8 failed`
- B29, no footnote label: `2159 checks passed, 2 failed`
- B30, a list marker needs no space after it: `2160 checks passed, 1 failed`
- B31, no ordered list marker: `2160 checks passed, 1 failed`
- B32, one line of prose is read as several are: `2160 checks passed, 1 failed`
- B33, a trigger on one of several lines is not read: `2160 checks passed, 1 failed`
- B34, a table is not read: `2159 checks passed, 2 failed`
- B35, a backtick left open on one of several lines is not read: `2160 checks passed, 1 failed`
- B36, a delimiter row in a blockquote is not read: `2160 checks passed, 1 failed`
- B37, a line of hyphens is a delimiter row: `2160 checks passed, 1 failed`
- B38, a fence does not end a run of prose: `2150 checks passed, 11 failed`
- B39, a first line that opens a fence stays on the workflow line: `2159 checks passed, 2 failed`
- B40, item alone is not after the workflow words: `2159 checks passed, 2 failed`
- B41, inline alone is not after the workflow words: `2158 checks passed, 3 failed`
- B42, an item line keeps its tab: `2160 checks passed, 1 failed`
- B43, an item indents its empty lines: `2159 checks passed, 2 failed`
- B44, an item indents nothing: `2159 checks passed, 2 failed`
- B45, an item indents its first line too: `2155 checks passed, 6 failed`
- B46, a lone carriage return is no line break: `2160 checks passed, 1 failed`
- B47, a tab counts one column: `2159 checks passed, 2 failed`
- B48, a first word with a character reference is left as written: `2160 checks passed, 1 failed`
- B49, the first word of an info string is read from its first character, tab or not: `2160 checks passed, 1 failed`
- C01, the fallback carry goes through the rule: `2159 checks passed, 2 failed`
- C02, the fallback carry is not recorded: `2159 checks passed, 2 failed`
- C03, the description is posted as written: `2123 checks passed, 38 failed`
- C04, the proposed fix is posted as written: `2155 checks passed, 6 failed`
- C05, the proposed fix is not after the workflow words: `2158 checks passed, 3 failed`
- C06, the rule reason is posted as written: `2159 checks passed, 2 failed`
- C07, found goes through the one-line rule: `2160 checks passed, 1 failed`
- C08, why is not in an item: `2159 checks passed, 2 failed`
- C09, fullFix goes through the one-line rule: `2159 checks passed, 2 failed`
- O01, no reference after a dollar sign before a backtick: `2159 checks passed, 2 failed`
- O02, no reference after a dollar sign that ends the text before a span: `2159 checks passed, 2 failed`
- O03, readBack leaves the reference before a span: `2159 checks passed, 2 failed`
- O04, readBack leaves the reference before a backtick: `2158 checks passed, 3 failed`
- O05, readBack takes the reference off after it decodes the ampersand: `2159 checks passed, 2 failed`
- O06, readBack takes any reference that ends a text before a span: `2160 checks passed, 1 failed`
- O07, the summary keeps its fence run: `2159 checks passed, 2 failed`
- O08, a run that opens a span is rewritten too: `2160 checks passed, 1 failed`
- O09, a tilde run is left: `2160 checks passed, 1 failed`
- O10, a backtick run is left: `2160 checks passed, 1 failed`
- O12, the reference follows a dollar sign that ends a text no span follows: `2160 checks passed, 1 failed`

Seven pins held before the rule was built and are seen red here: a fence indented two with no list marker (B16), a hyphen with no space after it (B30), a line of hyphens with no pipe (B37), an info string that only begins with `math` (B12), a summary whose run opens a code span (O08), the fallback carry's body as read (C01, C02) and a typed `$&amp;#8288;` (O05).

**The corpus on the rule as built.** The functions were cut out of `workflows/redline-loop.js` and evaluated, nothing retyped. Each row was laid as the workflow lays it (a description under a comment's title, a text after `Proposed fix: `, or a text in a draft's Why item with the Proposed fix item after it), followed by a closing line of the workflow's, and rendered with `gh api markdown -f mode=gfm -f context=fromtheoutfit/redline`. The sentinel line is `<b>x</b> @param`; prose around it holds `<i>y</i> @here`. All 83 rows hold: no tag or mention is live, and the workflow's line after the text is a paragraph of its own. The first 30 are the shaped rows. A name in square brackets, such as `[U+2028]`, stands for the character it names.

- **prose, a fence, prose**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"<i>y</i> @here\n\n```html\n<b>x</b> @param\n```\n\n<i>y</i> @here"````
  - posted: ````"&lt;i>y&lt;/i> @&#8288;here\n\n```html\n<b>x</b> @param\n```\n\n&lt;i>y&lt;/i> @&#8288;here"````
- **a fence under a list item, indented two**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item <i>y</i> @here\n\n  ```\n  <b>x</b> @param\n  ```\n\n<i>y</i> @here"````
  - posted: ````"> - item &lt;i>y&lt;/i> @&#8288;here\n>\n>   ```\n>   &lt;b>x&lt;/b> @&#8288;param\n>   ```\n>\n> &lt;i>y&lt;/i> @&#8288;here"````
- **a fence under an ordered item, indented three**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"1. item\n   ```\n   <b>x</b> @param\n   ```\n\n<i>y</i> @here"````
  - posted: ````"> 1. item\n>    ```\n>    &lt;b>x&lt;/b> @&#8288;param\n>    ```\n>\n> &lt;i>y&lt;/i> @&#8288;here"````
- **a fence under a list item, indented four**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n\n    ```\n    <b>x</b> @param\n    ```\n\n<i>y</i> @here"````
  - posted: ````"> - item\n>\n>     ```\n>     &lt;b>x&lt;/b> @&#8288;param\n>     ```\n>\n> &lt;i>y&lt;/i> @&#8288;here"````
- **a deep tilde fence whose content holds a shallow backtick fence line**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n\n    ~~~\n  ```\n    ~~~\n  <b>x</b> @param\n\n<i>y</i> @here"````
  - posted: ````"> - item\n>\n>     ~~~\n>   ```\n>     ~~~\n>   &lt;b>x&lt;/b> @&#8288;param\n>\n> &lt;i>y&lt;/i> @&#8288;here"````
- **a tab-indented fence under a list item**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n\n\t```\n\t<b>x</b> @param\n\t```\n\n<i>y</i> @here"````
  - posted: ````"> - item\n>\n>     ```\n>     &lt;b>x&lt;/b> @&#8288;param\n>     ```\n>\n> &lt;i>y&lt;/i> @&#8288;here"````
- **an indented block after a blank line**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: `"<i>y</i> @here\n\n    <b>x</b> @param\n\n<i>y</i> @here"`
  - posted: `"&lt;i>y&lt;/i> @&#8288;here\n\n    <b>x</b> @param\n\n&lt;i>y&lt;/i> @&#8288;here"`
- **an indented block holding fence lines**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"<i>y</i> @here\n\n    ```\n    <b>x</b> @param\n    ```\n\n<i>y</i> @here"````
  - posted: ````"&lt;i>y&lt;/i> @&#8288;here\n\n    ```\n    <b>x</b> @param\n    ```\n\n&lt;i>y&lt;/i> @&#8288;here"````
- **four spaces after a list item and a blank line**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: `"- item\n\n    <b>x</b> @param\n\n<i>y</i> @here"`
  - posted: `"- item\n\n    &lt;b>x&lt;/b> @&#8288;param\n\n&lt;i>y&lt;/i> @&#8288;here"`
- **four spaces after a footnote definition**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: `"see[^1]\n\n[^1]: note\n\n    <b>x</b> @param\n\n<i>y</i> @here"`
  - posted: `"see[^1]\n\n[^1]: note\n\n    &lt;b>x&lt;/b> @&#8288;param\n\n&lt;i>y&lt;/i> @&#8288;here"`
- **four spaces right after a paragraph line**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: `"<i>y</i> @here\n    <b>x</b> @param\n\n<i>y</i> @here"`
  - posted: `"&lt;i>y&lt;/i> @&#8288;here\n    &lt;b>x&lt;/b> @&#8288;param\n\n&lt;i>y&lt;/i> @&#8288;here"`
- **six spaces under a list item (code inside the item)**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: `"- item\n\n      <b>x</b> @param\n\n<i>y</i> @here"`
  - posted: `"- item\n\n      &lt;b>x&lt;/b> @&#8288;param\n\n&lt;i>y&lt;/i> @&#8288;here"`
- **a backtick opened on one line, paired on the next**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ``"see ` here\nthen ` and <b>x</b> @param with ` end"``
  - posted: ``"see ` here\nthen ` and &lt;b>x&lt;/b> @&#8288;param with ` end"``
- **a table row with a backtick in two cells**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ``"| a | b |\n|---|---|\n| ` <b>x</b> @param | ` |"``
  - posted: ``"| a | b |\n|---|---|\n| ` &lt;b>x&lt;/b> @&#8288;param | ` |"``
- **every line pairs its own spans**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ``"one `<b>x</b> @param` two\n- item `<b>x</b> @param`\n> quote `<b>x</b> @param`"``
  - posted: ``"one `<b>x</b> @param` two\n- item `<b>x</b> @param`\n> quote `<b>x</b> @param`"``
- **an unclosed fence, then the workflow line**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"<i>y</i> @here\n\n```\n<b>x</b> @param"````
  - posted: ````"&lt;i>y&lt;/i> @&#8288;here\n\n```\n<b>x</b> @param\n```"````
- **a closing fence shorter than the opening**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: `````"<i>y</i> @here\n\n````\n<b>x</b> @param\n```\n\nstill code <i>y</i> @here"`````
  - posted: `````"&lt;i>y&lt;/i> @&#8288;here\n\n````\n<b>x</b> @param\n```\n\nstill code <i>y</i> @here\n````"`````
- **a backtick fence with a backtick in its info string**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"<i>y</i> @here\n\n``` a`b\n<b>x</b> @param\n```\n\n<i>y</i> @here"````
  - posted: ````"&lt;i>y&lt;/i> @&#8288;here\n\n``` a`b\n&lt;b>x&lt;/b> @&#8288;param\n```\n\n<i>y</i> @here\n```"````
- **a fence in a blockquote**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"> q\n> ```\n> <b>x</b> @param\n> ```\n\n<i>y</i> @here"````
  - posted: ````"> q\n> ```\n> &lt;b>x&lt;/b> @&#8288;param\n> ```\n\n&lt;i>y&lt;/i> @&#8288;here"````
- **a tilde fence holding a backtick fence line**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"<i>y</i> @here\n\n~~~\n```\n<b>x</b> @param\n~~~\n\n<i>y</i> @here"````
  - posted: ````"&lt;i>y&lt;/i> @&#8288;here\n\n~~~\n```\n<b>x</b> @param\n~~~\n\n&lt;i>y&lt;/i> @&#8288;here"````
- **CRLF line endings**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"<i>y</i> @here\r\n\r\n```\r\n<b>x</b> @param\r\n```\r\n\r\n<i>y</i> @here"````
  - posted: ````"&lt;i>y&lt;/i> @&#8288;here\n\n```\n<b>x</b> @param\n```\n\n&lt;i>y&lt;/i> @&#8288;here"````
- **a fence at column 0 right after a list item**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item <i>y</i> @here\n```\n<b>x</b> @param\n```\n<i>y</i> @here"````
  - posted: ````"- item &lt;i>y&lt;/i> @&#8288;here\n```\n<b>x</b> @param\n```\n&lt;i>y&lt;/i> @&#8288;here"````
- **a nested list with a fence indented four**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- a\n  - b\n\n    ```\n    <b>x</b> @param\n    ```\n\n<i>y</i> @here"````
  - posted: ````"> - a\n>   - b\n>\n>     ```\n>     &lt;b>x&lt;/b> @&#8288;param\n>     ```\n>\n> &lt;i>y&lt;/i> @&#8288;here"````
- **raw HTML block lines**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: `"<details>\n<summary>s</summary>\n\n<b>x</b> @param\n\n</details>"`
  - posted: `"&lt;details>\n&lt;summary>s&lt;/summary>\n\n&lt;b>x&lt;/b> @&#8288;param\n\n&lt;/details>"`
- **a link whose title holds a backtick, over two lines**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ``"see [a](/u\n\"`\") <b>x</b> @param ` end"``
  - posted: ``"see [a](/u\n\"`\") &lt;b>x&lt;/b> @&#8288;param ` end"``
- **a first line that opens a fence, placed after the workflow words** (placed after the workflow words): the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"```php\n<b>x</b> @param\n```"````
  - posted: ````"\n\n```php\n<b>x</b> @param\n```"````
- **a first line of prose after the workflow words, then a fence** (placed after the workflow words): the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"do this <i>y</i> @here:\n\n```php\n<b>x</b> @param\n```"````
  - posted: ````"do this &lt;i>y&lt;/i> @&#8288;here:\n\n```php\n<b>x</b> @param\n```"````
- **inside a list item: prose, a fence, prose** (placed in a list item): the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"because <i>y</i> @here:\n\n```php\n<b>x</b> @param\n```\n\nand <i>y</i> @here"````
  - posted: ````"because &lt;i>y&lt;/i> @&#8288;here:\n\n  ```php\n  <b>x</b> @param\n  ```\n\n  and &lt;i>y&lt;/i> @&#8288;here"````
- **inside a list item: four spaces after a blank line** (placed in a list item): the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: `"because:\n\n    <b>x</b> @param\n\nand <i>y</i> @here"`
  - posted: `"because:\n\n      <b>x</b> @param\n\n  and &lt;i>y&lt;/i> @&#8288;here"`
- **a lone carriage return, a fence**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"first\r```\n<b>x</b> @param"````
  - posted: ````"first\n```\n<b>x</b> @param\n```"````
- **a fence under a list item, a line of its content at column 0**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n  ```\n  code\n<b>x</b> @param\n  ```\n\n<i>y</i> @here"````
  - posted: ````"> - item\n>   ```\n>   code\n> &lt;b>x&lt;/b> @&#8288;param\n>   ```\n>\n> &lt;i>y&lt;/i> @&#8288;here"````
- **a fence under a list item, a closing line indented four**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n  ```\n  code\n    ```\n  <b>x</b> @param\n  ```\n\n<i>y</i> @here"````
  - posted: ````"> - item\n>   ```\n>   code\n>     ```\n>   &lt;b>x&lt;/b> @&#8288;param\n>   ```\n>\n> &lt;i>y&lt;/i> @&#8288;here"````
- **a fence under an ordered item, its closing line at column 0**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"1. item\n   ```\n   code\n```\n<b>x</b> @param\n\n<i>y</i> @here"````
  - posted: ````"> 1. item\n>    ```\n>    code\n> ```\n> &lt;b>x&lt;/b> @&#8288;param\n>\n> &lt;i>y&lt;/i> @&#8288;here"````
- **a fence under a list item indented three, its content indented two**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n   ```\n  <b>x</b> @param\n   ```\n\n<i>y</i> @here"````
  - posted: ````"> - item\n>    ```\n>   &lt;b>x&lt;/b> @&#8288;param\n>    ```\n>\n> &lt;i>y&lt;/i> @&#8288;here"````
- **a list marker line that opens a fence**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- ```\n  <b>x</b> @param\n  ```\n\n<i>y</i> @here"````
  - posted: ````"> - ```\n>   &lt;b>x&lt;/b> @&#8288;param\n>   ```\n>\n> &lt;i>y&lt;/i> @&#8288;here"````
- **an ordered marker line that opens a tilde fence**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: `"1. ~~~\n   <b>x</b> @param\n   ~~~\n\n<i>y</i> @here"`
  - posted: `"> 1. ~~~\n>    &lt;b>x&lt;/b> @&#8288;param\n>    ~~~\n>\n> &lt;i>y&lt;/i> @&#8288;here"`
- **a fence under a list item, unclosed**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n  ```\n  <b>x</b> @param"````
  - posted: ````"> - item\n>   ```\n>   &lt;b>x&lt;/b> @&#8288;param"````
- **prose in the list item after its fence closes**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n  ```\n  code\n  ```\n  <b>x</b> @param\n\n<i>y</i> @here"````
  - posted: ````"> - item\n>   ```\n>   code\n>   ```\n>   &lt;b>x&lt;/b> @&#8288;param\n>\n> &lt;i>y&lt;/i> @&#8288;here"````
- **a fence indented two after a footnote definition**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"see[^1]\n\n[^1]: note\n  ```\n  <b>x</b> @param\n  ```\n\n<i>y</i> @here"````
  - posted: ````"> see[^1]\n>\n> [^1]: note\n>   ```\n>   &lt;b>x&lt;/b> @&#8288;param\n>   ```\n>\n> &lt;i>y&lt;/i> @&#8288;here"````
- **a line of hyphens under a line with a pipe (a heading, no table)**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ``"h |\n---\n| ` <b>x</b> @param | ` |"``
  - posted: ``"h |\n---\n| ` <b>x</b> @param | ` |"``
- **one hyphen under a line with a leading pipe (a heading, no table)**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ``"| h\n-\n| ` <b>x</b> @param | ` |"``
  - posted: ``"| h\n-\n| ` <b>x</b> @param | ` |"``
- **a table in a blockquote with a backtick in two cells**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ``"> | a | b |\n> |---|---|\n> | ` <b>x</b> @param | ` |"``
  - posted: ``"> | a | b |\n> |---|---|\n> | ` &lt;b>x&lt;/b> @&#8288;param | ` |"``
- **a table under a list item with a backtick in two cells**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ``"- | a | b |\n  |---|---|\n  | ` <b>x</b> @param | ` |"``
  - posted: ``"- | a | b |\n  |---|---|\n  | ` &lt;b>x&lt;/b> @&#8288;param | ` |"``
- **a table whose delimiter row holds a form feed**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ``"| a | b |\n|\f---|---|\n| ` <b>x</b> @param | ` |"``
  - posted: ``"| a | b |\n|\f---|---|\n| ` &lt;b>x&lt;/b> @&#8288;param | ` |"``
- **a table whose header has no pipe**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ``"a\n|-|\n| ` <b>x</b> @param | ` |"``
  - posted: ``"a\n|-|\n| ` &lt;b>x&lt;/b> @&#8288;param | ` |"``
- **a NUL before a fence run, then a fence**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"\u0000```\n<b>x</b> @param\n```\n<b>x</b> @param\n```\n\n<i>y</i> @here"````
  - posted: ````"\u0000```\n&lt;b>x&lt;/b> @&#8288;param\n```\n<b>x</b> @param\n```\n\n&lt;i>y&lt;/i> @&#8288;here"````
- **a line of hyphens under a paragraph with spans and no pipe**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ``"title `<b>x</b> @param`\n---\nmore `<b>x</b> @param`"``
  - posted: ``"title `<b>x</b> @param`\n---\nmore `<b>x</b> @param`"``
- **four spaces right after a closing fence line**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"<i>y</i> @here\n\n```\ncode\n```\n    <b>x</b> @param\n\n<i>y</i> @here"````
  - posted: ````"&lt;i>y&lt;/i> @&#8288;here\n\n```\ncode\n```\n    &lt;b>x&lt;/b> @&#8288;param\n\n&lt;i>y&lt;/i> @&#8288;here"````
- **an indented block, then a line that is not indented**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: `"<i>y</i> @here\n\n    <b>x</b> @param\nnot indented <i>y</i> @here\n\n<i>y</i> @here"`
  - posted: `"&lt;i>y&lt;/i> @&#8288;here\n\n    <b>x</b> @param\nnot indented &lt;i>y&lt;/i> @&#8288;here\n\n&lt;i>y&lt;/i> @&#8288;here"`
- **a line of pipes and spaces with no hyphen among lines with spans**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ``"a `<b>x</b> @param` b\n| |\nmore `<b>x</b> @param`"``
  - posted: ``"a `&lt;b>x&lt;/b> @&#8288;param` b\n| |\nmore `&lt;b>x&lt;/b> @&#8288;param`"``
- **a line of a no-break space, then four spaces**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: `"<i>y</i> @here\n[U+00A0]\n    <b>x</b> @param\n\n<i>y</i> @here"`
  - posted: `"&lt;i>y&lt;/i> @&#8288;here\n[U+00A0]\n    &lt;b>x&lt;/b> @&#8288;param\n\n&lt;i>y&lt;/i> @&#8288;here"`
- **a line of an ideographic space, then four spaces**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: `"<i>y</i> @here\n[U+3000]\n    <b>x</b> @param\n\n<i>y</i> @here"`
  - posted: `"&lt;i>y&lt;/i> @&#8288;here\n[U+3000]\n    &lt;b>x&lt;/b> @&#8288;param\n\n&lt;i>y&lt;/i> @&#8288;here"`
- **a line of a form feed, then four spaces**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: `"<i>y</i> @here\n\f\n    <b>x</b> @param\n\n<i>y</i> @here"`
  - posted: `"&lt;i>y&lt;/i> @&#8288;here\n\f\n    &lt;b>x&lt;/b> @&#8288;param\n\n&lt;i>y&lt;/i> @&#8288;here"`
- **a line of a line separator, then four spaces**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: `"<i>y</i> @here\n[U+2028]\n    <b>x</b> @param\n\n<i>y</i> @here"`
  - posted: `"&lt;i>y&lt;/i> @&#8288;here\n[U+2028]\n    &lt;b>x&lt;/b> @&#8288;param\n\n&lt;i>y&lt;/i> @&#8288;here"`
- **a fence whose info string holds a line separator**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"<i>y</i> @here\n\n```a[U+2028]b\n<b>x</b> @param\n```\n\n<i>y</i> @here"````
  - posted: ````"&lt;i>y&lt;/i> @&#8288;here\n\n```a[U+2028]b\n<b>x</b> @param\n```\n\n&lt;i>y&lt;/i> @&#8288;here"````
- **an unclosed fence whose info string holds a line separator**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"<i>y</i> @here\n\n```a[U+2028]b\n<b>x</b> @param"````
  - posted: ````"&lt;i>y&lt;/i> @&#8288;here\n\n```a[U+2028]b\n<b>x</b> @param\n```"````
- **a deep fence under a list item, then an unclosed fence at column 0**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n\n    ```\n    code\n    ```\n\n```\n<b>x</b> @param"````
  - posted: ````"> - item\n>\n>     ```\n>     code\n>     ```\n>\n> ```\n> &lt;b>x&lt;/b> @&#8288;param"````
- **a deep fence under a list item, then a closed fence at column 0**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n\n    ```\n    <b>x</b> @param\n    ```\n\n```\n<b>x</b> @param\n```\n\n<i>y</i> @here"````
  - posted: ````"> - item\n>\n>     ```\n>     &lt;b>x&lt;/b> @&#8288;param\n>     ```\n>\n> ```\n> &lt;b>x&lt;/b> @&#8288;param\n> ```\n>\n> &lt;i>y&lt;/i> @&#8288;here"````
- **a code span between dollar signs, over two lines**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ``"see $`<b>x</b> @param`$ here\nand `<b>x</b> @param`"``
  - posted: ``"see $&#8288;`<b>x</b> @param`$ here\nand `<b>x</b> @param`"``
- **a code span between dollar signs, one line**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ``"see $`<b>x</b> @param`$ here"``
  - posted: ``"see $&#8288;`<b>x</b> @param`$ here"``
- **a dollar sign before one span and after a later one**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ``"see $`a` and `<b>x</b> @param`$ end"``
  - posted: ``"see $&#8288;`a` and `<b>x</b> @param`$ end"``
- **a dollar sign, emphasis marks, a span**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ``"see $**`<b>x</b> @param`**$ and $_`<b>x</b> @param`_$ end"``
  - posted: ``"see $**`<b>x</b> @param`**$ and $_`<b>x</b> @param`_$ end"``
- **a dollar span in a text escaped whole by a link**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ``"see [l](/u) $`<b>x</b> @param`$ end"``
  - posted: ``"see [l](/u) $&#8288;`&lt;b>x&lt;/b> @&#8288;param`$ end"``
- **a math fence**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"<i>y</i> @here\n\n```math\n<b>x</b> @param\n```\n\n<i>y</i> @here"````
  - posted: ````"&lt;i>y&lt;/i> @&#8288;here\n\n```&#8288;math\n<b>x</b> @param\n```\n\n&lt;i>y&lt;/i> @&#8288;here"````
- **a math fence under a list item**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n  ``` math extra\n  <b>x</b> @param\n  ```\n\n<i>y</i> @here"````
  - posted: ````"> - item\n>   ``` math extra\n>   &lt;b>x&lt;/b> @&#8288;param\n>   ```\n>\n> &lt;i>y&lt;/i> @&#8288;here"````
- **a math fence whose word is written with a character reference**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"<i>y</i> @here\n\n```&#109;ath\n<b>x</b> @param\n```\n\n<i>y</i> @here"````
  - posted: ````"&lt;i>y&lt;/i> @&#8288;here\n\n```&#8288;&#109;ath\n<b>x</b> @param\n```\n\n&lt;i>y&lt;/i> @&#8288;here"````
- **a math fence with a space written as a reference after the word**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"<i>y</i> @here\n\n```math&#32;x\n<b>x</b> @param\n```\n\n<i>y</i> @here"````
  - posted: ````"&lt;i>y&lt;/i> @&#8288;here\n\n```&#8288;math&#32;x\n<b>x</b> @param\n```\n\n&lt;i>y&lt;/i> @&#8288;here"````
- **a math fence whose word follows a tab**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: `"<i>y</i> @here\n\n~~~\tmath\tx\n<b>x</b> @param\n~~~\n\n<i>y</i> @here"`
  - posted: `"&lt;i>y&lt;/i> @&#8288;here\n\n~~~\t&#8288;math\tx\n<b>x</b> @param\n~~~\n\n&lt;i>y&lt;/i> @&#8288;here"`
- **a one-line text that is a fence line**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"```php"````
  - posted: ````"```php\n```"````
- **a text escaped whole that ends in a paragraph line**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n  ```\n  <b>x</b> @param\n  ```\n\nlast <i>y</i> @here"````
  - posted: ````"> - item\n>   ```\n>   &lt;b>x&lt;/b> @&#8288;param\n>   ```\n>\n> last &lt;i>y&lt;/i> @&#8288;here"````
- **a one-line text that is a tilde fence line with words**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: `"~~~ <b>x</b> @param"`
  - posted: `"~~~ <b>x</b> @param\n~~~"`
- **a one-line text: a list marker and a fence run**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- ```"````
  - posted: ````"- ```"````
- **inside a list item: a first line that opens a fence** (placed in a list item): the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"```php\n<b>x</b> @param\n```"````
  - posted: ````"\n\n  ```php\n  <b>x</b> @param\n  ```"````
- **inside a list item: an indented block at the end** (placed in a list item): the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: `"because:\n\n    <b>x</b> @param"`
  - posted: `"because:\n\n      <b>x</b> @param"`
- **inside a list item: an unclosed fence at the end** (placed in a list item): the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"because:\n\n```\n<b>x</b> @param"````
  - posted: ````"because:\n\n  ```\n  <b>x</b> @param\n  ```"````
- **inside a list item: a list marker line that opens a fence** (placed in a list item): the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"because:\n- ```\n  <b>x</b> @param\n  ```\n\n<i>y</i> @here"````
  - posted: ````"\n\n  > because:\n  > - ```\n  >   &lt;b>x&lt;/b> @&#8288;param\n  >   ```\n  >\n  > &lt;i>y&lt;/i> @&#8288;here"````
- **inside a list item: a list whose fence is indented two** (placed in a list item): the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"because:\n- step\n  ```\n  <b>x</b> @param\n  ```\n\nand <i>y</i> @here"````
  - posted: ````"\n\n  > because:\n  > - step\n  >   ```\n  >   &lt;b>x&lt;/b> @&#8288;param\n  >   ```\n  >\n  > and &lt;i>y&lt;/i> @&#8288;here"````
- **inside a list item: a list whose fence is indented two and never closed** (placed in a list item): the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"because:\n- step\n  ```\n  <b>x</b> @param"````
  - posted: ````"\n\n  > because:\n  > - step\n  >   ```\n  >   &lt;b>x&lt;/b> @&#8288;param"````
- **after the workflow words: a list whose fence is indented two, then an unclosed fence at column 0** (placed after the workflow words): the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"do this:\n- step\n  ```\n  code\n  ```\n\n```\n<b>x</b> @param"````
  - posted: ````"\n\n> do this:\n> - step\n>   ```\n>   code\n>   ```\n>\n> ```\n> &lt;b>x&lt;/b> @&#8288;param"````
- **inside a list item: a list, then an unclosed fence at column 0 after a deep one** (placed in a list item): the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"because:\n- step\n\n      ```\n      code\n      ```\n\n```\n<b>x</b> @param"````
  - posted: ````"\n\n  > because:\n  > - step\n  >\n  >       ```\n  >       code\n  >       ```\n  >\n  > ```\n  > &lt;b>x&lt;/b> @&#8288;param"````
- **inside a list item: a block indented by a tab** (placed in a list item): the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: `"because:\n\n\t<b>x</b> @param\n\nand <i>y</i> @here"`
  - posted: `"because:\n\n      <b>x</b> @param\n\n  and &lt;i>y&lt;/i> @&#8288;here"`
- **inside a list item: a block indented four, then a line indented by a tab** (placed in a list item): the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: `"because:\n\n    <b>x</b> @param\n\t<b>x</b> @param\n\nand <i>y</i> @here"`
  - posted: `"because:\n\n      <b>x</b> @param\n      <b>x</b> @param\n\n  and &lt;i>y&lt;/i> @&#8288;here"`
- **inside a list item: a fence whose content is indented by a tab** (placed in a list item): the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"because:\n\n```\n\t<b>x</b> @param\n```"````
  - posted: ````"because:\n\n  ```\n      <b>x</b> @param\n  ```"````

**Every workflow line after a quoted text** (decision 21). The real workflow ran under the loop harness's mock with a description, a proposed fix and each field of a draft set to a text the scan escapes whole, ending in a paragraph line. The real `scripts/redline-gh.sh place` then moved all eight comments into the review body, one under a second cause so that a cause's sentence follows a quote. Each body was rendered. All 13 hold.

- **the inline comment of R1-1**: 1 quoted text, each ending in its own last line; "**R1-" 1 of 1 outside the quote; nothing live: true; the workflow's @author links: true
- **the inline comment of R1-2**: 1 quoted text, each ending in its own last line; "Proposed fix:" 1 of 1 outside the quote; "**R1-" 1 of 1 outside the quote; nothing live: true; the workflow's @author links: true
- **the inline comment of R1-3**: 1 quoted text, each ending in its own last line; "Could not confirm. Would confirm it:" 1 of 1 outside the quote; "**R1-" 1 of 1 outside the quote; nothing live: true; the workflow's @author links: true
- **the inline comment of R1-4**: 1 quoted text, each ending in its own last line; "The cause is in code this pull request did not change." 1 of 1 outside the quote; "**R1-" 1 of 1 outside the quote; nothing live: true; the workflow's @author links: true
- **the inline comment of R1-5**: 1 quoted text, each ending in its own last line; "This one is left to @author: repository rule" 1 of 1 outside the quote; "**R1-" 1 of 1 outside the quote; nothing live: true; the workflow's @author links: true
- **the inline comment of R1-6**: 1 quoted text, each ending in its own last line; "Proposed fix:" 1 of 1 outside the quote; "Could not confirm. Would confirm it:" 1 of 1 outside the quote; "The cause is in code this pull request did not change." 1 of 1 outside the quote; "This one is left to @author: repository rule" 1 of 1 outside the quote; "**R1-" 1 of 1 outside the quote; nothing live: true; the workflow's @author links: true
- **the inline comment of R1-7**: 1 quoted text, each ending in its own last line; "Proposed fix:" 1 of 1 outside the quote; "The cause is in code this pull request did not change." 1 of 1 outside the quote; "**R1-" 1 of 1 outside the quote; nothing live: true; the workflow's @author links: true
- **the inline comment of R1-8**: 1 quoted text, each ending in its own last line; "Proposed fix:" 1 of 1 outside the quote; "**R1-" 1 of 1 outside the quote; nothing live: true; the workflow's @author links: true
- **the drafted issue of R1-1**: 1 quoted text, each ending in its own last line; "- **Where:**" 1 of 1 outside the quote; "- **Why it is not fixed in #114:**" 1 of 1 outside the quote; "- **Proposed fix:**" 1 of 1 outside the quote; "Deferred from pull request #114 by Redline" 1 of 1 outside the quote; nothing live: true; the workflow's @author links: true
- **the drafted issue of R1-2**: 1 quoted text, each ending in its own last line; "- **Where:**" 1 of 1 outside the quote; "- **Why it is not fixed in #114:**" 1 of 1 outside the quote; "- **Proposed fix:**" 1 of 1 outside the quote; "Deferred from pull request #114 by Redline" 1 of 1 outside the quote; nothing live: true; the workflow's @author links: true
- **the drafted issue of R1-3**: 1 quoted text, each ending in its own last line; "- **Where:**" 1 of 1 outside the quote; "- **Why it is not fixed in #114:**" 1 of 1 outside the quote; "- **Proposed fix:**" 1 of 1 outside the quote; "Deferred from pull request #114 by Redline" 1 of 1 outside the quote; nothing live: true; the workflow's @author links: true
- **the drafted issue of R1-4**: 3 quoted texts, each ending in its own last line; "- **Why it is not fixed in #114:**" 1 of 1 outside the quote; "- **Proposed fix:**" 1 of 1 outside the quote; "Deferred from pull request #114 by Redline" 1 of 1 outside the quote; nothing live: true; the workflow's @author links: true
- **the review body with all eight comments moved into it by place**: 8 quoted texts, each ending in its own last line; "Proposed fix:" 4 of 4 outside the quote; "Could not confirm. Would confirm it:" 2 of 2 outside the quote; "The cause is in code this pull request did not change." 3 of 3 outside the quote; "This one is left to @author: repository rule" 2 of 2 outside the quote; "The line is not in the pull request's diff:" 1 of 1 outside the quote; "**R1-" 16 of 16 outside the quote; "### Not placed inline" 1 of 1 outside the quote; nothing live: true; the workflow's @author links: true

**The dollar form** (decision 20). Each text was rendered as it is shown; the first four groups are as an agent would write them, to learn how GitHub pairs the form.

- **M1 a span ending in a dollar, prose, a span starting with a dollar**: nothing live
  - in: ``"use `<b>x</b> @param $` mid `$ <b>y</b> @here` end"``
  - out: `<p>use <code>&lt;b&gt;x&lt;/b&gt; @param $</code> mid <code>$ &lt;b&gt;y&lt;/b&gt; @here</code> end</p>`
- **M2 dollar before the first span, dollar after the second**: a tag or a mention is live
  - in: ``"see $`a` and `<b>x</b> @param`$ end"``
  - out: `<p>see <math-renderer>$a&lt;/code&gt; and &lt;code&gt;&amp;lt;b&amp;gt;x&amp;lt;/b&amp;gt; <a href="https://github.com/PARAM">@PARAM</a>$</math-renderer> end</p>`
- **M3 a span after a dollar and a span before a dollar, reversed**: nothing live
  - in: ``"see `<b>x</b> @param`$ and $`b` end"``
  - out: `<p>see <code>&lt;b&gt;x&lt;/b&gt; @param</code>$ and $<code>b</code> end</p>`
- **M4 two backticks open, one closes**: a tag or a mention is live
  - in: ```"see $``<b>x</b> @param`$ end"```
  - out: ```<p>see $``<b>x</b> @param`$ end</p>```
- **M5 one backtick opens, two close**: a tag or a mention is live
  - in: ```"see $`<b>x</b> @param``$ end"```
  - out: ```<p>see $`<b>x</b> @param``$ end</p>```
- **M6 a digit after the closing dollar**: a tag or a mention is live
  - in: ``"see $`<b>x</b> @param`$1 end"``
  - out: `<p>see <math-renderer>$&amp;lt;b&amp;gt;x&amp;lt;/b&amp;gt; <a href="https://github.com/PARAM">@PARAM</a>$</math-renderer>1 end</p>`
- **M7 a letter each side**: a tag or a mention is live
  - in: ``"x$`<b>x</b> @param`$y"``
  - out: `<p>x<math-renderer>$&amp;lt;b&amp;gt;x&amp;lt;/b&amp;gt; <a href="https://github.com/PARAM">@PARAM</a>$</math-renderer>y</p>`
- **M8 the span over two lines**: a tag or a mention is live
  - in: ``"see $`<b>x</b>\n@param`$ end"``
  - out: `<p>see <math-renderer>$&amp;lt;b&amp;gt;x&amp;lt;/b&amp;gt; <a href="https://github.com/PARAM">@PARAM</a>$</math-renderer> end</p>`
- **M9 a regex span ending in a dollar, then a mention span ending in a dollar**: nothing live
  - in: ``"match `^a$` then `<b>x</b> @param`$ end"``
  - out: `<p>match <code>^a$</code> then <code>&lt;b&gt;x&lt;/b&gt; @param</code>$ end</p>`
- **M10 a span ending in a dollar directly before a span**: nothing live
  - in: ```"match `^a$``<b>x</b> @param`$ end"```
  - out: ```<p>match <code>^a$``&lt;b&gt;x&lt;/b&gt; @param</code>$ end</p>```
- **M11 a span ending in a dollar, a space, a span, a dollar**: nothing live
  - in: ``"match `^a$` `<b>x</b> @param`$ end"``
  - out: `<p>match <code>^a$</code> <code>&lt;b&gt;x&lt;/b&gt; @param</code>$ end</p>`
- **M12 dollar, span, dollar inside a longer span**: nothing live
  - in: ```"see `` $`<b>x</b> @param`$ `` end"```
  - out: ``<p>see <code>$`&lt;b&gt;x&lt;/b&gt; @param`$</code> end</p>``
- **M13 dollar span whose content ends in a backslash**: nothing live
  - in: ``"see $`<b>x</b> @param\\`$ end"``
  - out: `<p>see $<code>&lt;b&gt;x&lt;/b&gt; @param\</code>$ end</p>`
- **M14 an unpaired backtick after a dollar, then a paired span and a dollar**: a tag or a mention is live
  - in: ``"see $` and `<b>x</b> @param`$ end"``
  - out: ``<p>see $<code>and</code><b>x</b> @param`$ end</p>``
- **N1 across paragraphs**: nothing live
  - in: ``"see $`a` one\n\ntwo `<b>x</b> @param`\n\nthree `b`$ end"``
  - out: `<p>see $<code>a</code> one</p>\n<p>two <code>&lt;b&gt;x&lt;/b&gt; @param</code></p>\n<p>three <code>b</code>$ end</p>`
- **N2 across a fenced block**: nothing live
  - in: ````"see $`a` one\n\n```\n<b>x</b> @param\n```\n\nthree `b`$ end"````
  - out: `<p>see $<code>a</code> one</p>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p>three <code>b</code>$ end</p>`
- **N3 across list items**: nothing live
  - in: ``"- one $`a`\n- two `<b>x</b> @param`\n- three `b`$"``
  - out: `<ul>\n<li>one $<code>a</code></li>\n<li>two <code>&lt;b&gt;x&lt;/b&gt; @param</code></li>\n<li>three <code>b</code>$</li>\n</ul>`
- **N4 across lines of one paragraph, separate spans**: nothing live
  - in: ``"see $`a`\nmid `<b>x</b> @param`\nend `b`$ x"``
  - out: `<p>see $<code>a</code><br>\nmid <code>&lt;b&gt;x&lt;/b&gt; @param</code><br>\nend <code>b</code>$ x</p>`
- **N5 the dollar as a reference**: a tag or a mention is live
  - in: ``"see &#36;`<b>x</b> @param`&#36; end"``
  - out: `<p>see <math-renderer>$&amp;lt;b&amp;gt;x&amp;lt;/b&amp;gt; <a href="https://github.com/PARAM">@PARAM</a>$</math-renderer> end</p>`
- **N6 the joiner reference between the dollar and the span**: nothing live
  - in: ``"see $&#8288;`<b>x</b> @param`$ end"``
  - out: `<p>see $[U+2060]<code>&lt;b&gt;x&lt;/b&gt; @param</code>$ end</p>`
- **N7 the joiner reference after the opening dollar, two spans**: nothing live
  - in: ``"see $&#8288;`a` and `<b>x</b> @param`$ end"``
  - out: `<p>see $[U+2060]<code>a</code> and <code>&lt;b&gt;x&lt;/b&gt; @param</code>$ end</p>`
- **N8 the joiner reference before the closing dollar only**: nothing live
  - in: ``"see $`<b>x</b> @param`&#8288;$ end"``
  - out: `<p>see $<code>&lt;b&gt;x&lt;/b&gt; @param</code>[U+2060]$ end</p>`
- **N9 a finding line and the next: a title ending its span after a dollar, the next title closing**: nothing live
  - in: ``"- **R1-1** · low · `app/x.php:1` · uses $`a`\n- **R1-2** · low · `app/y.php:2` · binds `<b>x</b> @param` here\n- **R1-3** · low · `app/z.php:3` · ends `b`$ there"``
  - out: `<ul>\n<li><strong>R1-1</strong> · low · <code>app/x.php:1</code> · uses $<code>a</code></li>\n<li><strong>R1-2</strong> · low · <code>app/y.php:2</code> · binds <code>&lt;b&gt;x&lt;/b&gt; @param</code> here</li>\n<li><strong>R1-3</strong> · low · <code>app/z.php:3</code> · ends <code>b</code>$ there</li>\n</ul>`
- **N10 across a heading**: nothing live
  - in: ``"see $`a`\n\n### Heading `<b>x</b> @param`\n\nend `b`$"``
  - out: `<p>see $<code>a</code></p>\n<h3>Heading <code>&lt;b&gt;x&lt;/b&gt; @param</code></h3>\n<p>end <code>b</code>$</p>`
- **N11 across bold**: a tag or a mention is live
  - in: ``"see **$`a`** and `<b>x</b> @param` then **`b`$**"``
  - out: `<p>see <strong><math-renderer>$a&lt;/code&gt;&lt;/strong&gt; and &lt;code&gt;&amp;lt;b&amp;gt;x&amp;lt;/b&amp;gt; <a href="https://github.com/PARAM">@PARAM</a>&lt;/code&gt; then &lt;strong&gt;&lt;code&gt;b$</math-renderer></strong></p>`
- **N12 inside one bold, across to plain text**: a tag or a mention is live
  - in: ``"**uses $`a` here** then `<b>x</b> @param` and `b`$ end"``
  - out: `<p><strong>uses <math-renderer>$a&lt;/code&gt; here&lt;/strong&gt; then &lt;code&gt;&amp;lt;b&amp;gt;x&amp;lt;/b&amp;gt; <a href="https://github.com/PARAM">@PARAM</a>&lt;/code&gt; and &lt;code&gt;b$</math-renderer> end</strong></p>`

**The joiner's reference in the form, and two free texts on one line.**

- **P1 a math fence, the joiner reference before math**: nothing live
  - in: ````"```&#8288;math\n<b>x</b> @param\n```\n\nafter"````
  - out: `<pre lang="[U+2060]math"><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p>after</p>`
- **P2 a tilde math fence, the joiner reference before math**: nothing live
  - in: `"~~~&#8288;math\n<b>x</b> @param\n~~~\n\nafter"`
  - out: `<pre lang="[U+2060]math"><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p>after</p>`
- **P3 a math fence with a space and more words, the reference before math**: nothing live
  - in: ````"``` &#8288;math extra\n<b>x</b> @param\n```\n\nafter"````
  - out: `<pre lang="[U+2060]math"><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p>after</p>`
- **P4 two free texts on one handoff line, the first escaped whole by a trigger, the second with its span kept**: a tag or a mention is live
  - in: ``"- **R1-1** uses $`a` &lt;c>: see `<b>x</b> @param` and `b`$ · decided by: redline"``
  - out: `<ul>\n<li>\n<strong>R1-1</strong> uses <math-renderer>$a&lt;/code&gt; &amp;lt;c&amp;gt;: see &lt;code&gt;&amp;lt;b&amp;gt;x&amp;lt;/b&amp;gt; <a href="https://github.com/PARAM">@PARAM</a>&lt;/code&gt; and &lt;code&gt;b$</math-renderer> · decided by: redline</li>\n</ul>`
- **P5 the same line with the joiner reference after the dollar**: nothing live
  - in: ``"- **R1-1** uses $&#8288;`a` &lt;c>: see `<b>x</b> @param` and `b`$ · decided by: redline"``
  - out: `<ul>\n<li><strong>R1-1</strong> uses $[U+2060]<code>a</code> &lt;c&gt;: see <code>&lt;b&gt;x&lt;/b&gt; @param</code> and <code>b</code>$ · decided by: redline</li>\n</ul>`
- **P6 a dollar at the end of a title in bold, then a span on the same line**: nothing live
  - in: ``"**cost in $**`<b>x</b> @param`$ end"``
  - out: `<p><strong>cost in $</strong><code>&lt;b&gt;x&lt;/b&gt; @param</code>$ end</p>`
- **P7 a dollar, a closing bold, a span**: nothing live
  - in: ``"see **$**`<b>x</b> @param`$ end"``
  - out: `<p>see <strong>$</strong><code>&lt;b&gt;x&lt;/b&gt; @param</code>$ end</p>`
- **P8 a dollar, the joiner reference, a span whose content is a formula**: nothing live
  - in: ``"see $&#8288;`x^2`$ end"``
  - out: `<p>see $[U+2060]<code>x^2</code>$ end</p>`

**A summary that begins with a fence run, and a one-line description that is one.**

- **a summary that opens with a fence and holds a newline, as 0.5.2 posts it today**: the lines after it are shown as code
  - in: ````"Redline round 1 · reviewed abc1234\n\n```php&#10;echo 1;\n\n- **R1-1** · correctness · low · confirmed · `app/x.php:1` · a title\n\nThe closing line."````
  - out: ``<p>Redline round 1 · reviewed abc1234</p>\n<div><pre>- **<span>R1</span>-<span>1</span>** · correctness · low · confirmed · `<span>app/x.php:1</span>` · a title\n\nThe closing line.</pre></div>``
- **a one-line summary that is a tilde fence line**: the lines after it are shown as code
  - in: ``"Redline round 1 · reviewed abc1234\n\n~~~ note\n\n- **R1-1** · correctness · low · confirmed · `app/x.php:1` · a title\n\nThe closing line."``
  - out: ``<p>Redline round 1 · reviewed abc1234</p>\n<pre lang="note"><code>\n- **R1-1** · correctness · low · confirmed · `app/x.php:1` · a title\n\nThe closing line.\n</code></pre>``
- **the same, its run written as references**: nothing live
  - in: ``"Redline round 1 · reviewed abc1234\n\n&#96;&#96;&#96;php&#10;echo 1;\n\n- **R1-1** · correctness · low · confirmed · `app/x.php:1` · a title\n\nThe closing line."``
  - out: ````<p>Redline round 1 · reviewed abc1234</p>\n<p>```php\necho 1;</p>\n<ul>\n<li><strong>R1-1</strong> · correctness · low · confirmed · <code>app/x.php:1</code> · a title</li>\n</ul>\n<p>The closing line.</p>````
- **the tilde line, its run written as references**: nothing live
  - in: ``"Redline round 1 · reviewed abc1234\n\n&#126;&#126;&#126; note\n\n- **R1-1** · correctness · low · confirmed · `app/x.php:1` · a title\n\nThe closing line."``
  - out: `<p>Redline round 1 · reviewed abc1234</p>\n<p>~~~ note</p>\n<ul>\n<li><strong>R1-1</strong> · correctness · low · confirmed · <code>app/x.php:1</code> · a title</li>\n</ul>\n<p>The closing line.</p>`
- **a summary indented three that opens a fence, references after the indent**: nothing live
  - in: ``"Redline round 1 · reviewed abc1234\n\n   &#96;&#96;&#96;&#96; x\n\n- **R1-1** · correctness · low · confirmed · `app/x.php:1` · a title\n\nThe closing line."``
  - out: `````<p>Redline round 1 · reviewed abc1234</p>\n<p>```` x</p>\n<ul>\n<li><strong>R1-1</strong> · correctness · low · confirmed · <code>app/x.php:1</code> · a title</li>\n</ul>\n<p>The closing line.</p>`````
- **a one-line description that is a fence line, closed by the scan**: nothing live
  - in: ````"**R1-1** · correctness · low · confirmed\n\n**a title**\n\n```php\n```\n\nProposed fix: x\n\nThe closing line."````
  - out: `<p><strong>R1-1</strong> · correctness · low · confirmed</p>\n<p><strong>a title</strong></p>\n<div><pre></pre></div>\n<p>Proposed fix: x</p>\n<p>The closing line.</p>`

**Other constructs, as written:** a NUL, a table inside a container, a `suggestion` fence, an info string that is an at-word; more dollar forms, a fence run as references, and lines of other white space; then a `math` info string with other characters around the word.

- **a fence whose info string holds a NUL**: nothing live
  - in: ````"```a\u0000b\n<b>x</b> @param\n```\n\nafter"````
  - out: `<pre lang="a[U+FFFD]b"><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p>after</p>`
- **a NUL before a fence run**: a tag or a mention is live
  - in: ````"\u0000```\n<b>x</b> @param\n```\n\nafter"````
  - out: ````<p>[U+FFFD]```<br>\n<b>x</b> <a href="https://github.com/PARAM">@PARAM</a></p>\n<pre><code>\nafter\n</code></pre>````
- **a table in a blockquote, a backtick in two cells**: a tag or a mention is live
  - in: ``"> | a | b |\n> |---|---|\n> | ` <b>x</b> @param | ` |"``
  - out: ``<blockquote>\n<markdown-accessiblity-table><table role="table">\n<thead>\n<tr>\n<th>a</th>\n<th>b</th>\n</tr>\n</thead>\n<tbody>\n<tr>\n<td>` <b>x</b> <a href="https://github.com/PARAM">@PARAM</a></td>\n<td>`</td>\n</tr>\n</tbody>\n</table></markdown-accessiblity-table>\n</blockquote>``
- **a table under a list item, a backtick in two cells**: a tag or a mention is live
  - in: ``"- | a | b |\n  |---|---|\n  | ` <b>x</b> @param | ` |"``
  - out: ``<ul>\n<li>\n<markdown-accessiblity-table><table role="table">\n<thead>\n<tr>\n<th>a</th>\n<th>b</th>\n</tr>\n</thead>\n<tbody>\n<tr>\n<td>` <b>x</b> <a href="https://github.com/PARAM">@PARAM</a></td>\n<td>`</td>\n</tr>\n</tbody>\n</table></markdown-accessiblity-table>\n</li>\n</ul>``
- **a table whose delimiter row holds a form feed**: a tag or a mention is live
  - in: ``"| a | b |\n|\f---|---|\n| ` <b>x</b> @param | ` |"``
  - out: ``<markdown-accessiblity-table><table role="table">\n<thead>\n<tr>\n<th>a</th>\n<th>b</th>\n</tr>\n</thead>\n<tbody>\n<tr>\n<td>` <b>x</b> <a href="https://github.com/PARAM">@PARAM</a></td>\n<td>`</td>\n</tr>\n</tbody>\n</table></markdown-accessiblity-table>``
- **a suggestion fence**: nothing live
  - in: ````"```suggestion\n<b>x</b> @param\n```"````
  - out: `<pre lang="suggestion"><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>`
- **a fence whose info string is an at-word**: nothing live
  - in: ````"```@param\ncode\n```"````
  - out: `<pre lang="@param"><code>code\n</code></pre>`
- **two spans that each hold a dollar, a bare mention between**: a tag or a mention is live
  - in: ``"use `$a` and @here and `$b`"``
  - out: `<p>use <code>$a</code> and <a href="https://github.com/here">@here</a> and <code>$b</code></p>`
- **inline dollars around prose and a span**: nothing live
  - in: ``"x $a `<b>x</b> @param` b$ y"``
  - out: `<p>x $a <code>&lt;b&gt;x&lt;/b&gt; @param</code> b$ y</p>`
- **inline dollars tight around a span with a letter each side**: nothing live
  - in: ``"x $a`<b>x</b> @param`b$ y"``
  - out: `<p>x $a<code>&lt;b&gt;x&lt;/b&gt; @param</code>b$ y</p>`
- **a dollars block holding a span line**: nothing live
  - in: ``"$$\n`<b>x</b> @param`\n$$"``
  - out: `<p>$$<br>\n<code>&lt;b&gt;x&lt;/b&gt; @param</code><br>\n$$</p>`
- **math then span then math**: nothing live
  - in: ``"$a$`<b>x</b> @param`$b$"``
  - out: `<p><math-renderer>$a$</math-renderer><code>&lt;b&gt;x&lt;/b&gt; @param</code><math-renderer>$b$</math-renderer></p>`
- **a span holding dollars around a mention**: nothing live
  - in: ``"see `$<b>x</b> @param$` here"``
  - out: `<p>see <code>$&lt;b&gt;x&lt;/b&gt; @param$</code> here</p>`
- **backslash parens around a span**: nothing live
  - in: ``"see \\(`<b>x</b> @param`\\) here"``
  - out: `<p>see (<code>&lt;b&gt;x&lt;/b&gt; @param</code>) here</p>`
- **the dollar span, escaped whole as the one-line rule would**: nothing live
  - in: ``"see $`&lt;b>x&lt;/b> @&#8288;param`$ here"``
  - out: `<p>see <math-renderer>$&amp;amp;lt;b&amp;gt;x&amp;amp;lt;/b&amp;gt; @&amp;amp;#8288;param$</math-renderer> here</p>`
- **a math fence with the joiner reference after the at sign**: nothing live
  - in: ````"```math\n<b>x</b> @&#8288;param\n```"````
  - out: `<math-renderer>$$&lt;b&gt;x&lt;/b&gt; @&amp;#8288;param$$</math-renderer>`
- **a math fence, info string math with a comma**: nothing live
  - in: ````"```math,x\n<b>x</b> @param\n```"````
  - out: `<pre lang="math,x"><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>`
- **a math fence, info string in braces**: nothing live
  - in: ````"```{math}\n<b>x</b> @param\n```"````
  - out: `<pre lang="{math}"><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>`
- **a fence whose second word is math**: nothing live
  - in: ````"```latex math\n<b>x</b> @param\n```"````
  - out: `<div><pre>&lt;b&gt;x&lt;/b&gt; @param</pre></div>`
- **a fence, info string mathematica**: nothing live
  - in: ````"```mathematica\n<b>x</b> @param\n```"````
  - out: `<div><pre><span>&lt;</span><span>b</span><span>&gt;</span><span>x</span><span>&lt;</span><span>/</span><span>b</span><span>&gt;</span> <span>@</span><span>param</span></pre></div>`
- **a math fence under a list item**: a tag or a mention is live
  - in: ````"- item\n  ```math\n  <b>x</b> @param\n  ```"````
  - out: `<ul>\n<li>item\n<math-renderer>$$&lt;b&gt;x&lt;/b&gt; <a href="https://github.com/PARAM">@PARAM</a>$$</math-renderer>\n</li>\n</ul>`
- **a fence run written as references**: nothing live
  - in: `"before\n\n&#96;&#96;&#96;php\n&lt;b>x&lt;/b> @&#8288;param\n&#96;&#96;&#96;\n\nThe closing line."`
  - out: ````<p>before</p>\n<p>```php<br>\n&lt;b&gt;x&lt;/b&gt; @[U+2060]param<br>\n```</p>\n<p>The closing line.</p>````
- **a tilde run written as references**: nothing live
  - in: `"before\n\n&#126;&#126;&#126;\n&lt;b>x&lt;/b> @&#8288;param\n\nThe closing line."`
  - out: `<p>before</p>\n<p>~~~<br>\n&lt;b&gt;x&lt;/b&gt; @[U+2060]param</p>\n<p>The closing line.</p>`
- **a line of an ideographic space, then four spaces**: a tag or a mention is live
  - in: `"p <i>y</i>\n[U+3000]\n    <b>x</b> @param"`
  - out: `<p>p <i>y</i><br>\n[U+3000]<br>\n<b>x</b> <a href="https://github.com/PARAM">@PARAM</a></p>`
- **a line of a zero width space, then four spaces**: a tag or a mention is live
  - in: `"p <i>y</i>\n[U+200B]\n    <b>x</b> @param"`
  - out: `<p>p <i>y</i><br>\n[U+200B]<br>\n<b>x</b> <a href="https://github.com/PARAM">@PARAM</a></p>`
- **a line of a form feed, then four spaces**: a tag or a mention is live
  - in: `"p <i>y</i>\n\f\n    <b>x</b> @param"`
  - out: `<p>p <i>y</i><br>\n[U+000C]<br>\n<b>x</b> <a href="https://github.com/PARAM">@PARAM</a></p>`
- **a line of a line separator, then four spaces**: a tag or a mention is live
  - in: `"p <i>y</i>\n[U+2028]\n    <b>x</b> @param"`
  - out: `<p>p <i>y</i><br>\n[U+2028]<br>\n<b>x</b> <a href="https://github.com/PARAM">@PARAM</a></p>`
- **a fence, info string math:x**: nothing live
  - in: ````"```math:x\n<b>x</b> @param\n```"````
  - out: `<pre lang="math:x"><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>`
- **a fence, info string math;x**: nothing live
  - in: ````"```math;x\n<b>x</b> @param\n```"````
  - out: `<pre lang="math;x"><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>`
- **a fence, info string math{x}**: nothing live
  - in: ````"```math{x}\n<b>x</b> @param\n```"````
  - out: `<pre lang="math{x}"><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>`
- **a fence, info string .math**: nothing live
  - in: ````"```.math\n<b>x</b> @param\n```"````
  - out: `<pre lang=".math"><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>`
- **a fence, info string math=1**: nothing live
  - in: ````"```math=1\n<b>x</b> @param\n```"````
  - out: `<pre lang="math=1"><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>`
- **a fence, info string math and a quote**: nothing live
  - in: ````"```math\"\n<b>x</b> @param\n```"````
  - out: `<pre lang="math&quot;"><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>`
- **a fence, info string math, a form feed, x**: nothing live
  - in: ````"```math\fx\n<b>x</b> @param\n```"````
  - out: `<pre lang="math[U+000C]x"><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>`
- **a fence, info string a form feed, math**: nothing live
  - in: ````"```\fmath\n<b>x</b> @param\n```"````
  - out: `<pre lang="[U+000C]math"><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>`
- **a fence, info string math, a vertical tab, x**: nothing live
  - in: ````"```math\u000bx\n<b>x</b> @param\n```"````
  - out: `<pre lang="math[U+FFFD]x"><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>`
- **a fence, info string math, a no-break space, x**: nothing live
  - in: ````"```math[U+00A0]x\n<b>x</b> @param\n```"````
  - out: `<pre lang="math[U+00A0]x"><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>`
- **a fence, info string math, a line separator, x**: nothing live
  - in: ````"```math[U+2028]x\n<b>x</b> @param\n```"````
  - out: `<pre lang="math[U+2028]x"><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>`
- **a fence, info string math, a tab, x**: a tag or a mention is live
  - in: ````"```math\tx\n<b>x</b> @param\n```"````
  - out: `<math-renderer>$$&lt;b&gt;x&lt;/b&gt; <a href="https://github.com/PARAM">@PARAM</a>$$</math-renderer>`
- **a fence, info string a tab, math**: a tag or a mention is live
  - in: ````"```\tmath\n<b>x</b> @param\n```"````
  - out: `<math-renderer>$$&lt;b&gt;x&lt;/b&gt; <a href="https://github.com/PARAM">@PARAM</a>$$</math-renderer>`
- **a fence, info string math, a NUL**: nothing live
  - in: ````"```math\u0000\n<b>x</b> @param\n```"````
  - out: `<pre lang="math[U+FFFD]"><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>`
- **a fence, info string math-x**: nothing live
  - in: ````"```math-x\n<b>x</b> @param\n```"````
  - out: `<pre lang="math-x"><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>`
- **a fence, info string math.x**: nothing live
  - in: ````"```math.x\n<b>x</b> @param\n```"````
  - out: `<pre lang="math.x"><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>`
- **a fence, info string math/x**: nothing live
  - in: ````"```math/x\n<b>x</b> @param\n```"````
  - out: `<pre lang="math/x"><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>`
- **a fence, info string math&#32;x (a space as a reference)**: a tag or a mention is live
  - in: ````"```math&#32;x\n<b>x</b> @param\n```"````
  - out: `<math-renderer>$$&lt;b&gt;x&lt;/b&gt; <a href="https://github.com/PARAM">@PARAM</a>$$</math-renderer>`
- **a fence, info string &#109;ath (m as a reference)**: a tag or a mention is live
  - in: ````"```&#109;ath\n<b>x</b> @param\n```"````
  - out: `<math-renderer>$$&lt;b&gt;x&lt;/b&gt; <a href="https://github.com/PARAM">@PARAM</a>$$</math-renderer>`
- **a fence, info string math\ x (a backslash)**: nothing live
  - in: ````"```math\\ x\n<b>x</b> @param\n```"````
  - out: `<pre lang="math\"><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>`

### Task 4: replies and the handoff (2026-11-30, `76f49dc`)

**The task stopped for the user before it was built.** The plan mapped each free part of a reply and of a handoff line through the rule on its own. Rendered that way, two free texts in one paragraph leak: a backtick left open in the first pairs with the opening backtick of a code span in the second, and that span's text is live. It is live at 0.5.1 too, on #87's lines: a finding line whose title leaves a backtick open, with a span on its Would confirm line. Three questions were put, one at a time; the answers are decisions 22 and 23 in `shape.md`, and the third, where `place`'s rule lives, is recorded under decision 23.

**Red, then green.** With the pins written and the earlier pins edited, `node tests/loop-test.mjs` run against the workflow file as Task 3 committed it printed `2126 checks passed, 87 failed`. As built it prints `2213 checks passed, 0 failed`.

**What was built.**

- **The rule.** `inert` writes every backtick outside a code span as `&#96;`, and `readBack` turns it back. A quoted text keeps its backticks and ends with a bare `>` line. `inCode` writes a value as code, and twelve sites call it.
- **Sentences as parts.** A reply (`replyBody`) and an outcome (`outcomeParts`) are lists of parts: the workflow's own words, a free text of any length (`said`), a one-line field (`field`), a text reposted as read (`asRead`). `plainSentence` joins them as written, for the record, the result and every prompt. `postedSentence` posts them: a field and a one-line text through the one-line rule, a text of several lines through the block rule, and whatever follows such a text in a paragraph of its own.
- **The handoff.** Every list line, the Left to lines and the Earlier rounds lines are posted from parts, as list items. The parts of each finding's outcome are kept in a map beside the round's record. The Commits list escapes each subject.
- **The earlier threads.** A resolved finding's why and a carried finding's knownAs are escaped in their replies.

**Where it differs from the plan.**

- **A backtick outside a code span is a reference** (decision 22). The plan had no such rule. It changes #87's lines, the one-line rule of Task 2 and the block rule of Task 3: `postedText`, `readBack`, the dollar clause, `unfenced`, and a quote's last line.
- **A value in backticks goes through `inCode`** (decision 23). The plan had no such helper. `prior-findings` reads a path off the finding line, so until Task 5 teaches it the longer run, a finding whose path holds a backtick is not read back; it was not read back before either, since the reader's pattern stops at the first backtick.
- **A text of several lines posts its first line on the workflow's line, as planned,** and the block rule reads that line alone: every part before it on the line is closed by decision 22, and the workflow's own backticks come in pairs.
- **A sentence carried as a decision's notes is posted from its parts,** through a map keyed by the sentence. The plan said only that the workflow's own mention inside such a sentence stays as written.
- **The posted outcome is kept as parts, not as a second string,** so a handoff line composes the title, the outcome and its paragraphs in one pass.
- **The sentence for a left finding nobody decided is left as it was.** No scenario reaches it: every such finding is decided by the person or by the autopilot before its outcome is written.
- **Pins that held before the task** are seen red under a mutation: the three that say the record, the result and the next reviewer's prompt hold an outcome plain (R23), and the command and login example (T11).
- **Four sites hold a value of the workflow's own** (a draft's path, twice, a round's spec folder, the command with its login example). No input reaches them, so no posted byte shows whether they call the helper; one check reads the source for the five calls instead.

**Clauses dropped because no sentence reaches them:** a field, and a reposted text, that begin a paragraph (each always follows words of the workflow's on its line); a guard that only free parts can end with a line break (the workflow's words and a field never hold one).

**Mutations.** 73, each run through the harness loaded against a mutated copy in the temp directory. Each printed a count and went red on the code as built. T is the rule, V the sites of `inCode`, S the composer, R the sentences.

- R01, a commit subject in a reply is the workflows own words: `2209 checks passed, 4 failed`
- R02, a decline reason in a reply is the workflows own words: `2210 checks passed, 3 failed`
- R03, a decline reason on a handoff line is the workflows own words: `2210 checks passed, 3 failed`
- R04, a not-picked reason in a reply is the workflows own words: `2212 checks passed, 1 failed`
- R05, a not-picked reason on a handoff line is the workflows own words: `2212 checks passed, 1 failed`
- R06, a no-change why in a reply is the workflows own words: `2212 checks passed, 1 failed`
- R07, a rule reason in a reply is the workflows own words: `2210 checks passed, 3 failed`
- R08, a left findings notes in a reply are the workflows own words: `2210 checks passed, 3 failed`
- R09, a left findings notes on a handoff line are the workflows own words: `2209 checks passed, 4 failed`
- R10, a restatement is the workflows own words: `2206 checks passed, 7 failed`
- R11, a choice is the workflows own words: `2212 checks passed, 1 failed`
- R12, the autopilot sentence about a rule is one free text: `2208 checks passed, 5 failed`
- R13, the rule reason inside the autopilot sentence is the workflows own words: `2210 checks passed, 3 failed`
- R15, the sentence for a draft dropped with no reason is one free text: `2212 checks passed, 1 failed`
- R16, a drop reason is the workflows own words: `2208 checks passed, 5 failed`
- R17, a resolved why in a reply is the workflows own words: `2212 checks passed, 1 failed`
- R18, a knownAs in a reply is the workflows own words: `2212 checks passed, 1 failed`
- R19, a handoff line posts the outcome plain: `2205 checks passed, 8 failed`
- R20, a handoff line posts the title as written: `2209 checks passed, 4 failed`
- R21, a handoff line is not an item: `2212 checks passed, 1 failed`
- R22, an outcomes parts are not kept: `2200 checks passed, 13 failed`
- R23, the record holds the outcome as posted: `2210 checks passed, 3 failed`
- R24, a Left to line posts the rule reason as written: `2209 checks passed, 4 failed`
- R25, a Left to line posts what Redline would have done as written: `2211 checks passed, 2 failed`
- R26, a Left to line posts the outcome plain: `2209 checks passed, 4 failed`
- R27, an Earlier rounds line posts its one text as written: `2211 checks passed, 2 failed`
- R28, an Earlier rounds line posts this runs outcome plain: `2212 checks passed, 1 failed`
- R29, an Earlier rounds line puts an earlier reply through the rule: `2210 checks passed, 3 failed`
- R30, the Commits list posts a subject as written: `2212 checks passed, 1 failed`
- S01, words after a text of several lines stay on its last line: `2206 checks passed, 7 failed`
- S02, words that start a paragraph keep their leading space: `2206 checks passed, 7 failed`
- S03, words that start a paragraph keep a leading semicolon: `2212 checks passed, 1 failed`
- S04, words that start a paragraph of an item are not indented: `2210 checks passed, 3 failed`
- S05, a free text that starts a paragraph is posted as if it followed words: `2211 checks passed, 2 failed`
- S06, a free text of several lines goes through the one-line rule: `2206 checks passed, 7 failed`
- S07, a free text of several lines is not laid in its item: `2210 checks passed, 3 failed`
- S08, a free text of several lines is not after the workflow words: `2212 checks passed, 1 failed`
- S09, nothing ever starts a paragraph: `2206 checks passed, 7 failed`
- S10, a reposted text is not laid in its item: `2212 checks passed, 1 failed`
- S11, a reposted text has its first line indented too: `2209 checks passed, 4 failed`
- S12, a reposted text goes through the rule: `2210 checks passed, 3 failed`
- S13, an item indents its empty lines: `2212 checks passed, 1 failed`
- S14, an item line keeps its tab: `2212 checks passed, 1 failed`
- S15, a paragraph-start text in an item keeps its first line at column 0: `2212 checks passed, 1 failed`
- S16, a field is posted as written: `2192 checks passed, 21 failed`
- S17, a one-line free text is posted as written: `2195 checks passed, 18 failed`
- S18, and-lists join with commas only: `2212 checks passed, 1 failed`
- S19, and-lists join with and only: `2212 checks passed, 1 failed`
- T01, a backtick outside a span is left as written: `2172 checks passed, 41 failed`
- T02, readBack leaves the backtick reference: `2200 checks passed, 13 failed`
- T03, readBack turns the backtick reference back after the ampersand: `2211 checks passed, 2 failed`
- T04, a quote writes its backticks as references: `2204 checks passed, 9 failed`
- T05, a quote does not end with a bare mark: `2203 checks passed, 10 failed`
- T06, the summary keeps a run of tildes: `2212 checks passed, 1 failed`
- T07, a value is always in one backtick each side: `2206 checks passed, 7 failed`
- T08, a value is never padded: `2211 checks passed, 2 failed`
- T09, a value is padded only when it begins with a backtick: `2212 checks passed, 1 failed`
- T10, a value is padded only when it ends with a backtick: `2211 checks passed, 2 failed`
- T11, a value is in a run two longer than its longest: `2132 checks passed, 81 failed`
- T12, a value is in a run as long as its count of backticks: `2210 checks passed, 3 failed`
- V01, the finding line writes its path in one backtick each side: `2210 checks passed, 3 failed`
- V02, a scoped line writes its path in one backtick each side: `2212 checks passed, 1 failed`
- V03, a set-aside line writes its path in one backtick each side: `2212 checks passed, 1 failed`
- V04, a set-aside note writes its path in one backtick each side: `2212 checks passed, 1 failed`
- V05, a reply header writes its path in one backtick each side: `2212 checks passed, 1 failed`
- V06, a Where line writes its path in one backtick each side: `2212 checks passed, 1 failed`
- V07, a draft path in a reply is outside the helper: `2212 checks passed, 1 failed`
- V08, a draft path closing a decision is outside the helper: `2212 checks passed, 1 failed`
- V09, changed agent files are outside the helper: `2212 checks passed, 1 failed`
- V10, the redraft file is outside the helper: `2212 checks passed, 1 failed`
- V11, the spec folder is outside the helper: `2212 checks passed, 1 failed`
- V12, the command is outside the helper: `2212 checks passed, 1 failed`
- V13, the login example is outside the helper: `2212 checks passed, 1 failed`

**Task 3's mutations on the code as it stands.** 58 of its 69 were run again unchanged and went red. Six were rewritten for a line this task changed and went red: B24 to B28, the quote, and O09, the summary's run of tildes. Five name a clause this task removed: O01, O04 and O05 (the reference after a `$` before a backtick left open, now a reference of its own), and O08 and O10 (the summary's run of backticks).

**Two free texts in one paragraph** (decision 22). As an agent might write them and as the plan would have posted them, rendered as they are:

- **S1 a finding line at 0.5.1: a title with a backtick left open, then the Would confirm line holding a span**: a tag or a mention is live
  - in: ``"- **R1-1** · correctness · low · unconfirmed · `app/x.php:1` · one ` open\n  Would confirm it: run `<b>x</b> @param` again"``
  - out: ``<ul>\n<li><strong>R1-1</strong> · correctness · low · unconfirmed · <code>app/x.php:1</code> · one <code>open Would confirm it: run</code><b>x</b> @param` again</li>\n</ul>``
- **S2 a handoff line, title and reason each posted alone: the title leaves a backtick open, the reason holds a span; the owner links: true**: a tag or a mention is live
  - in: ``"- **R1-1** one ` open: declined: see `<b>x</b> @param` there · decided by: @octocat"``
  - out: ``<ul>\n<li><strong>R1-1</strong> one <code>open: declined: see</code><b>x</b> @param` there · decided by: <a href="https://github.com/octocat">@octocat</a></li>\n</ul>``
- **S3 a reply with two commit subjects each posted alone**: a tag or a mention is live
  - in: ``"Redline round 1: fixed in 1bbbbbb (fix ` tick) and 2cccccc (use `<b>x</b> @param`). · decided by: redline"``
  - out: ``<p>Redline round 1: fixed in 1bbbbbb (fix <code>tick) and 2cccccc (use</code><b>x</b> @param`). · decided by: redline</p>``
- **S4 a title with a link trigger and a backtick, then a reason holding a span; the owner links: true**: nothing live
  - in: ``"- **R1-1** see http://x.co/a`b &lt;c>: declined: see `<b>x</b> @param` there · decided by: @octocat"``
  - out: ``<ul>\n<li><strong>R1-1</strong> see <a href="http://x.co/a%60b">http://x.co/a`b</a> &lt;c&gt;: declined: see <code>&lt;b&gt;x&lt;/b&gt; @param</code> there · decided by: <a href="https://github.com/octocat">@octocat</a></li>\n</ul>``
- **S5 S2 with the open backtick written as a reference; the owner links: true**: nothing live
  - in: ``"- **R1-1** one &#96; open: declined: see `<b>x</b> @param` there · decided by: @octocat"``
  - out: ``<ul>\n<li><strong>R1-1</strong> one ` open: declined: see <code>&lt;b&gt;x&lt;/b&gt; @param</code> there · decided by: <a href="https://github.com/octocat">@octocat</a></li>\n</ul>``
- **S6 S2 with the later text escaped whole; the owner links: true**: nothing live
  - in: ``"- **R1-1** one ` open: declined: see `&lt;b>x&lt;/b> @&#8288;param` there · decided by: @octocat"``
  - out: ``<ul>\n<li><strong>R1-1</strong> one <code>open: declined: see</code>&lt;b&gt;x&lt;/b&gt; @[U+2060]param` there · decided by: <a href="https://github.com/octocat">@octocat</a></li>\n</ul>``
- **S7 S1 with the Would confirm text escaped whole**: nothing live
  - in: ``"- **R1-1** · correctness · low · unconfirmed · `app/x.php:1` · one ` open\n  Would confirm it: run `&lt;b>x&lt;/b> @&#8288;param` again"``
  - out: ``<ul>\n<li><strong>R1-1</strong> · correctness · low · unconfirmed · <code>app/x.php:1</code> · one <code>open Would confirm it: run</code>&lt;b&gt;x&lt;/b&gt; @[U+2060]param` again</li>\n</ul>``
- **S8 S4 with the backticks of the triggered title written as references; the owner links: true**: nothing live
  - in: ``"- **R1-1** see http://x.co/a&#96;b &lt;c>: declined: see `<b>x</b> @param` there · decided by: @octocat"``
  - out: `<ul>\n<li><strong>R1-1</strong> see <a href="http://x.co/a&amp;#96;b">http://x.co/a&amp;#96;b</a> &lt;c&gt;: declined: see <code>&lt;b&gt;x&lt;/b&gt; @param</code> there · decided by: <a href="https://github.com/octocat">@octocat</a></li>\n</ul>`
- **S9 an open backtick, then the workflow words with a path in a span, then the owner; the owner links: true**: nothing live
  - in: ``"- **R1-1** a title: use ` here. The issue draft is at `agent-os/specs/x/redline/issue-R1-1.md`. · decided by: @octocat"``
  - out: ``<ul>\n<li><strong>R1-1</strong> a title: use <code>here. The issue draft is at</code>agent-os/specs/x/redline/issue-R1-1.md`. · decided by: <a href="https://github.com/octocat">@octocat</a></li>\n</ul>``

The same as built, and a quote with and without its closing mark:

- **S1 as built: the finding line and its Would confirm line**: nothing live
  - in: ``"- **R1-1** · correctness · low · unconfirmed · `app/x.php:1` · one &#96; open\n  Would confirm it: run `<b>x</b> @param` again"``
  - out: ``<ul>\n<li><strong>R1-1</strong> · correctness · low · unconfirmed · <code>app/x.php:1</code> · one ` open<br>\nWould confirm it: run <code>&lt;b&gt;x&lt;/b&gt; @param</code> again</li>\n</ul>``
- **S2 as built: a handoff line, the title then the reason**: nothing live
  - in: ``"- **R1-3** one &#96; open: declined: see `<b>x</b> @param` there · decided by: @octocat"``
  - out: ``<ul>\n<li><strong>R1-3</strong> one ` open: declined: see <code>&lt;b&gt;x&lt;/b&gt; @param</code> there · decided by: <a href="https://github.com/octocat">@octocat</a></li>\n</ul>``
- **S3 as built: a reply naming three commit subjects**: nothing live
  - in: ``"Redline round 1: fixed in 1bbbbbb (redline: R1-1 fix &#96; tick), 2bbbbbb (redline: R1-1 use `<b>x</b> @param`) and 3bbbbbb (redline: R1-1 last). · decided by: redline"``
  - out: ``<p>Redline round 1: fixed in 1bbbbbb (redline: R1-1 fix ` tick), 2bbbbbb (redline: R1-1 use <code>&lt;b&gt;x&lt;/b&gt; @param</code>) and 3bbbbbb (redline: R1-1 last). · decided by: redline</p>``
- **a text escaped whole, every backtick a reference, before a span of the next text**: nothing live
  - in: ``"- **R1-1** see http://x.co/a&#96;b &#96;c&#96; &lt;d>: declined: see `<b>x</b> @param` there · decided by: @octocat"``
  - out: ``<ul>\n<li><strong>R1-1</strong> see <a href="http://x.co/a&amp;#96;b">http://x.co/a&amp;#96;b</a> `c` &lt;d&gt;: declined: see <code>&lt;b&gt;x&lt;/b&gt; @param</code> there · decided by: <a href="https://github.com/octocat">@octocat</a></li>\n</ul>``
- **a quote that ends with a bare mark, then words on the very next line**: nothing live
  - in: ``"> the last line of the quote with ` open\n>\nwords right after with `<b>x</b> @param`"``
  - out: ``<blockquote>\n<p>the last line of the quote with ` open</p>\n</blockquote>\n<p>words right after with <code>&lt;b&gt;x&lt;/b&gt; @param</code></p>``
- **a quote with no bare mark, then words on the very next line (what the mark prevents)**: a tag or a mention is live
  - in: ``"> the last line of the quote with ` open\nwords right after with `<b>x</b> @param`"``
  - out: ``<blockquote>\n<p>the last line of the quote with <code>open words right after with</code><b>x</b> @param`</p>\n</blockquote>``

**A value that holds a backtick** (decision 23), as 0.5.1 posts it, and inside a longer run:

- **V1 a finding line: a path holding one backtick, then a title holding a span**: a tag or a mention is live
  - in: ``"- **R1-1** · correctness · low · confirmed · `app/a`b.php:1` · uses `<b>x</b> @param` here"``
  - out: ``<ul>\n<li><strong>R1-1</strong> · correctness · low · confirmed · <code>app/a</code>b.php:1<code>· uses</code><b>x</b> @param` here</li>\n</ul>``
- **V2 a set-aside line: a path holding one backtick, then a summary holding a span**: a tag or a mention is live
  - in: ``"- `app/a`b.php:9` · the summary `<b>x</b> @param` here · refuted: because"``
  - out: ``<ul>\n<li><code>app/a</code>b.php:9<code>· the summary</code><b>x</b> @param` here · refuted: because</li>\n</ul>``
- **V3 a finding line: a path holding two backticks around an at-word and a tag**: a tag or a mention is live
  - in: ``"- **R1-1** · correctness · low · confirmed · `app/a`@octocat <b>`b.php:1` · a title"``
  - out: `<ul>\n<li><strong>R1-1</strong> · correctness · low · confirmed · <code>app/a</code><a href="https://github.com/octocat">@octocat</a> <b><code>b.php:1</code> · a title</b></li><b>\n</b></ul>`
- **V4 a reply posted as an issue comment: the header names a path holding one backtick, the reply holds a span**: nothing live
  - in: ``"<!-- redline:R1-1 -->\n**R1-1** · `app/a`b.php:1` · from the Redline round 1 review body\n\nRedline round 1: declined: see `<b>x</b> @param` there · decided by: redline"``
  - out: ``\n<p><strong>R1-1</strong> · <code>app/a</code>b.php:1` · from the Redline round 1 review body</p>\n<p>Redline round 1: declined: see <code>&lt;b&gt;x&lt;/b&gt; @param</code> there · decided by: redline</p>``
- **V5 a drafted issue: the Where line names a path holding one backtick, the next item holds a span**: nothing live
  - in: ``"found\n\n- **Where:** `app/a`b.php:1`\n- **Why it is not fixed in #1:** see `<b>x</b> @param` there\n- **Proposed fix:** fix"``
  - out: ``<p>found</p>\n<ul>\n<li><strong>Where:</strong> <code>app/a</code>b.php:1`</li>\n<li><strong>Why it is not fixed in <a href="https://github.com/fromtheoutfit/redline/issues/1">#1</a>:</strong> see <code>&lt;b&gt;x&lt;/b&gt; @param</code> there</li>\n<li><strong>Proposed fix:</strong> fix</li>\n</ul>``
- **V6 a comment moved into the review body: its path line holds one backtick, the comment holds a span**: nothing live
  - in: ``"### Not placed inline\n\nThe file is not in this pull request:\n\n<!-- redline:R1-1 -->\n`app/a`b.php:1`\n\n**R1-1** · correctness · low · confirmed\n\n**uses `<b>x</b> @param` here**"``
  - out: ``<h3>Not placed inline</h3>\n<p>The file is not in this pull request:</p>\n\n<p><code>app/a</code>b.php:1`</p>\n<p><strong>R1-1</strong> · correctness · low · confirmed</p>\n<p><strong>uses <code>&lt;b&gt;x&lt;/b&gt; @param</code> here</strong></p>``
- **V7 V1 with the path inside a longer run of backticks**: nothing live
  - in: ```"- **R1-1** · correctness · low · confirmed · ``app/a`b.php:1`` · uses `<b>x</b> @param` here"```
  - out: ``<ul>\n<li><strong>R1-1</strong> · correctness · low · confirmed · <code>app/a`b.php:1</code> · uses <code>&lt;b&gt;x&lt;/b&gt; @param</code> here</li>\n</ul>``
- **V8 V3 with the path inside a longer run of backticks**: nothing live
  - in: ```"- **R1-1** · correctness · low · confirmed · ``app/a`@octocat <b>`b.php:1`` · a title"```
  - out: ``<ul>\n<li><strong>R1-1</strong> · correctness · low · confirmed · <code>app/a`@octocat &lt;b&gt;`b.php:1</code> · a title</li>\n</ul>``
- **V9 a path that begins and ends with a backtick, inside a longer run with a space each side**: nothing live
  - in: ```"- **R1-1** · correctness · low · confirmed · `` `a`.php:1 `` · uses `<b>x</b> @param` here"```
  - out: ``<ul>\n<li><strong>R1-1</strong> · correctness · low · confirmed · <code>`a`.php:1</code> · uses <code>&lt;b&gt;x&lt;/b&gt; @param</code> here</li>\n</ul>``

**Table E, each site as posted.** The table is in `shape.md`. The bodies came from the workflow run under the loop harness's mock; each was rendered, and all 20 hold.

- **E1 the finding line (one)**
  - posted: ```"- **R1-1** · correctness · low · confirmed · ``app/a`b.php:1`` · uses `<b>x</b> @param` here"```
- **E5 the header of a reply posted as an issue comment (one)**
  - posted: ```"<!-- redline:R1-1 -->\n**R1-1** · ``app/a`b.php:1`` · from the Redline round 1 review body\n\nRedline round 1: deferred to #301. Mitigated in 1bbbbbb (redline: R1-1 fix). · decided by: redline"```
- **E6 a drafted issue's Where line (one)**
  - posted: ```"found R1-1\n\n- **Where:** ``app/a`b.php:1``\n- **Why it is not fixed in #114:** why R1-1\n- **Proposed fix:** a lock\n\nDeferred from pull request #114 by Redline (round 1, finding R1-1).\n"```
- **E2 a line declined under the scope, in the review body (one)**
  - posted: ```"- R1-2 · ``app/a`b.php:1`` · uses `<b>x</b> @param` here"```
- **E3 a set-aside line (one)**
  - posted: ```"- ``app/a`b.php:9`` · the summary `<b>x</b> @param` here · refuted: because"```
- **E4 the note of a set-aside line collapsed into another (one)**
  - posted: ```"- `app/z.php:4` · the same again · duplicate: candidate 2 (candidate 2, ``app/a`b.php:9``: refuted)"```
- **E9 the handoff's changed agent files (one)**
  - posted: ```"Agent files changed during this run (``agents/a`b.md``): the rounds after the change may have run under them, while the workflow's own prompts were the launch's."```
- **E10 the handoff's redraft of the PR description (one)**
  - posted: ```"Redline replaced the PR description with the redraft in ``agent-os/specs/x/a`b.php``; the previous one is in the description's edit history."```
- **E12 the handoff's command and login example (a login holding one backtick)**
  - posted: ```"To overrule one, reply in its thread (for one in the review body, which has no thread, submit a pull request review whose body names its id), then run `/redline:redline-revise 114 review @<login>` with the login of whoever replied, such as ``review @a`b``."```
- **E11 the handoff's spec folder (the workflow's own value)**
  - posted: ``"- Round 1 (pr): 1 item: 1 declined; 0 commits; spec `agent-os/specs/2026-10-20-1600-114-review-round-1`"``
- **E7 where a deferred item went, in a reply (the workflow's own value)**
  - posted: ``"Redline round 1: deferred; the issue draft is at `agent-os/specs/2026-10-20-1600-114-review-round-1/redline/issue-R1-1.md`. Mitigated in 1bbbbbb (redline: R1-1 fix). · decided by: redline"``
- **E8 where a deferred item went, closing a decision (the workflow's own value)**
  - posted: ``"Redline round 1: Defer it. Applied in 1bbbbbb (redline: R1-1 fix). The issue draft is at `agent-os/specs/2026-10-20-1600-114-review-round-1/redline/issue-R1-1.md`. · decided by: @author"``
- **E1 the finding line (two)**
  - posted: ```"- **R1-1** · correctness · low · confirmed · ``app/a`@octocat <b>`b.php:1`` · uses `<b>x</b> @param` here"```
- **E5 the header of a reply posted as an issue comment (two)**
  - posted: ```"<!-- redline:R1-1 -->\n**R1-1** · ``app/a`@octocat <b>`b.php:1`` · from the Redline round 1 review body\n\nRedline round 1: deferred to #301. Mitigated in 1bbbbbb (redline: R1-1 fix). · decided by: redline"```
- **E6 a drafted issue's Where line (two)**
  - posted: ```"found R1-1\n\n- **Where:** ``app/a`@octocat <b>`b.php:1``\n- **Why it is not fixed in #114:** why R1-1\n- **Proposed fix:** a lock\n\nDeferred from pull request #114 by Redline (round 1, finding R1-1).\n"```
- **E2 a line declined under the scope, in the review body (two)**
  - posted: ```"- R1-2 · ``app/a`@octocat <b>`b.php:1`` · uses `<b>x</b> @param` here"```
- **E3 a set-aside line (two)**
  - posted: ```"- ``app/a`@octocat <b>`b.php:9`` · the summary `<b>x</b> @param` here · refuted: because"```
- **E4 the note of a set-aside line collapsed into another (two)**
  - posted: ```"- `app/z.php:4` · the same again · duplicate: candidate 2 (candidate 2, ``app/a`@octocat <b>`b.php:9``: refuted)"```
- **E9 the handoff's changed agent files (two)**
  - posted: ```"Agent files changed during this run (``agents/a`@octocat <b>`b.md``): the rounds after the change may have run under them, while the workflow's own prompts were the launch's."```
- **E10 the handoff's redraft of the PR description (two)**
  - posted: ```"Redline replaced the PR description with the redraft in ``agent-os/specs/x/a`@octocat <b>`b.php``; the previous one is in the description's edit history."```

**Every workflow line after a free text of several lines, in a reply and on a handoff line** (decision 21). The real workflow ran under the mock with a reason, a restatement, a why and a recommendation the scan escapes whole, each ending in a paragraph line, and with an earlier reply reposted. Each body was rendered. All 9 hold: every owner line is outside every quote and code block, every list item is still an item, every heading still a heading, and every mention of the workflow's links.

- **a reply: a decline whose reason is escaped whole, then the owner**: nothing live: true; 1 of 1 owner lines outside every quote and code block; 0 of 0 list items still items; 0 of 0 headings still headings; 0 of 0 mentions of @author link
- **a reply posted as an issue comment: its header, a decline whose reason ends in a fence, then the owner**: nothing live: true; 1 of 1 owner lines outside every quote and code block; 0 of 0 list items still items; 0 of 0 headings still headings; 0 of 0 mentions of @author link
- **a reply: a decision whose restatement is escaped whole, then its commit, then the owner**: nothing live: true; 1 of 1 owner lines outside every quote and code block; 0 of 0 list items still items; 0 of 0 headings still headings; 1 of 1 mentions of @author link
- **the handoff: a quoted item before another item, before a heading, and the lists after them**: nothing live: true; 5 of 5 owner lines outside every quote and code block; 5 of 5 list items still items; 6 of 6 headings still headings; 3 of 3 mentions of @author link
- **a reply in an earlier thread: a resolved why that is escaped whole, then the owner**: nothing live: true; 1 of 1 owner lines outside every quote and code block; 0 of 0 list items still items; 0 of 0 headings still headings; 0 of 0 mentions of @author link
- **a reply in an earlier thread: carried forward, then a decline escaped whole, then the owner**: nothing live: true; 1 of 1 owner lines outside every quote and code block; 0 of 0 list items still items; 0 of 0 headings still headings; 0 of 0 mentions of @author link
- **the handoff: Earlier rounds with an outcome escaped whole and an earlier reply reposted, each before another item**: nothing live: true; 4 of 4 owner lines outside every quote and code block; 4 of 4 list items still items; 3 of 3 headings still headings; 1 of 1 mentions of @author link
- **the handoff: a Left to line whose recommendation is escaped whole, then the outcome, then the next heading**: nothing live: true; 2 of 2 owner lines outside every quote and code block; 2 of 2 list items still items; 4 of 4 headings still headings; 4 of 4 mentions of @author link
- **a human pass: one reply for two comments of a thread, the first answered over several lines, then the second, then the answers marker**: nothing live: true; 2 of 2 owner lines outside every quote and code block; 0 of 0 list items still items; 0 of 0 headings still headings; 1 of 1 mentions of @author link

**The corpus and Table D on the rule as it stands.** All 83 corpus rows hold, and all 43 rows of Table D show nothing live as posted. The 13 bodies of Task 3's follower check hold. 37 corpus rows are posted differently from Task 3's record: a quote ends with its bare mark, and prose escaped whole writes its backticks as references. Table D's row D5, a math fence in a blockquote, is now shown as text. The 37 rows as posted now:

- **a fence under a list item, indented two**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item <i>y</i> @here\n\n  ```\n  <b>x</b> @param\n  ```\n\n<i>y</i> @here"````
  - posted: ````"> - item &lt;i>y&lt;/i> @&#8288;here\n>\n>   ```\n>   &lt;b>x&lt;/b> @&#8288;param\n>   ```\n>\n> &lt;i>y&lt;/i> @&#8288;here\n>"````
- **a fence under an ordered item, indented three**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"1. item\n   ```\n   <b>x</b> @param\n   ```\n\n<i>y</i> @here"````
  - posted: ````"> 1. item\n>    ```\n>    &lt;b>x&lt;/b> @&#8288;param\n>    ```\n>\n> &lt;i>y&lt;/i> @&#8288;here\n>"````
- **a fence under a list item, indented four**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n\n    ```\n    <b>x</b> @param\n    ```\n\n<i>y</i> @here"````
  - posted: ````"> - item\n>\n>     ```\n>     &lt;b>x&lt;/b> @&#8288;param\n>     ```\n>\n> &lt;i>y&lt;/i> @&#8288;here\n>"````
- **a deep tilde fence whose content holds a shallow backtick fence line**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n\n    ~~~\n  ```\n    ~~~\n  <b>x</b> @param\n\n<i>y</i> @here"````
  - posted: ````"> - item\n>\n>     ~~~\n>   ```\n>     ~~~\n>   &lt;b>x&lt;/b> @&#8288;param\n>\n> &lt;i>y&lt;/i> @&#8288;here\n>"````
- **a tab-indented fence under a list item**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n\n\t```\n\t<b>x</b> @param\n\t```\n\n<i>y</i> @here"````
  - posted: ````"> - item\n>\n>     ```\n>     &lt;b>x&lt;/b> @&#8288;param\n>     ```\n>\n> &lt;i>y&lt;/i> @&#8288;here\n>"````
- **a backtick opened on one line, paired on the next**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ``"see ` here\nthen ` and <b>x</b> @param with ` end"``
  - posted: `"see &#96; here\nthen &#96; and &lt;b>x&lt;/b> @&#8288;param with &#96; end"`
- **a table row with a backtick in two cells**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ``"| a | b |\n|---|---|\n| ` <b>x</b> @param | ` |"``
  - posted: `"| a | b |\n|---|---|\n| &#96; &lt;b>x&lt;/b> @&#8288;param | &#96; |"`
- **a backtick fence with a backtick in its info string**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"<i>y</i> @here\n\n``` a`b\n<b>x</b> @param\n```\n\n<i>y</i> @here"````
  - posted: ````"&lt;i>y&lt;/i> @&#8288;here\n\n&#96;&#96;&#96; a&#96;b\n&lt;b>x&lt;/b> @&#8288;param\n```\n\n<i>y</i> @here\n```"````
- **a fence in a blockquote**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"> q\n> ```\n> <b>x</b> @param\n> ```\n\n<i>y</i> @here"````
  - posted: `"> q\n> &#96;&#96;&#96;\n> &lt;b>x&lt;/b> @&#8288;param\n> &#96;&#96;&#96;\n\n&lt;i>y&lt;/i> @&#8288;here"`
- **a nested list with a fence indented four**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- a\n  - b\n\n    ```\n    <b>x</b> @param\n    ```\n\n<i>y</i> @here"````
  - posted: ````"> - a\n>   - b\n>\n>     ```\n>     &lt;b>x&lt;/b> @&#8288;param\n>     ```\n>\n> &lt;i>y&lt;/i> @&#8288;here\n>"````
- **a link whose title holds a backtick, over two lines**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ``"see [a](/u\n\"`\") <b>x</b> @param ` end"``
  - posted: `"see [a](/u\n\"&#96;\") &lt;b>x&lt;/b> @&#8288;param &#96; end"`
- **a fence under a list item, a line of its content at column 0**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n  ```\n  code\n<b>x</b> @param\n  ```\n\n<i>y</i> @here"````
  - posted: ````"> - item\n>   ```\n>   code\n> &lt;b>x&lt;/b> @&#8288;param\n>   ```\n>\n> &lt;i>y&lt;/i> @&#8288;here\n>"````
- **a fence under a list item, a closing line indented four**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n  ```\n  code\n    ```\n  <b>x</b> @param\n  ```\n\n<i>y</i> @here"````
  - posted: ````"> - item\n>   ```\n>   code\n>     ```\n>   &lt;b>x&lt;/b> @&#8288;param\n>   ```\n>\n> &lt;i>y&lt;/i> @&#8288;here\n>"````
- **a fence under an ordered item, its closing line at column 0**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"1. item\n   ```\n   code\n```\n<b>x</b> @param\n\n<i>y</i> @here"````
  - posted: ````"> 1. item\n>    ```\n>    code\n> ```\n> &lt;b>x&lt;/b> @&#8288;param\n>\n> &lt;i>y&lt;/i> @&#8288;here\n>"````
- **a fence under a list item indented three, its content indented two**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n   ```\n  <b>x</b> @param\n   ```\n\n<i>y</i> @here"````
  - posted: ````"> - item\n>    ```\n>   &lt;b>x&lt;/b> @&#8288;param\n>    ```\n>\n> &lt;i>y&lt;/i> @&#8288;here\n>"````
- **a list marker line that opens a fence**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- ```\n  <b>x</b> @param\n  ```\n\n<i>y</i> @here"````
  - posted: ````"> - ```\n>   &lt;b>x&lt;/b> @&#8288;param\n>   ```\n>\n> &lt;i>y&lt;/i> @&#8288;here\n>"````
- **an ordered marker line that opens a tilde fence**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: `"1. ~~~\n   <b>x</b> @param\n   ~~~\n\n<i>y</i> @here"`
  - posted: `"> 1. ~~~\n>    &lt;b>x&lt;/b> @&#8288;param\n>    ~~~\n>\n> &lt;i>y&lt;/i> @&#8288;here\n>"`
- **a fence under a list item, unclosed**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n  ```\n  <b>x</b> @param"````
  - posted: ````"> - item\n>   ```\n>   &lt;b>x&lt;/b> @&#8288;param\n>"````
- **prose in the list item after its fence closes**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n  ```\n  code\n  ```\n  <b>x</b> @param\n\n<i>y</i> @here"````
  - posted: ````"> - item\n>   ```\n>   code\n>   ```\n>   &lt;b>x&lt;/b> @&#8288;param\n>\n> &lt;i>y&lt;/i> @&#8288;here\n>"````
- **a fence indented two after a footnote definition**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"see[^1]\n\n[^1]: note\n  ```\n  <b>x</b> @param\n  ```\n\n<i>y</i> @here"````
  - posted: ````"> see[^1]\n>\n> [^1]: note\n>   ```\n>   &lt;b>x&lt;/b> @&#8288;param\n>   ```\n>\n> &lt;i>y&lt;/i> @&#8288;here\n>"````
- **a table in a blockquote with a backtick in two cells**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ``"> | a | b |\n> |---|---|\n> | ` <b>x</b> @param | ` |"``
  - posted: `"> | a | b |\n> |---|---|\n> | &#96; &lt;b>x&lt;/b> @&#8288;param | &#96; |"`
- **a table under a list item with a backtick in two cells**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ``"- | a | b |\n  |---|---|\n  | ` <b>x</b> @param | ` |"``
  - posted: `"- | a | b |\n  |---|---|\n  | &#96; &lt;b>x&lt;/b> @&#8288;param | &#96; |"`
- **a table whose delimiter row holds a form feed**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ``"| a | b |\n|\f---|---|\n| ` <b>x</b> @param | ` |"``
  - posted: `"| a | b |\n|\f---|---|\n| &#96; &lt;b>x&lt;/b> @&#8288;param | &#96; |"`
- **a table whose header has no pipe**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ``"a\n|-|\n| ` <b>x</b> @param | ` |"``
  - posted: `"a\n|-|\n| &#96; &lt;b>x&lt;/b> @&#8288;param | &#96; |"`
- **a NUL before a fence run, then a fence**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"\u0000```\n<b>x</b> @param\n```\n<b>x</b> @param\n```\n\n<i>y</i> @here"````
  - posted: ````"\u0000&#96;&#96;&#96;\n&lt;b>x&lt;/b> @&#8288;param\n```\n<b>x</b> @param\n```\n\n&lt;i>y&lt;/i> @&#8288;here"````
- **a line of pipes and spaces with no hyphen among lines with spans**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ``"a `<b>x</b> @param` b\n| |\nmore `<b>x</b> @param`"``
  - posted: `"a &#96;&lt;b>x&lt;/b> @&#8288;param&#96; b\n| |\nmore &#96;&lt;b>x&lt;/b> @&#8288;param&#96;"`
- **a deep fence under a list item, then an unclosed fence at column 0**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n\n    ```\n    code\n    ```\n\n```\n<b>x</b> @param"````
  - posted: ````"> - item\n>\n>     ```\n>     code\n>     ```\n>\n> ```\n> &lt;b>x&lt;/b> @&#8288;param\n>"````
- **a deep fence under a list item, then a closed fence at column 0**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n\n    ```\n    <b>x</b> @param\n    ```\n\n```\n<b>x</b> @param\n```\n\n<i>y</i> @here"````
  - posted: ````"> - item\n>\n>     ```\n>     &lt;b>x&lt;/b> @&#8288;param\n>     ```\n>\n> ```\n> &lt;b>x&lt;/b> @&#8288;param\n> ```\n>\n> &lt;i>y&lt;/i> @&#8288;here\n>"````
- **a dollar span in a text escaped whole by a link**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ``"see [l](/u) $`<b>x</b> @param`$ end"``
  - posted: `"see [l](/u) $&#96;&lt;b>x&lt;/b> @&#8288;param&#96;$ end"`
- **a math fence under a list item**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n  ``` math extra\n  <b>x</b> @param\n  ```\n\n<i>y</i> @here"````
  - posted: ````"> - item\n>   ``` math extra\n>   &lt;b>x&lt;/b> @&#8288;param\n>   ```\n>\n> &lt;i>y&lt;/i> @&#8288;here\n>"````
- **a text escaped whole that ends in a paragraph line**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n  ```\n  <b>x</b> @param\n  ```\n\nlast <i>y</i> @here"````
  - posted: ````"> - item\n>   ```\n>   &lt;b>x&lt;/b> @&#8288;param\n>   ```\n>\n> last &lt;i>y&lt;/i> @&#8288;here\n>"````
- **a one-line text: a list marker and a fence run**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- ```"````
  - posted: `"- &#96;&#96;&#96;"`
- **inside a list item: a list marker line that opens a fence** (placed in a list item): the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"because:\n- ```\n  <b>x</b> @param\n  ```\n\n<i>y</i> @here"````
  - posted: ````"\n\n  > because:\n  > - ```\n  >   &lt;b>x&lt;/b> @&#8288;param\n  >   ```\n  >\n  > &lt;i>y&lt;/i> @&#8288;here\n  >"````
- **inside a list item: a list whose fence is indented two** (placed in a list item): the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"because:\n- step\n  ```\n  <b>x</b> @param\n  ```\n\nand <i>y</i> @here"````
  - posted: ````"\n\n  > because:\n  > - step\n  >   ```\n  >   &lt;b>x&lt;/b> @&#8288;param\n  >   ```\n  >\n  > and &lt;i>y&lt;/i> @&#8288;here\n  >"````
- **inside a list item: a list whose fence is indented two and never closed** (placed in a list item): the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"because:\n- step\n  ```\n  <b>x</b> @param"````
  - posted: ````"\n\n  > because:\n  > - step\n  >   ```\n  >   &lt;b>x&lt;/b> @&#8288;param\n  >"````
- **after the workflow words: a list whose fence is indented two, then an unclosed fence at column 0** (placed after the workflow words): the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"do this:\n- step\n  ```\n  code\n  ```\n\n```\n<b>x</b> @param"````
  - posted: ````"\n\n> do this:\n> - step\n>   ```\n>   code\n>   ```\n>\n> ```\n> &lt;b>x&lt;/b> @&#8288;param\n>"````
- **inside a list item: a list, then an unclosed fence at column 0 after a deep one** (placed in a list item): the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"because:\n- step\n\n      ```\n      code\n      ```\n\n```\n<b>x</b> @param"````
  - posted: ````"\n\n  > because:\n  > - step\n  >\n  >       ```\n  >       code\n  >       ```\n  >\n  > ```\n  > &lt;b>x&lt;/b> @&#8288;param\n  >"````

**For the tasks after this one.**

- **Task 5** teaches `prior-findings` the longer run on a finding line, writes `place`'s rule in jq, and pins the two against each other on four paths (no backtick, one, two, one at each end). The reader's pattern for a title's tail is unchanged.
- **Task 8.** README Known limits has to name: a backtick shown as a plain character where a text leaves one open or is escaped whole; a path holding a backtick posted in a longer run; a login the session wrote in a restatement no longer a mention.


### Task 5: readers by position (2026-11-30, `9882818`)

**Red, then green.** With the cases and fixtures written, `tests/gh-test.sh` run against the script as Task 4's commit left it printed `291 passed, 11 failed`. As built it prints `302 passed, 0 failed`. `node tests/loop-test.mjs` prints `2215 checks passed, 0 failed`, with the shared pin for `inCode` added. CI's `shellcheck -S warning` over `scripts/*.sh`, `tests/*.sh` and `.claude/redline/checks.sh` printed nothing and exited 0 (shellcheck 0.11.0).

**What was built** (`scripts/redline-gh.sh`).

- **`has-review`, `last-round`:** the first line of each review body.
- **`prior-findings`:** finding lines after the body's first heading line and above the first `### Not placed inline` line after it, each kept only with a root comment of the same review that opens with its id, or its marker on a line of its own below that line. The path is read in one backtick each side or in the longer run `inCode` writes.
- **`last-human-review`:** a comment's first line, or its fourth when the first opens `<!-- redline:`.
- **`human-review`:** the answers marker on a reply's last line, empty lines after it aside.
- **`defer`:** the lookup takes an issue whose last line, empty lines aside, is the draft's last line.
- **`place`:** a moved comment's path line is written by `inCode`'s rule, as a jq function.

**Where it differs from the plan.**

- **Finding lines are read after the first heading,** which the plan did not have. It is what keeps the summary's line from being read, and it makes a summary that reads `### Not placed inline` harmless (found while building Task 3).
- **The own comment is a root comment of the same review.** The plan said "a root inline comment".
- **`place` and the longer run on a finding line** come from decision 23, taken in Task 4.
- **`has-review`, `last-round` and `last-human-review` drop no carriage return.** Each reads the leading words of its line, so a trailing one changes nothing. The other three readers compare whole lines and drop it.
- **Seven new cases already held against the old script.** Four go red under a mutation below: a round on the first line of its body, a moved finding read by its marker, a title holding `&#183;`, and a marker followed by GitHub's line ends. Three cannot: that the read exits 0; that a title posted before 0.5.2 with a line break reads back cut at its first line, the rider of decision 18, which no clause here changes; and that the fixture's finding lines hold the shared fixture's spans, a check of the fixture itself.
- **The fixture `reviews-18.json` is completed,** not only added to (see the build defaults in `shape.md`).

**Mutations.** 27, each run through a copy of the harness against a mutated copy of the script in the temp directory. The copy keeps the whole set-up and every case from the readers on (170 cases); the cases before them, which no mutation here touches, are cut. Each printed a count and went red.

- G01, a round is read off every line of a body: `168 passed, 2 failed`
- G02, a round is read off the second line of a body: `163 passed, 7 failed`
- G03, a pass is read off the first line of every comment: `169 passed, 1 failed`
- G04, a pass is read off the fourth line of every comment: `169 passed, 1 failed`
- G05, a pass is read off the third line behind a marker: `169 passed, 1 failed`
- G06, a pass is read off every line of a comment: `169 passed, 1 failed`
- G07, finding lines are read from the start of the body: `167 passed, 3 failed`
- G08, the listed lines end at the first Not placed inline line anywhere: `168 passed, 2 failed`
- G09, finding lines are read to the end of the body: `168 passed, 2 failed`
- G10, a body line keeps its carriage return: `169 passed, 1 failed`
- G11, a finding line needs no comment and no marker: `168 passed, 2 failed`
- G12, a finding line needs a comment, a marker is not enough: `151 passed, 19 failed`
- G13, a marker anywhere in the body counts: `169 passed, 1 failed`
- G14, a root comment of any review is a finding lines own: `169 passed, 1 failed`
- G15, a path is read in one backtick each side only: `168 passed, 2 failed`
- G16, a path in a longer run is read with no space each side: `168 passed, 2 failed`
- G17, the answers marker is read anywhere in a reply: `169 passed, 1 failed`
- G18, an empty line after the answers marker hides it: `169 passed, 1 failed`
- G19, a carriage return after the answers marker hides it: `169 passed, 1 failed`
- G20, the lookup takes the line anywhere in an issue body: `169 passed, 1 failed`
- G21, an empty line after the line hides an issue from the lookup: `167 passed, 3 failed`
- G22, a carriage return after the line hides an issue from the lookup: `167 passed, 3 failed`
- G23, place writes a path in one backtick each side: `169 passed, 1 failed`
- G24, place never pads a path: `169 passed, 1 failed`
- G25, place writes a run two longer than the longest: `169 passed, 1 failed`
- G26, place writes a run as long as the count of backticks: `169 passed, 1 failed`
- G27, place always pads a path: `169 passed, 1 failed`

The shared pin was also seen red from the workflow's side: three mutations of `inCode` (T07, T08 and T11 of Task 4) each fail `posted value: the workflow writes each path of the shared fixture as the span place writes`.

**The finding-line count, run again** (decision 13). The script as built and the script as Task 4 left it were each run, read-only, against the same 15 pull requests of this repository. Every pull request gives the same output from both, byte for byte once its keys are sorted: 383 finding lines, each with a comment of its own review or its marker, as the table in `shape.md` counted them. `last-round` and `last-human-review` give the same numbers from both.

| PR | Finding lines, old reader | New reader | Output | With a comment | By its marker |
|---|---|---|---|---|---|
| #137 | 24 | 24 | identical | 23 | 1 |
| #127 | 31 | 31 | identical | 29 | 2 |
| #120 | 15 | 15 | identical | 15 | 0 |
| #114 | 23 | 23 | identical | 20 | 3 |
| #112 | 26 | 26 | identical | 25 | 1 |
| #108 | 30 | 30 | identical | 28 | 2 |
| #103 | 31 | 31 | identical | 29 | 2 |
| #97 | 44 | 44 | identical | 31 | 13 |
| #94 | 99 | 99 | identical | 16 | 83 |
| #89 | 4 | 4 | identical | 4 | 0 |
| #86 | 12 | 12 | identical | 12 | 0 |
| #80 | 17 | 17 | identical | 17 | 0 |
| #65 | 5 | 5 | identical | 5 | 0 |
| #54 | 13 | 13 | identical | 13 | 0 |
| #34 | 9 | 9 | identical | 9 | 0 |

**For the tasks after this one.**

- **Task 8.** `docs/running.md` has to say what each reader takes. README Known limits has to name: a finding whose inline comment was deleted by hand is not read back; the issue lookup reads a body's last line, so an issue someone added text below is not found; a title posted before 0.5.2 with a line break reads back cut at its first line.
- **Task 9** runs Table B again on the script as built, with the same forged bodies.


### Task 6: Table C (2026-11-30, `11d7f98`)

**Red, then green.** With the pins written, `node tests/loop-test.mjs` run against the workflow file as Task 5's commit left it printed `2225 checks passed, 8 failed`. As built it prints `2233 checks passed, 0 failed`.

**What was built.** `finishPrompt` opens and closes its fence with a run one backtick longer than the longest in the comment, three at least (C4). `delimited` writes the PR description, in the review and the shape prompt, and a teammate's review body, in a human pass's shape prompt, between lines one longer than the longest line of angle brackets in the text, three at least (C7 to C9).

**How the pins read a prompt.** As an agent that takes the prompt as written would: the text is the lines after the opening line, up to the first line that closes it. Under the old prompts that reading stops at the comment's first fence line, or at the description's `>>>` line.

**Where it differs from the plan.** Nothing in what was built. Two details the plan left open are in the build defaults in `shape.md`: a line of angle brackets counts with spaces around it and between lone carriage returns, and both delimiter lines grow together.

**Pins that held before the task** are the three that say a text with no run of three backticks, or no line of three angle brackets, keeps its prompt. Each is seen red under a mutation: the fence of three under C15, the two on the delimiter lines under C13 and C14.

**Mutations.** 15, each run through the harness loaded against a mutated copy in the temp directory. Fourteen printed a count and went red. C03 stops the harness instead: with a fence that may be shorter than three, the harness's own reader finds no fence in a finish prompt and throws.

- C01, the fence is always three backticks: `2229 checks passed, 4 failed`
- C02, the fence is as long as the longest run: `2229 checks passed, 4 failed`
- C03, the fence may be shorter than three: no count printed: no count: the harness stopped
- C04, the lines are always three: `2229 checks passed, 4 failed`
- C05, only a line of > counts: `2231 checks passed, 2 failed`
- C06, only a line of < counts: `2231 checks passed, 2 failed`
- C07, a line with spaces around it does not count: `2231 checks passed, 2 failed`
- C08, the lines are as long as the longest line in the text: `2229 checks passed, 4 failed`
- C09, the review prompt keeps its lines of three: `2232 checks passed, 1 failed`
- C10, the shape prompt keeps its lines of three: `2232 checks passed, 1 failed`
- C11, a human pass keeps its lines of three: `2231 checks passed, 2 failed`
- C12, a lone carriage return ends no line: `2232 checks passed, 1 failed`
- C13, the lines may be shorter than three: `2232 checks passed, 1 failed`
- C14, the lines are two longer than the longest line in the text: `2227 checks passed, 6 failed`
- C15, the fence is two longer than the longest run: `2230 checks passed, 3 failed`

**For the tasks after this one.** Task 9's sweep expects a finish call to differ only where its comment holds a run of three backticks, and a review or shape call only where its text holds a line of three angle brackets.


### Task 7: remove `DRAFT_FORM` (2026-11-30, `aff9cf2`)

**Red, then green.** With the pin inverted, `node tests/loop-test.mjs` run against the workflow file as Task 6's commit left it printed `2232 checks passed, 2 failed`. As built it prints `2234 checks passed, 0 failed`.

**What was built.** The constant `DRAFT_FORM` and its comment are gone from `workflows/redline-loop.js`, and with them the sentence in the shape prompt, in a Redline round's reshape prompt and in the resolve prompt (decision 17). Each prompt closes over the place the sentence stood: no doubled space, no empty line left behind. The comment above `issueDraft` had already lost its mention of the sentence in Task 3.

**The pins.** The check that the three prompts asked for one paragraph is replaced by two: none of the three holds the words "one paragraph", "no line break" or "escaped whole", and each reads on over the seam.

**Where it differs from the plan.** Nothing. Two places still say what the sentence said, and are changed where the plan puts them: the paragraph of `docs/running.md` under "How the review is posted" (Task 8), and line 48 of the workflow/agents standard (the retrospective, Task 10).

**Mutations.** 3, each putting the sentence back into one prompt, each run through the harness loaded against a mutated copy in the temp directory. Each printed a count and went red.

- D01, the shape prompt asks for one paragraph again: `2232 checks passed, 2 failed`
- D02, the reshape prompt asks for one paragraph again: `2232 checks passed, 2 failed`
- D03, the resolve prompt asks for one paragraph again: `2232 checks passed, 2 failed`

**For the tasks after this one.** Task 9's sweep expects every shape call, every reshape call of a Redline round and every resolve call to differ from `cf9be0c` by this sentence and nothing else.


### Task 8: docs and version (2026-11-30, `832feb2`)

**Red, then green.** Five pins of what the documents say were written first. With `README.md`, `docs/running.md` and `docs/upgrading.md` as Task 7's commit left them, `node tests/loop-test.mjs` printed `2234 checks passed, 5 failed`. As built it prints `2239 checks passed, 0 failed`. `tests/setup-test.sh`, which holds the three version strings to each other, prints `570 passed, 0 failed`.

**What was written.**

- **`docs/running.md`, "How the review is posted".** The #87 paragraph is replaced by seven: the escape; a one-line field, with its five further replacements; a text that may run over several lines, with the block rule, the quote and the layout; what is posted as read; what the workflow writes itself; the pull request's description; what each reader takes. The sentence about one paragraph is gone (decision 17).
- **`README.md`, Known limits.** The bullet that said a description, a proposed fix and the replies are posted as written is replaced by "Free text is posted escaped, and that has costs": the costs, then what the rule does not reach. The bullet on a drafted issue says its body's code is filed as written (#101).
- **`docs/upgrading.md`.** A new section, "Two Redline versions on one pull request (0.5.2, #88)".
- **The version** is `0.5.2` in `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` and `REDLINE_VERSION`.

**Where it differs from the plan.**

- **`docs/upgrading.md` is changed,** which the plan did not list (see the build defaults in `shape.md`).
- **Five pins and a rewritten header comment in `tests/loop-test.mjs`.** The plan gave this task no test.
- **Known limits holds four things the plan's list did not:** the renders that were not measured, stated as expected; an older release reading what 0.5.2 posted; a login in a restatement; a path in a longer run. The last two are from Task 4's notes for this task.
- **A rider of decision 20 was wrong as recorded,** and is corrected in `shape.md`: a title posted by a release from #87 to 0.5.1 that holds `$&#8288;` as typed reads back as typed. Only a title posted raw, before #87, loses the reference.
- **No agent file changes,** as the plan says. The docs say where the agent files' sentence about a bare at-word still holds.

**Each cost Known limits names, posted by the rule as built and rendered.** The functions were cut out of `workflows/redline-loop.js` and evaluated, nothing retyped. `[U+2060]` stands for the word joiner GitHub decodes the reference into.

- **K01**, HTML an agent meant
  - written: `"press <kbd>Ctrl</kbd> then <br> and <details>x</details>"`
  - posted: `"press &lt;kbd>Ctrl&lt;/kbd> then &lt;br> and &lt;details>x&lt;/details>"`
  - GitHub renders: `<p>press &lt;kbd&gt;Ctrl&lt;/kbd&gt; then &lt;br&gt; and &lt;details&gt;x&lt;/details&gt;</p>`
- **K02**, a typed entity
  - written: `"use &nbsp; or &lt; or &copy; here"`
  - posted: `"use &amp;nbsp; or &amp;lt; or &amp;copy; here"`
  - GitHub renders: `<p>use &amp;nbsp; or &amp;lt; or &amp;copy; here</p>`
- **K03**, an autolink in angle brackets
  - written: `"see <https://example.com/a> for it"`
  - posted: `"see &lt;https://example.com/a> for it"`
  - GitHub renders: `<p>see &lt;<a href="https://example.com/a%3E">https://example.com/a&gt;</a> for it</p>`
- **K04**, an email address
  - written: `"write to dev@example.com about it"`
  - posted: `"write to dev@&#8288;example.com about it"`
  - GitHub renders: `<p>write to dev@[U+2060]example.com about it</p>`
- **K05**, a bare URL holding an at-word
  - written: `"see https://example.com/@sam/x for it"`
  - posted: `"see https://example.com/@&#8288;sam/x for it"`
  - GitHub renders: `<p>see <a href="https://example.com/@&amp;#8288;sam/x">https://example.com/@&amp;#8288;sam/x</a> for it</p>`
- **K06**, an inline link whose destination holds an at-word
  - written: `"see [the profile](https://example.com/@sam) for it"`
  - posted: `"see [the profile](https://example.com/@&#8288;sam) for it"`
  - GitHub renders: `<p>see <a href="https://example.com/@%E2%81%A0sam">the profile</a> for it</p>`
- **K07**, a code span in a text escaped whole
  - written: ``"see [the doc](https://example.com/d) and `<b> && @sam` there"``
  - posted: `"see [the doc](https://example.com/d) and &#96;&lt;b> &amp;&amp; @&#8288;sam&#96; there"`
  - GitHub renders: ``<p>see <a href="https://example.com/d">the doc</a> and `&lt;b&gt; &amp;&amp; @[U+2060]sam` there</p>``
- **K08**, a backslash before < and &
  - written: `"a \\<b> and a \\& here"`
  - posted: `"a \\&lt;b> and a \\&amp; here"`
  - GitHub renders: `<p>a &amp;lt;b&gt; and a &amp;amp; here</p>`
- **K09**, a backtick left open
  - written: ``"the ` character, then `<b>` as code"``
  - posted: ``"the ` character, then `&lt;b>&#96; as code"``
  - GitHub renders: ``<p>the <code>character, then</code>&lt;b&gt;` as code</p>``
- **K10**, a code span between dollar signs
  - written: ``"the cost is $`x^2`$ here"``
  - posted: ``"the cost is $&#8288;`x^2`$ here"``
  - GitHub renders: `<p>the cost is $[U+2060]<code>x^2</code>$ here</p>`
- **K11**, a summary of two paragraphs
  - written: `"First paragraph.\n\nSecond paragraph."`
  - posted: `"First paragraph.&#10;&#10;Second paragraph."`
  - GitHub renders: `<p>First paragraph.\n\nSecond paragraph.</p>`
- **K12**, a middle dot in a finding line title
  - written: `"a · b"`
  - posted: `"a &#183; b"`
  - GitHub renders: `<p>a · b</p>`
- **K13**, a fence under a list item
  - written: ````"- step one\n  ```php\n  <b> && @sam\n  ```\n- step two"````
  - posted: ````"> - step one\n>   ```php\n>   &lt;b> &amp;&amp; @&#8288;sam\n>   ```\n> - step two\n>"````
  - GitHub renders: `<blockquote>\n<ul>\n<li>step one\n<div><pre>&amp;lt;b&gt; &amp;amp;&amp;amp; @&amp;<span>#8288;sam</span></pre></div>\n</li>\n<li>step two</li>\n</ul>\n</blockquote>`
- **K14**, a math fence
  - written: ````"The formula:\n\n```math\nx^2 + @sam\n```"````
  - posted: ````"The formula:\n\n```&#8288;math\nx^2 + @sam\n```"````
  - GitHub renders: `<p>The formula:</p>\n<pre lang="[U+2060]math"><code>x^2 + @sam\n</code></pre>`
- **K15**, four spaces right after a closing fence line
  - written: ````"```\ncode\n```\n    <b>more</b> && @sam"````
  - posted: ````"```\ncode\n```\n    &lt;b>more&lt;/b> &amp;&amp; @&#8288;sam"````
  - GitHub renders: `<pre><code>code\n</code></pre>\n<pre><code>&amp;lt;b&gt;more&amp;lt;/b&gt; &amp;amp;&amp;amp; @&amp;#8288;sam\n</code></pre>`
- **K16**, a carriage return inside a fenced block
  - written: ````"Lines:\n\n```\na\rb\n```"````
  - posted: ````"Lines:\n\n```\na\nb\n```"````
  - GitHub renders: `<p>Lines:</p>\n<pre><code>a\nb\n</code></pre>`
- **K17**, a tab-indented code line in a list item text
  - written: ````"because:\n\n```\n\tif (a) {\n\t\tb()\n\t}\n```"````
  - posted: ````"- **Why:** because:\n\n  ```\n      if (a) {\n          b()\n      }\n  ```"````
  - GitHub renders: `<ul>\n<li>\n<p><strong>Why:</strong> because:</p>\n<pre><code>    if (a) {\n        b()\n    }\n</code></pre>\n</li>\n</ul>`
- **K18**, a paragraph where a line leaves a backtick open
  - written: ``"first ` line\nsecond `<b>` line"``
  - posted: `"first &#96; line\nsecond &#96;&lt;b>&#96; line"`
  - GitHub renders: ``<p>first ` line<br>\nsecond `&lt;b&gt;` line</p>``
- **K19**, a fence inside a blockquote
  - written: ````"They wrote:\n\n> ```\n> <b> @sam\n> ```"````
  - posted: `"They wrote:\n\n> &#96;&#96;&#96;\n> &lt;b> @&#8288;sam\n> &#96;&#96;&#96;"`
  - GitHub renders: ````<p>They wrote:</p>\n<blockquote>\n<p>```<br>\n&lt;b&gt; @[U+2060]sam<br>\n```</p>\n</blockquote>````
- **K20**, a fence indented four under no list
  - written: ````"para\n\n     ```\n     <b> @sam\n     ```"````
  - posted: ````"para\n\n     ```\n     <b> @sam\n     ```"````
  - GitHub renders: ````<p>para</p>\n<pre><code> ```\n &lt;b&gt; @sam\n ```\n</code></pre>````
- **K21**, HTML in a description
  - written: `"Steps:\n\n<details>\n<summary>more</summary>\n\nhidden @sam\n\n</details>"`
  - posted: `"Steps:\n\n&lt;details>\n&lt;summary>more&lt;/summary>\n\nhidden @&#8288;sam\n\n&lt;/details>"`
  - GitHub renders: `<p>Steps:</p>\n<p>&lt;details&gt;<br>\n&lt;summary&gt;more&lt;/summary&gt;</p>\n<p>hidden @[U+2060]sam</p>\n<p>&lt;/details&gt;</p>`
- **K22**, a description of plain paragraphs with a fenced block
  - written: ````"Uses <i>this</i> and @here.\n\n```html\n<template v-if=\"a && b\">@param</template>\n```\n\nafter"````
  - posted: ````"Uses &lt;i>this&lt;/i> and @&#8288;here.\n\n```html\n<template v-if=\"a && b\">@param</template>\n```\n\nafter"````
  - GitHub renders: `<p>Uses &lt;i&gt;this&lt;/i&gt; and @[U+2060]here.</p>\n<div><pre><span>&lt;</span><span>template</span> <span>v-if</span>="<span>a &amp;&amp; b</span>"<span>&gt;</span>@param<span>&lt;/</span><span>template</span><span>&gt;</span></pre></div>\n<p>after</p>`
- **K23**, a footnote label then a fence
  - written: ````"See[^1].\n\n[^1]: note\n\n ```\n <b> @sam\n ```"````
  - posted: ````"> See[^1].\n>\n> [^1]: note\n>\n>  ```\n>  &lt;b> @&#8288;sam\n>  ```\n>"````
  - GitHub renders: `<blockquote>\n<p>See<sup><a>1</a></sup>.</p>\n<pre><code>&amp;lt;b&gt; @&amp;#8288;sam\n</code></pre>\n</blockquote>\n<section><h2 id="footnote-label">Footnotes</h2>\n<ol>\n<li>\n<p>note <a>↩</a></p>\n</li>\n</ol>\n</section>`

What the rows show, against the list in Known limits:

- K01, K21: HTML shows as text. K02: a typed entity shows as typed. K03: the brackets show and the link takes the `>`.
- K04 to K06: the email address loses its link, the bare URL shows the reference and its link breaks, and the inline link's href takes the joiner.
- K07, K18: in a text or a paragraph escaped whole, every backtick is a plain character and what was a span is not code. K09: the backtick GitHub pairs with nothing is plain.
- K08: a backslash before `<` or `&` shows the entity text.
- K10, K14: a span between dollar signs stays a span, and a math fence is a code block.
- K11: the summary's two paragraphs are one. K12: the dot shows as the dot.
- K13, K23: a fence under a list item, and one after a footnote, are quoted, and the code shows its entities.
- K15: four spaces after a closing fence line show as code with the entities.
- K16, K17: a carriage return in a block is a newline, and a tab that indents a line of an item is four spaces.
- K19: a fence inside a blockquote is lines of text.
- K20: a fence indented five under no list is an indented block, as written. Known limits names no cost for it.
- K22: #88's first Done when, as built: the prose is inert and the block is as written.

**A release before 0.5.2 on a title 0.5.2 posted** (for `docs/upgrading.md`). 0.5.1's `postedText` and `readBack` were cut out of the workflow file at `cf9be0c` and run on what the rule as built posts on a finding line.

- a title with nothing the rule changes
  - written: ``"Guard the `status` filter"``
  - posted by 0.5.2 on its finding line: ``"Guard the `status` filter"``
  - read back by 0.5.1: ``"Guard the `status` filter"`` (as written)
  - posted again by 0.5.1 when it carries the finding: ``"Guard the `status` filter"``
  - GitHub renders that: `<p>Guard the <code>status</code> filter</p>`
  - read back by 0.5.2: ``"Guard the `status` filter"`` (as written)
- a tag and an at-word
  - written: `"A bare <b> tag for @param"`
  - posted by 0.5.2 on its finding line: `"A bare &lt;b> tag for @&#8288;param"`
  - read back by 0.5.1: `"A bare <b> tag for @param"` (as written)
  - posted again by 0.5.1 when it carries the finding: `"A bare &lt;b> tag for @&#8288;param"`
  - GitHub renders that: `<p>A bare &lt;b&gt; tag for @[U+2060]param</p>`
  - read back by 0.5.2: `"A bare <b> tag for @param"` (as written)
- a backtick left open
  - written: ``"The ` character is not closed"``
  - posted by 0.5.2 on its finding line: `"The &#96; character is not closed"`
  - read back by 0.5.1: `"The &#96; character is not closed"`
  - posted again by 0.5.1 when it carries the finding: `"The &amp;#96; character is not closed"`
  - GitHub renders that: `<p>The &amp;<a href="https://github.com/fromtheoutfit/redline/issues/96">#96</a>; character is not closed</p>`
  - read back by 0.5.2: ``"The ` character is not closed"`` (as written)
- a middle dot
  - written: `"Totals · per day"`
  - posted by 0.5.2 on its finding line: `"Totals &#183; per day"`
  - read back by 0.5.1: `"Totals &#183; per day"`
  - posted again by 0.5.1 when it carries the finding: `"Totals &amp;#183; per day"`
  - GitHub renders that: `<p>Totals &amp;#183; per day</p>`
  - read back by 0.5.2: `"Totals · per day"` (as written)
- a line break
  - written: `"first\nsecond"`
  - posted by 0.5.2 on its finding line: `"first&#10;second"`
  - read back by 0.5.1: `"first&#10;second"`
  - posted again by 0.5.1 when it carries the finding: `"first&amp;#10;second"`
  - GitHub renders that: `<p>first&amp;<a href="https://github.com/fromtheoutfit/redline/issues/10">#10</a>;second</p>`
  - read back by 0.5.2: `"first\nsecond"` (as written)
- a link and a span, escaped whole
  - written: ``"See [the doc](https://example.com/d) and `<b>`"``
  - posted by 0.5.2 on its finding line: `"See [the doc](https://example.com/d) and &#96;&lt;b>&#96;"`
  - read back by 0.5.1: `"See [the doc](https://example.com/d) and &#96;<b>&#96;"`
  - posted again by 0.5.1 when it carries the finding: `"See [the doc](https://example.com/d) and &amp;#96;&lt;b>&amp;#96;"`
  - GitHub renders that: `<p>See <a href="https://example.com/d">the doc</a> and &amp;<a href="https://github.com/fromtheoutfit/redline/issues/96">#96</a>;&lt;b&gt;&amp;<a href="https://github.com/fromtheoutfit/redline/issues/96">#96</a>;</p>`
  - read back by 0.5.2: ``"See [the doc](https://example.com/d) and `<b>`"`` (as written)
- a dollar sign before a span
  - written: ``"Costs $`x`$ more"``
  - posted by 0.5.2 on its finding line: ``"Costs $&#8288;`x`$ more"``
  - read back by 0.5.1: ``"Costs $&#8288;`x`$ more"``
  - posted again by 0.5.1 when it carries the finding: ``"Costs $&amp;#8288;`x`$ more"``
  - GitHub renders that: `<p>Costs $&amp;#8288;<code>x</code>$ more</p>`
  - read back by 0.5.2: ``"Costs $`x`$ more"`` (as written)

So a title with none of the four references reads the same under both, and one with any of them comes back to an older release with the reference in it. Carried forward, it shows the reference as text, and GitHub links the `#96` and the `#10` to the issue of that number.

**The riders of decisions 18 and 20, run.** A title as 0.5.1 posts it, read back by the rule as built.

- the reference of a line break typed inside a code span
  - written: ``"Use `&#10;` between rows"``
  - posted by 0.5.1: ``"Use `&#10;` between rows"``
  - read back by 0.5.2: ``"Use `\n` between rows"`` (not as written)
  - read back by 0.5.1: ``"Use `&#10;` between rows"``
- the reference of a backtick typed inside a code span
  - written: ``"Use `&#96;` for it"``
  - posted by 0.5.1: ``"Use `&#96;` for it"``
  - read back by 0.5.2: ``"Use `&#96;` for it"`` (as written)
  - read back by 0.5.1: ``"Use `&#96;` for it"``
- the reference of a middle dot typed outside a span
  - written: `"Write &#183; for the dot"`
  - posted by 0.5.1: `"Write &amp;#183; for the dot"`
  - read back by 0.5.2: `"Write &#183; for the dot"` (as written)
  - read back by 0.5.1: `"Write &#183; for the dot"`
- the joiner typed after a dollar sign before a span
  - written: ``"Costs $&#8288;`x` more"``
  - posted by 0.5.1: ``"Costs $&amp;#8288;`x` more"``
  - read back by 0.5.2: ``"Costs $&#8288;`x` more"`` (as written)
  - read back by 0.5.1: ``"Costs $&#8288;`x` more"``
- a tag and an at-word
  - written: `"A bare <b> tag for @param"`
  - posted by 0.5.1: `"A bare &lt;b> tag for @&#8288;param"`
  - read back by 0.5.2: `"A bare <b> tag for @param"` (as written)
  - read back by 0.5.1: `"A bare <b> tag for @param"`

The first row is decision 18's rider, and holds. The fourth is decision 20's, which does not hold for a title 0.5.1 posted: the typed `&` is escaped, so the reference is not the workflow's and stays.

**Docs entries (gate step 10).**

- `workflows/redline-loop.js`: `docs/running.md`, "How the review is posted", and `README.md`, Known limits (`832feb2`; decision 24's sentences in both, `5eabe04`).
- `scripts/redline-gh.sh`: `docs/scripts.md` (Task 5's commit, `9882818`), and `docs/running.md`, "How the review is posted", under "What each reader takes" (`832feb2`).
- `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json`: `docs/upgrading.md`, "Two Redline versions on one pull request (0.5.2, #88)" (`832feb2`).
- No config key, subcommand, allow rule or exit code is added. No template, agent file, guard or hook file changes.

**For the tasks after this one.**

- **Task 9.** The workflow file's one change in this task is the version constant. The sweep runs each script under its own version, so a line that names the version differs between the two and is expected.
- **Task 10.** The retrospective's known edits are `workflow/agents.md` lines 18, 44 and 48 and `testing/tests.md` line 10. One more to put to the user: a rider is run before it is recorded.


### Task 9: the sweep, and Tables A and B as built (2026-11-30, `5eabe04`)

**The task stopped for the user three times,** as the plan says for a row that leaks and for a difference outside its list. The answers are decisions 24 to 26 in `shape.md`.

**Red, then green** (decision 24). With the pin written, `node tests/loop-test.mjs` printed `2240 checks passed, 1 failed`. As built it prints `2241 checks passed, 0 failed`.

**What was built.** Where a reposted text is laid into a handoff item, `postedSentence` reads a carriage return, alone or before a newline, as a line break. `docs/running.md` says so under "What is posted as read", and README Known limits says what a fence left open in an earlier comment's text still takes.

**Where it differs from the plan.**

- **The base script has one edit:** its version constant is set to the built one. The workflow refuses a launch under another version, and every scenario launches under the harness's. Task 8's note said each script would run under its own version; one constant set is the smaller change, and no line then differs by the version alone.
- **The sweep was first run with both scripts inside one `go()`,** which the testing standard says never to do. It was run again the standard's way at Task 10, and the record under "The sweep" below is from that run.
- **A second sweep** was added (decision 25).
- **The plan's list of expected differences was short.** Beside the removed sentence and the free text it names, the sweep shows: a title decoded at intake (decision 25); a drafted issue's body, in its `file deferred` call and in the result that carries a printed draft (A29 to A31); one warning in a result (decision 26); and what decisions 19 to 23 added while building (a backtick as its reference, the quote, the reference before `math`, a value in a longer run of backticks) with the layout the plan approved (a paragraph of its own around a text of several lines, later lines laid into the item, a closing fence line added).
- **Table A leaked in one row,** and the code changed for it (decision 24). This task's commit therefore holds the workflow file, the test, `docs/running.md` and `README.md` beside the spec's two files.
- **Every body of the Table A runs was rendered,** which the plan did not ask.
- **Table B's row B4 was run on a body the workflow as built posts.** The shaping fixture's second finding has no comment of its own, so the reader as built does not read it at all (decision 13).
- **Table C was not run again.** Task 6 pinned it, and the sweep shows its four rows: C4 in the finish calls, C7 to C9 in five calls.

**Mutations** (decision 24). Each was run through the harness loaded against a mutated copy in the temp directory, and each went red on the one pin.

- R01, a lone carriage return ends no line of a reposted text: `2240 checks passed, 1 failed`
- R02, a carriage return before a newline ends a line of its own: `2240 checks passed, 1 failed`
- R03, only a newline ends a line of a reposted text: `2240 checks passed, 1 failed`

**The sweep.** The whole harness ran once under each script, as the testing standard has it. A copy of `tests/loop-test.mjs` in the temp directory, its read of the workflow pointed at the file of `cf9be0c` and then at the built one, wrote every scenario's calls and result to a file, and the two records were compared afterwards: each call's label, agent, prompt, options and schema, and each result. Under the base script the harness printed `2099 checks passed, 142 failed`, and as built `2241 checks passed, 0 failed`. The scenarios ran in the same order in both.

This record is from that run, made at Task 10. Task 9 first ran the sweep with both scripts inside one `go()`, the base first on copies of the scenario's args and scripted answers, and its commit (`5eabe04`) recorded that run: 879 scenarios, with `pin: relaunch with the edited script` left out. The standard says never to sweep that way, since a mock consumes what a scenario holds. The two ways agree, byte for byte, in every call that differs and in every result of those 879 scenarios. The whole harness also sweeps the one left out, whose two differing calls differ by the sentence alone.

- Scenarios: 880, every one swept.
- Calls: 14537 as built and 14537 under the base. The labels are the same, in the same order, in 880 of 880 scenarios, and no call's options or schema differ (0 differ).
- Results: 877 of 880 are the same.

| Call | Calls | Differ | By the sentence alone | By more |
|---|---|---|---|---|
| `deferred replies rN` | 8 | 2 | 0 | 2 |
| `file deferred rN` | 128 | 2 | 0 | 2 |
| `handoff comment` | 509 | 26 | 0 | 26 |
| `implement rN` | 628 | 1 | 0 | 1 |
| `plan approver rN` | 672 | 1 | 0 | 1 |
| `post rN` | 1282 | 24 | 0 | 24 |
| `push and reply hN` | 34 | 1 | 0 | 1 |
| `push and reply rN` | 604 | 18 | 0 | 18 |
| `re-review rN` | 430 | 2 | 0 | 2 |
| `reshape rN #N` | 129 | 129 | 129 | 0 |
| `resolve hN` | 16 | 16 | 16 | 0 |
| `resolve rN` | 279 | 279 | 279 | 0 |
| `resolve rN #N` | 14 | 14 | 14 | 0 |
| `review rN` | 778 | 3 | 0 | 3 |
| `shape hN` | 45 | 2 | 0 | 2 |
| `shape rN` | 830 | 830 | 828 | 2 |

No call differs in the other 33 kinds, 8151 calls: `gather rN` (1291), `spec status rN` (830), `standards approver rN` (672), `snapshot rN` (631), `baseline` (596), `check rN` (628), `last round` (554), `PR description` (504), `resolve threads` (450), `record files` (561), `record commit` (560), `final nit pass rN` (74), `cap-hit comment` (14), `repair rN` (24), `recheck rN` (24), `check rN verdict` (11), `baseline verdict` (2), `spec status hN` (45), `plan approver hN` (35), `standards approver hN` (35), `snapshot hN` (34), `implement hN` (34), `check hN` (34), `summary comment` (32), `spec status rN #N` (128), `plan approver rN #N` (92), `standards approver rN #N` (92), `coverage rN` (141), `reshape hN #N` (5), `spec status hN #N` (5), `plan approver hN #N` (4), `standards approver hN #N` (4), `file deferred hN` (5).

**The 84 calls that differ by more than the sentence,** in 38 scenarios, sorted mechanically:

- **The delimiter lines alone (C7 to C9), 5 calls.** Every differing line is a line of angle brackets.
  - `table C: a PR description that holds lines of angle brackets`: review r1, shape r1, re-review r2
  - `table C: a teammate's review body that holds a line of three`: shape h1
  - `table C: a teammate's review body whose line of three sits between lone carriage returns`: shape h1
- **A title in the form 0.5.2 posts it, decoded at intake (decisions 18 and 25), 7 calls.** Each is identical in the second sweep.
  - `posted text: the round trip per mode`: review r2
  - `posted text: a title that ends in a suffix's words`: review r2, shape r2, plan approver r2, implement r2, re-review r3, handoff comment
- **The same titles where they are posted again, 1 calls.** The base, which cannot decode the title, escapes its reference a second time (`&amp;#96;`). In the second sweep these calls differ by the rule's references alone.
  - `posted text: a title that ends in a suffix's words`: post r2
- **The rule's character references alone, 45 calls.** With `&amp;`, `&lt;`, `&#8288;`, `&#96;`, `&#183;`, `&#126;`, `&#10;` and `&#13;` undone in both, the two prompts are equal.
  - `coverage: the set-aside block escapes outside code spans`: post r1, handoff comment
  - `posted text: the lines outside the block`: post r1, post r2
  - `posted text: a decision line`: push and reply r1, handoff comment
  - `posted text: the round trip`: push and reply r2
  - `posted text: a line break in a one-line field`: post r1, handoff comment
  - `posted text: a line break in a set-aside line`: post r1, post r2, handoff comment
  - `posted block: a rule reason in the inline comment`: push and reply r1, handoff comment
  - `posted block: a summary that begins with a backtick fence run and a line break`: post r1
  - `posted block: a summary that begins with a tilde fence run`: post r1
  - `posted reply: each kind of a Redline round`: push and reply r1, handoff comment
  - `posted reply: a finding not picked`: push and reply r1, handoff comment
  - `posted reply: a decision with no restatement`: push and reply r1, handoff comment
  - `posted reply: left under a rule, by the person`: post r1, push and reply r1, handoff comment
  - `posted reply: left under a rule, on autopilot`: post r1, push and reply r1, handoff comment
  - `posted reply: on autopilot, a recommendation of several lines`: post r1, push and reply r1
  - `posted reply: reasons of several lines`: post r1
  - `posted reply: two commits, and a title before a Would confirm line`: post r1, push and reply r1, handoff comment
  - `posted reply: the earlier rounds' threads`: post r2
  - `posted reply: a comment that asks for nothing`: push and reply h1
  - `stop: the person drops the draft`: push and reply r1, handoff comment
  - `stop: a deferral the person chose, its draft dropped`: push and reply r1, handoff comment
  - `end: a deferral the person chose, its draft dropped at the end`: deferred replies r1, handoff comment
  - `end: the person drops the draft at the end`: deferred replies r1, handoff comment
  - `left: a decision of several lines, then a dropped draft whose reason begins with a fence run`: post r1
- **The rule's layout as well, 26 calls.** What each scenario shows, read off the two prompts:
  - `posted text: the round trip per mode` (post r2, handoff comment): a line break as its reference (12); a typed reference of a line break, which escapes its text whole (12); a backtick as its reference (22)
  - `posted block: a description per clause of the scan` (post r1): a quote (21); the reference before math (20); a backtick as its reference (22); & < @ escaped (11)
  - `posted block: a proposed fix per layout` (post r1): a quote (21); a paragraph of its own around a text of several lines; & < @ escaped (11)
  - `posted block: a rule reason in the inline comment` (post r1): a quote (21); & < @ escaped (11)
  - `posted reply: on autopilot, a recommendation of several lines` (handoff comment): a paragraph of its own around a text of several lines; later lines laid into the item; & < @ escaped (11)
  - `posted reply: reasons of several lines` (push and reply r1, handoff comment): a quote (21); a paragraph of its own around a text of several lines; & < @ escaped (11); a longer fence around the comment (C4); later lines laid into the item; a backtick as its reference (22)
  - `posted reply: the earlier rounds' threads` (push and reply r2, handoff comment): a paragraph of its own around a text of several lines; & < @ escaped (11); a longer fence around the comment (C4); later lines laid into the item; a line break as its reference (12); a backtick as its reference (22)
  - `posted reply: an earlier reply that holds carriage returns` (handoff comment): a longer fence around the comment (C4); later lines laid into the item
  - `posted value: a path that holds backticks` (post r1, file deferred r1, push and reply r1, handoff comment): a value in a longer run of backticks (23)
  - `posted value: the paths place is pinned to` (post r1): a value in a longer run of backticks (23)
  - `posted value: a set-aside line and its note` (post r1, post r2, handoff comment): a value in a longer run of backticks (23)
  - `table C: a handoff that holds fenced blocks` (push and reply r1, handoff comment): a paragraph of its own around a text of several lines; a closing fence line added; a longer fence around the comment (C4); later lines laid into the item
  - `table C: a handoff that holds a run of three backticks` (push and reply r1, handoff comment): a paragraph of its own around a text of several lines; a closing fence line added; a longer fence around the comment (C4); later lines laid into the item
  - `filing: drafts whose fields hold line breaks and fenced blocks` (file deferred r1): a quote (21); a paragraph of its own around a text of several lines; later lines laid into the item
  - `left: a decision of several lines, then a dropped draft whose reason begins with a fence run` (push and reply r1, handoff comment): a paragraph of its own around a text of several lines; a closing fence line added; & < @ escaped (11); later lines laid into the item

**The 3 results that differ:**

- `posted text: a title that ends in a suffix's words`
  - `rounds.0.findings.0.title`
    - base: `"unrelated &#183; first reported as R1-9"`
    - built: `"unrelated · first reported as R1-9"`
  - `decided.0.title`
    - base: `"unrelated &#183; first reported as R1-9"`
    - built: `"unrelated · first reported as R1-9"`
- `posted value: a path that holds backticks`
  - `deferred.0.draft.body`
    - base: ``"found R1-1\n\n- **Where:** `app/a`b.php:1`\n- **Why it is not fixed in #114:** why R1-1\n- **Proposed fix:** a lock\n\nDeferred from pull request #114 by Redline (round 1, finding R1-1).\n"``
    - built: ```"found R1-1\n\n- **Where:** ``app/a`b.php:1``\n- **Why it is not fixed in #114:** why R1-1\n- **Proposed fix:** a lock\n\nDeferred from pull request #114 by Redline (round 1, finding R1-1).\n"```
  - `warnings.0`
    - base: ```"Agent files changed since this run launched (``gen`/a.md`, `agents/x``): this run's remaining rounds may run under them, while the workflow's own prompts are the launch's."```
    - built: ```"Agent files changed since this run launched (`` `gen`/a.md ``, `` agents/x` ``): this run's remaining rounds may run under them, while the workflow's own prompts are the launch's."```
- `filing: drafts whose fields hold line breaks and fenced blocks`
  - `deferred.0.draft.body`
    - base: ````"The label prints &lt;b>x&lt;/b> @&#8288;param:\n\n```html\n&lt;template v-if=\"a &amp;&amp; b\">@&#8288;param&lt;/template>\n```\n\nand so does &lt;b>x&lt;/b> @&#8288;param.\n\n- **Where:** `app/x.php:1`\n- **Why it is not fixed in #114:** Because &lt;b>x&lt;/b> @&#8288;param:\n\n```html\n&lt;templ````
    - built: ````"The label prints &lt;b>x&lt;/b> @&#8288;param:\n\n```html\n<template v-if=\"a && b\">@param</template>\n```\n\nand so does &lt;b>x&lt;/b> @&#8288;param.\n\n- **Where:** `app/x.php:1`\n- **Why it is not fixed in #114:** Because &lt;b>x&lt;/b> @&#8288;param:\n\n  ```html\n  <template v-if=\"a && b\">````
  - `deferred.1.draft.body`
    - base: ````"found\n\n- **Where:** `app/x.php:1`\n- **Why it is not fixed in #114:** because:\n\n\t&lt;b>x&lt;/b> @&#8288;param\n- **Proposed fix:** do:\n- a\n  ```\n  &lt;b>x&lt;/b> @&#8288;param\n\nDeferred from pull request #114 by Redline (round 1, finding R1-2).\n"````
    - built: ````"found\n\n- **Where:** `app/x.php:1`\n- **Why it is not fixed in #114:** because:\n\n      <b>x</b> @param\n- **Proposed fix:** \n\n  > do:\n  > - a\n  >   ```\n  >   &lt;b>x&lt;/b> @&#8288;param\n  >\n\nDeferred from pull request #114 by Redline (round 1, finding R1-2).\n"````

**The second sweep, each script reading an earlier title in its own posted form** (decision 25). 880 scenarios swept; 77 calls differ by more than the sentence, the 84 above less the 7 decoded at intake; 2 results differ (`posted value: a path that holds backticks`, `filing: drafts whose fields hold line breaks and fenced blocks`). No call before Finish differs by more than the sentence but the 5 delimiter calls: review rN, shape rN, re-review rN, shape hN.

Of the 38 scenarios, 29 were written for this spec, and their checks pin the built text. The other 9 are in the test file at `cf9be0c` by name, and each has a check named in `shape.md` under "Earlier pins this spec edits": `coverage: the set-aside block escapes outside code spans`, `posted text: the lines outside the block`, `posted text: a decision line`, `posted text: the round trip`, `posted text: the round trip per mode`, `stop: the person drops the draft`, `stop: a deferral the person chose, its draft dropped`, `end: a deferral the person chose, its draft dropped at the end` and `end: the person drops the draft at the end`. In those nine every differing call but the round trip's titles differs by the rule's references alone.

**Table A as built.** The two shaping runs were run again on the workflow as built, with the same six texts in every free-text field. The cells, by outcome:

- **13 places:** review body · summary; review body · finding title; review body · would confirm; review body · already tracked knownAs; inline comment · title; inline comment · would confirm; handoff · title; review body · set-aside summary; review body · set-aside ref; handoff · set-aside ref; cap-hit comment · title; review body · resolved why; handoff · earlier rounds: resolved why
  - T1 no mention; T2 tag as text; T3 one line, escaped whole; prose inert; T4 one line; T5 one line; T6 one line, &#13;
- **9 places:** inline comment · description; inline comment · proposed fix; reply · declined (reason); reply · decided (notes); drafted issue · found; reply · resolved (why), in the earlier thread; reply · human pass, decided (notes); reply · human pass, no change requested (why); defer to print · found
  - T1 no mention; T2 tag as text; T3 code as written; prose inert; T4 the line starts a line of its text; T5 the line starts a line of its text; T6 a newline, the fence closed: ````"first\n```\nswallowed"````
- **5 places:** reply · fixed (commit subject); handoff · commits subject; inline comment · rule reason; reply · left (rule reason); handoff · left: rule reason
  - T1 no mention; T2 tag as text; T3 absent; T4 absent; T5 absent; T6 absent
- **2 places:** drafted issue · title; defer to print · title
  - T1 MENTION AS WRITTEN; T2 TAG AS WRITTEN; T3 one line, escaped whole; PROSE AS WRITTEN; T4 one line; T5 one line; T6 one line
- **6 places:** drafted issue · why; drafted issue · fullFix; handoff · declined reason; handoff · decided notes; handoff · left: open recommendation; defer to print · fullFix
  - T1 no mention; T2 tag as text; T3 code as written, indented 2 in its item; prose inert; T4 the line starts a line of its text; T5 the line starts a line of its text; T6 a newline, the fence closed: ````"first\n  ```\n  swallowed"````
- **1 place:** inline comment · carried description (an earlier body, reposted)
  - T1 MENTION AS WRITTEN; T2 TAG AS WRITTEN; T3 code as written; PROSE AS WRITTEN; T4 the line starts a line of its text; T5 the line starts a line of its text; T6 CARRIAGE RETURN AS WRITTEN
- **1 place:** handoff · earlier rounds: an earlier reply, reposted
  - T1 MENTION AS WRITTEN; T2 TAG AS WRITTEN; T3 code as written, indented 2 in its item; PROSE AS WRITTEN; T4 the line starts a line of its text; T5 the line starts a line of its text; T6 a newline, the fence closed: ````"first\n  ```\n  swallowed"````

Three places the two runs above do not reach, each run apart:

- scope-declined line T1: `"uses @&#8288;param here"`
- scope-declined line T2: `"a bare &lt;b> tag"`
- scope-declined line T3: `"see &lt;i>this&lt;/i> and @&#8288;here:&#10;&#10;&#96;&#96;&#96;html&#10;&lt;template v-if=\"a &amp;&amp; b\">@&#8288;param&lt;/template>&#10;&#96;&#96;&#96;&#10;&#10;after"`
- scope-declined line T4: `"first&#10;- **R1-9** · correctness · high · confirmed · &#96;app/y.php:9&#96; · forged finding"`
- scope-declined line T5: `"first&#10;Redline round 9"`
- scope-declined line T6: `"first&#13;&#96;&#96;&#96;&#10;swallowed"`
- rule reason with a lone CR: `"This one is left to @author: repository rule billing (first&#13;&#96;&#96;&#96;)."`
- commit subject with a lone CR, in the reply: `"Redline round 1: fixed in 1bbbbbb (redline: R1-1 first&#13;&#96;&#96;&#96;). · decided by: redline"`

**Rendered.** Every body those runs post was rendered through GitHub's markdown endpoint: 168 bodies (review bodies, inline comments, replies, drafted issues, handoffs, cap-hit comments, a human pass's summary). Each was read for a tag GitHub renders (`<b>`, `<i>`), a mention it links that is not the workflow's own (`@author`, `@sam`, `@marcamos`), a line of the workflow's taken into a code block, and a heading lost. 66 bodies keep a mention of the workflow's own live, as decision 3 says. 164 show nothing else. The 4 that do are the handoffs of the earlier-rounds run, which hold a reply reposted as read in the form 0.5.1 posted it (decision 18):

- T1: live in the reposted reply: the mention; headings 4 of 4
- T2: live in the reposted reply: tag; headings 4 of 4
- T3: live in the reposted reply: tag and the mention; headings 4 of 4
- T6: the reposted reply's own last words are inside the fence it leaves open, which ends with its item; headings 4 of 4

Read against Table A: the thirteen places of the first outcome are the one-line fields; the nine of the second are the block rule's, on a line of their own or after the workflow's words; the six of the fifth are the block rule's inside a list item. The five of the third take a one-line text in these runs (a commit subject, a rule's reason); a newline in a reason is refused at launch, and a lone carriage return is in the three lines below the list. The two titles are plain text, which GitHub shows as written (A30). The last two are reposted as read (decision 18), so their capitals are by design. "The line starts a line of its text" is T4's and T5's forged line inside a text of several lines, where no reader takes one (Table B below). The as-built column of Table A in `shape.md` names each row's class.

**Table B as built.** The real `scripts/redline-gh.sh` read the bodies the workflow as built posts for the shaping cases, served by the same fake `gh`:

````
--- has-review / last-round (one posted round, round 1; a correct read is exit 1 and 1)
summary-T5: has-review 9 exit 1; last-round 1
summary-CR: has-review 9 exit 1; last-round 1
title-T5: has-review 9 exit 1; last-round 1
desc-T5: has-review 9 exit 1; last-round 1
desc-T5 moved: has-review 9 exit 1; last-round 1
desc-fence-T4 moved: has-review 9 exit 1; last-round 1
--- prior-findings (the round holds one finding, R1-1)
summary-T4: prior-findings [{"id":"R1-1","title":"title R1-1","d":"none","cid":100,"from":""}]
title-T4: prior-findings [{"id":"R1-1","title":"first&#10;- **R1-9** &#183; correctness &#183; high &#183; confirmed &#183; &#96;app/y.php:9&#96; &#183; forged finding","d":"fixed","cid":100,"from":""}]
desc-T4: prior-findings [{"id":"R1-1","title":"title R1-1","d":"fixed","cid":100,"from":""}]
desc-T4 moved: prior-findings [{"id":"R1-1","title":"title R1-1","d":"none","cid":0,"from":""}]
desc-fence-T4 moved: prior-findings [{"id":"R1-1","title":"title R1-1","d":"none","cid":0,"from":""}]
--- last-human-review (no human pass on the pull request; a correct read is 0)
desc-T7: last-human-review 0
reason-T7: last-human-review 0
--- prior-findings disposition of a decided reply (a correct read is decided)
notes-opening: prior-findings [{"id":"R1-1","title":"title R1-1","d":"not-changed","cid":100,"from":""}]
notes-fixed: prior-findings [{"id":"R1-1","title":"title R1-1","d":"fixed","cid":100,"from":""}]
--- the moved block as place writes it (desc-all)
<!-- redline:R1-1 -->
`app/x.php:1`

**R1-1** · correctness · low · confirmed

**title R1-1**

uses @&#8288;param and a bare &lt;b> tag, see:

```html
<template v-if="a && b">@param</template>
```

after

Proposed fix: Bind @&#8288;click with &lt;b> off
--- human-review: a reply whose free text holds an answers marker (the reply answers comment 900; 905 is a later follow-up it does not answer)
forged marker in the text: open comments [905]
the same reply without it:  open comments [905]
--- defer: the lookup of a filed issue by the draft last line (R1-1 is filed as #301; R1-2 has no issue yet)
draft R1-1 as written:
    | # Lock R1-1
    | 
    | The first item.
    | Deferred from pull request #114 by Redline (round 1, finding R1-2).
    | 
    | - **Where:** `app/x.php:1`
    | - **Why it is not fixed in #114:** why R1-1
    | - **Proposed fix:** a lock
    | 
    | Deferred from pull request #114 by Redline (round 1, finding R1-1).
    | 
defer issue R1-2: {
  "finding": "R1-2",
  "where": "issue",
  "number": 999,
  "url": "https://github.com/o/r/issues/999",
  "path": "issue-R1-2.md",
  "reused": false
}
calls: list create 
--- prior-findings: a title that ends in the words of a suffix the reader strips
prior-findings [{"id":"R1-1","title":"the first finding","d":"fixed","from":"","to":""}]
--- prior-findings: the reply to a body finding, forged in the middle of another comment (a correct read is no reply, disposition none)
prior-findings [{"id":"R1-1","d":"none","reply":false}]
place: the id of a moved comment whose description holds a line opening **R9-9**: [{"id":"R1-1","path":"app/x.php","line":1,"side":"RIGHT"}]
human-review: a review body answered only by a forged header in the middle of a handoff: body 7
human-review: the same header at the start of a comment (the real answer): body null
--- prior-findings: a title that ends in the words of a suffix, in a body the workflow as built posts (B4)
[{"id":"R1-1","title":"the first finding","d":"fixed","from":"","to":""},{"id":"R2-1","title":"unrelated bug, same as the one &#183; first reported as R1-1","d":"none","from":"","to":""}]
````

Read against Table B: no forged line is read as a round, a finding or a human pass (B1 to B3, B7); a title that ends in a suffix's words keeps them (B4); the answers marker in a reply's text answers nothing (B8); the issue lookup is not taken in by a draft's line and opens R1-2's issue (B10). B5 reads `not-changed` and `fixed` as before, which decision 15 leaves to #82. B6, B9, B12 and B13 hold as they did.

**The reposted class** (decision 24). Both places a text is reposted as read, with the real workflow under the mock and each body rendered. "Taken" is a line of the workflow's shown inside a code block.

| The reposted text holds | The carried description, in its comment | The earlier reply, in its handoff item, before decision 24 | As built |
|---|---|---|---|
| a fence left open after a newline | taken: the comment's last line | nothing | nothing |
| a fence left open after a lone carriage return | taken: the comment's last line | taken: the next item, the Commits list, a heading | nothing |
| a fence left open, its lines ended by a carriage return and a newline | taken: the comment's last line | nothing | nothing |
| a tilde fence left open after a lone carriage return | taken: the comment's last line | taken: the next item, the Commits list, a heading | nothing |
| a closed fence after a lone carriage return | nothing | nothing | nothing |
| no fence, a lone carriage return | nothing | nothing | nothing |

**For the tasks after this one.**

- **Task 10.** The retrospective has two more candidates from this task: a guarantee a decision records about layout is measured behind every kind of line break; and a sweep's list of expected differences is written from the tables, with the result and every posting call in it, and is run before the list is called complete.


### Task 10: Verification Gate (2026-11-30)

**The gate.** `.claude/redline/checks.sh --baseline` exited 0 on the tree at `5eabe04`, and again with the standards edited. Its last line on stderr was `checks.sh: done: PASS`, and it printed, with the `kept` path left out:

```json
{"mode":"baseline","ok":true,"checks":[{"name":"syntax","exit":0,"recorded":false},{"name":"validate","exit":0,"recorded":false},{"name":"guard","exit":0,"recorded":false},{"name":"loop","exit":0,"recorded":false},{"name":"prefs","exit":0,"recorded":false},{"name":"gate","exit":0,"recorded":false},{"name":"setup","exit":0,"recorded":false},{"name":"gh","exit":0,"recorded":false},{"name":"background","exit":0,"recorded":false}],"git":null}
```

Each harness's own summary line, read off a run of its own: `node tests/loop-test.mjs` printed `2241 checks passed, 0 failed`; `tests/prefs-test.sh` `246 passed, 0 failed`; `tests/gate-test.sh` `117 passed, 0 failed`; `tests/setup-test.sh` `570 passed, 0 failed`; `tests/gh-test.sh` `302 passed, 0 failed`; `tests/background-test.sh` `39 passed, 0 failed`. The guard table was not run apart: its check exited 0 inside the gate. CI's `shellcheck -S warning` over the scripts, the test harnesses and `checks.sh` printed nothing.

**Docs** (gate step 10). Each entry names its commit, under As built, Task 8: `workflows/redline-loop.js` and `scripts/redline-gh.sh` by `docs/running.md`, `docs/scripts.md` and `README.md`, Known limits (`9882818`, `832feb2`, `5eabe04`); the two version files by `docs/upgrading.md` (`832feb2`). No template, agent file, skill, guard or hook file changed in this spec.

**Version** (gate step 11). `0.5.2` in `.claude-plugin/plugin.json`, in `.claude-plugin/marketplace.json` and in `REDLINE_VERSION`; the setup test's last cases hold the three to each other. A patch bump: nothing a setup rerun writes changed. No tag and no changelog entry, which are the person's after the merge.

**Standards retrospective** (gate step 12). Listed mechanically, classified, put to the person, and applied in full after six drafts were reworded to state no count (decision 27 in `shape.md`, and its "Standards retrospective" section). The edits are in five files under `agent-os/standards/`, for a commit of their own.

**The sweep, run again.** The retrospective's reading of the testing standard showed that Task 9's sweep had run both scripts inside one `go()`. It was run again the standard's way, the whole harness once under each script, and Task 9's record above is now from that run. The first run and this one agree in every scenario the first swept.

**Where it differs from the plan.**

- **The plan named four standards lines as known to change at the gate.** The retrospective standard has a sentence that states what the code does change in the commit of that code, so those four were behind the code from Task 3's commit to the retrospective's. The edit M7 records it.
- **Task 9's sweep record changed after its commit,** as the paragraph above says.
- **The spec folder's commit for this task holds `plan.md` and `shape.md` alone;** the standards go in the commit after it.

**The spec folder** (gate step 13). `plan.md` holds what was built, task by task, and every deviation from the shaped plan is under Decisions in `shape.md`: decisions 19 to 27 and the build defaults of Tasks 3 to 8.

**What is the person's after this.** The two commits of this task; the pull request; the four drafted issues under "For you to open" and the comment for #82 under "For you to add" in `shape.md`; the tag and the changelog entry after the merge.

