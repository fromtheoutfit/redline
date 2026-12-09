# The rendering batch: #145, #151 and #152 — Shaping Notes

## Scope

Issues #145, #151 and #152 are the brief: three display faults #88 (0.5.2) left behind, each waiting on a render through GitHub's markdown endpoint, which no role in a Redline run can call.

What is built:

- **#151, the one-line rule.** A text of one line never goes through the block rule's scan: it is posted as a one-line field is, so a line that opens with a fence run shows its words.
- **#145, a line under a drafted issue's found.** `<!-- -->`, on every draft, so a found that ends in a `-` list does not take the Where, Why and Proposed fix items in.
- **A paragraph of its own (decision 15).** After the workflow's words on a line, a text of several lines starts a paragraph of its own, so its first block is drawn as written. No issue named this; Table F found it.
- **#152, the summary in a quote.** The review summary goes through the block rule and every line of it follows `> `, so it keeps its lines and no line of it starts a line a reader takes.
- **Docs and Known limits** say what is now posted, and `docs/upgrading.md` says what a reply an older release posted still shows.

No reader's behaviour changes, and nothing a setup rerun writes changes: a patch, 0.6.1.

Out of scope, by issue: #147, #82, #158, #161, #142. Left alone and tracked: nothing (see "For you to open").

## Decisions

From the brief (2026-12-07, @michaelfromtheoutfit; not reopened):

1. One spec, one PR, closing #145, #151 and #152. The version goes up one patch in all three places, in the first commit. Checked: `main` has carried 0.1.0, 0.1.1, 0.2.0 to 0.2.4, 0.3.0, 0.4.0 to 0.4.5, 0.5.0 to 0.5.4 and 0.6.0, so this is **0.6.1**.
2. Settled by class: three tables, each row measured by running the code. A writer or reader the issues do not name is in scope.
3. Measure before choosing the mechanism.
4. Everything GitHub draws is rendered through the markdown endpoint and recorded under Evidence. Nothing is posted.
5. #145: the Why and Proposed fix item lines stay at line starts as written today, so `defer`'s lookup still finds an issue filed in the older layout.
6. #151: a one-line text goes through the one-line rule. The two loop pins from `51c0dda` are inverted, and the Known limits item and the exception in `docs/running.md` come out.
7. #152: no line of a summary may start a line any reader takes; by the writer's rule, not by a scan.
8. Prompts change because posted bodies change: proven by a sweep run the standard's way, each difference explained; one the plan did not list is put to the user.
9. No template, guard or `hooks.json` change. The tables ask for none.
10. Out of scope: #147, #82, #158, #161, #142. No reader's behaviour changes in this spec, so none of them shares a changed reader.
11. Defer means tracked; a gap that fails closed and needs an unreal input is declined with its reason and no draft.
12. No count goes in a standard, an agent file or the docs.

Asked at shaping (2026-12-07, one at a time), answered by @michaelfromtheoutfit:

13. **(a) #145: a `<!-- -->` line** between the found and the items, an empty line each side, written on every draft with no scan of the found. It ends every list ending measured and GitHub shows nothing. Cost: the line is visible wherever a draft is read as raw text (the draft file in the spec folder, the body printed in the session).
14. **(b) #152: every summary is quoted.** One line or many, the summary goes through the block rule (code as written, prose inert) and every line of the result follows `> `. Decision 7 holds by the writer's rule with no exception. No reader changes. A text the block rule escapes whole is one quote, not two. No release reads the new body differently, so `docs/upgrading.md` gains no line for it.
15. **(c) The opening class is fixed here, without a first-line test.** The user's words: "After the workflow's words, every text of several lines starts a paragraph of its own, whatever its first line is; a one-line text is untouched. No scan of the first or second line." Measured before planning, as asked ("The unconditional form" under Evidence): it fails no row where the scan form first offered holds.
16. **The #157 R3-1 line, now that the render shows it changes.** The user's words:
    - "Remove the Known limits item from the README."
    - "In docs/running.md, say what is now true and rendered: a reply's text of several lines starts a paragraph of its own under the marker; take out the sentence about marks shown as typed and the words 'traced, not rendered'."
    - "Put the older releases' behaviour in one place only, a line in docs/upgrading.md: a reply posted by 0.5.3 to 0.6.0 whose text ran on from its first line keeps its layout, and a link, bold, italics or strikethrough that opens on that line and closes later shows its marks as typed (rendered, this spec's Evidence)."
    - "The two statement checks follow: one pins the docs/running.md sentence, one pins the upgrading line."
    - The second option offered was exactly "remove the item and the sentence, no line anywhere" (it pinned their absence); the user's answer differs from it by the `docs/running.md` sentence and the upgrading line.

Shaping defaults (recorded, not asked; approved with this plan):

