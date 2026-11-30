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
