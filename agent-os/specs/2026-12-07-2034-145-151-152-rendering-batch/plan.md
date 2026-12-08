# The rendering batch: #145, #151 and #152

## Context

#88 (0.5.2) made every free text Redline posts inert and gave multi-line texts one block rule (`postedBlock`). Three display faults were left and tracked, each because fixing it needed GitHub's renderer, which no role in a Redline run can call:

- **#145.** A drafted issue's `found` that ends in a `-` list takes the workflow's Where, Why and Proposed fix items into that list.
- **#151.** A one-line text that opens with a fence run is posted as a fenced block with a closing line, so GitHub shows an empty code block and none of the words.
- **#152.** The review summary is a one-line field, so a summary written as a list or several paragraphs is shown as one paragraph.

One spec, one pull request, closing all three, at 0.6.1. Nothing was posted while shaping: every render went through `gh api markdown -f mode=gfm -f context=fromtheoutfit/redline`, and every reader ran against a fake `gh`. The class tables found one more fault no issue names (a text that follows the workflow's words on a line loses its first block), which is fixed here by the user's decision.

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

Task 1 writes the full record into `shape.md`. In short:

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

## The rule, as it will be built (`workflows/redline-loop.js`)

- **`postedBlock(text, { inline, item, quote })`.**
  - A text with no line break returns at once through the one-line rule: `postedText(line)` after the workflow's words (`inline` or `item`), `unfenced(postedText(line))` where it begins a line. The clause that gave a one-line fence its closing line is unreachable for one line and its comment goes.
  - `own` becomes `after`: after the workflow's words every text of several lines starts a paragraph of its own (an empty line, then the text; in an item every line indented two). No first-line test, so the `fenceOpening(lines[0])` test there goes.
  - `quote` (the summary alone): every row of the result follows `> `, an empty row is `>`, the tabs of a row's indent written as spaces (`untabbed`). The doubt form (`quoted()`), already a quote, is returned as it is.
- **`issueDraft`.** After the found and its empty line: `<!-- -->`, an empty line. Nothing else moves; the Why and Proposed fix lines are composed as today.
- **`reviewBody`.** `postedBlock(review.summary.trim(), { quote: true })`; an empty summary stays an empty line.
- **`unfenced`, `postedSentence`.** Unchanged code; their comments say what now calls them and why.
- **`scripts/redline-gh.sh`.** Comments only (the header's `prior-findings` entry, and the comment over `body_lines`).

## Tasks

Each task is one commit, made by the user; the build stops at each boundary with the file list, the red-then-green line, and any difference from this plan. A difference that picks between outcomes is asked first. `shellcheck -S warning` runs before a boundary whenever a `.sh` file changed.

### Task 1: Save spec documentation, and the version

Create `agent-os/specs/2026-12-07-<HHMM>-145-151-152-rendering-batch/` (the clock at that moment) with:

- **plan.md**: this plan.
- **shape.md**: scope, decisions 1 to 16 and the shaping defaults, how the tables were measured, Tables F, G and H, Evidence (every row's input and verdict, each text as posted and each place's posted frame; the separator renders; the reader runs by release; the trace; the R3-1 renders; the first sweep), "Earlier pins this spec edits", "For you to open" and "For you".
- **standards.md**: the full text of `workflow/agents`, `workflow/replay`, `testing/tests`, `process/docs-gate`, `process/release`, `process/standards-retrospective`, `process/internal-notes`, `prompts/attribution` and `scripts/bash-conventions`, as they read now.
- **references.md**: the #88 spec (Tables A and B, decisions 18, 21 and 22), the #146 spec (the marker's line), `51c0dda`, the functions and readers above, the harness's scenarios this spec's cases sit beside.

And 0.6.1 in `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` and `REDLINE_VERSION`. The setup test's last cases (the three agree) and the loop test are run green.

### Task 2: the one-line rule (#151)

- Red first: invert the two pins from `51c0dda` and the three other checks that pin a one-line fence (named below); add a case for each row of Table G, both forms, and a neighbour case for a text of two lines that opens a fence (still a fenced block, closed).
- Then the early return in `postedBlock`.
- Docs: in `docs/running.md`, "How the review is posted", the sentence goes back to "A text of one line is posted as a one-line field is" with no exception; the README's Known limits item on a one-line fence goes. The statement check from `51c0dda` is inverted.

### Task 3: the line under a drafted issue's found (#145)

- Red first: the draft pins (named below) with the `<!-- -->` line; a case per kind of `-` list ending that pins the draft as filed; in `tests/gh-test.sh`, `defer` finds an issue filed in the new layout, beside the existing cases for the layout before it and for no marker, which do not change.
- Then the two lines in `issueDraft`.
- Docs: `docs/running.md`, "Deferred items", "The draft": the line, what it is for, and that GitHub shows nothing for it.

### Task 4: a text of several lines starts a paragraph of its own (decision 15), and the R3-1 line (decision 16)

- Red first: the checks named below with the new layout; a case per place class of Table F (a comment's proposed fix; a draft's why and fullFix; a reply; a handoff item; a Left to line), each with a first line of prose and a first line that opens a list; a neighbour case that a one-line text stays on the workflow's line; a case that a link across the first line break of a reply's text is posted with the text below the reply's first line.
- Then `own = after`.
- Docs:
  - `docs/running.md`, "The layout": after the workflow's words a text of one line stays on that line and a text of several lines starts a paragraph of its own.
  - `docs/running.md`, "The marker" paragraph: a reply's text of several lines starts a paragraph of its own under the marker; the sentence about marks shown as typed and the words "traced … not rendered" come out.
  - `README.md`, Known limits: the item "A reply whose free text runs on to a second line" is removed.
  - `docs/upgrading.md`: one line, in a section of its own for 0.6.1: a reply posted by 0.5.3 to 0.6.0 whose text ran on from its first line keeps its layout, and a link, bold, italics or strikethrough that opens on that line and closes later shows its marks as typed (rendered; this spec's Evidence).
  - The two statement checks follow: one pins the `docs/running.md` sentence, one the upgrading line.

### Task 5: the summary in a quote (#152)

- Red first: the six summary checks (named below) with the quoted form; one fixture, `tests/gh-fixtures/summary-quote.json`, holding the reviews of Table H's summaries as the workflow posts them. `tests/loop-test.mjs` holds `reviewBody` to the fixture's bodies and checks that every line of a summary's part of a body begins with `>`; `tests/gh-test.sh` holds `has-review`, `last-round`, `prior-findings`, `human-review` and `pr-comments` to it. Cases whose outcome already holds before the change (the readers) are written with the others and seen red under a mutation instead: the quote's `> ` dropped from one row.
- Then the `quote` option and `reviewBody`.
- Comments in `scripts/redline-gh.sh` (header and `body_lines`), with `docs/scripts.md`.
- Docs: `docs/running.md`, "How the review is posted": the summary moves from the one-line list to the block list, with the quote; the line-break bullet loses "A summary of several paragraphs is therefore shown as one"; the bullet on a tilde run that begins the summary becomes the one-line rule's (a one-line text that begins a line); "What each reader takes" says a summary's lines begin with `>`. `README.md`, Known limits: "a summary of several paragraphs is shown as one" goes.

### Task 6: the sweep, and the tables as built

- The sweep, the standard's way: the whole harness once under the script at Task 1's commit and once as built. Expected, from the first sweep at shaping, and nothing else:
  - every `post` call: the summary's line follows `> `;
  - a `post` call whose comment holds a proposed fix of several lines, or a one-line fence text: the new layout;
  - every `file deferred` call, and every result that carries a draft: the `<!-- -->` line, and a why or fullFix of several lines on a paragraph of its own;
  - the `push and reply` and `handoff comment` calls of a scenario whose reply or item holds a text of several lines after the workflow's words, or a one-line fence text after one.
  - A difference outside this list is put to the user before it is recorded.
- Tables F, G and H run again on the code as built, every body rendered, and recorded under As built with the counts.

### Task 7: Verification Gate

`.claude/redline/checks.sh --baseline` until green, then:

- **Docs.** `workflows/redline-loop.js`: `docs/running.md` ("How the review is posted", "Deferred items") and README Known limits, in the commits of Tasks 2 to 5. `scripts/redline-gh.sh`: `docs/scripts.md`, Task 5's commit. `.claude-plugin/plugin.json` and `.claude-plugin/marketplace.json`: the 0.6.1 section of `docs/upgrading.md`, Task 4's commit. No file under `skills/`, `agents/`, `templates/` or `hooks/` changes; no config key, subcommand, allow rule or exit code is added.
- **Version.** 0.6.1 in the three places; a patch, since no setup rerun writes anything new.
- **Standards retrospective.** Listed mechanically from the decisions, As built and every red check, proposed with AskUserQuestion, with no count in any drafted line; applied in a commit of its own or recorded as "no changes".
- **Spec folder.** `plan.md` as built; deviations under Decisions in `shape.md`.

## Earlier pins this spec edits

Checks from before this spec whose expected text changes (by name, in `tests/loop-test.mjs`; the count is the first sweep's, 24):

- By decision 6 (Task 2): `posted block: a one-line text that opens a fence is given its closing line`; `posted block: a one-line text that opens a fence with words after its run is given its closing line, its words left as the info string (#144, R3-3)`; `posted block: the proposed fix, a one-line fix that opens a fence with words after its run starts a paragraph of its own and is given its closing line (#144, R3-3)`; `left: after a restatement of several lines the drop's reason begins a paragraph and is read as a block, and the workflow's words after it start their own`; `left: the handoff posts the same parts inside the finding's item, every later line indented two`. The first reverses #88's build default "a one-line text goes through the scan".
- By decision 13 (Task 3): `filing: the draft is the title, an empty line, what was found, where, why not here, the fix proposed, and the pull request, round and finding it came from`; `filing: a finding with no file has no Where line in its draft`; `filing: the result carries the item, its draft as filed and where it went`; `filing: the body is escaped field by field and the title is filed as written`; `filing: a fenced block in found, why and fullFix is filed as written, the prose around it escaped, an item's later lines indented two (#101)`; `filing: in an item a block indented by a tab keeps its four columns, and a text escaped whole is quoted on lines of its own`; `stop: the draft is handed back as the person is shown it: …`.
- By decision 15 (Task 4): `posted block: the proposed fix, a first line of prose, then a fence`; `posted block: the proposed fix, a first line that reads as a list marker still counts as one`; `posted handoff: after a recommendation of several lines the outcome starts a paragraph of the item, with no separator left before it`; `posted reply: a reason that ends in a fence keeps its code as written, and the owner starts a paragraph of its own`; `posted handoff: an outcome of several lines stays inside its item, the owner in a paragraph of the item, the next item after it`; `posted reply: a resolved finding's why of several lines is escaped, and the owner starts a paragraph of its own`; and the two `filing:` checks above whose why or fullFix runs over several lines, a second time.
- By decision 14 (Task 5): `posted text: the summary is escaped and neutralised`; `posted text: a summary with a newline is escaped whole, its span included, and its line break is written as a reference`; `newline rule: a summary holding a carriage return and a fence is posted on one line`; `posted block: a summary that begins with a backtick fence run and a line break opens no code block`; `posted block: a summary that begins with a tilde fence run opens no code block`; `posted block: a summary that begins with a run that opens a code span opens no code block`.
- Statement checks edited with their documents: the one from `51c0dda` on a one-line fence; `statements: the README and docs/running.md say a link or emphasis across a reply's first line break is expected to show its marks as typed (#157, R3-1)`; `statements: docs/running.md names the one layout the marker changes`; and any that pins "a summary of several paragraphs is shown as one", found when the docs are edited.

## Critical files

- `workflows/redline-loop.js`: `postedBlock`, `issueDraft`, `reviewBody`, the comments of `unfenced` and `postedSentence`, `REDLINE_VERSION`.
- `tests/loop-test.mjs`, `tests/gh-test.sh`, `tests/gh-fixtures/summary-quote.json` (new), and a `defer` fixture for the new layout.
- `README.md` (Known limits), `docs/running.md`, `docs/upgrading.md`, `docs/scripts.md`.
- `scripts/redline-gh.sh` (comments), `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json`.
- Not touched: `scripts/redline-guard.sh`, `hooks/hooks.json`, `templates/`, `agents/`, `skills/`, `.claude/redline/checks.*`, the gate's text.

## Verification

- Each task: its harness red, then green (`node tests/loop-test.mjs`, `tests/gh-test.sh`), with the mutation named where a pin already held.
- Task 6: the sweep's counts and the explanation of every differing group; Tables F, G and H as built, each body rendered through the endpoint.
- Task 7: `.claude/redline/checks.sh --baseline` green on all its checks.
- After the merge, the user's: nothing in this spec needs a setup rerun.

## Commits

One per task, in order: the spec folder and the version; #151; #145; decision 15 with the R3-1 documents; #152; the sweep and the tables as built; the standards retrospective, when it changes anything, on its own; the as-built record.

## As built

### Task 1: the spec folder and the version (2026-12-07)

The folder is `agent-os/specs/2026-12-07-2034-145-151-152-rendering-batch/`. `shape.md` holds the decisions, Tables F, G and H and the record row by row; `standards.md` the nine standards as they read today; `references.md` the specs, functions, readers and harness lines this builds on. 0.6.1 is in `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` and `REDLINE_VERSION`. `tests/setup-test.sh` (683 passed) and `node tests/loop-test.mjs` (2295 checks passed) are green at the new version. The differences from the plan are the three build defaults of Task 1 under Decisions.

### Task 2: the one-line rule (2026-12-07)

`postedBlock` returns a text with no line break through the one-line rule before the scan: `postedText` after the workflow's words, `unfenced(postedText(...))` where the text begins a line. The fourteen rows of Table G (seven placements, two forms) are posted by the built script exactly as the measured copy posted them.

Red, then green, in `node tests/loop-test.mjs`: eleven checks failed before the code change (ten pins and the statement check), and the neighbour case, a text of two lines that opens a fence, passed before and after; 2303 checks pass as built.

- Inverted: the two pins from `51c0dda`, the #88 pin on a one-line fence, the two `left:` checks on a dropped draft's reason, and the statement check.
- Added: the backtick form beside the tilde one as a description; the tilde form beside the backtick one as a proposed fix; a draft whose found, why and fullFix are each one line, in both forms; a dropped draft's reason that opens with a backtick run, in the reply and in the handoff's item; the two-line neighbour.
- Docs: `docs/running.md`, "How the review is posted": the sentence on a text of one line has no exception, and the bullet on a tilde run now covers every one-line text that begins a line, not the summary alone. `README.md`, Known limits: the item on a one-line fence is gone.

Different from the plan: the tilde bullet in `docs/running.md` was planned for Task 5, with the summary. It is reworded here, since from this commit a one-line description or found that opens with a tilde run is written as references too; Task 5 only moves the summary out of it.

### Task 3: the line under a drafted issue's found (2026-12-07)

`issueDraft` writes `<!-- -->` and an empty line after the found's empty line, on every draft. The eighteen drafts of the separator table are composed by the built script exactly as the measured copy composed them.

Red, then green, in `node tests/loop-test.mjs`: sixteen checks failed before the code change (the seven draft pins named under "Earlier pins this spec edits" and nine new ones); 2316 checks pass as built.

- Added in the loop test: a case per kind of `-` list ending (tight, loose, nested, a last item that runs on, a task list, an empty last item), two neighbours that carry the line too (a paragraph, a `*` list), the draft of the shared fixture, and a statement check on `docs/running.md`.
- Added in `tests/gh-test.sh`, over the new fixture `tests/gh-fixtures/draft-line.json`: `defer` files the draft's body as written, and finds the issue again by its marker, with no marker, and with no marker and GitHub's line ends. These four hold before the change, since no reader changes. Seen red under a mutation, on a scratch copy of the harness: with the fixture's Why item moved off its line start, the two no-marker cases fail (443 passed, 2 failed). `shellcheck -S warning` reports nothing in `tests/gh-test.sh`.
- Docs: `docs/running.md`, "Deferred items", "The draft": the line, what it is for, that GitHub shows nothing for it, and where it is visible.

Different from the plan: the plan named "a `defer` fixture for the new layout"; it is one fixture shared by both harnesses, as `code-spans.json` is, so the draft `defer` files in the gh harness is the one the loop test holds `issueDraft` to. The statement check on the docs sentence is added beyond the plan's list.

### Task 4: a text of several lines on a paragraph of its own, and the R3-1 documents (2026-12-07)

In `postedBlock`, `own` is `after`: after the workflow's words every text of several lines starts a paragraph of its own, with no line of it tested. The built script posts every row of Table F, and the five R3-1 rows, exactly as the measured copy posted them (a draft differs from the copy only by Task 3's line, which the copy did not have).

Red, then green, in `node tests/loop-test.mjs`: twenty-one checks failed before the code change (ten edited pins, nine new cases, two statement checks); 2329 checks pass as built. The neighbour case, a reason of one line that stays on the workflow's line, passed before and after.

- Edited: the six checks named for decision 15 under "Earlier pins this spec edits", the two `filing:` checks whose why runs over several lines, and the two `left:` checks Task 2 had edited, whose restatement of several lines now starts under the workflow's words.
- Added: a proposed fix of two lines of prose, and one that opens a list; a recommendation that opens a list on a Left to line; a decline's reason that is prose, one that opens a list and one with a link across its first line break, in the reply and in the handoff's items; a draft's why and fullFix, prose-first and list-first each; the one-line neighbour.
- Docs: `docs/running.md`, "The layout" and the marker's paragraph; `README.md`, the Known limits item on a reply whose text runs on is removed; `docs/upgrading.md`, a section for 0.6.1 with the one line on replies posted by 0.5.3 to 0.6.0. The two statement checks follow: one pins the `docs/running.md` sentence and the absence of the old one, one the upgrading line and the absence of the README item.

Different from the plan:

- A third statement check changed: `statements: the README no longer says a teammate's text … and names what the marker does not prove` listed the removed README item among the items it expects, so that one entry is taken out of its list.
- The two `left:` checks are edited here a second time, which the plan's list had under Task 2 only.
- A decline's reason loses its final full stop where it is posted, as before; the new case's input has none.

### Task 5: the summary in a quote (2026-12-07)

`postedBlock` takes `quote`, and `reviewBody` posts the summary through it: every line of the summary follows `> `. The eighteen review bodies of Table H are composed by the built script exactly as the measured copy composed them.

Red, then green, in `node tests/loop-test.mjs`: eight checks failed before the code change (the six summary checks and the two fixture cases); 2355 checks pass as built. The case for an empty summary passed before and after.

- New fixture, `tests/gh-fixtures/summary-quote.json`: one review a summary, as the workflow composes it. The loop test holds `reviewBody` to every body and checks that every line between the scope sentence and the workflow's first heading begins with `>`. `tests/gh-test.sh` runs the real `place` over each, puts the marker on line 2, and holds `has-review`, `last-round`, `prior-findings`, `human-review` and `pr-comments` to it: 451 passed.
- The gh cases hold before the change, since no reader changes. Seen red under a mutation, on a scratch copy of the harness: with the quote taken off four of the fixture's summaries (the two forged sections, the `--` line, `Redline round 9`), the `prior-findings` case and the `pr-comments` case fail (449 passed, 2 failed). The `has-review`, `last-round` and `human-review` cases stay green under it: they read by position and by the marker, and no summary reaches them.
- `scripts/redline-gh.sh`: two comments, the header's `prior-findings` entry and the one over `body_lines`; `docs/scripts.md` follows the header. `shellcheck -S warning` reports nothing in either script.
- Docs: `docs/running.md`, "How the review is posted": the summary leaves the one-line list for the block list, a paragraph "The summary's quote", the tilde bullet, and "What each reader takes". `README.md`, Known limits: "a summary of several paragraphs is shown as one" is gone, and the line on tabs names the quote. Three statement checks added.

Different from the plan: one more existing statement check changed, `statements: the docs say what is read of a title or a summary posted before 0.5.2 that holds a line break`, which pinned the reworded sentence of "What each reader takes". The three build defaults of Task 5 are under Decisions.

### Task 6: the sweep, and the tables as built (2026-12-07)

No code changed in this task.

**The sweep,** run as `testing/tests.md` asks: the whole harness (`tests/loop-test.mjs` as built) once under `workflows/redline-loop.js` at Task 1's commit, `ff59233`, and once under the script as built, at `5bca2f7`; every call's label, prompt and options and every result recorded. Two runs under the built script are identical.

- Scenario runs: 919. Calls: 15,288. Scenario runs that differ: 846. Calls that differ: 1,500. Results that differ: 160.
- By kind of call: `post` 1,347, `file deferred` 138, `handoff comment` 8, `push and reply` 7. No other kind of call differs, no label and no option.

Every difference was read as line hunks of the text the prompt or the result carries, and each hunk falls in a class the plan listed:

| Call | What differs | Calls | Scenarios |
|---|---|---|---|
| `post` | the summary's one line now follows `> ` | 1,329 | every scenario that posts a review |
| `post` | a summary of several lines keeps its lines, inside the quote | 16 | the thirteen summaries of the fixture that hold a line break, and `posted text: the lines outside the block`, `posted text: a line break in a one-line field`, `posted block: a summary that begins with a backtick fence run and a line break` |
| `post` | the summary, and a one-line fence text by the one-line rule | 1 | `posted block: a description per clause of the scan` |
| `post` | the summary, a one-line fence fix, and a fix of several lines on a paragraph of its own | 1 | `posted block: a proposed fix per layout` |
| `file deferred` | the `<!-- -->` line | 135 | every scenario that files a draft |
| `file deferred` | the line, and a why or a fix of several lines on a paragraph of its own | 2 | `filing: drafts whose fields hold line breaks and fenced blocks`, `filing: a why and a fix of several lines by how they open` |
| `file deferred` | the line, and a one-line fence why and fix, on their items' lines | 1 | `filing: drafts whose fields are one line that opens with a fence run` |
| `handoff comment` | a text of several lines on a paragraph of its item | 6 | `posted reply: on autopilot, a recommendation of several lines`, `… a call's recommendation that opens with a list`, `posted reply: reasons of several lines`, `… by how they open`, `table C: a handoff that holds fenced blocks`, `table C: a handoff that holds a run of three backticks` |
| `handoff comment` | the same, and a one-line fence reason by the one-line rule | 2 | the two `left: a decision of several lines, then a dropped draft …` scenarios |
| `push and reply` | a text of several lines on a paragraph of its own | 5 | `posted reply: reasons of several lines`, `… by how they open`, `posted reply: the earlier rounds' threads`, the two `table C:` scenarios |
| `push and reply` | the same, and a one-line fence reason | 2 | the two `left:` scenarios |
| result | the `<!-- -->` line in a draft it carries | 157 | every scenario whose result carries a draft |
| result | the line, and a why or a fix on a paragraph of its own | 2 | the two `filing:` scenarios above |
| result | the line, and a one-line fence why and fix | 1 | the `filing:` scenario above |

One hunk is outside what the plan's list spelled out, and was put to the user before it was recorded (2026-12-07, @michaelfromtheoutfit: "Record as a consequence"). In `left: a decision of several lines, then a dropped draft whose reason begins with a backtick run`, the handoff comment's prompt also differs outside the comment: the fence the finish prompt puts around the comment is three backticks as built and four under the earlier script. #88's rule makes that fence one backtick longer than the longest run in the comment. Before, the one-line reason was posted as a fenced block, a run of three; as built the run is written as references, the comment holds no run of three, and the fence is three. It is a consequence of #151, in a call the plan lists.

Against the first sweep at shaping (892 scenario runs, 14,726 calls, 1,441 differing): the harness has since gained the scenarios of Tasks 2 to 5, and the classes are the same.

**Tables F, G and H, run again on the script as built,** every body rendered through the endpoint (396 bodies, one a second):

- **Table F.** In every place, 16 of 16 endings are drawn outside and 11 of 11 openings as written: the description and the proposed fix of an inline comment and of a comment `place` moved; the replies for a decline, a decision, a finding not picked, a resolved finding and a comment that asks for nothing; the handoff's items for a declined and a decided finding, its Left to line, and an earlier reply reposted; a drafted issue's found, why and fullFix. The draft's found, which was 11 of 16 at shaping, is 16 of 16.
- **The line under the found.** Over the eighteen found endings the three items are a list of their own in all eighteen, GitHub shows nothing for the line, and the Why and Proposed fix items are at line starts in all eighteen. The lookup of a filed issue, by the real `defer`, on a draft with a found that ends in a `-` list and a why and a fullFix of several lines: this release finds it in the new layout, in the layout before it, and in each with no marker; each release from 0.4.0 to 0.6.0 finds the new layout.
- **Table G.** All fourteen rows (seven placements, the tilde and the backtick form) show their words, with no empty code block; the tag is text and `@sam` links nobody.
- **Table H.** All eighteen summaries, as posted by the built script: this release's readers are right in all eighteen with the marker and without (`has-review`, `last-round`, `prior-findings`, `human-review` with `@author`, `pr-comments`); each of the thirteen older releases' readers is right in all eighteen; and GitHub draws the workflow's lists as written under every one, the summary's own list as a list inside the quote, a one-line fence summary with its words shown.
- **Replies.** `prior-findings` gives a decline, a decision, a not-picked and a resolved reply (27 replies each) the same disposition in the built layout as in the layout before it, under this release and each of the thirteen older ones.
- **The R3-1 rows.** A link, bold, italics and strikethrough across the first line break of a reply's text are each drawn.

### Task 7: Verification Gate (2026-12-08)

`.claude/redline/checks.sh --baseline` exits 0 with every check passing (syntax, hooks, shellcheck, validate, guard, loop, prefs, gate, setup, gh, background), at `26eb567` before the standards edits and again at `7fe9888` with them.

- **Docs.** Each entry names its commit. `workflows/redline-loop.js`: `docs/running.md` ("How the review is posted", "Deferred items") and README Known limits, in `9450d55` (#151), `3ed7887` (the line under the found), `f7cca14` (the layout and the R3-1 documents) and `5bca2f7` (the summary). `scripts/redline-gh.sh`, comments only: `docs/scripts.md`, in `5bca2f7`. `.claude-plugin/plugin.json` and `.claude-plugin/marketplace.json`: the 0.6.1 section of `docs/upgrading.md`, in `f7cca14`. No file under `skills/`, `agents/`, `templates/` or `hooks/` changed, and no config key, subcommand, allow rule or exit code was added.
- **Version.** 0.6.1 in `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` and `REDLINE_VERSION`, since `ff59233`; a patch, since no setup rerun writes anything new.
- **Standards retrospective.** Ten edits to five standards, proposed with AskUserQuestion and applied in a commit of their own, `7fe9888`; the list, with what was already in a standard and what needed none, is under Decisions. The standards were searched for a sentence that states the earlier rule as what the code does; none does.
- **Spec folder.** This section is the plan as built; every difference from the shaped plan is under Decisions in `shape.md`.

Different from the plan: three of the retrospective's lines were attached with other joining words than the approved draft, as Decisions says.

## For you

- **For you to open:** nothing. No gap the tables found is left alone.
- **Yours after the build:** the pull request (closing #145, #151 and #152) and the Redline self-review; after the merge, the tag and the `CHANGELOG.md` entry.