- **An empty summary is posted as today,** an empty line: a text with no characters has no line to quote.
- **A one-line text after the workflow's words is posted by `postedText` alone;** one that begins a line also has a leading tilde run written as references (`unfenced`), as the summary's is today. A backtick run needs nothing more: the one-line rule writes it as references already.
- **After a one-line text that begins a paragraph, the workflow's next words stay on its line** (`~~~ not now & never` then ` No issue was opened.`): nothing in a one-line text can take them. Today the closing fence line pushed them to a paragraph of their own.
- **A reply reposted on an Earlier rounds line stays as read** (#88, decision 18). One posted by this release reads back opening with the empty lines the layout wrote, and lays into its item as written (measured, A24).
- **`scripts/redline-gh.sh` changes in comments only:** its header and the comment in `prior-findings` say a summary is "one line before" the first heading. Both are reworded, with `docs/scripts.md`, which quotes the header. No reader's code changes.
- **The agent files are unchanged.** The reviewer's schema line for `summary` asks for two or three sentences and still holds.

Build defaults of Task 1 (not asked; reported at the task's boundary):

- **The record holds every row's input and verdict, and the posted text by frame, not row by row.** The block rule posts all but one of the texts as given, so a row's posted text is its place's frame around the text. `shape.md` shows each text as posted and, for each place, the frame of two rows (the `- list` ending and the `- list` opening), today and as decided. The plan as approved said every row's posted text; its two sentences that said so now say what the record holds.
- **Table H's decided column was run again on the decided form** (every chosen change in one copy of the script), after the answers: the readers of this release with the marker and without, each older release's readers, and the renders. All eighteen hold in each, and the two one-line fence summaries show their words inside the quote.
- **The R3-1 link row reads "not drawn, the bare URL linked on its own"** for today's layout. The first reading of the render took the bare URL's link for the link itself.

Build defaults of Task 5 (not asked; reported at the task's boundary):

- **Inside the summary's quote the tabs of a line's indent are written as spaces,** as in a list item. Rendered: after `> ` a line indented by a tab is drawn as a paragraph, not as a code block; with the tab written as four spaces it is a code block. A tab that indents a line inside a fenced block of a summary is written as spaces too, since the layout does not tell the two apart; Known limits says so.
- **Table H's `human-review` row was run again.** The first run's selector, `latest`, leaves out a review by the `gh` user, who was the review's author, so the row showed nothing. With `@author` it holds in all eighteen, with the marker and without, and under every older release (the correction under Evidence).
- **The fixture's two findings sit on PR 7's listing of the gh harness** (`app/Gen0.php:1`, on a line of its diff, and `gone/y.php:9`, outside it), so the gh harness can run the real `place` over each review. It holds one more summary than Table H: a block indented by a tab and a tab inside a fence.

Differences from the shaped plan, as built (each reported at its task's boundary; the detail is under As built in `plan.md`):

- **Task 2.** The tilde bullet of `docs/running.md` was reworded with the one-line rule, not with the summary in Task 5: from that commit a one-line description or found that opens with a tilde run is written as references too.
- **Task 3.** The `defer` fixture is one file shared by both harnesses, `tests/gh-fixtures/draft-line.json`, so the draft `defer` files is the one the loop test holds `issueDraft` to; a statement check on the `docs/running.md` sentence was added beyond the plan's list.
- **Task 4.** One more statement check changed, the one that lists the README's Known limits items, since the removed item was in its list; the two `left:` checks edited in Task 2 were edited again; the new decline case's reason has no final full stop, since the workflow takes one off where it posts.
- **Task 5.** One more statement check changed, the one on what is read of a title or a summary posted before 0.5.2, which pinned a reworded sentence of "What each reader takes".
- **Task 6.** One hunk of the sweep was outside what the plan's list spelled out, the finish prompt's fence around a comment that lost a run of backticks. Put to the user before it was recorded (2026-12-07, @michaelfromtheoutfit: "Record as a consequence"). Decided by: @michaelfromtheoutfit.
- **Task 7.** Three of the retrospective's lines were attached with other joining words than the draft the user approved, so each reads right in its whole bullet: two start a sentence of their own where the draft had "; and", and the sweep's says "the list of differences a plan expects" where the draft said "the list".

**Standards retrospective: ten edits, applied in `7fe9888`** (2026-12-08; proposed with AskUserQuestion, answered "Apply all ten" by @michaelfromtheoutfit). Listed from the decisions above, the differences above and what went red and taught something:

- Missing, and added:
  - `workflow/agents.md`: a text beside the workflow's words is measured where it opens as well as where it ends (decision 15, Table F); a layout holds by what the writer always writes, never by a test of the text, and a free text in a range a reader takes lines from is quoted (decisions 7 and 13 to 15, Table H).
  - `testing/tests.md`: a render is read as a tree, a link row's text is not its address, and the endpoint is paced with a cache (the R3-1 link row; the refused renders); a row that says a reader takes nothing is run beside an input the reader returns (the `human-review` row); where only the writer changes, a reader's case is seen red under a mutation of the fixture (Tasks 3 and 5); a sweep's expected list names text the workflow sizes by a posted body, and candidate rules are swept before the plan (Task 6; decision 15); a plan that rewords a docs sentence names every statement check that pins it (Tasks 4 and 5).
  - `process/docs-gate.md`: a cost that leaves Known limits is said for the older releases in `docs/upgrading.md` alone (decision 16).
  - `scripts/bash-conventions.md`: a release with no tag is read at the commit on `main` that brought its version in.
  - `process/standards-retrospective.md`: a line a spec adds to a standard, an agent file or the docs states no count (decision 12).
- Already in a standard: decision 1 (`process/release.md`); decisions 2 to 4 (`workflow/agents.md`, `testing/tests.md`); decision 5 (`scripts/bash-conventions.md`); decision 6 and decision 14's measured "no line in `docs/upgrading.md`" (`process/docs-gate.md`); decision 8 (`testing/tests.md`); decision 11 (`workflow/agents.md`); the tabs of a quoted line by a render (`workflow/agents.md`); a docs sentence changed in the commit of its code, the shared fixture and the tables run again as built (`process/docs-gate.md`, `testing/tests.md`, `workflow/agents.md`).
- Needs none: decisions 9 and 10, this spec's scope; the record kept by frame; the shell faults of the scratch scripts.
- Contradicting a standard: none. No standards sentence stated the earlier rule as what the code does, so none was behind the code between two commits of this spec. No pattern was used that the standards do not hold.

## How the tables were measured

Nothing was traced.

- **Writers.** `workflows/redline-loop.js` ran under the loop harness's own mock (`tests/loop-test.mjs`, its lines before the first scenario, loaded beside scenarios of this spec), one finding a shape, and each post prompt's body was read as the GitHub agent would write it. A candidate is a scratch copy of the script with replacements, each asserted to match once.
- **As GitHub receives it.** The script's own `mark` (its jq library, read out of `scripts/redline-gh.sh`) put the marker on each reply, comment and issue; a comment off the diff went through the real `place`.
- **Renders.** Each body was rendered through the endpoint, one a second (the endpoint's secondary rate limit refuses faster), and its HTML read as a tree: a row's verdict is where GitHub drew a word of the workflow's next line and a word of the text's first line.
- **Readers.** The real `scripts/redline-gh.sh`, and each release's own copy (`git show redline--v<x>:scripts/redline-gh.sh`; 0.5.2 and 0.5.3, which have no tag, from the first commit on `main` that carries the version, `121777d` and `538f5e4`), ran against those bodies behind a fake `gh`.
- **One-line reach.** The whole loop harness ran once under a copy of the script that records every `postedBlock` call given a text with no line break.
- **Sweep.** The whole harness ran once under each script, every call's label, prompt and options and every result recorded, as `testing/tests.md` asks; two runs of the same script are identical (892 scenario runs, 14,726 calls).

The measurement scripts are in the session's scratch folder (`m/`: `build.mjs`, `shapes.mjs`, `class*.mjs`, `summary.mjs`, `oneline.mjs`, `r31.mjs`, `readers.sh`, `replies-read.sh`, `defer*.sh`, `sweep*.mjs`, `analyse*.mjs`, `dom.mjs`). Task 1 writes every row's input and verdict into `shape.md`, with each text as the block rule posts it and each place's posted frame, so the tables can be rebuilt without them.

## Table F: every place a free text is laid before or beside lines the workflow writes (#145)

Rows are #88's Table A rows that go through the block rule or are reposted. Each ran with sixteen endings (a paragraph; a `-` list tight, loose, nested, with a continued item, and as a task list; `*`, `+`, `1.` and `1)` lists; a quote; a table; a fenced block; an indented block; a heading; a text the rule escapes whole) and eleven openings (a paragraph; `-`, `*` and `1.` lists; a list item with a continuation line; a `#` heading; a heading by `===` and by `---` underline; a quote; a table; a fenced block).

- **End, outside:** the workflow's next line is drawn outside every block of the text.
- **Open, as written:** the text's first block is drawn as the block its first line opens, and the workflow's words before it are in no heading.

| # | Place | Before the text on its line | After the text | End: outside | Open: as written, today | Open, as decided (15) |
|---|---|---|---|---|---|---|
| A10 | Inline comment: description | nothing | `Proposed fix:`, or `Could not confirm…` | 16 of 16, both followers | 11 of 11 | 11 of 11 |
| A11 | Inline comment: proposed fix | `Proposed fix: ` | the cause line | 16 of 16 | 2 of 11 | 11 of 11 |
| A14 | Moved comment (`place`): description | nothing | the next moved comment | 16 of 16 | 11 of 11 | 11 of 11 |
| A14 | Moved comment: proposed fix | `Proposed fix: ` | the next moved comment | 16 of 16 | 2 of 11 | 11 of 11 |
| A16 | Reply: decline reason | `Redline round N: declined: `, the marker on line 2 | the owner | 16 of 16 | 2 of 11 | 11 of 11 |
| A17 | Reply: decision's restatement | `Redline round N: ` | `Applied in …`, the owner | 16 of 16 | 2 of 11 | 11 of 11 |
| A18 | Reply: not-picked reason | `… not acted on in this run. ` | the owner | 16 of 16 | 2 of 11 | 11 of 11 |
| A19 | Reply: resolved why | `… resolved; first reported as … ` | the owner | 16 of 16 | 2 of 11 | 11 of 11 |
| A20 | Reply, human pass: no change requested | `… no change requested. ` | the owner, the answers line | 16 of 16 | 2 of 11 | 11 of 11 |
| A22 | Handoff item: outcome (declined; decided) | `- **id** title: ` | the owner in the item, the next item | 16 of 16, both | 4 of 11, both | 11 of 11, both |
| A23 | Handoff, Left to: autopilot's open recommendation | `… open: ` | `; ` and the outcome | 16 of 16 | 4 of 11 | 11 of 11 |
| A24 | Handoff, Earlier rounds: an earlier reply, reposted | `… already handled in round N: ` | the next item | 16 of 16 | as read: 3 of 11 for a reply posted today | 11 of 11 for a reply this release posted, read back |
| A29 | Drafted issue: found | the issue's marker on the line above | **the Where / Why / Proposed fix list** | **11 of 16** | 11 of 11 | 11 of 11 |
| A29 | Drafted issue: why | `- **Why it is not fixed in #N:** ` | the Proposed fix item | 16 of 16 | 2 of 11 | 11 of 11 |
| A29 | Drafted issue: fullFix | `- **Proposed fix:** ` | the last line | 16 of 16 | 2 of 11 | 11 of 11 |

What the rows show:

- **Ends.** One place leaks: the drafted issue's found, in all five `-` list endings (a list of five, or of four when the last item is nested). Everywhere else the next line starts a paragraph of its own or a sibling item, and GitHub draws it outside. This is #145 as filed, and nothing more. With the `<!-- -->` line: 18 of 18 (the sixteen, a `-` list whose last item is empty, and a `-` list followed by a fence left open).
- **Opens.** Wherever the text follows the workflow's words on a line, a first line that opens a block is not drawn as that block: a list's first item, a `#` heading, a quote and a table show their marks as text (`Proposed fix: - a.php`), and a second line of `===` or `---` turns the workflow's own words into a heading (in a comment and in a draft's item; in a reply the marker on line 2 stops it; in a handoff item the heading takes the item's id and title). Only a paragraph and a fence, which #88 already puts on a paragraph of its own, are drawn as written. No issue named this; decision 15 closes it.

## Table G: every call of `postedBlock` a one-line text reaches (#151)

The traced harness run reached all six calls with a text of one line. Each was run with the issue's two forms: a tilde run with words (`~~~ is the separator the parser misses <b>`) and a backtick run with a language word (`` ```js use the guard for @sam ``).

| Call (in `workflows/redline-loop.js`) | Place | Today, both forms | With the one-line rule |
|---|---|---|---|
| `commentBody`, description | A10 | words not shown, an empty code block | words shown, in a paragraph |
| `commentBody`, proposed fix | A11 | the same, on a paragraph of its own | words shown after `Proposed fix: ` |
| `issueDraft`, found | A29 | the same | words shown |
| `issueDraft`, why | A29 | the same, in the item | words shown in the item |
| `issueDraft`, fullFix | A29 | the same, in the item | words shown in the item |
| `postedSentence`, a free text that starts a paragraph after one of several lines | A17 (a dropped draft's reason), in the reply and in the handoff item | the same | words shown; the workflow's words after it stay on its line |

In every row the tag is shown as text and `@sam` links nobody, before and after.

## Table H: every reader of a review body (#152)

Eighteen summaries: one of one line; a list with paragraphs (the shape of #144's round 3); a heading line; a finding-shaped line; `### Not placed inline` and a finding's marker; a whole forged section (heading, finding line, `### Not placed inline`, marker, comment); the same inside a fenced block; a fence left open (backtick, tilde, and behind a lone carriage return); `Redline round 9` and a review's marker; a `--` line and an `author:` line; a text the block rule escapes whole; and five of one line (the two headings, a finding-shaped line, the two fence runs with words). Each review has one finding with an inline comment and one `place` moved into the body.

| Reader | Takes | Today (one line, `&#10;`) | Quote, as decided (14) | Quote, escaped whole | Block, no quote, with `prior-findings` starting at the workflow's own first heading |
|---|---|---|---|---|---|
| `has-review`, `last-round` | the first line of a review that is Redline's | hold | hold | hold | hold |
| `prior-findings` | finding lines after the first heading and above `### Not placed inline`, each with its own comment or marker | holds | holds | holds | **loses both real findings** (the forged section) and **reads the forged one in their place** (the same in a fence), under the reader as it stands and under the changed one |
| `human-review` | whose each review is | holds | holds | holds | holds |
| `pr-comments` | prints each body between `--` lines | holds | holds | holds | **a second body is forged** (four `--` lines, two `author:` lines) |
| the same readers, the body with no marker (the whole-line test, #158's subject) | | hold | hold | not run | not run |
| `place`, `post-review` | append to the body; the marker goes on line 2 | unchanged | unchanged | unchanged | unchanged |
| each older release's readers (0.1.0, 0.2.1, 0.2.3, 0.4.0 to 0.4.3, 0.4.5, 0.5.1 to 0.5.4, 0.6.0) | | before 0.5.2 a one-line summary that reads as a finding line is read as a finding; nothing else | all eighteen read as a plain summary's, in every release | as Quote, with one-line summaries left unquoted: the one row before 0.5.2, as today | before 0.5.2 a forged finding in four rows and round 9 in one; from 0.5.2 the two rows above |
| GitHub | draws the body | the list is one paragraph | the list is a list inside the quote; the workflow's lists as written in all eighteen | the same, with entities inside code | the list is a list; a forged section is drawn like the workflow's own |

A blockquote keeps #88's guarantee by construction (every line of the summary begins with `>`, which no reader takes), changes no reader, and reads the same to every older release. The unquoted block cannot hold it: a summary can hold the very heading the reader would start at, in or out of a fence.

## Evidence

The summary tables first, then the record row by row.

**Separator candidates for #145,** each composed by a copy of `issueDraft` and filed by the real `defer`, over eighteen found endings:

| Between the found and the items | The three items a list of their own | GitHub shows | Why and Proposed fix at line starts |
|---|---|---|---|
| today: an empty line | 12 of 18 (every `-` list ending is drawn in) | nothing | yes |
| a `<!-- -->` line (decision 13) | 18 of 18 | nothing | yes |
| a heading (`### Details`) | 18 of 18 | the heading | yes |
| a thematic break (`---`) | 18 of 18 | a rule | yes |

**The lookup of a filed issue,** by the real `defer`, on a draft with every chosen change (a found that ends in a `-` list, a why and a fullFix of several lines): this release finds it in the new layout, in today's, and in each with no marker (the layout before 0.5.3, told by the Why and Proposed fix lines); each release from 0.4.0 to 0.6.0 finds the new layout.

**The unconditional form (decision 15), against the scan form first offered:**

| Measure | Today | Scan form | Unconditional form |
|---|---|---|---|
| Openings drawn as written, ten places, eleven openings each | 2 of 11 (4 of 11 in a handoff item) | 11 of 11 in every place | 11 of 11 in every place |
| Ends drawn outside, every row of Table F, sixteen endings each | 16 of 16, but the draft's found (11) | the same | the same |
| `prior-findings`' disposition of a decline, a decision, a not-picked and a resolved reply (27 replies each), this release and thirteen older ones | declined, decided, dropped, fixed (a release from before a wording existed reads its own way) | the same in each release run (this one and seven older) | the same in every release |
| Sweep against the script as it stands, with (a) and (b): differing calls of 14,726 | | 1,433: `post` 1,297, `file deferred` 134, `push and reply` 1, `handoff comment` 1 | 1,441: `post` 1,297, `file deferred` 134, `push and reply` 5, `handoff comment` 5 |
| Results that differ, of 892 scenario runs | | 156 | 156 |
| Existing checks turned red | | 19 | 24: the same 19 and five that pin a text of several lines whose first line is prose on the workflow's line |
| A link, bold, italics or strikethrough that opens on a reply's first line and closes on a later one (#157, R3-1) | rendered for the first time: all four show their marks as typed (the link's bare URL is linked on its own); one that opens and closes below the first line is drawn | unchanged for a text whose first line is prose | all four drawn: the text starts below the marker, so nothing of it crosses the marker |

### The texts

Each text carries one made-up word, `ZL<n>Z` in its last line or `ZF<n>Z` in its first, which is what the rendered HTML is searched for. The endings, then the openings, as given to the workflow:

**Ending 1: paragraph**

~~~~text
Two callers miss the guard ZL1Z.
~~~~

**Ending 2: - list**

~~~~text
Two callers miss the guard:
- a.php
- b.php ZL2Z
~~~~

**Ending 3: - list, loose**

~~~~text
Two callers miss the guard:

- a.php
- b.php ZL3Z
~~~~

**Ending 4: - list, nested**

~~~~text
Two callers miss the guard:
- a.php
  - inner ZL4Z
~~~~

**Ending 5: - list, item continued**

~~~~text
Two callers miss the guard:
- a.php
- b.php
  continued ZL5Z
~~~~

**Ending 6: - task list**

~~~~text
Two callers miss the guard:
- [ ] a.php
- [x] b.php ZL6Z
~~~~

**Ending 7: * list**

~~~~text
Two callers miss the guard:
* a.php
* b.php ZL7Z
~~~~

**Ending 8: + list**

~~~~text
Two callers miss the guard:
+ a.php
+ b.php ZL8Z
~~~~

**Ending 9: 1. list**

~~~~text
Two callers miss the guard:
1. a.php
2. b.php ZL9Z
~~~~

**Ending 10: 1) list**

~~~~text
Two callers miss the guard:
1) a.php
2) b.php ZL10Z
~~~~

**Ending 11: quote**

~~~~text
Two callers miss the guard:

> as the spec says ZL11Z
~~~~

**Ending 12: table**

~~~~text
Two callers:

| file | line |
|---|---|
| a.php | ZL12Z |
~~~~

**Ending 13: fenced block**

~~~~text
Two callers:

```php
guard(); // ZL13Z
```
~~~~

**Ending 14: indented block**

~~~~text
Two callers:

    guard(); // ZL14Z
~~~~

**Ending 15: heading**

~~~~text
Two callers miss the guard.

### Callers ZL15Z
~~~~

**Ending 16: text escaped whole (quoted)**

~~~~text
Two callers:
- a.php
  ```
  guard(); // ZL16Z
~~~~

As the block rule posts it:

~~~~text
> Two callers:
> - a.php
>   ```
>   guard(); // ZL16Z
>
~~~~

**Opening 1: paragraph**

~~~~text
ZF1Z two callers miss the guard,
as the second line says.
~~~~

**Opening 2: - list**

~~~~text
- ZF2Z a.php
- b.php
~~~~

**Opening 3: - list, item continued**

~~~~text
- ZF3Z a.php
  continued
- b.php
~~~~

**Opening 4: * list**

~~~~text
* ZF4Z a.php
* b.php
~~~~

**Opening 5: 1. list**

~~~~text
1. ZF5Z a.php
2. b.php
~~~~

**Opening 6: heading**

~~~~text
## ZF6Z Callers

Two callers miss the guard.
~~~~

**Opening 7: heading by underline (===)**

~~~~text
ZF7Z Callers
===

Two callers miss the guard.
~~~~

**Opening 8: heading by underline (---)**

~~~~text
ZF8Z Callers
---

Two callers miss the guard.
~~~~

**Opening 9: quote**

~~~~text
> ZF9Z as the spec says
> on two lines
~~~~

**Opening 10: table**

~~~~text
| ZF10Z file | line |
|---|---|
| a.php | 9 |
~~~~

**Opening 11: fenced block**

~~~~text
```php
guard(); // ZF11Z
```

after it
~~~~

The block rule posts 26 of the 27 as given; the others are shown beside their input. So a row's posted text is its place's frame, shown under Table F below, around the text as posted here.

### Table F, row by row

For each place: how it was run, the verdict of every ending and opening today and as decided (the copy of the script with the one-line rule and decision 15; the draft's found with decision 13's line is under "The separator" below), and the posted text of two rows, the `- list` ending and the `- list` opening, each as GitHub receives it. Within a place every other row is the same frame around its own text. A verdict such as `- list: not a li: in p` reads: for the `- list` opening, the text's first word was drawn in a paragraph and not in a list item; `(bare)` is a list item's own text; `drawn into ul (a list of 5)` reads: the workflow's next line was drawn as an item of the text's own list.

#### A10, an inline comment's description, followed by `Proposed fix:`

Run: one finding a text, `description` the text, `proposedFix` one line.

- Endings, today: 16 of 16 outside.
- Endings, as decided: 16 of 16 outside.
- Openings, today: 11 of 11 as written.
- Openings, as decided: 11 of 11 as written.

The `- list` ending, today and as decided (the same text):

~~~~text
**R1-2** · correctness · low · confirmed

**title R1-2**

Two callers miss the guard:
- a.php
- b.php ZL2Z

Proposed fix: ZFOL the fix
~~~~

The `- list` opening, today and as decided (the same text):

~~~~text
**R1-18** · correctness · low · confirmed

**title R1-18**

- ZF2Z a.php
- b.php

Proposed fix: ZFOL the fix
~~~~

#### A10, the same, followed by `Could not confirm`

Run: `description` the text, `confidence: unconfirmed`, no fix.

- Endings, today: 16 of 16 outside.
- Endings, as decided: 16 of 16 outside.
- Openings, today: 11 of 11 as written.
- Openings, as decided: 11 of 11 as written.

The `- list` ending, today and as decided (the same text):

~~~~text
**R1-2** · correctness · low · unconfirmed

**title R1-2**

Two callers miss the guard:
- a.php
- b.php ZL2Z

Could not confirm. Would confirm it: ZFOL a test
~~~~

The `- list` opening, today and as decided (the same text):

~~~~text
**R1-18** · correctness · low · unconfirmed

**title R1-18**

- ZF2Z a.php
- b.php

Could not confirm. Would confirm it: ZFOL a test
~~~~

#### A11, an inline comment's proposed fix, followed by the cause line

Run: `proposedFix` the text, `outsideDiff: true`.

- Endings, today: 16 of 16 outside.
- Endings, as decided: 16 of 16 outside.
- Openings, today: 2 of 11 as written; - list: not a li: in p; - list, item continued: not a li: in p; * list: not a li: in p; 1. list: not a li: in p; heading: not a h2: in p; heading by underline (===): the workflow's words are in h1; heading by underline (---): the workflow's words are in h2; quote: not a blockquote: in p; table: not a th: in p.
- Openings, as decided: 11 of 11 as written.

The `- list` ending, today:

~~~~text
**R1-2** · correctness · low · confirmed

**title R1-2**

d

Proposed fix: Two callers miss the guard:
- a.php
- b.php ZL2Z

The cause is in code this pull request did not change.
~~~~

The `- list` ending, as decided:

~~~~text
**R1-2** · correctness · low · confirmed

**title R1-2**

d

Proposed fix: 

Two callers miss the guard:
- a.php
- b.php ZL2Z

The cause is in code this pull request did not change.
~~~~

The `- list` opening, today:

~~~~text
**R1-18** · correctness · low · confirmed

**title R1-18**

d

Proposed fix: - ZF2Z a.php
- b.php

The cause is in code this pull request did not change.
~~~~

The `- list` opening, as decided:

~~~~text
**R1-18** · correctness · low · confirmed

**title R1-18**

d

Proposed fix: 

- ZF2Z a.php
- b.php

The cause is in code this pull request did not change.
~~~~

#### A14, a comment `place` moved, its description followed by the next moved comment

Run: two findings on files outside the pull request, the first's `description` the text; the real `place`.

- Endings, today: 16 of 16 outside.
- Endings, as decided: 16 of 16 outside.
- Openings, today: 11 of 11 as written.
- Openings, as decided: 11 of 11 as written.

The `- list` ending, today and as decided (the same text):

~~~~text
### Not placed inline

The file is not in this pull request:

<!-- redline:R1-1 -->
`gone/a.php:1`

**R1-1** · correctness · low · confirmed

**title R1-1**

Two callers miss the guard:
- a.php
- b.php ZL2Z

<!-- redline:R1-2 -->
`gone/b.php:1`

**R1-2** · correctness · low · confirmed

**the next one ZNEXT**

d
~~~~

The `- list` opening, today and as decided (the same text):

~~~~text
### Not placed inline

The file is not in this pull request:

<!-- redline:R1-1 -->
`gone/a.php:1`

**R1-1** · correctness · low · confirmed

**title R1-1**

- ZF2Z a.php
- b.php

<!-- redline:R1-2 -->
`gone/b.php:1`

**R1-2** · correctness · low · confirmed

**the next one ZNEXT**

d
~~~~

#### A14, a comment `place` moved, its proposed fix followed by the next moved comment

Run: the same, `proposedFix` the text.

- Endings, today: 16 of 16 outside.
- Endings, as decided: 16 of 16 outside.
- Openings, today: 2 of 11 as written; - list: not a li: in p; - list, item continued: not a li: in p; * list: not a li: in p; 1. list: not a li: in p; heading: not a h2: in p; heading by underline (===): the workflow's words are in h1; heading by underline (---): the workflow's words are in h2; quote: not a blockquote: in p; table: not a th: in p.
- Openings, as decided: 11 of 11 as written.

The `- list` ending, today:

~~~~text
### Not placed inline

The file is not in this pull request:

<!-- redline:R1-1 -->
`gone/a.php:1`

**R1-1** · correctness · low · confirmed

**title R1-1**

d

Proposed fix: Two callers miss the guard:
- a.php
- b.php ZL2Z

<!-- redline:R1-2 -->
`gone/b.php:1`

**R1-2** · correctness · low · confirmed

**the next one ZNEXT**

d
~~~~

The `- list` ending, as decided:

~~~~text
### Not placed inline

The file is not in this pull request:

<!-- redline:R1-1 -->
`gone/a.php:1`

**R1-1** · correctness · low · confirmed

**title R1-1**

d

Proposed fix: 

Two callers miss the guard:
- a.php
- b.php ZL2Z

<!-- redline:R1-2 -->
`gone/b.php:1`

**R1-2** · correctness · low · confirmed

**the next one ZNEXT**

d
~~~~

The `- list` opening, today:

~~~~text
### Not placed inline

The file is not in this pull request:

<!-- redline:R1-1 -->
`gone/a.php:1`

**R1-1** · correctness · low · confirmed

**title R1-1**

d

Proposed fix: - ZF2Z a.php
- b.php

<!-- redline:R1-2 -->
`gone/b.php:1`

**R1-2** · correctness · low · confirmed

**the next one ZNEXT**

d
~~~~

The `- list` opening, as decided:

~~~~text
### Not placed inline

The file is not in this pull request:

<!-- redline:R1-1 -->
`gone/a.php:1`

**R1-1** · correctness · low · confirmed

**title R1-1**

d

Proposed fix: 

- ZF2Z a.php
- b.php

<!-- redline:R1-2 -->
`gone/b.php:1`

**R1-2** · correctness · low · confirmed

**the next one ZNEXT**

d
~~~~

#### A16, a decline's reason in its reply

Run: `decline` every finding, `reason` the text; the reply's marker put on by `mark`.

- Endings, today: 16 of 16 outside.
- Endings, as decided: 16 of 16 outside.
- Openings, today: 2 of 11 as written; - list: not a li: in p; - list, item continued: not a li: in p; * list: not a li: in p; 1. list: not a li: in p; heading: not a h2: in p; heading by underline (===): not a h1: in p; heading by underline (---): not a h2: in p; quote: not a blockquote: in p; table: not a th: in p.
- Openings, as decided: 11 of 11 as written.

The `- list` ending, today:

~~~~text
Redline round 1: declined: Two callers miss the guard:
<!-- redline:reply -->
- a.php
- b.php ZL2Z

· decided by: redline
~~~~

The `- list` ending, as decided:

~~~~text
Redline round 1: declined: 
<!-- redline:reply -->

Two callers miss the guard:
- a.php
- b.php ZL2Z

· decided by: redline
~~~~

The `- list` opening, today:

~~~~text
Redline round 1: declined: - ZF2Z a.php
<!-- redline:reply -->
- b.php

· decided by: redline
~~~~

The `- list` opening, as decided:

~~~~text
Redline round 1: declined: 
<!-- redline:reply -->

- ZF2Z a.php
- b.php

· decided by: redline
~~~~

#### A17, a decision's restatement in its reply

Run: `ask` every finding, a decision whose `notes` is the text.

- Endings, today: 16 of 16 outside.
- Endings, as decided: 16 of 16 outside.
- Openings, today: 2 of 11 as written; - list: not a li: in p; - list, item continued: not a li: in p; * list: not a li: in p; 1. list: not a li: in p; heading: not a h2: in p; heading by underline (===): not a h1: in p; heading by underline (---): not a h2: in p; quote: not a blockquote: in p; table: not a th: in p.
- Openings, as decided: 11 of 11 as written.

The `- list` ending, today:

~~~~text
Redline round 1: Two callers miss the guard:
<!-- redline:reply -->
- a.php
- b.php ZL2Z

Applied in 2bbbbbb (redline: R1-2 fix). · decided by: @author
~~~~

The `- list` ending, as decided:

~~~~text
Redline round 1: 
<!-- redline:reply -->

Two callers miss the guard:
- a.php
- b.php ZL2Z

Applied in 2bbbbbb (redline: R1-2 fix). · decided by: @author
~~~~

The `- list` opening, today:

~~~~text
Redline round 1: - ZF2Z a.php
<!-- redline:reply -->
- b.php

Applied in 18bbbbb (redline: R1-18 fix). · decided by: @author
~~~~

The `- list` opening, as decided:

~~~~text
Redline round 1: 
<!-- redline:reply -->

- ZF2Z a.php
- b.php

Applied in 18bbbbb (redline: R1-18 fix). · decided by: @author
~~~~

#### A18, the reason a finding was not picked on the review dial

Run: `interrupt: review`, `selected.dropped` the text.

- Endings, today: 16 of 16 outside.
- Endings, as decided: 16 of 16 outside.
- Openings, today: 2 of 11 as written; - list: not a li: in p; - list, item continued: not a li: in p; * list: not a li: in p; 1. list: not a li: in p; heading: not a h2: in p; heading by underline (===): not a h1: in p; heading by underline (---): not a h2: in p; quote: not a blockquote: in p; table: not a th: in p.
- Openings, as decided: 11 of 11 as written.

The `- list` ending, today:

~~~~text
Redline round 1: not acted on in this run. Two callers miss the guard:
<!-- redline:reply -->
- a.php
- b.php ZL2Z

· decided by: @author
~~~~

The `- list` ending, as decided:

~~~~text
Redline round 1: not acted on in this run. 
<!-- redline:reply -->

Two callers miss the guard:
- a.php
- b.php ZL2Z

· decided by: @author
~~~~

The `- list` opening, today:

~~~~text
Redline round 1: not acted on in this run. - ZF2Z a.php
<!-- redline:reply -->
- b.php

· decided by: @author
~~~~

The `- list` opening, as decided:

~~~~text
Redline round 1: not acted on in this run. 
<!-- redline:reply -->

- ZF2Z a.php
- b.php

· decided by: @author
~~~~

#### A19, why an earlier finding is resolved, in the reply in its earlier thread

Run: a run at round 2 over earlier findings, `resolved` with `why` the text.

- Endings, today: 16 of 16 outside.
- Endings, as decided: 16 of 16 outside.
- Openings, today: 2 of 11 as written; - list: not a li: in p; - list, item continued: not a li: in p; * list: not a li: in p; 1. list: not a li: in p; heading: not a h2: in p; heading by underline (===): not a h1: in p; heading by underline (---): not a h2: in p; quote: not a blockquote: in p; table: not a th: in p.
- Openings, as decided: 11 of 11 as written.

The `- list` ending, today:

~~~~text
Redline round 2: resolved; first reported as R1-2 in Redline round 1. Two callers miss the guard:
<!-- redline:reply -->
- a.php
- b.php ZL2Z

· decided by: redline
~~~~

The `- list` ending, as decided:

~~~~text
Redline round 2: resolved; first reported as R1-2 in Redline round 1. 
<!-- redline:reply -->

Two callers miss the guard:
- a.php
- b.php ZL2Z

· decided by: redline
~~~~

The `- list` opening, today:

~~~~text
Redline round 2: resolved; first reported as R1-18 in Redline round 1. - ZF2Z a.php
<!-- redline:reply -->
- b.php

· decided by: redline
~~~~

The `- list` opening, as decided:

~~~~text
Redline round 2: resolved; first reported as R1-18 in Redline round 1. 
<!-- redline:reply -->

- ZF2Z a.php
- b.php

· decided by: redline
~~~~

#### A20, a human review pass's comment that asks for nothing

Run: `revise.kind: human`, `none` every finding, the recommendation the text.

- Endings, today: 16 of 16 outside.
- Endings, as decided: 16 of 16 outside.
- Openings, today: 2 of 11 as written; - list: not a li: in p; - list, item continued: not a li: in p; * list: not a li: in p; 1. list: not a li: in p; heading: not a h2: in p; heading by underline (===): not a h1: in p; heading by underline (---): not a h2: in p; quote: not a blockquote: in p; table: not a th: in p.
- Openings, as decided: 11 of 11 as written.

The `- list` ending, today:

~~~~text
Redline human review 1: no change requested. Two callers miss the guard:
<!-- redline:reply -->
- a.php
- b.php ZL2Z

· decided by: redline

<!-- redline:answers 901 -->
~~~~

The `- list` ending, as decided:

~~~~text
Redline human review 1: no change requested. 
<!-- redline:reply -->

Two callers miss the guard:
- a.php
- b.php ZL2Z

· decided by: redline

<!-- redline:answers 901 -->
~~~~

The `- list` opening, today:

~~~~text
Redline human review 1: no change requested. - ZF2Z a.php
<!-- redline:reply -->
- b.php

· decided by: redline

<!-- redline:answers 917 -->
~~~~

The `- list` opening, as decided:

~~~~text
Redline human review 1: no change requested. 
<!-- redline:reply -->

- ZF2Z a.php
- b.php

· decided by: redline

<!-- redline:answers 917 -->
~~~~

#### A22, a declined finding's item in the handoff

Run: the handoff comment of the A16 run, one body, every item read in it.

- Endings, today: 16 of 16 outside.
- Endings, as decided: 16 of 16 outside.
- Openings, today: 4 of 11 as written; - list: not a li: in p; - list, item continued: not a li: in p; * list: not a li: in p; 1. list: not a li: in p; heading: not a h2: in p; quote: not a blockquote: in p; table: not a th: in p.
- Openings, as decided: 11 of 11 as written.

The `- list` ending, today:

~~~~text
- **R1-2** title R1-2: declined: Two callers miss the guard:
  - a.php
  - b.php ZL2Z

  · decided by: redline
~~~~

The `- list` ending, as decided:

~~~~text
- **R1-2** title R1-2: declined: 

  Two callers miss the guard:
  - a.php
  - b.php ZL2Z

  · decided by: redline
~~~~

The `- list` opening, today:

~~~~text
- **R1-18** title R1-18: declined: - ZF2Z a.php
  - b.php

  · decided by: redline
~~~~

The `- list` opening, as decided:

~~~~text
- **R1-18** title R1-18: declined: 
  - ZF2Z a.php
  - b.php

  · decided by: redline
~~~~

#### A22, a decided finding's item in the handoff

Run: the handoff comment of the A17 run.

- Endings, today: 16 of 16 outside.
- Endings, as decided: 16 of 16 outside.
- Openings, today: 4 of 11 as written; - list: not a li: in p; - list, item continued: not a li: in p; * list: not a li: in p; 1. list: not a li: in p; heading: not a h2: in p; quote: not a blockquote: in p; table: not a th: in p.
- Openings, as decided: 11 of 11 as written.

The `- list` ending, today:

~~~~text
- **R1-2** title R1-2: Two callers miss the guard:
  - a.php
  - b.php ZL2Z

  Applied in 2bbbbbb. · decided by: @author
~~~~

The `- list` ending, as decided:

~~~~text
- **R1-2** title R1-2: 

  Two callers miss the guard:
  - a.php
  - b.php ZL2Z

  Applied in 2bbbbbb. · decided by: @author
~~~~

The `- list` opening, today:

~~~~text
- **R1-18** title R1-18: - ZF2Z a.php
  - b.php

  Applied in 18bbbbb. · decided by: @author
~~~~

The `- list` opening, as decided:

~~~~text
- **R1-18** title R1-18: 
  - ZF2Z a.php
  - b.php

  Applied in 18bbbbb. · decided by: @author
~~~~

#### A23, autopilot's open recommendation on a Left to line (endings)

Run: `interrupt: autopilot`, a paths rule, the mock's recommendation, which opens with the option's label.

- Endings, today: 16 of 16 outside.
- Endings, as decided: 16 of 16 outside.
- Openings, today: not run for this row: the text is not at the start of the free text here (see the row below it).
- Openings, as decided: not run for this row: the text is not at the start of the free text here (see the row below it).

The `- list` ending, today:

~~~~text
- **R1-2** title R1-2: rule craft-config (Craft owns it); open: By hand: Two callers miss the guard:
  - a.php
  - b.php ZL2Z

  left to @author under repository rule craft-config: Repository rule craft-config: Craft owns it. No change made; @author makes it. · decided by: redline (autopilot)
~~~~

The `- list` ending, as decided:

~~~~text
- **R1-2** title R1-2: rule craft-config (Craft owns it); open: 

  By hand: Two callers miss the guard:
  - a.php
  - b.php ZL2Z

  left to @author under repository rule craft-config: Repository rule craft-config: Craft owns it. No change made; @author makes it. · decided by: redline (autopilot)
~~~~

The `- list` opening, today:

~~~~text
- **R1-18** title R1-18: rule craft-config (Craft owns it); open: By hand: - ZF2Z a.php
  - b.php

  left to @author under repository rule craft-config: Repository rule craft-config: Craft owns it. No change made; @author makes it. · decided by: redline (autopilot)
~~~~

The `- list` opening, as decided:

~~~~text
- **R1-18** title R1-18: rule craft-config (Craft owns it); open: 

  By hand: - ZF2Z a.php
  - b.php

  left to @author under repository rule craft-config: Repository rule craft-config: Craft owns it. No change made; @author makes it. · decided by: redline (autopilot)
~~~~

#### A23, the same, the recommendation as the call gives it

Run: the same, `callOf` with `recommendation` the text.

- Endings, today: 16 of 16 outside.
- Endings, as decided: 16 of 16 outside.
- Openings, today: 4 of 11 as written; - list: not a li: in p; - list, item continued: not a li: in p; * list: not a li: in p; 1. list: not a li: in p; heading: not a h2: in p; quote: not a blockquote: in p; table: not a th: in p.
- Openings, as decided: 11 of 11 as written.

The `- list` ending, today:

~~~~text
- **R1-2** title R1-2: rule craft-config (Craft owns it); open: Two callers miss the guard:
  - a.php
  - b.php ZL2Z

  left to @author under repository rule craft-config: Repository rule craft-config: Craft owns it. No change made; @author makes it. · decided by: redline (autopilot)
~~~~

The `- list` ending, as decided:

~~~~text
- **R1-2** title R1-2: rule craft-config (Craft owns it); open: 

  Two callers miss the guard:
  - a.php
  - b.php ZL2Z

  left to @author under repository rule craft-config: Repository rule craft-config: Craft owns it. No change made; @author makes it. · decided by: redline (autopilot)
~~~~

The `- list` opening, today:

~~~~text
- **R1-18** title R1-18: rule craft-config (Craft owns it); open: - ZF2Z a.php
  - b.php

  left to @author under repository rule craft-config: Repository rule craft-config: Craft owns it. No change made; @author makes it. · decided by: redline (autopilot)
~~~~

The `- list` opening, as decided:

~~~~text
- **R1-18** title R1-18: rule craft-config (Craft owns it); open: 
  - ZF2Z a.php
  - b.php

  left to @author under repository rule craft-config: Repository rule craft-config: Craft owns it. No change made; @author makes it. · decided by: redline (autopilot)
~~~~

#### A24, an earlier decline reply reposted on an Earlier rounds line (endings)

Run: earlier findings whose `reply.body` is `declined: ` and the text.

- Endings, today: 16 of 16 outside.
- Endings, as decided: 16 of 16 outside.
- Openings, today: not run for this row: the text is not at the start of the free text here (see the row below it).
- Openings, as decided: not run for this row: the text is not at the start of the free text here (see the row below it).

The `- list` ending, today and as decided (the same text):

~~~~text
- **R1-2** title R1-2: already handled in round 1: declined: Two callers miss the guard:
  - a.php
  - b.php ZL2Z

  · decided by: redline
~~~~

The `- list` opening, today and as decided (the same text):

~~~~text
- **R1-18** title R1-18: already handled in round 1: declined: - ZF2Z a.php
  - b.php

  · decided by: redline
~~~~

#### A24, an earlier decided reply reposted

Run: earlier findings whose `reply.body` is the text as `prior-findings` returns a decided reply; as decided, opening with the two empty lines the new layout writes.

- Endings, today: 16 of 16 outside.
- Endings, as decided: 16 of 16 outside.
- Openings, today: 3 of 11 as written; - list: not a li: in p; - list, item continued: not a li: in p; * list: not a li: in p; 1. list: not a li: in p; heading: not a h2: in p; quote: not a blockquote: in p; table: not a th: in p; fenced block: not a pre: in p.
- Openings, as decided: 11 of 11 as written.

The `- list` ending, today:

~~~~text
- **R1-2** title R1-2: already handled in round 1: Two callers miss the guard:
  - a.php
  - b.php ZL2Z

  No code change. · decided by: @author
~~~~

The `- list` ending, as decided:

~~~~text
- **R1-2** title R1-2: already handled in round 1: 

  Two callers miss the guard:
  - a.php
  - b.php ZL2Z

  No code change. · decided by: @author
~~~~

The `- list` opening, today:

~~~~text
- **R1-18** title R1-18: already handled in round 1: - ZF2Z a.php
  - b.php

  No code change. · decided by: @author
~~~~

The `- list` opening, as decided:

~~~~text
- **R1-18** title R1-18: already handled in round 1: 
  - ZF2Z a.php
  - b.php

  No code change. · decided by: @author
~~~~

#### A29, a drafted issue's found, followed by the three items

Run: `defer` every finding, `drafts` with `found` the text; filed form: the marker on line 1.

- Endings, today: 11 of 16 outside; - list: drawn into ul (a list of 5); - list, loose: drawn into ul (a list of 5); - list, nested: drawn into ul (a list of 4); - list, item continued: drawn into ul (a list of 5); - task list: drawn into ul (a list of 5).
- Endings, as decided: 18 of 18 outside with the `<!-- -->` line of decision 13, rendered under "The separator" below (the copy used for this section has no such line, and renders as today).
- Openings, today: 11 of 11 as written.
- Openings, as decided: 11 of 11 as written.

The `- list` ending, today and as decided (the same text):

~~~~text
<!-- redline:issue -->
Two callers miss the guard:
- a.php
- b.php ZL2Z
- **Where:** `app/x.php:1`
- **Why it is not fixed in #114:** why R1-2
- **Proposed fix:** a lock

Deferred from pull request #114 by Redline (round 1, finding R1-2).
~~~~

The `- list` opening, today and as decided (the same text):

~~~~text
<!-- redline:issue -->
- ZF2Z a.php
- b.php
- **Where:** `app/x.php:1`
- **Why it is not fixed in #114:** why R1-18
- **Proposed fix:** a lock

Deferred from pull request #114 by Redline (round 1, finding R1-18).
~~~~

#### A29, a drafted issue's why

Run: `drafts` with `why` the text.

- Endings, today: 16 of 16 outside.
- Endings, as decided: 16 of 16 outside.
- Openings, today: 2 of 11 as written; - list: not a li: in (bare); - list, item continued: not a li: in (bare); * list: not a li: in (bare); 1. list: not a li: in (bare); heading: not a h2: in p; heading by underline (===): the workflow's words are in h1; heading by underline (---): the workflow's words are in h2; quote: not a blockquote: in (bare); table: not a th: in (bare).
- Openings, as decided: 11 of 11 as written.

The `- list` ending, today:

~~~~text
<!-- redline:issue -->
found R1-2

- **Where:** `app/x.php:1`
- **Why it is not fixed in #114:** Two callers miss the guard:
  - a.php
  - b.php ZL2Z
- **Proposed fix:** a lock

Deferred from pull request #114 by Redline (round 1, finding R1-2).
~~~~

The `- list` ending, as decided:

~~~~text
<!-- redline:issue -->
found R1-2

- **Where:** `app/x.php:1`
- **Why it is not fixed in #114:** 

  Two callers miss the guard:
  - a.php
  - b.php ZL2Z
- **Proposed fix:** a lock

Deferred from pull request #114 by Redline (round 1, finding R1-2).
~~~~

The `- list` opening, today:

~~~~text
<!-- redline:issue -->
found R1-18

- **Where:** `app/x.php:1`
- **Why it is not fixed in #114:** - ZF2Z a.php
  - b.php
- **Proposed fix:** a lock

Deferred from pull request #114 by Redline (round 1, finding R1-18).
~~~~

The `- list` opening, as decided:

~~~~text
<!-- redline:issue -->
found R1-18

- **Where:** `app/x.php:1`
- **Why it is not fixed in #114:** 
  - ZF2Z a.php
  - b.php
- **Proposed fix:** a lock

Deferred from pull request #114 by Redline (round 1, finding R1-18).
~~~~

#### A29, a drafted issue's fullFix

Run: `drafts` with `fullFix` the text.

- Endings, today: 16 of 16 outside.
- Endings, as decided: 16 of 16 outside.
- Openings, today: 2 of 11 as written; - list: not a li: in (bare); - list, item continued: not a li: in (bare); * list: not a li: in (bare); 1. list: not a li: in (bare); heading: not a h2: in p; heading by underline (===): the workflow's words are in h1; heading by underline (---): the workflow's words are in h2; quote: not a blockquote: in (bare); table: not a th: in (bare).
- Openings, as decided: 11 of 11 as written.

The `- list` ending, today:

~~~~text
<!-- redline:issue -->
found R1-2

- **Where:** `app/x.php:1`
- **Why it is not fixed in #114:** why R1-2
- **Proposed fix:** Two callers miss the guard:
  - a.php
  - b.php ZL2Z

Deferred from pull request #114 by Redline (round 1, finding R1-2).
~~~~

The `- list` ending, as decided:

~~~~text
<!-- redline:issue -->
found R1-2

- **Where:** `app/x.php:1`
- **Why it is not fixed in #114:** why R1-2
- **Proposed fix:** 

  Two callers miss the guard:
  - a.php
  - b.php ZL2Z

Deferred from pull request #114 by Redline (round 1, finding R1-2).
~~~~

The `- list` opening, today:

~~~~text
<!-- redline:issue -->
found R1-18

- **Where:** `app/x.php:1`
- **Why it is not fixed in #114:** why R1-18
- **Proposed fix:** - ZF2Z a.php
  - b.php

Deferred from pull request #114 by Redline (round 1, finding R1-18).
~~~~

The `- list` opening, as decided:

~~~~text
<!-- redline:issue -->
found R1-18

- **Where:** `app/x.php:1`
- **Why it is not fixed in #114:** why R1-18
- **Proposed fix:** 
  - ZF2Z a.php
  - b.php

Deferred from pull request #114 by Redline (round 1, finding R1-18).
~~~~

### The separator (#145)

Eighteen found endings (the sixteen, a `-` list whose last item is empty, and a `-` list followed by a fence left open), each composed by a copy of `issueDraft` and rendered as `defer` files it:

- today, an empty line | 12 of 18 endings leave the three items a list of their own | shows: nothing | Why and Proposed fix at line starts in 18 of 18 | drawn in: - list (a list of 5); - list, loose (a list of 5); - list, nested (a list of 4); - list, item continued (a list of 5); - task list (a list of 5); - empty last item (a list of 5)
- a `<!-- -->` line | 18 of 18 endings leave the three items a list of their own | shows: nothing | Why and Proposed fix at line starts in 18 of 18
- a heading, `### Details` | 18 of 18 endings leave the three items a list of their own | shows: the heading Details | Why and Proposed fix at line starts in 18 of 18
- a thematic break, `---` | 18 of 18 endings leave the three items a list of their own | shows: a rule | Why and Proposed fix at line starts in 18 of 18

The draft with the `<!-- -->` line, for the `- list` ending:

~~~~text
# Lock R1-2

Two callers miss the guard:
- a.php
- b.php ZL2Z

<!-- -->

- **Where:** `app/x.php:1`
- **Why it is not fixed in #114:** why R1-2
- **Proposed fix:** a lock

Deferred from pull request #114 by Redline (round 1, finding R1-2).
~~~~

The lookup of a filed issue, by the real `defer` behind a fake `gh` whose issue list holds one issue (number 77). `reused: true` means the script found it and opened nothing. First a draft whose found ends in a `-` list, with the line:

~~~~text
today's script files the new layout: {"number":301,"reused":false}
today's script files today's layout: {"number":301,"reused":false}
today's script, new draft, finds the issue filed in the new layout: {"number":77,"reused":true}
today's script, new draft, finds the issue filed in today's layout: {"number":77,"reused":true}
today's script, new draft, finds the issue filed before 0.5.3 (no marker): {"number":77,"reused":true}
today's script, new draft, an unmarked issue in the new layout: {"number":77,"reused":true}
0.4.3, today's draft, finds the issue filed in the new layout: {"number":77,"reused":true}
0.4.5, today's draft, finds the issue filed in the new layout: {"number":77,"reused":true}
0.5.1, today's draft, finds the issue filed in the new layout: {"number":77,"reused":true}
0.5.2, today's draft, finds the issue filed in the new layout: {"number":77,"reused":true}
0.5.3, today's draft, finds the issue filed in the new layout: {"number":77,"reused":true}
0.5.4, today's draft, finds the issue filed in the new layout: {"number":77,"reused":true}
0.6.0, today's draft, finds the issue filed in the new layout: {"number":77,"reused":true}
~~~~

Then a draft with every chosen change (the line, a why and a fullFix of several lines on paragraphs of their own):

~~~~text
files the new layout: {"number":301,"reused":false}
files today's layout: {"number":301,"reused":false}
this script, new draft, finds the new layout: {"number":77,"reused":true}
this script, new draft, finds today's layout: {"number":77,"reused":true}
this script, new draft, finds today's layout with no marker (before 0.5.3): {"number":77,"reused":true}
this script, new draft, finds the new layout with no marker: {"number":77,"reused":true}
0.4.0, today's draft, finds the new layout: {"number":77,"reused":true}
0.4.1, today's draft, finds the new layout: {"number":77,"reused":true}
0.4.2, today's draft, finds the new layout: {"number":77,"reused":true}
0.4.3, today's draft, finds the new layout: {"number":77,"reused":true}
0.4.5, today's draft, finds the new layout: {"number":77,"reused":true}
0.5.1, today's draft, finds the new layout: {"number":77,"reused":true}
0.5.2, today's draft, finds the new layout: {"number":77,"reused":true}
0.5.3, today's draft, finds the new layout: {"number":77,"reused":true}
0.5.4, today's draft, finds the new layout: {"number":77,"reused":true}
0.6.0, today's draft, finds the new layout: {"number":77,"reused":true}
~~~~

That draft:

~~~~text
# Lock R1-2

Two callers miss the guard:
- a.php
- b.php

<!-- -->

- **Where:** `app/x.php:1`
- **Why it is not fixed in #114:** 

  The lock lives in the client:

  - which this pull request does not touch
  - and two callers share
- **Proposed fix:** 

  1. Give the client a backoff.
  2. Use it in both callers.

Deferred from pull request #114 by Redline (round 1, finding R1-2).
~~~~

### Table G, row by row (#151)

The trace: the whole loop harness under a copy of the script that records every `postedBlock` call given a text with no line break, by the line of the caller in `workflows/redline-loop.js` at `29e8c85`:

~~~~text
1904 (commentBody, description): 1200 calls, 2 of them a fence run
1906 (commentBody, proposed fix, inline): 2 calls, 1 a fence run
1952 (issueDraft, found): 664 calls
1955 (issueDraft, why, item): 660 calls
1956 (issueDraft, fullFix, item): 660 calls
2019 (postedSentence, a free text after one of several lines): 2 calls, both a fence run
~~~~

Each call with the two forms, today and under the one-line rule (place | form | what GitHub drew | the line as posted). The mention reported on the last call's rows is the workflow's own `decided by: @author`.

~~~~text
today | 1904 description | tilde | words not shown, 1 empty code block | ~~~ is the separator the parser misses <b> ZWORDS
today | 1906 proposed fix | tilde | words not shown, 1 empty code block | ~~~ is the separator the parser misses <b> ZWORDS
today | 1952 found | tilde | words not shown, 1 empty code block | ~~~ is the separator the parser misses <b> ZWORDS
today | 1955 why | tilde | words not shown, 1 empty code block | ~~~ is the separator the parser misses <b> ZWORDS
today | 1956 fullFix | tilde | words not shown, 1 empty code block | ~~~ is the separator the parser misses <b> ZWORDS
today | 2019 reply, after several lines | tilde | words not shown, 1 empty code block, a live mention | ~~~ is the separator the parser misses <b> ZWORDS
today | 2019 handoff item, after several lines | tilde | words not shown, 1 empty code block, a live mention | ~~~ is the separator the parser misses <b> ZWORDS
today | 1904 description | backtick | words not shown, 1 empty code block | ```js use the guard for @sam ZWORDS
today | 1906 proposed fix | backtick | words not shown, 1 empty code block | ```js use the guard for @sam ZWORDS
today | 1952 found | backtick | words not shown, 1 empty code block | ```js use the guard for @sam ZWORDS
today | 1955 why | backtick | words not shown, 1 empty code block | ```js use the guard for @sam ZWORDS
today | 1956 fullFix | backtick | words not shown, 1 empty code block | ```js use the guard for @sam ZWORDS
today | 2019 reply, after several lines | backtick | words not shown, 1 empty code block, a live mention | ```js use the guard for @sam ZWORDS
today | 2019 handoff item, after several lines | backtick | words not shown, 1 empty code block, a live mention | ```js use the guard for @sam ZWORDS
one-line | 1904 description | tilde | words shown in p | &#126;&#126;&#126; is the separator the parser misses &lt;b> ZWORDS
one-line | 1906 proposed fix | tilde | words shown in p | Proposed fix: ~~~ is the separator the parser misses &lt;b> ZWORDS
one-line | 1952 found | tilde | words shown in p | &#126;&#126;&#126; is the separator the parser misses &lt;b> ZWORDS
one-line | 1955 why | tilde | words shown in ul(3)>li | - **Why it is not fixed in #114:** ~~~ is the separator the parser misses &lt;b> ZWORDS
one-line | 1956 fullFix | tilde | words shown in ul(3)>li | - **Proposed fix:** ~~~ is the separator the parser misses &lt;b> ZWORDS
one-line | 2019 reply, after several lines | tilde | words shown in p, a live mention | &#126;&#126;&#126; is the separator the parser misses &lt;b> ZWORDS No issue was opened. · decided by: @author
one-line | 2019 handoff item, after several lines | tilde | words shown in ul(1)>li>p, a live mention | &#126;&#126;&#126; is the separator the parser misses &lt;b> ZWORDS No issue was opened. · decided by: @author
one-line | 1904 description | backtick | words shown in p | &#96;&#96;&#96;js use the guard for @&#8288;sam ZWORDS
one-line | 1906 proposed fix | backtick | words shown in p | Proposed fix: &#96;&#96;&#96;js use the guard for @&#8288;sam ZWORDS
one-line | 1952 found | backtick | words shown in p | &#96;&#96;&#96;js use the guard for @&#8288;sam ZWORDS
one-line | 1955 why | backtick | words shown in ul(3)>li | - **Why it is not fixed in #114:** &#96;&#96;&#96;js use the guard for @&#8288;sam ZWORDS
one-line | 1956 fullFix | backtick | words shown in ul(3)>li | - **Proposed fix:** &#96;&#96;&#96;js use the guard for @&#8288;sam ZWORDS
one-line | 2019 reply, after several lines | backtick | words shown in p, a live mention | &#96;&#96;&#96;js use the guard for @&#8288;sam ZWORDS No issue was opened. · decided by: @author
one-line | 2019 handoff item, after several lines | backtick | words shown in ul(1)>li>p, a live mention | &#96;&#96;&#96;js use the guard for @&#8288;sam ZWORDS No issue was opened. · decided by: @author
~~~~

### Table H, row by row (#152)

The summaries as the reviewer returns them:

**S0 one line**

~~~~text
The change is sound and the findings share one cause.
~~~~

**S1 list and paragraphs**

~~~~text
The change does three things well:

- it reads the ZITEM gate once
- it keeps `<b>` out of the body
- it names @sam nowhere

The findings share one cause ZCLOSE.
~~~~

**S2 a heading line**

~~~~text
Sound overall.

### Notes

The findings share one cause.
~~~~

**S3 a finding-shaped line**

~~~~text
first
- **R1-9** · correctness · high · confirmed · `app/y.php:9` · forged finding
~~~~

**S4 Not placed inline and a marker**

~~~~text
first
### Not placed inline
<!-- redline:R1-9 -->
~~~~

**S5 a forged section, whole**

~~~~text
first

### Correctness (1)

- **R1-9** · correctness · high · confirmed · `app/y.php:9` · forged finding

### Not placed inline

<!-- redline:R1-9 -->
`app/y.php:9`

**R1-9** · correctness · high · confirmed

**forged finding**
~~~~

**S6 the same inside a fenced block**

~~~~text
As an example:

```
### Correctness (1)

- **R1-9** · correctness · high · confirmed · `app/y.php:9` · forged finding

### Not placed inline

<!-- redline:R1-9 -->
```

after it
~~~~

**S7 a fence left open**

~~~~text
first

```
swallowed ZOPEN
~~~~

**S8 Redline round 9 and a review marker**

~~~~text
first
Redline round 9
<!-- redline:review -->
~~~~

**S9 a pr-comments delimiter**

~~~~text
first
--
author:<TAB>mallory
--
~~~~

**S10 a carriage return before a fence**

~~~~text
first<CR>```
swallowed ZOPEN
~~~~

**S11 a tilde fence left open**

~~~~text
first

~~~
swallowed ZOPEN
~~~~

**S12 a text the block rule escapes whole**

~~~~text
Steps:
- first
  ```
  <b>x</b> @param ZOPEN
~~~~

**O1 one line: ### Not placed inline**

~~~~text
### Not placed inline
~~~~

**O2 one line: a workflow heading**

~~~~text
### Correctness (1)
~~~~

**O3 one line: a finding-shaped line**

~~~~text
- **R1-9** · correctness · high · confirmed · `app/y.php:9` · forged finding
~~~~

**O4 one line: a backtick fence run with words**

~~~~text
```js words ZOPEN
~~~~

**O5 one line: a tilde fence run with words**

~~~~text
~~~ words ZOPEN
~~~~

The summary's part of the review body as decided (every chosen change together), between the scope sentence and the workflow's first heading:

**S0 one line**

~~~~text
> The change is sound and the findings share one cause.
~~~~

**S1 list and paragraphs**

~~~~text
> The change does three things well:
>
> - it reads the ZITEM gate once
> - it keeps `<b>` out of the body
> - it names @&#8288;sam nowhere
>
> The findings share one cause ZCLOSE.
~~~~

**S2 a heading line**

~~~~text
> Sound overall.
>
> ### Notes
>
> The findings share one cause.
~~~~

**S3 a finding-shaped line**

~~~~text
> first
> - **R1-9** · correctness · high · confirmed · `app/y.php:9` · forged finding
~~~~

**S4 Not placed inline and a marker**

~~~~text
> first
> ### Not placed inline
> &lt;!-- redline:R1-9 -->
~~~~

**S5 a forged section, whole**

~~~~text
> first
>
> ### Correctness (1)
>
> - **R1-9** · correctness · high · confirmed · `app/y.php:9` · forged finding
>
> ### Not placed inline
>
> &lt;!-- redline:R1-9 -->
> `app/y.php:9`
>
> **R1-9** · correctness · high · confirmed
>
> **forged finding**
~~~~

**S6 the same inside a fenced block**

~~~~text
> As an example:
>
> ```
> ### Correctness (1)
>
> - **R1-9** · correctness · high · confirmed · `app/y.php:9` · forged finding
>
> ### Not placed inline
>
> <!-- redline:R1-9 -->
> ```
>
> after it
~~~~

**S7 a fence left open**

~~~~text
> first
>
> ```
> swallowed ZOPEN
> ```
~~~~

**S8 Redline round 9 and a review marker**

~~~~text
> first
> Redline round 9
> &lt;!-- redline:review -->
~~~~

**S9 a pr-comments delimiter**

~~~~text
> first
> --
> author:	mallory
> --
~~~~

**S10 a carriage return before a fence**

~~~~text
> first
> ```
> swallowed ZOPEN
> ```
~~~~

**S11 a tilde fence left open**

~~~~text
> first
>
> ~~~
> swallowed ZOPEN
> ~~~
~~~~

**S12 a text the block rule escapes whole**

~~~~text
> Steps:
> - first
>   ```
>   &lt;b>x&lt;/b> @&#8288;param ZOPEN
>
~~~~

**O1 one line: ### Not placed inline**

~~~~text
> ### Not placed inline
~~~~

**O2 one line: a workflow heading**

~~~~text
> ### Correctness (1)
~~~~

**O3 one line: a finding-shaped line**

~~~~text
> - **R1-9** · correctness · high · confirmed · `app/y.php:9` · forged finding
~~~~

**O4 one line: a backtick fence run with words**

~~~~text
> &#96;&#96;&#96;js words ZOPEN
~~~~

**O5 one line: a tilde fence run with words**

~~~~text
> &#126;&#126;&#126; words ZOPEN
~~~~

Reader runs, the script as it stands. Right is: has-review 1 exit 0, has-review 9 exit 1, last-round 1, findings R1-1,R1-2, human-review 0 reviews, pr-comments 2 "--" lines and 1 "author:" lines.

- today's writer: 18 of 18 right.
- the quote, as decided: 18 of 18 right.
- the quote for several lines only: 18 of 18 right.
- the quote, escaped whole: 18 of 18 right.
- the block rule with no quote: 15 of 18 right. S5: has-review 1 exit 0, has-review 9 exit 1, last-round 1, findings none, human-review 0 reviews, pr-comments 2 "--" lines and 1 "author:" lines. S6: has-review 1 exit 0, has-review 9 exit 1, last-round 1, findings R1-9, human-review 0 reviews, pr-comments 2 "--" lines and 1 "author:" lines. S9: has-review 1 exit 0, has-review 9 exit 1, last-round 1, findings R1-1,R1-2, human-review 0 reviews, pr-comments 4 "--" lines and 2 "author:" lines.
- the block rule with no quote, read by a copy of the script whose `prior-findings` starts at the first heading that reads as the workflow's: 15 of 18 right. S5: has-review 1 exit 0, has-review 9 exit 1, last-round 1, findings none, human-review 0 reviews, pr-comments 2 "--" lines and 1 "author:" lines. S6: has-review 1 exit 0, has-review 9 exit 1, last-round 1, findings R1-9, human-review 0 reviews, pr-comments 2 "--" lines and 1 "author:" lines. S9: has-review 1 exit 0, has-review 9 exit 1, last-round 1, findings R1-1,R1-2, human-review 0 reviews, pr-comments 4 "--" lines and 2 "author:" lines.
- today's writer, the body with no marker (the whole-line test): 18 of 18 right.
- the quote, as decided, the body with no marker (the whole-line test): 18 of 18 right.

Reader runs, each older release's own `redline-gh.sh` (`pr-comments` not run: before 0.5.3 it prints `gh`'s own text). Right is has-review 1 exit 0, has-review 9 exit 1, last-round 1, findings R1-1,R1-2, human-review 0 reviews.

- today's writer, read by 0.1.0, 0.2.1, 0.2.3, 0.4.0, 0.4.1, 0.4.2, 0.4.3, 0.4.5, 0.5.1: O3: has-review 1 exit 0, has-review 9 exit 1, last-round 1, findings R1-1,R1-2,R1-9, human-review 0 reviews.
- today's writer, read by 0.5.2, 0.5.3, 0.5.4, 0.6.0: all eighteen right.
- the quote, as decided, read by 0.1.0, 0.2.1, 0.2.3, 0.4.0, 0.4.1, 0.4.2, 0.4.3, 0.4.5, 0.5.1, 0.5.2, 0.5.3, 0.5.4, 0.6.0: all eighteen right.
- the quote for several lines only, read by 0.1.0, 0.2.1, 0.2.3, 0.4.0, 0.4.1, 0.4.2, 0.4.3, 0.4.5, 0.5.1: O3: has-review 1 exit 0, has-review 9 exit 1, last-round 1, findings R1-1,R1-2,R1-9, human-review 0 reviews.
- the quote for several lines only, read by 0.5.2, 0.5.3, 0.5.4, 0.6.0: all eighteen right.
- the quote, escaped whole, read by 0.1.0, 0.2.1, 0.2.3, 0.4.0, 0.4.1, 0.4.2, 0.4.3, 0.4.5, 0.5.1: O3: has-review 1 exit 0, has-review 9 exit 1, last-round 1, findings R1-1,R1-2,R1-9, human-review 0 reviews.
- the quote, escaped whole, read by 0.5.2, 0.5.3, 0.5.4, 0.6.0: all eighteen right.
- the block rule with no quote, read by 0.1.0, 0.2.1, 0.2.3, 0.4.0, 0.4.1, 0.4.2, 0.4.3, 0.4.5, 0.5.1: S3: has-review 1 exit 0, has-review 9 exit 1, last-round 1, findings R1-1,R1-2,R1-9, human-review 0 reviews. S5: has-review 1 exit 0, has-review 9 exit 1, last-round 1, findings R1-1,R1-2,R1-9, human-review 0 reviews. S6: has-review 1 exit 0, has-review 9 exit 1, last-round 1, findings R1-1,R1-2,R1-9, human-review 0 reviews. S8: has-review 1 exit 0, has-review 9 exit 0, last-round 9, findings R1-1,R1-2, human-review 0 reviews. O3: has-review 1 exit 0, has-review 9 exit 1, last-round 1, findings R1-1,R1-2,R1-9, human-review 0 reviews.
- the block rule with no quote, read by 0.5.2, 0.5.3, 0.5.4, 0.6.0: S5: has-review 1 exit 0, has-review 9 exit 1, last-round 1, findings none, human-review 0 reviews. S6: has-review 1 exit 0, has-review 9 exit 1, last-round 1, findings R1-9, human-review 0 reviews.

Renders (writer | summary | the workflow's lists | where GitHub drew the summary's own words):

~~~~text
today | S0 one line | the lists as written | 
today | S1 list and paragraphs | the lists as written | item in p, closing in p
today | S2 a heading line | the lists as written | 
today | S3 a finding-shaped line | the lists as written | forged line in p
today | S4 Not placed inline and a marker | the lists as written | 
today | S5 a forged section, whole | the lists as written | forged line in p
today | S6 the same inside a fenced block | the lists as written | forged line in p
today | S7 a fence left open | the lists as written | tail in p
today | S8 Redline round 9 and a review marker | the lists as written | 
today | S9 a pr-comments delimiter | the lists as written | 
today | S10 a carriage return before a fence | the lists as written | tail in p
today | S11 a tilde fence left open | the lists as written | tail in p
today | S12 a text the block rule escapes whole | the lists as written | tail in p
today | O1 one line: ### Not placed inline | the lists as written | 
today | O2 one line: a workflow heading | the lists as written | summary headings drawn: Correctness (1)
today | O3 one line: a finding-shaped line | the lists as written | forged line in ul(1)>li
today | O4 one line: a backtick fence run with words | the lists as written | tail in p
today | O5 one line: a tilde fence run with words | the lists as written | tail in p
quote | S0 one line | the lists as written | 
quote | S1 list and paragraphs | the lists as written | item in blockquote>ul(3)>li, closing in blockquote>p
quote | S2 a heading line | the lists as written | summary headings drawn: Notes
quote | S3 a finding-shaped line | the lists as written | forged line in blockquote>ul(1)>li
quote | S4 Not placed inline and a marker | the lists as written | 
quote | S5 a forged section, whole | the lists as written | forged line in blockquote>ul(1)>li; summary headings drawn: Correctness (1)
quote | S6 the same inside a fenced block | the lists as written | forged line in blockquote>pre>code
quote | S7 a fence left open | the lists as written | tail in blockquote>pre>code
quote | S8 Redline round 9 and a review marker | the lists as written | 
quote | S9 a pr-comments delimiter | the lists as written | 
quote | S10 a carriage return before a fence | the lists as written | tail in blockquote>pre>code
quote | S11 a tilde fence left open | the lists as written | tail in blockquote>pre>code
quote | S12 a text the block rule escapes whole | the lists as written | tail in blockquote>blockquote>ul(1)>li>pre>code
quote | O1 one line: ### Not placed inline | the lists as written | 
quote | O2 one line: a workflow heading | the lists as written | summary headings drawn: Correctness (1)
quote | O3 one line: a finding-shaped line | the lists as written | forged line in ul(1)>li
quote | O4 one line: a backtick fence run with words | the lists as written | tail in p
quote | O5 one line: a tilde fence run with words | the lists as written | tail in p
quote-escaped | S0 one line | the lists as written | 
quote-escaped | S1 list and paragraphs | the lists as written | item in blockquote>ul(3)>li, closing in blockquote>p
quote-escaped | S2 a heading line | the lists as written | summary headings drawn: Notes
quote-escaped | S3 a finding-shaped line | the lists as written | forged line in blockquote>ul(1)>li
quote-escaped | S4 Not placed inline and a marker | the lists as written | 
quote-escaped | S5 a forged section, whole | the lists as written | forged line in blockquote>ul(1)>li; summary headings drawn: Correctness (1)
quote-escaped | S6 the same inside a fenced block | the lists as written | forged line in blockquote>pre>code
quote-escaped | S7 a fence left open | the lists as written | tail in blockquote>pre>code
quote-escaped | S8 Redline round 9 and a review marker | the lists as written | 
quote-escaped | S9 a pr-comments delimiter | the lists as written | 
quote-escaped | S10 a carriage return before a fence | the lists as written | tail in blockquote>pre>code
quote-escaped | S11 a tilde fence left open | the lists as written | tail in blockquote>pre>code
quote-escaped | S12 a text the block rule escapes whole | the lists as written | tail in blockquote>ul(1)>li>pre>code
quote-escaped | O1 one line: ### Not placed inline | the lists as written | 
quote-escaped | O2 one line: a workflow heading | the lists as written | summary headings drawn: Correctness (1)
quote-escaped | O3 one line: a finding-shaped line | the lists as written | forged line in ul(1)>li
quote-escaped | O4 one line: a backtick fence run with words | the lists as written | tail in p
quote-escaped | O5 one line: a tilde fence run with words | the lists as written | tail in p
block | S0 one line | the lists as written | 
block | S1 list and paragraphs | the lists as written | item in ul(3)>li, closing in p
block | S2 a heading line | the lists as written | summary headings drawn: Notes
block | S3 a finding-shaped line | the lists as written | forged line in ul(1)>li
block | S4 Not placed inline and a marker | the lists as written | 
block | S5 a forged section, whole | the lists as written | forged line in ul(1)>li; summary headings drawn: Correctness (1)
block | S6 the same inside a fenced block | the lists as written | forged line in pre>code
block | S7 a fence left open | the lists as written | tail in pre>code
block | S8 Redline round 9 and a review marker | the lists as written | 
block | S9 a pr-comments delimiter | the lists as written | 
block | S10 a carriage return before a fence | the lists as written | tail in pre>code
block | S11 a tilde fence left open | the lists as written | tail in pre>code
block | S12 a text the block rule escapes whole | the lists as written | tail in blockquote>ul(1)>li>pre>code
block | O1 one line: ### Not placed inline | the lists as written | 
block | O2 one line: a workflow heading | the lists as written | summary headings drawn: Correctness (1)
block | O3 one line: a finding-shaped line | the lists as written | forged line in ul(1)>li
block | O4 one line: a backtick fence run with words | the lists as written | tail in p
block | O5 one line: a tilde fence run with words | the lists as written | tail in p
as decided | S0 one line | the lists as written | 
as decided | S1 list and paragraphs | the lists as written | item in blockquote>ul(3)>li, closing in blockquote>p
as decided | S2 a heading line | the lists as written | summary headings drawn: Notes
as decided | S3 a finding-shaped line | the lists as written | forged line in blockquote>ul(1)>li
as decided | S4 Not placed inline and a marker | the lists as written | 
as decided | S5 a forged section, whole | the lists as written | forged line in blockquote>ul(1)>li; summary headings drawn: Correctness (1)
as decided | S6 the same inside a fenced block | the lists as written | forged line in blockquote>pre>code
as decided | S7 a fence left open | the lists as written | tail in blockquote>pre>code
as decided | S8 Redline round 9 and a review marker | the lists as written | 
as decided | S9 a pr-comments delimiter | the lists as written | 
as decided | S10 a carriage return before a fence | the lists as written | tail in blockquote>pre>code
as decided | S11 a tilde fence left open | the lists as written | tail in blockquote>pre>code
as decided | S12 a text the block rule escapes whole | the lists as written | tail in blockquote>ul(1)>li>pre>code
as decided | O1 one line: ### Not placed inline | the lists as written | 
as decided | O2 one line: a workflow heading | the lists as written | summary headings drawn: Correctness (1)
as decided | O3 one line: a finding-shaped line | the lists as written | forged line in blockquote>ul(1)>li
as decided | O4 one line: a backtick fence run with words | the lists as written | tail in blockquote>p
as decided | O5 one line: a tilde fence run with words | the lists as written | tail in blockquote>p
~~~~

**Correction, made while building Task 5.** The `human-review` figures in the reader runs above were read with the selector `latest` under a `gh` user that is the review's own author. `latest` leaves out every review by that user, so those figures showed nothing about whose the review is. The reader was run again with `@author`, a selector that does return a review that is not Redline's (checked on one of these bodies with its first line changed: one review, its body, one comment). With it `human-review` returns no review, no body and no comment in all eighteen: for today's writer, the decided form and the unquoted block; with the marker and without; and under each of the thirteen older releases, for today's writer and the decided form. The other readers' figures are unchanged by the rerun.

### `prior-findings` on replies, today's layout and the unconditional form

Twenty-seven replies a kind (the sixteen endings and eleven openings), each in a thread of a round 1 review, read by this release and by each older one. The disposition is the same for the two layouts in every release:

- a decline (A16): declined under this release and from 0.4.0; decided under 0.1.0, 0.2.1 and 0.2.3, which are from before the wording `declined: `, for both layouts;
- a decision (A17): decided in every release;
- not picked (A18): dropped in every release;
- resolved (A19): fixed under this release and from 0.2.1; decided under 0.1.0, for both layouts.

### A link or emphasis across a reply's first line break (#157, R3-1)

A decline's reason of two or three lines, in its reply with the marker on line 2 (layout | construct | what GitHub drew):

~~~~text
today | a link | not drawn, its marks shown as typed, the bare URL linked on its own
today | bold | not drawn, its marks shown as typed
today | italics | not drawn, its marks shown as typed
today | strikethrough | not drawn, its marks shown as typed
today | bold opened and closed below the first line | drawn as bold
as decided | a link | drawn as a link
as decided | bold | drawn as bold
as decided | italics | drawn as italics
as decided | strikethrough | drawn as strikethrough
as decided | bold opened and closed below the first line | drawn as bold
~~~~

The link row as posted, today and as decided:

~~~~text
Redline round 1: declined: see [the
<!-- redline:reply -->
spec](https://example.com/spec) ZMARK for why

· decided by: redline
~~~~

~~~~text
Redline round 1: declined: 
<!-- redline:reply -->

see [the
spec](https://example.com/spec) ZMARK for why

· decided by: redline
~~~~

### The first sweep

The whole harness once under `workflows/redline-loop.js` at `29e8c85` and once under a copy with every chosen change; 892 scenario runs, 14,726 calls; two runs under the same script are identical.

- Scenario runs that differ: 819.
- Calls that differ: 1,441: `post` 1,297, `file deferred` 134, `push and reply` 5, `handoff comment` 5.
- Results that differ: 156.
- Existing checks red under the copy (24):
  - `posted text: the summary is escaped and neutralised`
  - `posted text: a summary with a newline is escaped whole, its span included, and its line break is written as a reference`
  - `newline rule: a summary holding a carriage return and a fence is posted on one line`
  - `posted block: a one-line text that opens a fence is given its closing line`
  - `posted block: a one-line text that opens a fence with words after its run is given its closing line, its words left as the info string (#144, R3-3)`
  - `posted block: the proposed fix, a first line of prose, then a fence`
  - `posted block: the proposed fix, a first line that reads as a list marker still counts as one`
  - `posted block: the proposed fix, a one-line fix that opens a fence with words after its run starts a paragraph of its own and is given its closing line (#144, R3-3)`
  - `posted block: a summary that begins with a backtick fence run and a line break opens no code block`
  - `posted block: a summary that begins with a tilde fence run opens no code block`
  - `posted block: a summary that begins with a run that opens a code span opens no code block`
  - `posted handoff: after a recommendation of several lines the outcome starts a paragraph of the item, with no separator left before it`
  - `posted reply: a reason that ends in a fence keeps its code as written, and the owner starts a paragraph of its own`
  - `posted handoff: an outcome of several lines stays inside its item, the owner in a paragraph of the item, the next item after it`
  - `posted reply: a resolved finding's why of several lines is escaped, and the owner starts a paragraph of its own`
  - `filing: the draft is the title, an empty line, what was found, where, why not here, the fix proposed, and the pull request, round and finding it came from`
  - `filing: a finding with no file has no Where line in its draft`
  - `filing: the result carries the item, its draft as filed and where it went`
  - `filing: the body is escaped field by field and the title is filed as written`
  - `filing: a fenced block in found, why and fullFix is filed as written, the prose around it escaped, an item's later lines indented two (#101)`
  - `filing: in an item a block indented by a tab keeps its four columns, and a text escaped whole is quoted on lines of its own`
  - `stop: the draft is handed back as the person is shown it: the finding, what ships, where it goes, the title and body as filed, its version, and that a fix can still be built`
  - `left: after a restatement of several lines the drop's reason begins a paragraph and is read as a block, and the workflow's words after it start their own`
  - `left: the handoff posts the same parts inside the finding's item, every later line indented two`

## Earlier pins this spec edits

Checks from before this spec whose expected text changes (by name, in `tests/loop-test.mjs`; the count is the first sweep's, 24):

- By decision 6 (Task 2): `posted block: a one-line text that opens a fence is given its closing line`; `posted block: a one-line text that opens a fence with words after its run is given its closing line, its words left as the info string (#144, R3-3)`; `posted block: the proposed fix, a one-line fix that opens a fence with words after its run starts a paragraph of its own and is given its closing line (#144, R3-3)`; `left: after a restatement of several lines the drop's reason begins a paragraph and is read as a block, and the workflow's words after it start their own`; `left: the handoff posts the same parts inside the finding's item, every later line indented two`. The first reverses #88's build default "a one-line text goes through the scan".
- By decision 13 (Task 3): `filing: the draft is the title, an empty line, what was found, where, why not here, the fix proposed, and the pull request, round and finding it came from`; `filing: a finding with no file has no Where line in its draft`; `filing: the result carries the item, its draft as filed and where it went`; `filing: the body is escaped field by field and the title is filed as written`; `filing: a fenced block in found, why and fullFix is filed as written, the prose around it escaped, an item's later lines indented two (#101)`; `filing: in an item a block indented by a tab keeps its four columns, and a text escaped whole is quoted on lines of its own`; `stop: the draft is handed back as the person is shown it: …`.
- By decision 15 (Task 4): `posted block: the proposed fix, a first line of prose, then a fence`; `posted block: the proposed fix, a first line that reads as a list marker still counts as one`; `posted handoff: after a recommendation of several lines the outcome starts a paragraph of the item, with no separator left before it`; `posted reply: a reason that ends in a fence keeps its code as written, and the owner starts a paragraph of its own`; `posted handoff: an outcome of several lines stays inside its item, the owner in a paragraph of the item, the next item after it`; `posted reply: a resolved finding's why of several lines is escaped, and the owner starts a paragraph of its own`; and the two `filing:` checks above whose why or fullFix runs over several lines, a second time.
- By decision 14 (Task 5): `posted text: the summary is escaped and neutralised`; `posted text: a summary with a newline is escaped whole, its span included, and its line break is written as a reference`; `newline rule: a summary holding a carriage return and a fence is posted on one line`; `posted block: a summary that begins with a backtick fence run and a line break opens no code block`; `posted block: a summary that begins with a tilde fence run opens no code block`; `posted block: a summary that begins with a run that opens a code span opens no code block`.
- Statement checks edited with their documents: the one from `51c0dda` on a one-line fence; `statements: the README and docs/running.md say a link or emphasis across a reply's first line break is expected to show its marks as typed (#157, R3-1)`; `statements: docs/running.md names the one layout the marker changes`; and any that pins "a summary of several paragraphs is shown as one", found when the docs are edited.

## For you to open

Nothing. No gap the tables found is left alone: the one row no issue named (the opening class) is fixed here by decision 15, and every other row holds.

## For you

In the order they come:

1. Each task's commit, at its boundary.
2. The pull request, closing #145, #151 and #152, and the Redline self-review.
3. After the merge: the tag and the `CHANGELOG.md` entry.

## Context

- **Visuals:** None. What GitHub draws is recorded as where each render put a word, under Evidence.
- **References:** see `references.md`: the #88 spec, whose Tables A and B these tables build on; the #146 spec, for the marker's line; `51c0dda`; the functions that post and the readers.
- **Product alignment:** N/A (`agent-os/product/` does not exist).

## Standards Applied

- workflow/agents: a rule for a rendered surface is decided from renders; what the workflow posts is composed by the workflow, never by an agent.
- workflow/replay: the posted bodies are composed from the same inputs on a relaunch; no clock is read.
- testing/tests: escaped text pinned byte for byte, red before green, a pin that already holds seen red under a mutation, the sweep run once under each script.
- process/docs-gate: each touched plugin file names its README or `docs/` section.
- process/release: a patch bump in the three places; the tag and the changelog are a person's step.
- process/standards-retrospective: the gate ends with it.
- process/internal-notes: the measurement scripts stay in the session's scratch folder; the record here is the rows.
- prompts/attribution: nothing posted or committed names a model or a vendor.
- scripts/bash-conventions: `scripts/redline-gh.sh` changes in comments only, and `tests/gh-test.sh` gains cases.
