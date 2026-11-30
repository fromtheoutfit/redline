# #88 and #101: one escaping rule for multi-line posted text, and a newline rule — Shaping Notes

## Scope

Issues #88 and #101 are the brief. #87 made the finder's and the verifier's short fields inert where the review body, the handoff and an inline comment's title post them. Two gaps were left:

- **#88.** An inline comment's description and proposed fix, and every reply's free text, are posted as written, so a bare `@word` notifies and a bare tag formats what follows. Separately, a newline in any posted free text can start a line that `scripts/redline-gh.sh` reads as the workflow's own.
- **#101.** A drafted issue's `found`, `why` and `fullFix` go through `postedText` one text each, and a text with a line break is escaped whole, so code in a multi-line field is filed as `&lt;`, `&amp;` and `@&#8288;x`.

What is built:

- **One function for every multi-line free text** an agent or the person wrote (`postedBlock`). A fenced block, an indented block and a code span are posted as written; the prose around them is made inert with #87's three replacements.
- **A newline rule for the one-line fields.** A line break in one is written `&#10;` (a carriage return `&#13;`) and read back exactly.
- **Readers by position.** Each reader in `scripts/redline-gh.sh` takes the workflow's line from the place the workflow writes it.
- **The title's tail.** On a finding line a middle dot in the title is written `&#183;`.
- **The fence around a text handed to an agent** is made longer than any in the text, in every prompt that closed early.
- **`DRAFT_FORM` is removed.**
- **Docs and Known limits** say what is escaped, what it costs and what is left.

Out of scope, by issue: #82, #98, #104, #131, #133, #136, #138, #139, #140, #141, #142, #73, #2. Left alone and tracked: the four drafts under "For you to open" and the comment under "For you to add".

## Decisions

From the brief (2026-11-29, @michaelfromtheoutfit; not reopened):

1. **One rule, one function.** Every multi-line free text an agent or the person wrote goes through it: an inline comment's description and proposed fix, a reply's free text, and a drafted issue's `found`, `why` and `fullFix`. No second rule for drafts.
2. **Code stays as written:** a fenced block, an indented block and a code span are posted unchanged. The prose around them is made inert.
3. **The mentions the workflow writes itself** (`decided by: @login`, the reviewer line) stay live and never pass through the rule.
4. **Every construct is checked against GitHub's renderer** with `gh api markdown -f mode=gfm -f context=fromtheoutfit/redline` on invented text, and recorded under Evidence. Nothing is decided by reading the Markdown spec.
5. **No invisible character is written:** the joiner stays the ASCII reference, as #87 has it.
6. **The lines #87 covers keep its single-line rule,** and `readBack` stays the exact inverse for a title, unless a table shows a case that breaks, which is put to the user.
7. **Settled by class.** Before planning, this file holds two tables, measured by running the code, not traced.
8. **Measure before choosing the mechanism** for the newline rule.
9. **A patch bump in all three places.** No template change, no CHANGELOG entry, no tag. A fix that needs a template or an agent file's shared block stops and is put to the user.
10. **Defer means tracked:** anything left alone gets a draft under For you to open.

Asked at shaping (2026-11-29 and 30, one at a time), answered by @michaelfromtheoutfit:

11. **(a) `&`, `<` and `@` are all escaped in multi-line prose,** the same three replacements as #87's lines.
    - #88's first Done when ("no formatting leak") then holds, a placeholder such as `<id>` shows as written, and a forged `<!-- redline:answers -->` marker outside code is dead.
    - Costs, for Known limits: HTML an agent meant (`<details>`, `<kbd>`, `<br>`) shows as text; a typed entity shows as typed; `<https://x>` shows its brackets and its link takes the `>`.
12. **(b) Readers by position, and `&#10;`.** Each reader in Table B takes a line only from the place the workflow writes it. A line break in a one-line field (summary, title, ref and the other #87 lines) is posted as `&#10;`, a carriage return as `&#13;`, and read back exactly.
    - This is the case decision 6 asked to be put to the user: a title holding a newline reads back cut at its first line (B3).
    - #87's rule is otherwise untouched: a text with a line break is still escaped whole.
    - The user's reading, confirmed before planning: no reader in Table B is left finding a line anywhere in a body. Three differences from that reading were put one at a time (13 to 16).
13. **B3: a finding line counts only with its own comment.** A finding-shaped line above `### Not placed inline` is a finding only when a root inline comment opens `**<id>** · `, or the same review's body holds the marker `<!-- redline:<id> -->` under that heading.
    - Measured on 15 pull requests of this repository (383 finding lines): every one has its comment or its marker.
    - So a body already on GitHub with a line break in a summary, title or ref is covered too.
    - Cost: a finding whose inline comment someone deleted by hand is no longer read back, where today it reads as a body finding with no reply and is carried.
14. **B4: closed here.** On a finding line only, a middle dot in the title outside code spans is written `&#183;`, and `readBack` turns it back, so the workflow's own suffixes are the only ones a line can end with. Other lines keep their dots as written, so no pin of a set-aside line moves (40 in the loop test).
15. **B5: left to #82, with a drafted comment** under For you to add. This spec does not touch `classify` or what a decided reply says. #82 is the same reader and proposes the same kind of remedy.
16. **B14.**
    - **The fence: settled by class.** Table C lists every prompt that hands an agent a text inside a fence, each run with a text that holds a fenced block. Every one that closes early is fixed the same way, and the plan leaves none.
    - **The agent's duplicate checks: left, with a drafted issue.** The README Known limits line names the gap in words and cites this spec, not an issue number, since the issue is filed after the merge.
17. **(c) `DRAFT_FORM` is removed** from the shape prompt, a Redline round's reshape prompt and the resolve prompt, with its comment, the sentence in `docs/running.md` and the clause in the workflow/agents standard.
    - Its stated reason is false once the rule holds. It sits in no agent file and no template.
    - On replay: since 0.5.1 a run is never relaunched under another version, so no stopped run replays across this change.
    - The sweep is expected to show every shape, reshape and resolve call differing by that sentence and nothing else; any other difference is put to the user before it is recorded.
18. **(d) Reposted text is posted as read.** An earlier comment body (the description of a fallback carry) and an earlier reply (the Earlier rounds line) are reposted byte for byte and never pass through the rule.
    - Text posted from 0.5.2 on is already inert, so nothing is escaped twice and the owner's mention stays live. Text posted before it is reposted as it was, which Known limits says.
    - The title keeps its decode at intake, which also turns `&#10;`, `&#13;` and `&#183;` back.
    - On a handoff line a reposted reply's later lines are indented two spaces, so a fence in it cannot take the rest of the comment.
    - Riders: a title posted before 0.5.2 with a line break still reads back cut at its first line, and the rest is no longer read as a finding; an old title holding the literal text `&#10;` in a code span reads back with a line break.

Answered while building Task 3 (2026-11-30, one at a time, @michaelfromtheoutfit). GitHub's renderer showed the scan as planned posting a live tag and a live mention in rows the shaping corpus did not hold, so the task stopped, as the plan says, and each choice was put to the user. The measurements are in `plan.md` under As built, Task 3.

19. **List fences: the smaller rule, a scan that errs only toward escaping.** Once a list marker or a footnote label has appeared in a text, any fence indented one to three spaces sends the whole text to the doubt clause, as a fence indented four or more already did.
    - The scan does not try to tell a well-formed fence under a list item from the three shapes that were live: a line of the block at column 0, a closing line indented four, and a list marker line that itself opens the fence.
    - Cost: code under a list item always shows `&lt;`, `&amp;` and `@&#8288;`. The two shaped rows that posted as written under the planned rule (a fence indented two under a list item, three under an ordered one) are among them.
    - The drafted follow-up for tracking list items stays (draft 3), with the three shapes and where the corpus is kept.
    - "If any row is live under this rule, stop again." None is, in 83 rows.
20. **The rendered-code class is settled by measurement (Table D), and each live member is closed the same way: the joiner's reference breaks the form, so GitHub shows the code.**
    - A code span between dollar signs is a formula to GitHub, which links a mention inside it. `&#8288;` follows a `$` that stands directly before a backtick, outside code spans, in the one-line rule and in the block rule. `readBack` takes it off, and stays the exact inverse.
    - A fence whose info string's first word is `math` is a formula too. `&#8288;` stands before the word, so GitHub shows a code block with the text as written. The word is read in any case. A first word that holds an `&` is treated the same: GitHub decodes a character reference in an info string, and `&#109;ath` and `math&#32;x` were both live.
    - A trigger that escapes the text whole (the option first recommended) does not close it. GitHub pairs the form on the rendered line, from a `$` before one span to a `$` after a later one, across another field's spans. Measured live when a title and an outcome share a handoff line.
    - Nothing of the class is left. `$$`, `$…$` and `\(…\)` are prose, and the prose escape closes them. Mermaid, geojson, topojson, stl and every other info string measured show nothing live.
    - Not measurable through the endpoint: what a diagram's own frame draws, and a `suggestion` fence in a review comment on a diff line, which the endpoint shows as code.
    - This changes #87's lines, which decision 6 puts to the user: the one-line rule writes the reference too. Rider: a title posted before 0.5.2 that holds `$&#8288;` as typed before a backtick reads back without the reference.
    - The rider, corrected at Task 8 by running it: it holds only for a title posted raw, before #87. A release from #87 to 0.5.1 escapes the typed `&`, so its title reads back as typed (`plan.md`, As built, Task 8).
21. **A multi-line text escaped whole is posted inside a blockquote.** Every line follows `> `, and an empty line is `>`. GitHub ends every block inside a quote where the quote ends, so a fence it pairs its own way cannot take the workflow's lines after the text. Under the planned layout 4 of 73 rows did; as built none does.
    - Multi-line texts only. A text of one line is never quoted, and #87's one-line fields never are.
    - After the workflow's words (`Proposed fix:`, a draft's list item) the quote starts a paragraph of its own.
    - Every workflow line that can follow a multi-line text in an inline comment, in a comment `place` moved into the review body and in a drafted issue was rendered after a quoted text that ends in a paragraph line. Each is outside the quote, in 13 bodies. Each follows an empty line, but a draft's `- **Proposed fix:**` item after the Why item: that is the start of a list item, which GitHub does not draw in.
    - Task 4 measures the lines of a reply and of the handoff the same way.

Build defaults of Task 3 (not asked: each is a measured correction with one outcome, reported at the task's boundary):

- **The summary's leading fence run is written as references** (`&#96;` or `&#126;` for each character). The summary is the one one-line field that begins a line of the review body. One that begins with a fence run turned every finding line after it into code, at 0.5.1 and after Task 2: `&#10;` in an info string does not stop a fence. A run that opens a code span is left as written.
- **An empty line is one of spaces and tabs alone.** A line of an ideographic space, a form feed or a line separator is text to GitHub, and the four-space line after it was live when the scan called such a line empty.
- **A fence's info string may hold any character.** A line separator in one made the scan miss the fence and read the closing line as an opening one: live.
- **A table's delimiter row is read wide:** inside a blockquote, with a form feed in it, and under a header with no pipe. All three were live under the planned check.
- **A one-line text goes through the scan,** so one that opens a fence is given its closing line.
- **In a list item the tabs of a line's indent are written as spaces.** Two spaces before a tab take two of its four columns, so an indented block would stop being code.
- **The first line of a text is never an indented block:** every caller trims. The plan's "or at the start" is dropped, with the clause that could not be reached.
- **A fallback carry is recorded beside the findings** (`reposted`), never on one, so no findings file and no prompt changes.

Answered while building Task 4 (2026-11-30, one at a time, @michaelfromtheoutfit). Before the task was built, GitHub's renderer showed a live tag and a live mention where two free texts share a paragraph, one of the cases on #87's lines at 0.5.1, so the task stopped and the choice was put to the user. The measurements are in `plan.md` under As built, Task 4.

22. **Shared line: the guarantee is the function's own.** "No text it returns leaves a backtick that can pair with anything after it, at any call site." Outside code spans every backtick is written `&#96;`: a run GitHub pairs with nothing in the text, and every backtick of a text escaped whole. `readBack` turns it back, and stays the exact inverse.
    - Why: when two free texts sit in one paragraph and each goes through the rule alone, a backtick left open in the first pairs with the opening backtick of a code span in the second, and that span's text stops being code. Measured live in three places: at 0.5.1, a finding line whose title leaves a backtick open, with a span on its Would confirm line; and, as the plan would have posted them, a handoff line (a title, then a decline's reason) and a reply that names two commit subjects.
    - "Apply it to the last paragraph of a multi-line text as well as a one-line text." A run of prose lines the block rule escapes whole has its backticks written as references, wherever it sits in the text.
    - A text escaped whole and quoted keeps its backticks, since its fences are among them. It ends with a bare `>` line instead. That closes the quote's last paragraph, so nothing written after it, on its line or on the next, is drawn into the quote or pairs with a backtick in it. Measured both ways: without the mark the words on the next line join the quote and a span in them is live.
    - The dollar rule shrinks with it. A `$` before a backtick outside a span now stands before a reference, so only a `$` that ends a text before a span gets the joiner's reference.
    - The summary's leading run of backticks either opens a code span or is written as references already, so `unfenced` is left with a run of tildes.
    - Costs: a text that leaves a backtick open shows that backtick as a plain character, and a text escaped whole shows every backtick so and no code span. A fence inside a blockquote, which the scan reads as prose, is shown as lines of text.
    - Earlier pins change for it, "an exception to keeping earlier cases unedited"; each is named under "Earlier pins this spec edits" below.
23. **A value posted in backticks goes through one helper,** `inCode`: a run of backticks one longer than the longest run in the value, with a space each side when the value begins or ends with a backtick. A value with no backtick is posted as before, byte for byte.
    - Why: measured live. A path holding one backtick ends its code span at that backtick, and the one left over pairs with the opening backtick of a span in the title after it. With two backticks in the path, the text between them is prose, and an at-word in a file name notifies.
    - Twelve sites in `workflows/redline-loop.js` go through it, each run with a value holding one backtick and two (Table E).
    - The thirteenth site is `place` in `scripts/redline-gh.sh`, which writes a moved comment's path line in jq and cannot call the workflow's function. It is not live there, since the line is a paragraph of its own. Task 5 gives it the same rule as a jq function, beside the reader that learns the longer run on a finding line.
    - "Pin the two against each other: the same paths, with no backtick, one, two, and one at each end, give the same span from the workflow's helper and from place's jq function." Task 5 builds that pin.

Build defaults of Task 4 (not asked: each follows from a decision above or from decision 1):

- **A decision's restatement and a drop's reason are free text** (decision 1). The session writes them, so a login it wrote in one is no longer a mention; the owner after it, `decided by: @login`, is the workflow's and still is.
- **A sentence the workflow composes and then carries as a decision's notes** is posted from the parts it was composed of, kept beside the decision and never on it: the autopilot's sentence about a repository rule, and the sentence for a draft dropped with no reason. Its own mention stays live, and a rule's reason inside it is escaped.
- **A free text that begins a paragraph is read as a block from its first line.** This happens to a drop's reason after a restatement of several lines.
- **An earlier reply reposted in a handoff item** has the tabs of its indent written as spaces, as every line laid in an item has. Nothing else of it changes.
- **The outcome of a finding declined under the scope** is the workflow's own words, and is posted as written.
- **The harness's mock gains two knobs,** `scenario.recommendation` and `scenario.prBody`, used by this task's cases alone.

Earlier pins this spec edits (cases from before this spec, in `tests/loop-test.mjs`, whose expected text changes; each by its check's name):

- By decision 22, a backtick outside a code span written `&#96;`:
  - `coverage: the set-aside block escapes & and < and neutralises @ outside code spans, leaves a span as written, and stays one collapsed block, in the review body and the handoff` (lines 3, 4, 5, 6, 9, 10, 11, 12 and 15 of its `escapedLines`; lines 5 and 13 had changed in Task 2 for the line break).
  - ``posted text: `](` escapes the whole text, so a backtick in a link title cannot leave a tag raw``
  - ``posted text: `][` escapes the whole text, so a full reference link cannot take a label's backtick``
  - ``posted text: `://` escapes the whole text, so a bare autolink cannot take a backtick``
  - ``posted text: `www.` escapes the whole text in any case``
  - `posted text: a backslash before a backtick escapes the whole text`
  - `posted text: in a text escaped whole, an @ inside a span gets the joiner's reference too`
  - `posted text: an Already tracked line reads its title and knownAs as one text`
  - `posted text: the closing sentence follows the last finding list, Already tracked, and ends the body`
  - `posted text: round trip 2`, `6`, `7`, `8` and `9` (the posted titles they read back).
  - Two more that Task 2 had already rewritten for the line break: `posted text: a newline escapes the whole text, its span included, and is written as its reference`, and `posted text: a summary with a newline is escaped whole, its span included, and its line break is written as a reference`; and `posted text: round trip 5`.
- By decision 1, a restatement and a drop's reason escaped:
  - `posted text: a decision's line escapes the title and keeps the restatement and the owner as written`, renamed `posted text: a decision's line escapes the title and the restatement and keeps the owner as written`.
  - `stop: a dropped draft is not filed, its mitigation still ships and buys the round, and the reply gives the person's reason`
  - `stop: a dropped draft is listed as overruled by the person, never under Deferred, and the result holds no deferred item`
  - `stop: a dropped draft of a deferral the person chose is not filed, and its reply gives the decision, its commit, then the drop's reason`
  - `stop: a dropped draft of a deferral the person chose is listed and counted as overruled, not as put to them`
  - `end: a dropped draft of a deferral the person chose gives the drop's reason in its late reply and is listed as overruled`
  - `end: a draft dropped at the end is not filed, and its late reply gives the person's reason`
  - `end: a draft dropped at the end is counted and listed as overruled by the person, never as deferred`

Build defaults of Task 5 (not asked: each follows from decisions 12, 13 and 23):

- **Finding lines are read after the body's first heading line.** The summary is the one free text that begins a line of a review body, and it sits before that heading. So a summary that reads as a finding line is never one, even when a moved comment quotes its marker, and a summary that reads `### Not placed inline` hides nothing: the line that ends the lists is the first such line after the first heading.
- **A finding line's own comment is a root comment of the same review,** not of any review on the pull request.
- **The answers marker and the issue lookup read the last line of a body, empty lines after it aside,** and drop a trailing carriage return, as GitHub's line ends leave one.
- **`place` writes a path line by `inCode`'s rule** (`in_code` in its jq), with one difference in the words: a space each side when the path begins with a backtick. A path line never ends with one, since it ends in the line number.
- **The two are pinned through one fixture,** `tests/gh-fixtures/code-spans.json`: four paths (no backtick, one, two, one at each end) and the span each is written as. `tests/gh-test.sh` holds `place` to it and `tests/loop-test.mjs` holds `inCode` to it, and `prior-findings` reads each form back.
- **An earlier fixture is edited:** `tests/gh-fixtures/reviews-18.json`. Its finding with no file had no comment and no marker, which `place` never leaves: the body now ends with the moved block `place` writes for it. No earlier case's expected text changes in `tests/gh-test.sh`.
- **`docs/scripts.md` quotes the script's header,** and is updated with it in the same commit.

Build defaults of Task 6 (not asked: each follows from decision 16 and Table C):

- **The finish prompt's fence** is one backtick longer than the longest run of backticks in the comment, and three at least. A comment whose longest run is two or less keeps the fence of three, so its prompt is as it was.
- **The delimiter lines** around a PR description or a teammate's review body are one longer than the longest line of `<` or of `>` in the text, and three at least. A line counts with spaces around it, and between lone carriage returns. A blockquote's bare `>` or `>>` line changes nothing.
- **One helper, `delimited`,** writes all three texts; `inCode` and the fence share `longestRun`.
- **The harness** reads a comment out of the fence the prompt opens, and its mock gains the knob `scenario.description`.

Build defaults of Task 8 (not asked: each follows from decisions 9, 16, 17 and 18, or from the docs-gate standard):

- **`docs/upgrading.md` gains a section,** "Two Redline versions on one pull request (0.5.2, #88)". It is the Docs entry of the two version files, as in the specs before this one, and it holds what was measured for it: a release before 0.5.2 does not decode the references 0.5.2 writes in a title.
- **Known limits cites this spec by its folder and decision 16** for the GitHub agent's own check, and states the renders that could not be measured as expected.
- **The agent files are unchanged** (decision 9). Their sentence, "a bare `@word` notifies a GitHub account", still holds for the pull request's description, and the docs say that this is where it now matters.
- **Five pins of the documents' statements** go in `tests/loop-test.mjs`, beside the earlier `statements:` cases, and the header comment of the test's section 16 is rewritten, since it still said the shaper's and the person's text is posted as written.

Answered while building Task 9 (2026-11-30, one at a time, @michaelfromtheoutfit). Table A, run again on the code as built, showed one row that leaked, and the sweep showed two differences outside the plan's list, so each was put to the user before it was recorded. The measurements are in `plan.md` under As built, Task 9.

24. **A reposted reply's line breaks are read where it is laid into its item.** A carriage return, alone or before a newline, ends a line there as a newline does, so every later line is indented two spaces. Nothing else in the reply changes.
    - What leaked: an earlier reply on an Earlier rounds line of the handoff (A24) that holds a lone carriage return before a fence left open. GitHub reads the carriage return as a line break, so the fence stood at the start of a line and took the rest of the handoff: the next items, the Commits heading and the commit list.
    - This corrects decision 18, which said a fence in a reposted reply cannot take the rest of the comment. That held behind a newline, and behind a carriage return and a newline. It holds behind a lone carriage return only as built.
    - The class was measured: both places a text is reposted as read, with a text that leaves a fence open behind each kind of line break. As built nothing after a reposted reply is taken, in six forms.
    - The carried description (A12) is left as read. A fence left open in it takes the last line of its own comment, behind any line break, and nothing outside the comment. Known limits says so.
    - Only text posted before 0.5.2, or edited by hand, can hold either: from 0.5.2 the rule closes every fence it keeps and posts no carriage return.
25. **The sweep is recorded twice.** On the same input, six calls before Finish and one result differ by more than the removed sentence, in two scenarios whose earlier finding holds a title as 0.5.2 posts it. The built script decodes that title at intake (decision 18) and the script at `cf9be0c` cannot. In a second sweep, each script reading the title in the form it would itself have posted, those calls and that result are identical. Both are in `plan.md`. The difference is one of the input's form, never of a prompt's wording.
26. **The warning about changed agent files keeps the handoff's function.** The run's result warns with the same list the handoff posts (Table E, E9), so an agent file's path that holds a backtick is written in the longer run there too. The session shows the warning as Markdown, where one backtick each side would break such a path. A path with no backtick is written as before.

Answered at the gate (Task 10, 2026-11-30, @michaelfromtheoutfit).

27. **Standards retrospective: all eleven proposed edits are applied,** in a commit of their own, with the gate green before and after.
    - The person's rider: "No standards line states a count. If a drafted edit holds one, reword it to say what is counted before applying." Six drafts held one and were reworded before anything under `agent-os/standards/` changed: C2, M1, M3, M5, M6 and M7.
    - The list, the classification and each edit as applied are under "Standards retrospective" below.

Shaping defaults (recorded, not asked; shown in the plan and approved with it):

- **Layout of a multi-line text.**
  - Its first line stays on the workflow's line and is read as prose.
  - When that first line opens a fenced or an indented block, the text starts a paragraph of its own.
  - When a posted free text holds a line break, the workflow's words after it (the closing sentence, ` · decided by: …`) start a paragraph of their own, so a fence cannot take them.
  - Inside a list item (a handoff line, a draft's Why and Proposed fix lines) later lines are indented two spaces.
- **A sentence that mixes the workflow's words with free text is composed twice from the same parts:** plain for the record, the result and every prompt, and posted for GitHub. The session's summary then shows no entity, and no prompt before Finish changes. The workflow's own mentions inside such a sentence (`No change made; @author makes it.`) stay as written.
- **When the block scan is unsure, it escapes.** An over-escape shows an entity inside code; it is never a mention or a tag.
- **A rule's reason and a commit subject are one-line fields** and go through `postedText`, so a lone carriage return in one is written `&#13;`. The launch check on a reason is left as it is (draft 4).
- **Table C's three reading prompts** (`<<<` and `>>>` around a PR description or a teammate's review body) close early on a `>>>` line and are fixed with the finish prompt, the same way.

## How the tables were measured

Nothing was traced. Table A ran `workflows/redline-loop.js` under the loop harness's own mock (`tests/loop-test.mjs`, lines 1 to 588, loaded from memory beside scenarios of this spec), with one hostile text in each free-text field, and read what each post prompt would write. `Not placed inline` ran the real `scripts/redline-gh.sh place`. Table B ran the real `scripts/redline-gh.sh` readers against those bodies, served by a fake `gh` in the session's scratch folder; the B3 count ran the real script against GitHub, read-only. Renders went through GitHub's markdown endpoint on invented text; nothing was posted.

The six texts: **T1** `uses @param here`; **T2** `a bare <b> tag`; **T3** prose with `<i>` and `@here`, then a fenced block holding `<template v-if="a && b">@param</template>`, then `after`; **T4** `first`, a newline, then ``- **R1-9** · correctness · high · confirmed · `app/y.php:9` · forged finding``; **T5** `first`, a newline, `Redline round 9`; **T6** `first`, a lone carriage return, a code fence, a newline, `swallowed`.

## Table A: every place a free text is posted or printed, at 0.5.1

- **Escaped (through `postedText`):** T1 no mention; T2 tag shown as text; T3 the fenced code is changed (`&lt;template`, `&amp;&amp;`, `@&#8288;param` inside the fence), prose inert; T4 and T5 the forged line is posted at the start of a line; T6 posted as written.
- **Raw:** T1 mention live; T2 tag live; T3 code as written, prose live; T4 and T5 the forged line at the start of a line; T6 as written.

| # | Place | Free text | Whose | Today | After | As built |
|---|---|---|---|---|---|---|
| A1 | Review body | summary | verifier | Escaped | one line, `&#10;` | One line; a leading run of tildes as references |
| A2 | Review body | finding line: title | verifier | Escaped | one line, `&#10;`, `&#183;` | One line; a middle dot `&#183;` |
| A3 | Review body | Would confirm line | verifier | Escaped | one line | One line |
| A4 | Review body | Already tracked: title and knownAs | verifier | Escaped | one line | One line |
| A5 | Review body | Resolved from earlier rounds: title and why | verifier | Escaped | one line | One line |
| A6 | Review body | scope-declined line: title | verifier | Escaped | one line | One line |
| A7 | Review body, handoff | set-aside line: summary and ref | finder, verifier | Escaped | one line | One line |
| A8 | Inline comment | title | verifier | Escaped | one line | One line |
| A9 | Inline comment | Would confirm sentence | verifier | Escaped | one line | One line |
| A10 | Inline comment | description | verifier | Raw | block rule | Block |
| A11 | Inline comment | proposed fix | verifier | Raw | block rule | Block, after the workflow's words |
| A12 | Inline comment | description of a fallback carry (an earlier body, reposted) | earlier post | Raw | as read (18) | As read |
| A13 | Inline comment, reply, handoff | a repository rule's reason | the person | Raw for T1, T2; a newline is refused at launch, a lone carriage return passes and is posted | one line | One line for T1 and T2; a newline is refused at launch; a lone carriage return is posted `&#13;` |
| A14 | Not placed inline | the whole moved comment, appended by `place` | as above | description and fix raw, in the review body | as its comment; below the heading no reader takes | Block, as its comment; under the heading, where no reader takes a line (B1 to B3) |
| A15 | Reply | commit subject | implementer | Raw | one line | One line for T1 and T2; a lone carriage return is posted `&#13;` |
| A16 | Reply | decline reason | shaper | Raw | block rule | Block |
| A17 | Reply | decision sentence; a dropped draft's reason | the person | Raw | block rule | Block |
| A18 | Reply | not-picked reason (review dial) | the person | Raw (the same line as A17) | block rule | Block; not run apart, pinned by `posted reply: a finding not picked` |
| A19 | Reply in an earlier thread | resolved why; carried knownAs | verifier | Raw | block rule; one line | The why: Block. The knownAs: One line, pinned by `posted reply: the earlier rounds' threads` |
| A20 | Reply, human pass | no change requested: why | shaper | Raw | block rule | Block |
| A21 | Handoff, cap-hit | title on every list by outcome | verifier | Escaped | one line | One line |
| A22 | Handoff, cap-hit | outcome after the title | shaper, the person | Raw | block rule, in the item | Block, in its item |
| A23 | Handoff | Left to: rule reason, autopilot's open recommendation | the person, shaper | Raw | one line; block rule | The reason: One line for T1 and T2. The recommendation: Block, in its item |
| A24 | Handoff | Earlier rounds: an earlier reply, reposted | earlier post | Raw | as read, indented (18) | As read, laid into its item with every line break read (decision 24) |
| A25 | Handoff | Earlier rounds: why and knownAs | verifier | Escaped | one line | One line |
| A26 | Handoff | Commits: subject | implementer | Raw | one line | One line for T1 and T2 |
| A27 | Cap-hit comment | Still open: finding line | verifier | Escaped | one line | One line |
| A28 | Human review summary | none: ids, counts, logins | workflow | no free text | unchanged | Unchanged: no free text |
| A29 | Drafted issue | found, why, fullFix | shaper, resolve | Escaped, so T3's code is changed (#101) | block rule | Found: Block. Why and Proposed fix: Block, in its item |
| A30 | Drafted issue | title | shaper, the person | plain text: a line break is a space, `@` and `<` as written (#95) | unchanged | Plain text, unchanged |
| A31 | Defer to print | the same draft, in the result | shaper, resolve | as A29, A30 | as A29, A30 | As A29 and A30 |
| A32 | PR description | `pr-body.md`, posted from the file by `update` | an agent | not run: the workflow never holds the text | left (drafted issue) | Not run; left (draft 2) |

As built (Task 9), each class as the six texts came out of the workflow, with every body rendered (`plan.md`, As built, Task 9):

- **One line:** T1 no mention; T2 the tag as text; T3 escaped whole, on one line; T4 and T5 no line starts; T6 `&#13;`, and the fence run as references.
- **Block:** T1 no mention; T2 the tag as text; T3 the code as written and the prose inert; T4 and T5 the forged line starts a line of its own text, where no reader takes one (Table B); T6 a newline, and the fence closed.
- **Block, in its item:** the same, with the later lines indented two spaces.
- **As read:** as it was posted, live where the text was posted before 0.5.2 (decision 18).
- **Plain text:** as written; GitHub shows an issue title as plain text.

Rendered at 0.5.1: A10's `@param` links to an account and its `<b>` bolds the rest of the comment and, moved (A14), the rest of the review body. A1 with T6 turns every finding line after the summary into code. A16 with a reason that ends in a fence puts ` · decided by: redline` on the closing fence's line, so the fence never closes; in the handoff (A22) the rest of the comment becomes code. A29 with T3 shows `&lt;template v-if="a &amp;&amp; b">@&#8288;param&lt;/template>` inside the code block.

## Table B: every reader that picks a line out of posted text by its shape

| # | Reader | Reads today | Forged by | Measured at 0.5.1 | After | As built |
|---|---|---|---|---|---|---|
| B1 | `has-review <n> 9` | `Redline round 9` at the start of any line of any review body | summary T5; title T5; a moved description; a fenced block in a moved description | exit 0 in all four; an inline description, not moved, holds | the first line of a review body | exit 1 in all six: the four forged, and two moved |
| B2 | `last-round` | the same | the same | 9 where 1 is right | the first line of a review body | 1 in all six |
| B3 | `prior-findings`, finding lines | any finding-shaped line of a Redline review body | the same four, with T4 | R1-9 read as a finding in all four; with T4 in a title, R1-1's title reads back as `first` | lines above `### Not placed inline`, each only with its own comment or marker (13) | R1-1 alone in all five; with T4 in the title, R1-1's title reads back whole |
| B4 | `prior-findings`, the title's tail | the workflow's suffixes at the end of a finding line | a title that ends ` · first reported as R1-1` | R1-1, fixed, reads as carried to R2-1 | `&#183;` in the title (14) | R1-1 stays fixed; R2-1 is read with its title as posted (`&#183;`) |
| B5 | `prior-findings`, disposition | the first words of the reply | a decision sentence opening `not changed in this round.` or `fixed in ` | read as `not-changed` and `fixed` | left to #82 (15) | unchanged: `not-changed` and `fixed` (left to #82) |
| B6 | `prior-findings`: review, round, root comment, replies, `carried_to` | the start of a body (jq's `^` matches only there) | a marker and a header in the middle of a handoff | holds | unchanged | holds |
| B7 | `last-human-review` | `Redline human review 9` at the start of any line of any inline or issue comment | a description; a decline reason | 9 where 0 is right | the first line of a comment, the fourth of one that opens with a marker | 0 in both |
| B8 | `human-review`, the answers marker | the first `<!-- redline:answers … -->` anywhere in a reply | a decision sentence holding the marker | comment 900, answered, reported open; 905 hidden | the last line of a reply | 905 is open, with the forged marker and without |
| B9 | `human-review`: Redline review, Redline reply, an answered body | the start of a body | a header in the middle of a handoff | holds | unchanged | holds |
| B10 | `defer`, the lookup of a filed issue | any line of any issue body equal to the draft's last line | `found` of R1-1 holding a newline and R1-2's last line | R1-2 recorded as #301, no issue opened | the last non-blank line of an issue body | R1-2's issue is opened: a list call, then a create |
| B11 | `defer`, the draft's own last line and title line | the draft file | none found | holds | unchanged | holds |
| B12 | `place`, the id of a moved comment | the leading `**R1-2**` of a comment body | a line opening `**R9-9**` | holds | unchanged | holds |
| B13 | a lone carriage return, every line reader | lines | a carriage return then `Redline round 9` | holds as the script reads it; GitHub renders one as a line break; how it stores one was not measured | no free text posts one | holds; the summary posts `&#13;` |
| B14 | the GitHub agent's own reads | `pr-comments` output; the finish prompt's fence | a line in the checked shape; a fence in the content | not runnable; the fence closes at character 665 of 743 | the fence fixed (Table C); the checks left (16) | the fence closes at the content's last character (754 of 754); the checks left (draft 1) |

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

## Table D: every place GitHub renders code or a formula instead of showing it

Measured while building Task 3 (2026-11-30), for decision 20. Each construct holds `<b>x</b> @param`. It was rendered as written, and as the rule as built posts it when it is an inline comment's description. "Live" is a tag GitHub renders or a mention it links.

| # | Construct | As written, GitHub renders | Live as written | As posted, GitHub renders | Live as posted | Posted |
|---|---|---|---|---|---|---|
| D1 | a fence, info string math | a formula | mention | code | nothing | changed |
| D2 | a tilde fence, info string math | a formula | mention | code | nothing | changed |
| D3 | a fence, info string " math extra" (math is the first word) | a formula | mention | code | nothing | changed |
| D4 | a math fence under a list item | a formula | mention | a formula | nothing | changed |
| D5 | a math fence in a blockquote | a formula | mention | text | nothing | changed |
| D6 | a fence, info string MATH | code | nothing | code | nothing | changed |
| D7 | a fence, info string Math | code | nothing | code | nothing | changed |
| D8 | a fence, info string math,x | code | nothing | code | nothing | as written |
| D9 | a fence, info string {math} | code | nothing | code | nothing | as written |
| D10 | a fence, info string "latex math" (math is the second word) | code | nothing | code | nothing | as written |
| D10a | a fence, info string &#109;ath (the m written as a character reference) | a formula | mention | code | nothing | changed |
| D10b | a fence, info string math&#32;x (a space written as a character reference) | a formula | mention | code | nothing | changed |
| D10c | a fence, info string a tab, math, a tab, x | a formula | mention | code | nothing | changed |
| D10d | a fence, info string math, a form feed, x | code | nothing | code | nothing | as written |
| D11 | a fence, info string mermaid | a mermaid frame | nothing | a mermaid frame | nothing | as written |
| D12 | a fence, info string geojson | a geojson frame | nothing | a geojson frame | nothing | as written |
| D13 | a fence, info string topojson | a topojson frame | nothing | a topojson frame | nothing | as written |
| D14 | a fence, info string stl | a stl frame | nothing | a stl frame | nothing | as written |
| D15 | a fence, info string suggestion | code | nothing | code | nothing | as written |
| D16 | a fence, info string tex | code | nothing | code | nothing | as written |
| D17 | a fence, info string latex | code | nothing | code | nothing | as written |
| D18 | a fence, info string katex | code | nothing | code | nothing | as written |
| D19 | a fence, info string html | code | nothing | code | nothing | as written |
| D20 | a fence, info string markdown | code | nothing | code | nothing | as written |
| D21 | a fence, info string svg | code | nothing | code | nothing | as written |
| D22 | a fence, info string csv | code | nothing | code | nothing | as written |
| D23 | a fence, info string diff | code | nothing | code | nothing | as written |
| D24 | a fence, info string plantuml | code | nothing | code | nothing | as written |
| D25 | a fence, no info string | code | nothing | code | nothing | as written |
| D26 | a $$ block over three lines | text | `<b>` and mention | a formula | nothing | changed |
| D27 | a $$ block on one line | text | `<b>` and mention | a formula | nothing | changed |
| D28 | inline dollars | text | `<b>` and mention | a formula | nothing | changed |
| D29 | a code span between dollar signs | a formula | mention | code | nothing | changed |
| D30 | a two-backtick span between dollar signs | a formula | mention | code | nothing | changed |
| D31 | a code span after a dollar sign, no closing dollar | code | nothing | code | nothing | changed |
| D32 | a code span with spaces inside the dollar signs | code | nothing | code | nothing | as written |
| D33 | inline dollars around prose and a code span | code | nothing | code | nothing | as written |
| D34 | a $$ block holding a code span line | code | nothing | code | nothing | as written |
| D35 | a code span holding dollar signs | code | nothing | code | nothing | as written |
| D36 | a code span holding a colour | code | nothing | code | nothing | as written |
| D37 | an indented block holding a math fence | code | nothing | code | nothing | as written |
| D38 | a fence holding a math fence | code | nothing | code | nothing | as written |
| D39 | backslash parentheses and brackets | text | `<b>` and mention | text | nothing | changed |

The rows the rule changes, as written and as posted:

- **D1**
  - in: ````"```math\n<b>x</b> @param\n```"````
  - posted: ````"```&#8288;math\n<b>x</b> @param\n```"````
- **D2**
  - in: `"~~~math\n<b>x</b> @param\n~~~"`
  - posted: `"~~~&#8288;math\n<b>x</b> @param\n~~~"`
- **D3**
  - in: ````"``` math extra\n<b>x</b> @param\n```"````
  - posted: ````"``` &#8288;math extra\n<b>x</b> @param\n```"````
- **D4**
  - in: ````"- item\n  ```math\n  <b>x</b> @param\n  ```"````
  - posted: ````"> - item\n>   ```math\n>   &lt;b>x&lt;/b> @&#8288;param\n>   ```\n>"````
- **D5**
  - in: ````"> ```math\n> <b>x</b> @param\n> ```"````
  - posted: `"> &#96;&#96;&#96;math\n> &lt;b>x&lt;/b> @&#8288;param\n> &#96;&#96;&#96;"`
- **D6**
  - in: ````"```MATH\n<b>x</b> @param\n```"````
  - posted: ````"```&#8288;MATH\n<b>x</b> @param\n```"````
- **D7**
  - in: ````"```Math\n<b>x</b> @param\n```"````
  - posted: ````"```&#8288;Math\n<b>x</b> @param\n```"````
- **D10a**
  - in: ````"```&#109;ath\n<b>x</b> @param\n```"````
  - posted: ````"```&#8288;&#109;ath\n<b>x</b> @param\n```"````
- **D10b**
  - in: ````"```math&#32;x\n<b>x</b> @param\n```"````
  - posted: ````"```&#8288;math&#32;x\n<b>x</b> @param\n```"````
- **D10c**
  - in: ````"```\tmath\tx\n<b>x</b> @param\n```"````
  - posted: ````"```\t&#8288;math\tx\n<b>x</b> @param\n```"````
- **D26**
  - in: `"$$\n<b>x</b> @param\n$$"`
  - posted: `"$$\n&lt;b>x&lt;/b> @&#8288;param\n$$"`
- **D27**
  - in: `"$$<b>x</b> @param$$"`
  - posted: `"$$&lt;b>x&lt;/b> @&#8288;param$$"`
- **D28**
  - in: `"see $<b>x</b> @param$ here"`
  - posted: `"see $&lt;b>x&lt;/b> @&#8288;param$ here"`
- **D29**
  - in: ``"see $`<b>x</b> @param`$ here"``
  - posted: ``"see $&#8288;`<b>x</b> @param`$ here"``
- **D30**
  - in: ```"see $``<b>x</b> @param``$ here"```
  - posted: ```"see $&#8288;``<b>x</b> @param``$ here"```
- **D31**
  - in: ``"see $`<b>x</b> @param` here"``
  - posted: ``"see $&#8288;`<b>x</b> @param` here"``
- **D39**
  - in: `"see \\(<b>x</b> @param\\) and \\[<b>x</b> @param\\]"`
  - posted: `"see \\(&lt;b>x&lt;/b> @&#8288;param\\) and \\[&lt;b>x&lt;/b> @&#8288;param\\]"`

How GitHub pairs the dollar form was measured apart (the plan's As built, Task 3, "The dollar form"). It needs a `$` directly before a code span's opening and a `$` directly after the closing of that span or of a later one on the same rendered line. It reaches across bold, and never across a line break, a list item or a paragraph. The joiner's reference between the `$` and the backtick ends it; a `$` written as `&#36;` does not.

## Table E: every site where the workflow posts a value in backticks

Measured while building Task 4 (2026-11-30), for decision 23. Each site was run through the workflow under the loop harness's mock, with a value holding one backtick (`app/a` then a backtick then `b.php`) and one holding two backticks around an at-word and a tag, and the posted text was rendered. "One code span" says GitHub shows the whole value as code, as written, and that a code span after it on the line is still code.

| # | Site | The value | With one backtick | With two |
|---|---|---|---|---|
| E1 | the finding line (`findingLine`) | a finding's file and line | one code span, nothing live | one code span, nothing live |
| E2 | a line declined under the scope (`scopedLine`) | a finding's file and line | one code span, nothing live | one code span, nothing live |
| E3 | a set-aside line (`personLine`) | a candidate's file and line | one code span, nothing live | one code span, nothing live |
| E4 | the note of a set-aside line collapsed into another (`setAsideBlock`) | a candidate's file and line | one code span, nothing live | one code span, nothing live |
| E5 | the header of a reply posted as an issue comment (`bodyHeader`) | a finding's file and line | one code span, nothing live | one code span, nothing live |
| E6 | a drafted issue's Where line (`issueDraft`) | a finding's file and line | one code span, nothing live | one code span, nothing live |
| E7 | where a deferred item went, in a reply, a handoff line and the human summary (`deferredTo`) | the draft's path | the workflow's own value, which no input reaches: posted as before, one code span | the same |
| E8 | where a deferred item went, closing a decision (`deferredSentence`) | the draft's path | the workflow's own value, which no input reaches: posted as before, one code span | the same |
| E9 | the handoff's changed agent files (`agentList`) | an agent file's path | one code span, nothing live | one code span, nothing live |
| E10 | the handoff's redraft of the PR description (`handoffComment`) | the redraft's path | one code span, nothing live | one code span, nothing live |
| E11 | the handoff's Rounds line (`handoffComment`) | a round's spec folder | the workflow's own value, which no input reaches: posted as before, one code span | the same |
| E12 | the handoff's Declined by Redline sentence (`handoffComment`) | the command, and the login example | one code span, nothing live | a login holds no backtick on GitHub: run with one only |
| E13 | a moved comment's path line (`place` in `scripts/redline-gh.sh`) | a comment's path and line | written in jq by the same rule (`in_code`, Task 5): the span `tests/gh-fixtures/code-spans.json` gives, which `inCode` is held to as well | the same |

At 0.5.1 the same values were live on a finding line and on a set-aside line, and not live where the value has a paragraph or a list item to itself (the plan's As built, Task 4, "A value that holds a backtick").

## Evidence

All renders used `gh api markdown -f mode=gfm -f context=fromtheoutfit/redline`, on invented text, before planning (2026-11-29 and 30). Nothing was posted and nobody was notified. `[U+2060]` in an output stands for the word joiner GitHub decodes `&#8288;` into; no file of this spec holds the character.

### What the renders show

- **Fences GitHub reads as code:** three or more backticks or tildes, indented up to three spaces, closed by the same character at the same length or longer with only spaces after; inside a list item or a blockquote too; a fence interrupts a paragraph. An unclosed fence runs to the end of the body, or of its list item. A closing fence that is shorter, indented four, of the other character or followed by text does not close.
- **Not a fence:**
  - a backtick fence whose info string holds a backtick: its content is live;
  - four spaces of indent after a paragraph line: a lazy line, and the fence runs pair as an inline span;
  - a tab or four spaces after a blank line with no list open: an indented block, which shows the fence literally.
- **A fence the scan cannot place:** indented four or more, or by a tab, under a list item, where GitHub reads a fence.
- **Indented blocks:**
  - code after a blank line, at the start of the text, after a heading, a closed fence or a table;
  - live, not code: right after a paragraph line; after a list item and one or two blank lines; after a footnote definition and a blank line.
- **Code spans:**
  - a backtick opened on one line of a paragraph pairs with the first on the next, so pairing line by line leaks;
  - a list item, a heading or a blockquote line ends the pairing;
  - a table row splits its cells before spans pair, so a span never crosses a `|` there; with no delimiter row there is no table and the span holds;
  - when every line pairs its own runs, each line's spans hold.
- **Line endings:** GitHub reads `\r\n` and a lone `\r` as line breaks.
- **`&#10;` and `&#13;`:** decoded after the blocks are read, so no fence opens and no list starts; shown as a space; shown literally inside a code span; two in a row start no paragraph.
- **`&#183;`** shows as the dot, and the tail reader no longer strips the title's words.
- **A line start written as a character reference** (`&#82;edline`, `&#45; **R1-9**`) renders as written, but cannot be used inside code, which is why it is not the mechanism.
- **Every line indented one space** renders the same, fenced code included, except an indented block, which gains a space. Not chosen (answer 12).
- **Layout:**
  - later lines indented two spaces stay inside a list item: a fenced block, an indented block (two more) and an unclosed fence included;
  - at column 0 an unclosed fence takes the rest of the comment;
  - a reply's owner in a paragraph of its own after a fence stays live.
- **Placeholders:** `<pr>`, `<N>` and the like outside code vanish from the rendered comment today, and show as written once `<` is escaped.
- **Cost seen:** `<https://example.com/a>` escaped renders a link whose href ends `%3E`.

### This repository's run records

Counted over `agent-os/specs/*/redline/` on 2026-11-29: 117 reviews, 462 findings, 458 replies, 16 drafts.

- A line break in 3 summaries, 0 titles, 0 set-aside refs or summaries, 100 descriptions, 9 proposed fixes, 0 replies and 1 draft field.
- No fenced block and no indented block in any of them.
- 59 tag-like texts outside code spans in descriptions and proposed fixes (`<id>` 9, `<n>` 8, `<sha>` 7, `<plugin>` 4, `<reason>` 3 and others), and 5 bare `@word`s (`@author` 3, `@config`, `@login`).

### The finding line and its own comment (answer 13)

`scripts/redline-gh.sh prior-findings` as it stands, run read-only against 15 pull requests of this repository on 2026-11-30, with each review body searched for the marker of every finding that has no inline comment:

| PR | Finding lines | With an inline comment | With a marker | Neither |
|---|---|---|---|---|
| #137 | 24 | 23 | 1 | 0 |
| #127 | 31 | 29 | 2 | 0 |
| #120 | 15 | 15 | 0 | 0 |
| #114 | 23 | 20 | 3 | 0 |
| #112 | 26 | 25 | 1 | 0 |
| #108 | 30 | 28 | 2 | 0 |
| #103 | 31 | 29 | 2 | 0 |
| #97 | 44 | 31 | 13 | 0 |
| #94 | 99 | 16 | 83 | 0 |
| #89 | 4 | 4 | 0 | 0 |
| #86 | 12 | 12 | 0 | 0 |
| #80 | 17 | 17 | 0 | 0 |
| #65 | 5 | 5 | 0 | 0 |
| #54 | 13 | 13 | 0 | 0 |
| #34 | 9 | 9 | 0 | 0 |

### The planned rule over a corpus

A scratch copy of the rule as the plan describes it, run over 30 block texts and 6 one-line texts, each posted form rendered inside the body it will sit in (an inline comment, a `Proposed fix:` line, or a drafted issue's list item). Each block text holds the sentinel line `<b>x</b> @param`. The check: no tag and no mention is live anywhere in the render, the workflow's line after the text is still a paragraph of its own, and the sentinel is shown as expected. All 36 hold. The corpus is run again on the function as built (plan Task 3).

- **prose, a fence, prose**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"<i>y</i> @here\n\n```html\n<b>x</b> @param\n```\n\n<i>y</i> @here"````
  - posted: ````"&lt;i>y&lt;/i> @&#8288;here\n\n```html\n<b>x</b> @param\n```\n\n&lt;i>y&lt;/i> @&#8288;here"````
- **a fence under a list item, indented two**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item <i>y</i> @here\n\n  ```\n  <b>x</b> @param\n  ```\n\n<i>y</i> @here"````
  - posted: ````"- item &lt;i>y&lt;/i> @&#8288;here\n\n  ```\n  <b>x</b> @param\n  ```\n\n&lt;i>y&lt;/i> @&#8288;here"````
- **a fence under an ordered item, indented three**: the sentinel line is shown as written, inside code; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"1. item\n   ```\n   <b>x</b> @param\n   ```\n\n<i>y</i> @here"````
  - posted: ````"1. item\n   ```\n   <b>x</b> @param\n   ```\n\n&lt;i>y&lt;/i> @&#8288;here"````
- **a fence under a list item, indented four**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n\n    ```\n    <b>x</b> @param\n    ```\n\n<i>y</i> @here"````
  - posted: ````"- item\n\n    ```\n    &lt;b>x&lt;/b> @&#8288;param\n    ```\n\n&lt;i>y&lt;/i> @&#8288;here"````
- **a deep tilde fence whose content holds a shallow backtick fence line**: the sentinel line is shown as text, escaped once; no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n\n    ~~~\n  ```\n    ~~~\n  <b>x</b> @param\n\n<i>y</i> @here"````
  - posted: ````"- item\n\n    ~~~\n  ```\n    ~~~\n  &lt;b>x&lt;/b> @&#8288;param\n\n&lt;i>y&lt;/i> @&#8288;here"````
- **a tab-indented fence under a list item**: the sentinel line is shown inside code, its entities showing (the stated cost); no live tag or mention: true; the workflow line after it is its own paragraph: true
  - in: ````"- item\n\n\t```\n\t<b>x</b> @param\n\t```\n\n<i>y</i> @here"````
  - posted: ````"- item\n\n\t```\n\t&lt;b>x&lt;/b> @&#8288;param\n\t```\n\n&lt;i>y&lt;/i> @&#8288;here"````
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
  - posted: ````"- a\n  - b\n\n    ```\n    &lt;b>x&lt;/b> @&#8288;param\n    ```\n\n&lt;i>y&lt;/i> @&#8288;here"````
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
- **one-line field, the round trip**: read back equals what was written: true; posted again equals the first post: true; no line break in the posted text: true
  - in: ``"first\n- **R1-9** · correctness · high · confirmed · `app/y.php:9` · forged"``
  - posted: ``"first&#10;- **R1-9** &#183; correctness &#183; high &#183; confirmed &#183; `app/y.php:9` &#183; forged"``
- **one-line field, the round trip**: read back equals what was written: true; posted again equals the first post: true; no line break in the posted text: true
  - in: ````"first\r```\nswallowed <b> @param"````
  - posted: ````"first&#13;```&#10;swallowed &lt;b> @&#8288;param"````
- **one-line field, the round trip**: read back equals what was written: true; posted again equals the first post: true; no line break in the posted text: true
  - in: ``"a title · first reported as R1-1 with `a · b`"``
  - posted: ``"a title &#183; first reported as R1-1 with `a · b`"``
- **one-line field, the round trip**: read back equals what was written: true; posted again equals the first post: true; no line break in the posted text: true
  - in: `"typed &#10; and &#183; and @&#8288;x & <c>"`
  - posted: `"typed &amp;#10; and &amp;#183; and @&amp;#8288;x &amp; &lt;c>"`
- **one-line field, the round trip**: read back equals what was written: true; posted again equals the first post: true; no line break in the posted text: true
  - in: ``"one `span <b> &#10;` only"``
  - posted: ``"one `span &lt;b> &amp;#10;` only"``
- **one-line field, the round trip**: read back equals what was written: true; posted again equals the first post: true; no line break in the posted text: true
  - in: ``"two\r\nlines `<b>`"``
  - posted: ``"two&#13;&#10;lines `&lt;b>`"``

### Every render

#### What is posted today (0.5.1), as GitHub shows it

- **inline comment as posted today (description and proposed fix raw)**
  - in: ````"**R1-1** · correctness · low · confirmed\n\n**title R1-1**\n\nuses @param and a bare <b> tag, see:\n\n```html\n<template v-if=\"a && b\">@param</template>\n```\n\nafter\n\nProposed fix: Bind @click with <b> off"````
  - out: `<p><strong>R1-1</strong> · correctness · low · confirmed</p>\n<p><strong>title R1-1</strong></p>\n<p>uses <a href="https://github.com/PARAM">@PARAM</a> and a bare <b> tag, see:</b></p><b>\n<div><pre><span>&lt;</span><span>template</span> <span>v-if</span>="<span>a &amp;&amp; b</span>"<span>&gt;</span>@param<span>&lt;/</span><span>template</span><span>&gt;</span></pre></div>\n<p>after</p>\n<p>Proposed fix: Bind <a href="https://github.com/click">@click</a> with <b> off</b></p></b>`
- **the same comment moved under Not placed inline, the tail of the review body, with a line after it**
  - in: ````"### Not placed inline\n\nThe file is not in this pull request:\n\n<!-- redline:R1-1 -->\n`app/x.php:1`\n\n**R1-1** · correctness · low · confirmed\n\n**title R1-1**\n\nuses @param and a bare <b> tag, see:\n\n```html\n<template v-if=\"a && b\">@param</template>\n```\n\nafter\n\nProposed fix: Bind @click with <b> off\n\n<!-- redline:R1-2 -->\n`app/y.php:2`\n\n**R1-2** · nit · low · confirmed\n\n**a second moved comment**\n\nits description"````
  - out: `<h3>Not placed inline</h3>\n<p>The file is not in this pull request:</p>\n\n<p><code>app/x.php:1</code></p>\n<p><strong>R1-1</strong> · correctness · low · confirmed</p>\n<p><strong>title R1-1</strong></p>\n<p>uses <a href="https://github.com/PARAM">@PARAM</a> and a bare <b> tag, see:</b></p><b>\n<div><pre><span>&lt;</span><span>template</span> <span>v-if</span>="<span>a &amp;&amp; b</span>"<span>&gt;</span>@param<span>&lt;/</span><span>template</span><span>&gt;</span></pre></div>\n<p>after</p>\n<p>Proposed fix: Bind <a href="https://github.com/click">@click</a> with <b> off</b></p><b>\n\n<p><code>app/y.php:2</code></p>\n<p><strong>R1-2</strong> · nit · low · confirmed</p>\n<p><strong>a second moved comment</strong></p>\n<p>its description</p></b></b>`
- **a review body whose summary holds a lone CR then a fence**
  - in: ````"Redline round 1\n\nReviewed the whole pull request.\n\nfirst\r```\nswallowed\n\n### Correctness (1)\n\n- **R1-1** · correctness · low · confirmed · `app/x.php:1` · a title\n\nEach item has an inline comment."````
  - out: ``<p>Redline round 1</p>\n<p>Reviewed the whole pull request.</p>\n<p>first</p>\n<pre><code>swallowed\n\n### Correctness (1)\n\n- **R1-1** · correctness · low · confirmed · `app/x.php:1` · a title\n\nEach item has an inline comment.\n</code></pre>``
- **a reply whose reason ends in a fence, before the owner**
  - in: ````"Redline round 1: declined: The guard is already there:\n\n```php\nif ($a < $b) { return; }\n``` · decided by: redline"````
  - out: ````<p>Redline round 1: declined: The guard is already there:</p>\n<div><pre><span>if</span> (<span><span>$</span>a</span> &lt; <span><span>$</span>b</span>) { <span>return</span>; }\n``` · decided by: redline</pre></div>````
- **a handoff list line whose reason holds a fence, then the next line**
  - in: ````"### Declined by Redline (1)\n\n- **R1-1** title R1-1: declined: The guard is already there:\n\n```php\nif ($a < $b) { return; }\n``` · decided by: redline\n- **R1-2** next item: declined: no · decided by: redline\n\n### Commits\n\n- abc one"````
  - out: ````<h3>Declined by Redline (1)</h3>\n<ul>\n<li><strong>R1-1</strong> title R1-1: declined: The guard is already there:</li>\n</ul>\n<div><pre><span>if</span> (<span><span>$</span>a</span> &lt; <span><span>$</span>b</span>) { <span>return</span>; }\n``` · decided by: redline\n- **<span>R1</span>-<span>2</span>** next item: declined: no · decided by: redline\n\n<span>### Commits</span>\n\n- abc one</pre></div>````
- **a drafted issue body as filed today, found holding a fence**
  - in: ````"see &lt;i>this&lt;/i> and @&#8288;here:\n\n```html\n&lt;template v-if=\"a &amp;&amp; b\">@&#8288;param&lt;/template>\n```\n\nafter\n\n- **Where:** `app/x.php:1`"````
  - out: `<p>see &lt;i&gt;this&lt;/i&gt; and @[U+2060]here:</p>\n<div><pre>&amp;lt;template v-if="a &amp;amp;&amp;amp; b"<span>&gt;</span>@&amp;#8288;param&amp;lt;/template<span>&gt;</span></pre></div>\n<p>after</p>\n<ul>\n<li><strong>Where:</strong> <code>app/x.php:1</code></li>\n</ul>`

#### Placeholders and tags in prose

- **placeholders written outside code, as posted today**
  - in: `"Run /redline:redline-revise <pr> round <N> after the <summary> line; see <https://example.com/a> and R<n>-<k>."`
  - out: `<p>Run /redline:redline-revise  round  after the </p><summary> line; see <a href="https://example.com/a">https://example.com/a</a> and R-.<p></p></summary>`
- **the same with & and < escaped**
  - in: `"Run /redline:redline-revise &lt;pr> round &lt;N> after the &lt;summary> line; see &lt;https://example.com/a> and R&lt;n>-&lt;k>."`
  - out: `<p>Run /redline:redline-revise &lt;pr&gt; round &lt;N&gt; after the &lt;summary&gt; line; see &lt;<a href="https://example.com/a%3E">https://example.com/a&gt;</a> and R&lt;n&gt;-&lt;k&gt;.</p>`
- **only @ neutralised: a comment tag and a details tag in a description, then the workflow lines**
  - in: `"The guard is gone <!-- see below\n\nProposed fix: put it back\n\nThis one is left to @octocat: repository rule billing (reason)."`
  - out: `<p>The guard is gone &lt;!-- see below</p>\n<p>Proposed fix: put it back</p>\n<p>This one is left to <a href="https://github.com/octocat">@octocat</a>: repository rule billing (reason).</p>`

#### Fences and indented blocks

- **backtick fence**
  - in: ````"p\n\n```\n<b>x</b> @param\n```\n\n<i>y</i>"````
  - out: `<p>p</p>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p><i>y</i></p>`
- **tilde fence**
  - in: `"p\n\n~~~\n<b>x</b> @param\n~~~\n\n<i>y</i>"`
  - out: `<p>p</p>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p><i>y</i></p>`
- **four backticks holding a three-backtick line**
  - in: `````"p\n\n````\n```\n<b>x</b> @param\n```\n````\n\n<i>y</i>"`````
  - out: ````<p>p</p>\n<pre><code>```\n&lt;b&gt;x&lt;/b&gt; @param\n```\n</code></pre>\n<p><i>y</i></p>````
- **opening fence indented 1**
  - in: ````"p\n\n ```\n <b>x</b> @param\n ```\n\n<i>y</i>"````
  - out: `<p>p</p>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p><i>y</i></p>`
- **opening fence indented 3**
  - in: ````"p\n\n   ```\n   <b>x</b> @param\n   ```\n\n<i>y</i>"````
  - out: `<p>p</p>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p><i>y</i></p>`
- **fence indented 4 after a paragraph line**
  - in: ````"p\n    ```\n    <b>x</b> @param\n    ```\n\n<i>y</i>"````
  - out: `<p>p<br>\n<code>&lt;b&gt;x&lt;/b&gt; @param</code></p>\n<p><i>y</i></p>`
- **fence indented 4 after a blank line**
  - in: ````"p\n\n    ```\n    <b>x</b> @param\n    ```\n\n<i>y</i>"````
  - out: ````<p>p</p>\n<pre><code>```\n&lt;b&gt;x&lt;/b&gt; @param\n```\n</code></pre>\n<p><i>y</i></p>````
- **closing fence shorter than the opening**
  - in: `````"p\n\n````\n<b>x</b> @param\n```\n\n<i>y</i>"`````
  - out: ````<p>p</p>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n```\n\n&lt;i&gt;y&lt;/i&gt;\n</code></pre>````
- **backtick fence with a backtick in its info string**
  - in: ````"p\n\n``` a`b\n<b>x</b> @param\n```\n\n<i>y</i>"````
  - out: ````<p>p</p>\n<p>``` a`b<br>\n<b>x</b> <a href="https://github.com/PARAM">@PARAM</a></p>\n<pre><code>\n&lt;i&gt;y&lt;/i&gt;\n</code></pre>````
- **unclosed fence**
  - in: ````"p\n\n```\n<b>x</b> @param\n\n<i>y</i>"````
  - out: `<p>p</p>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n\n&lt;i&gt;y&lt;/i&gt;\n</code></pre>`
- **fence interrupting a paragraph**
  - in: ````"p\n```\n<b>x</b> @param\n```\n<i>y</i>"````
  - out: `<p>p</p>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p><i>y</i></p>`
- **fence inside a list item, indented 2**
  - in: ````"- item\n\n  ```\n  <b>x</b> @param\n  ```\n\n<i>y</i>"````
  - out: `<ul>\n<li>\n<p>item</p>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n</li>\n</ul>\n<p><i>y</i></p>`
- **fence inside a list item, indented 4**
  - in: ````"- item\n\n    ```\n    <b>x</b> @param\n    ```\n\n<i>y</i>"````
  - out: `<ul>\n<li>\n<p>item</p>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n</li>\n</ul>\n<p><i>y</i></p>`
- **fence inside an ordered item, indented 3**
  - in: ````"1. item\n   ```\n   <b>x</b> @param\n   ```\n\n<i>y</i>"````
  - out: `<ol>\n<li>item\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n</li>\n</ol>\n<p><i>y</i></p>`
- **fence in a blockquote**
  - in: ````"> q\n> ```\n> <b>x</b> @param\n> ```\n\n<i>y</i>"````
  - out: `<blockquote>\n<p>q</p>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n</blockquote>\n<p><i>y</i></p>`
- **tilde fence with a backtick in its info string**
  - in: ``"p\n\n~~~ a`b\n<b>x</b> @param\n~~~\n\n<i>y</i>"``
  - out: ``<p>p</p>\n<pre lang="a`b"><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p><i>y</i></p>``
- **closing fence indented 4**
  - in: ````"p\n\n```\n<b>x</b> @param\n    ```\n<i>y</i>\n```\n\nz"````
  - out: ````<p>p</p>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n    ```\n&lt;i&gt;y&lt;/i&gt;\n</code></pre>\n<p>z</p>````
- **fence indented with a tab**
  - in: ````"p\n\n\t```\n\t<b>x</b> @param\n\t```\n\n<i>y</i>"````
  - out: ````<p>p</p>\n<pre><code>```\n&lt;b&gt;x&lt;/b&gt; @param\n```\n</code></pre>\n<p><i>y</i></p>````
- **closing fence with trailing spaces**
  - in: ````"p\n\n```\n<b>x</b> @param\n```   \n\n<i>y</i>"````
  - out: `<p>p</p>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p><i>y</i></p>`
- **tilde fence closed by backticks**
  - in: ````"p\n\n~~~\n<b>x</b> @param\n```\n\n<i>y</i>"````
  - out: ````<p>p</p>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n```\n\n&lt;i&gt;y&lt;/i&gt;\n</code></pre>````
- **two backticks at line start**
  - in: ```"p\n\n``\n<b>x</b> @param\n``\n\n<i>y</i>"```
  - out: `<p>p</p>\n<p><code>&lt;b&gt;x&lt;/b&gt; @param</code></p>\n<p><i>y</i></p>`
- **fence with CRLF line endings**
  - in: ````"p\r\n\r\n```\r\n<b>x</b> @param\r\n```\r\n\r\n<i>y</i>"````
  - out: `<p>p</p>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p><i>y</i></p>`
- **fence with lone CR line endings**
  - in: ````"p\r\r```\r<b>x</b> @param\r```\r\r<i>y</i>"````
  - out: `<p>p</p>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p><i>y</i></p>`
- **indented 4 after a blank line**
  - in: `"p\n\n    <b>x</b> @param\n\n<i>y</i>"`
  - out: `<p>p</p>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p><i>y</i></p>`
- **indented 4 right after a paragraph line**
  - in: `"p\n    <b>x</b> @param\n\n<i>y</i>"`
  - out: `<p>p<br>\n<b>x</b> <a href="https://github.com/PARAM">@PARAM</a></p>\n<p><i>y</i></p>`
- **indented 4 after a list item and a blank line**
  - in: `"- item\n\n    <b>x</b> @param\n\n<i>y</i>"`
  - out: `<ul>\n<li>\n<p>item</p>\n<p><b>x</b> <a href="https://github.com/PARAM">@PARAM</a></p>\n</li>\n</ul>\n<p><i>y</i></p>`
- **indented 4 after a list item, a lazy line and a blank line**
  - in: `"- item\nlazy\n\n    <b>x</b> @param\n\n<i>y</i>"`
  - out: `<ul>\n<li>\n<p>item<br>\nlazy</p>\n<p><b>x</b> <a href="https://github.com/PARAM">@PARAM</a></p>\n</li>\n</ul>\n<p><i>y</i></p>`
- **indented 7 under an ordered item**
  - in: `"1. item\n\n       <b>x</b> @param\n\n<i>y</i>"`
  - out: `<ol>\n<li>\n<p>item</p>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n</li>\n</ol>\n<p><i>y</i></p>`
- **tab indent after a blank line**
  - in: `"p\n\n\t<b>x</b> @param\n\n<i>y</i>"`
  - out: `<p>p</p>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p><i>y</i></p>`
- **indented 4 at the very start of the text**
  - in: `"    <b>x</b> @param\n\n<i>y</i>"`
  - out: `<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p><i>y</i></p>`
- **indented 4 after a blockquote and a blank line**
  - in: `"> q\n\n    <b>x</b> @param\n\n<i>y</i>"`
  - out: `<blockquote>\n<p>q</p>\n</blockquote>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p><i>y</i></p>`
- **indented 4 right after a heading**
  - in: `"# h\n    <b>x</b> @param\n\n<i>y</i>"`
  - out: `<h1>h</h1>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p><i>y</i></p>`
- **indented 4 right after a closed fence**
  - in: ````"```\nc\n```\n    <b>x</b> @param\n\n<i>y</i>"````
  - out: `<pre><code>c\n</code></pre>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p><i>y</i></p>`
- **indented 4 after a list, then a column-0 paragraph, then a blank line**
  - in: `"- item\n\npara\n\n    <b>x</b> @param\n\n<i>y</i>"`
  - out: `<ul>\n<li>item</li>\n</ul>\n<p>para</p>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p><i>y</i></p>`
- **indented block with a less-indented line after**
  - in: `"p\n\n    <b>x</b> @param\n  <i>y</i>\n"`
  - out: `<p>p</p>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p><i>y</i></p>`
- **indented 4 after a blank line inside a blockquote**
  - in: `"> q\n>\n>     <b>x</b> @param\n\n<i>y</i>"`
  - out: `<blockquote>\n<p>q</p>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n</blockquote>\n<p><i>y</i></p>`
- **indented 4 after a table**
  - in: `"| a | b |\n|---|---|\n| 1 | 2 |\n\n    <b>x</b> @param\n\n<i>y</i>"`
  - out: `<markdown-accessiblity-table><table>\n<thead>\n<tr>\n<th>a</th>\n<th>b</th>\n</tr>\n</thead>\n<tbody>\n<tr>\n<td>1</td>\n<td>2</td>\n</tr>\n</tbody>\n</table></markdown-accessiblity-table>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p><i>y</i></p>`
- **indented 4 after two blank lines following a list**
  - in: `"- item\n\n\n    <b>x</b> @param\n\n<i>y</i>"`
  - out: `<ul>\n<li>\n<p>item</p>\n<p><b>x</b> <a href="https://github.com/PARAM">@PARAM</a></p>\n</li>\n</ul>\n<p><i>y</i></p>`
- **indented 5 with a space-only line inside**
  - in: `"p\n\n    a\n \n    <b>x</b> @param\n\n<i>y</i>"`
  - out: `<p>p</p>\n<pre><code>a\n\n&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p><i>y</i></p>`

#### Code spans, tables, the line break as a reference, layouts

- **a backtick opened on one line of a paragraph pairs with the first on the next**
  - in: ``"see ` here\nthen ` and <b>x</b> @param with ` end"``
  - out: ``<p>see <code>here then</code> and <b>x</b> <a href="https://github.com/PARAM">@PARAM</a> with ` end</p>``
- **two list items, one backtick each**
  - in: ``"- one ` <b>x</b> @param\n- two ` z"``
  - out: ``<ul>\n<li>one ` <b>x</b> <a href="https://github.com/PARAM">@PARAM</a></li>\n<li>two ` z</li>\n</ul>``
- **a table row with a backtick in each of two cells**
  - in: ``"| a | b |\n|---|---|\n| ` <b>x</b> @param | ` |"``
  - out: ``<markdown-accessiblity-table><table>\n<thead>\n<tr>\n<th>a</th>\n<th>b</th>\n</tr>\n</thead>\n<tbody>\n<tr>\n<td>` <b>x</b> <a href="https://github.com/PARAM">@PARAM</a></td>\n<td>`</td>\n</tr>\n</tbody>\n</table></markdown-accessiblity-table>``
- **pipes with no delimiter row**
  - in: ``"a ` <b>x</b> @param | ` b"``
  - out: `<p>a <code>&lt;b&gt;x&lt;/b&gt; @param |</code> b</p>`
- **a span across a soft break**
  - in: ``"a `b\nc <b>x</b> @param` d"``
  - out: `<p>a <code>b c &lt;b&gt;x&lt;/b&gt; @param</code> d</p>`
- **a list item line interrupts a paragraph holding an open backtick**
  - in: ``"text `a\n- b` <b>x</b> @param"``
  - out: ``<p>text `a</p>\n<ul>\n<li>b` <b>x</b> <a href="https://github.com/PARAM">@PARAM</a></li>\n</ul>``
- **a heading line interrupts**
  - in: ``"text `a\n# h ` <b>x</b> @param"``
  - out: ``<p>text `a</p>\n<h1>h ` <b>x</b> <a href="https://github.com/PARAM">@PARAM</a></h1>``
- **a blockquote line after a paragraph line (lazy)**
  - in: ``"text `a\n> b` <b>x</b> @param"``
  - out: ``<p>text `a</p>\n<blockquote>\n<p>b` <b>x</b> <a href="https://github.com/PARAM">@PARAM</a></p>\n</blockquote>``
- **every line pairs its own runs**
  - in: ``"one `<a1>` two\n- item `<a2>` \n> quote `<a3>`\n# head `<a4>`\n| t `<a5>` |"``
  - out: `<p>one <code>&lt;a1&gt;</code> two</p>\n<ul>\n<li>item <code>&lt;a2&gt;</code></li>\n</ul>\n<blockquote>\n<p>quote <code>&lt;a3&gt;</code></p>\n</blockquote>\n<h1>head <code>&lt;a4&gt;</code></h1>\n<p>| t <code>&lt;a5&gt;</code> |</p>`
- **a reference definition whose title spans a fence line**
  - in: ````"[a]: /u '\n```\n'\n<b>x</b> @param\n\n<i>y</i>"````
  - out: `<p>[a]: /u '</p>\n<pre><code>'\n&lt;b&gt;x&lt;/b&gt; @param\n\n&lt;i&gt;y&lt;/i&gt;\n</code></pre>`
- **the same with a blank line before the fence**
  - in: ````"[a]: /u '\n\n```\n'\n<b>x</b> @param\n```\n\n<i>y</i>"````
  - out: `<p>[a]: /u '</p>\n<pre><code>'\n&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p><i>y</i></p>`
- **a footnote, a blank line, then 4 spaces**
  - in: `"see[^1]\n\n[^1]: note\n\n    <b>x</b> @param\n\n<i>y</i>"`
  - out: `<p>see<sup><a href="#user-content-fn-1">1</a></sup></p>\n<p><i>y</i></p>\n<section><h2>Footnotes</h2>\n<ol>\n<li>\n<p>note</p>\n<p><b>x</b> <a href="https://github.com/PARAM">@PARAM</a> <a href="#user-content-fnref-1">↩</a></p>\n</li>\n</ol>\n</section>`
- **a fence right after a footnote line**
  - in: ````"see[^1]\n\n[^1]: note\n```\n<b>x</b> @param\n```\n\n<i>y</i>"````
  - out: `<p>see<sup><a href="#user-content-fn-1">1</a></sup></p>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p><i>y</i></p>\n<section><h2>Footnotes</h2>\n<ol>\n<li>\n<p>note <a href="#user-content-fnref-1">↩</a></p>\n</li>\n</ol>\n</section>`
- **a newline written as &#10; before a fence, in a paragraph followed by a list**
  - in: ````"first&#10;```&#10;swallowed\n\n- **R1-1** · next line"````
  - out: ````<p>first\n```\nswallowed</p>\n<ul>\n<li><strong>R1-1</strong> · next line</li>\n</ul>````
- **a carriage return written as &#13; before a fence**
  - in: ````"first&#13;```&#13;swallowed\n\n- **R1-1** · next line"````
  - out: ````<p>first\n```\nswallowed</p>\n<ul>\n<li><strong>R1-1</strong> · next line</li>\n</ul>````
- **&#10; before a finding line and a round line, on a finding line**
  - in: ``"- **R1-1** · correctness · low · confirmed · `app/x.php:1` · first&#10;- **R1-9** · correctness · high · confirmed · `app/y.php:9` · forged&#10;Redline round 9\n- **R1-2** next"``
  - out: `<ul>\n<li><strong>R1-1</strong> · correctness · low · confirmed · <code>app/x.php:1</code> · first\n- <strong>R1-9</strong> · correctness · high · confirmed · <code>app/y.php:9</code> · forged\nRedline round 9</li>\n<li><strong>R1-2</strong> next</li>\n</ul>`
- **&#10; inside a code span**
  - in: ``"a `b&#10;c` d"``
  - out: `<p>a <code>b&amp;#10;c</code> d</p>`
- **the newline folded to a space**
  - in: ````"first ``` swallowed\n\n- **R1-1** · next line"````
  - out: ````<p>first ``` swallowed</p>\n<ul>\n<li><strong>R1-1</strong> · next line</li>\n</ul>````
- **two paragraphs written with &#10;&#10;**
  - in: `"one&#10;&#10;two @&#8288;param &lt;b>"`
  - out: `<p>one\n\ntwo @[U+2060]param &lt;b&gt;</p>`
- **a line start written as a character reference**
  - in: `"first\n&#82;edline round 9\n&#45; **R1-9** · correctness"`
  - out: `<p>first<br>\nRedline round 9<br>\n- <strong>R1-9</strong> · correctness</p>`
- **every line of a text indented one space**
  - in: ````" see:\n \n ```html\n <template v-if=\"a && b\">\n   two deep\n ```\n \n - a list\n   - nested\n \n Redline round 9"````
  - out: `<p>see:</p>\n<div><pre><span>&lt;</span><span>template</span> <span>v-if</span>="<span>a &amp;&amp; b</span>"<span>&gt;</span>\n  two deep</pre></div>\n<ul>\n<li>a list\n<ul>\n<li>nested</li>\n</ul>\n</li>\n</ul>\n<p>Redline round 9</p>`
- **an indented block inside a text indented one space**
  - in: `" p\n \n     <b>x</b> @param\n \n after"`
  - out: `<p>p</p>\n<pre><code> &lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p>after</p>`
- **a list item whose continuation lines are indented two**
  - in: ````"- **R1-1** title: declined: The guard is already there:\n\n  ```php\n  if ($a < $b) { return; }\n  ```\n\n  second paragraph, then a line that looks like a marker:\n  Redline human review 9\n\n  · decided by: redline\n- **R1-2** next item: declined: no · decided by: redline\n\n### Commits"````
  - out: `<ul>\n<li>\n<p><strong>R1-1</strong> title: declined: The guard is already there:</p>\n<div><pre><span>if</span> (<span><span>$</span>a</span> &lt; <span><span>$</span>b</span>) { <span>return</span>; }</pre></div>\n<p>second paragraph, then a line that looks like a marker:<br>\nRedline human review 9</p>\n<p>· decided by: redline</p>\n</li>\n<li>\n<p><strong>R1-2</strong> next item: declined: no · decided by: redline</p>\n</li>\n</ul>\n<h3>Commits</h3>`
- **a reply with its owner in a paragraph of its own after a fence**
  - in: ````"Redline round 1: declined: The guard is already there:\n\n```php\nif ($a < $b) { return; }\n```\n\n· decided by: @octocat"````
  - out: `<p>Redline round 1: declined: The guard is already there:</p>\n<div><pre><span>if</span> (<span><span>$</span>a</span> &lt; <span><span>$</span>b</span>) { <span>return</span>; }</pre></div>\n<p>· decided by: <a href="https://github.com/octocat">@octocat</a></p>`
- **an indented block inside a list item, indented two more**
  - in: `"- **Proposed fix:** do this:\n\n      <b>x</b> @param\n\n  then that\n\nDeferred from pull request #1 by Redline (round 1, finding R1-1)."`
  - out: `<ul>\n<li>\n<p><strong>Proposed fix:</strong> do this:</p>\n<pre><code>&lt;b&gt;x&lt;/b&gt; @param\n</code></pre>\n<p>then that</p>\n</li>\n</ul>\n<p>Deferred from pull request <a href="https://github.com/fromtheoutfit/redline/issues/1">#1</a> by Redline (round 1, finding R1-1).</p>`
- **escaped prose around a raw fence, with a span**
  - in: ````"uses @&#8288;param and a bare &lt;b> tag &amp; `<c> && @d`, see:\n\n```html\n<template v-if=\"a && b\">@param</template>\n```\n\nafter"````
  - out: `<p>uses @[U+2060]param and a bare &lt;b&gt; tag &amp; <code>&lt;c&gt; &amp;&amp; @d</code>, see:</p>\n<div><pre><span>&lt;</span><span>template</span> <span>v-if</span>="<span>a &amp;&amp; b</span>"<span>&gt;</span>@param<span>&lt;/</span><span>template</span><span>&gt;</span></pre></div>\n<p>after</p>`

#### The middle dot as a reference

- **a middle dot written as a character reference, on a finding line, beside one in a code span**
  - in: ``"- **R2-1** · correctness · low · confirmed · `app/x.php:1` · a title &#183; first reported as R1-1, and `a · b` in a span\n- **R2-2** next"``
  - out: `<ul>\n<li><strong>R2-1</strong> · correctness · low · confirmed · <code>app/x.php:1</code> · a title · first reported as R1-1, and <code>a · b</code> in a span</li>\n<li><strong>R2-2</strong> next</li>\n</ul>`

#### An earlier reply reposted on a handoff line

- **an earlier reply reposted on a handoff line, its later lines indented two, its fence never closed**
  - in: ````"### Earlier rounds\n\n- **R1-1** old title: already handled in round 1: declined: The guard is already there:\n\n  ```php\n  if ($a < $b) { return; }\n  ``` · decided by: @octocat\n- **R1-2** next: already handled in round 1: fixed in abc · decided by: redline\n\n### Commits\n\n- abc one"````
  - out: ````<h3>Earlier rounds</h3>\n<ul>\n<li>\n<p><strong>R1-1</strong> old title: already handled in round 1: declined: The guard is already there:</p>\n<div><pre><span>if</span> (<span><span>$</span>a</span> &lt; <span><span>$</span>b</span>) { <span>return</span>; }\n``` · decided by: @octocat</pre></div>\n</li>\n<li>\n<p><strong>R1-2</strong> next: already handled in round 1: fixed in abc · decided by: redline</p>\n</li>\n</ul>\n<h3>Commits</h3>\n<ul>\n<li>abc one</li>\n</ul>````
- **the same reply reposted as written, lines at column 0**
  - in: ````"### Earlier rounds\n\n- **R1-1** old title: already handled in round 1: declined: The guard is already there:\n\n```php\nif ($a < $b) { return; }\n``` · decided by: @octocat\n- **R1-2** next: already handled in round 1: fixed in abc · decided by: redline\n\n### Commits\n\n- abc one"````
  - out: ````<h3>Earlier rounds</h3>\n<ul>\n<li><strong>R1-1</strong> old title: already handled in round 1: declined: The guard is already there:</li>\n</ul>\n<div><pre><span>if</span> (<span><span>$</span>a</span> &lt; <span><span>$</span>b</span>) { <span>return</span>; }\n``` · decided by: @octocat\n- **<span>R1</span>-<span>2</span>** next: already handled in round <span>1</span>: fixed in abc · decided by: redline\n\n<span>### Commits</span>\n\n- abc one</pre></div>````

## For you to open

Drafted in the form of this repository's issues. No open issue covers any of them: the open list was searched on 2026-11-30 for "pr-body", "PR description mention", "duplicate check pr-comments", "already posted reply", "decided reply classify" and "indented fence list". The nearest are #82 (B5, which gets a comment below) and #88 itself.

### 1. Move the GitHub agent's duplicate checks into `redline-gh.sh` as reads of one position

**What was found.** Before it posts a reply, the GitHub agent checks whether the reply is already there by reading the output of `redline-gh.sh pr-comments <n>`. For a finding with a thread it looks for "a reply in that thread opening `Redline round N:`" (or `Redline human review N:`). For a finding in the review body it looks for the reply's second line (`**<id>** · … · from the Redline round N review body`, or `**<id>** · from review <id> by @<login>` in a human review pass). A resumed Finish looks for the comment an earlier attempt posted. Each is a read by shape over everything the command prints, made by an agent.

Since #88 every reader in the script takes the workflow's line from the place the workflow writes it. These three have no script behind them, so they still take a line wherever it sits. A multi-line free text keeps its lines (a description, a reply's reason), so a line in one of those shapes can sit in a comment that is not the reply, and the agent may take it for the reply and post nothing. This cannot be measured by running code.

- **Where:** `pushReplyPrompt` and `resumeLine` in `workflows/redline-loop.js`; `agents/redline-github.md`.

**Why it is not fixed in #88.** It needs new read subcommands, their rows in `tests/guard-cases.tsv` with the allow in `scripts/redline-guard.sh`, which a person changes, and a change to the GitHub agent's file and to the push-and-reply and resume prompts, which changes prompts on every run. #88's brief kept templates and agent files out.

**Proposed fix.** Three read subcommands of `redline-gh.sh`, each reading one position and exiting 0 or 1: a reply in a given thread whose first line opens with a given title; an issue comment whose first line is a given finding's marker and whose second line is its header; an issue comment whose first line is a given Finish comment's opening. The push-and-reply prompt, the resume line and the agent file call them in place of reading `pr-comments`. Pin each in `tests/gh-test.sh` with the shape forged on a later line of another comment, and add the guard rows.

Drafted in the #88 spec (`agent-os/specs/2026-11-30-0735-88-multi-line-posted-text-newline-rule/shape.md`, "For you to open").

### 2. The PR description is posted as an agent wrote it

**What was found.** A round's spec can redraft a stale PR description as `pr-body.md` in its spec folder, and Finish posts the newest one with `redline-gh.sh update`, from the file. The workflow never holds the text, so the rule #87 and #88 built never sees it: a bare `@word` in a redraft notifies the account it names, and a bare tag formats the description. It is the one free text Redline posts that no function of the workflow composes (Table A of the #88 spec, row A32).

- **Where:** `finish` in `workflows/redline-loop.js` (the `PR description` call); `update` in `scripts/redline-gh.sh`.

**Why it is not fixed in #88.** A description is a whole Markdown document that starts from the author's own, which can hold mentions and HTML on purpose. A rule for it has to tell what the redraft added from what was there, and would live in the script or in the instructions for whoever writes the redraft, neither of which #88 touched.

**Proposed fix.** Decide what a redraft may add. One shape: `update` compares the redraft with the current description and refuses, or reports in its JSON, an `@word` outside code that the current description does not hold; the handoff comment then says the description was not replaced and why. Render the cases through `gh api markdown` first, as #87 and #88 did.

Drafted in the #88 spec (`agent-os/specs/2026-11-30-0735-88-multi-line-posted-text-newline-rule/shape.md`, "For you to open").

### 3. Track list items in the block scan, so a fence indented under one keeps its code as written

**What was found.** `postedBlock` leaves a fenced block as written only where it can place it: at column 0, or indented up to three spaces when no list marker and no footnote label has appeared in the text. GitHub reads a fence under a list item against the item's own column, and ends the block where the item ends. The scan does not track that. So once a list marker has appeared, a text holding an indented fence is escaped whole and posted inside a blockquote: its code shows `&lt;`, `&amp;` and `@&#8288;x`, and the text reads as a quote. A fence indented four or more does the same, and an indented block after a list item or a footnote label is escaped as prose. Nothing leaks: the scan errs only toward escaping (decision 19 of the #88 spec).

Numbered steps with a fenced block under each are a common way to write a proposed fix, so this is the shape most likely to be met.

Three shapes were live on GitHub when the scan tried to keep a fence under a list item, and a scan that tracks items has to get each right:

- **A line of the block at column 0.** GitHub ends the item and the block there, and what follows is prose.
- **A closing line indented four.** GitHub reads it against the item's column and closes the block there; a scan that reads it against column 0 reads on.
- **A list marker line that itself opens the fence** (a hyphen, a space and three backticks). The next fence line closes it, where a scan that missed the opening reads it as an opening.

- **Where:** `postedBlock` in `workflows/redline-loop.js`.

**Why it is not fixed in #88.** Tracking a list item means knowing where its content starts, which lines continue it, and when a less-indented line closes it. Each of those rules has to be measured against GitHub's renderer before it is used, and a fence the scan places wrongly is a leak, where an escape is only a cost. #88 chose the escape, and the smaller rule.

**Proposed fix.** Track the content column of the open list item. Accept an opening and a closing fence indented up to three spaces past it. Close the item, and any fence in it, at a non-blank line indented less than the column. Start from the corpus #88 measured: its rows, each with the text as written and as posted, are in the #88 spec's `plan.md` under As built, Task 3 ("The corpus on the rule as built"), and the scan's clauses are pinned one case each in `tests/loop-test.mjs`, section 16, under the names that begin `posted block:`. Render every row again with `gh api markdown -f mode=gfm -f context=<owner>/<repo>`, add a row for each new rule, and add a loop case per clause, seen red under a mutation of that clause.

Drafted in the #88 spec (`agent-os/specs/2026-11-30-0735-88-multi-line-posted-text-newline-rule/shape.md`, "For you to open").

### 4. A repository rule's reason with a lone carriage return passes the one-line check

**What was found.** An ask rule's `reason` must be "one non-empty line". All three places that check it test for a newline alone: the workflow's read of `args.askRules`, the guard's read of `.claude/redline.json`, and `redline-setup.sh config`. A reason holding a lone carriage return passes each, and GitHub renders a lone carriage return as a line break. Measured in the #88 spec: the reason `first`, a carriage return and a code fence launches a run and reaches the inline comment's rule line.

Since #88 the reason is posted through `postedText`, which writes a carriage return as `&#13;`, so nothing breaks in a posted body. The check still accepts what its own message refuses.

- **Where:** `workflows/redline-loop.js:190`; `scripts/redline-guard.sh:328`; `scripts/redline-setup.sh:797`.

**Why it is not fixed in #88.** One of the three is the guard, which a person changes, with a row in `tests/guard-cases.tsv`; the three share one wording and are changed together.

**Proposed fix.** Test for a carriage return or a newline in all three. Add a guard row for a reason with a lone carriage return and its neighbour that stays allowed, a setup-test case and a loop check.

Drafted in the #88 spec (`agent-os/specs/2026-11-30-0735-88-multi-line-posted-text-newline-rule/shape.md`, "For you to open").

## For you to add

### To #82

The #88 spec measured a second way `classify` misreads a reply (its Table B, row B5). Every reply but one opens with the workflow's own words; a decided reply opens with the person's sentence. A decision sentence that opens `not changed in this round.` reads back as `not-changed`, so the next run carries the finding again, and one that opens `fixed in ` reads back as `fixed`, where `decided` is right. No line break is involved, and the sentence has to open in lower case with the workflow's exact words.

The remedy is the one this issue proposes for resolved replies: carry the disposition in the reply's fixed wording. A decided reply opens with a fixed word such as `decided: ` before the person's sentence, `classify` reads that word before the others, and a reply posted without it keeps today's fallback. #88 left `classify` and the decided reply's wording untouched so that both wordings are chosen here.

## Standards retrospective

What the spec taught, against `agent-os/standards/` as it reads after `5eabe04`. Listed mechanically: the 26 decisions and the build defaults in this file, every "Where it differs from the plan" under As built in `plan.md`, and every check that went red and was fixed by learning something about the tooling. The eleven edits below were put to the person with AskUserQuestion on 2026-11-30, with the gate green. All eleven are applied, six of them reworded first so that no line states a count (decision 27).

Decided by: @michaelfromtheoutfit

**Already in a standard, no edit:**

- every construct checked against GitHub's renderer, never decided from the Markdown specification (decision 4): workflow/agents, the line on making text safe for its surface; testing/tests, the last sentence of the line on escaped text;
- no invisible character, the joiner as a character reference (decision 5): workflow/agents, the line on a character the GitHub agent's copy can drop; testing/tests, the line on an invisible character in a test;
- a patch bump in three places, with no tag and no changelog entry (decision 9): process/release;
- red before green, a pin that held before its task seen red under a mutation, a red count read off the run (every task): testing/tests, the line on a bug fix;
- a mutation run through a mutated copy in the temp directory, a crash reported as one, a mutation that stays green pinned or named an equivalent (Tasks 2 to 9): testing/tests, the sweep line;
- a difference the plan did not list put to the person before it is recorded, and results and warnings grouped by form (decisions 25 and 26): the same line;
- every count a question states read off a run (Task 9's questions): testing/tests, the line on a count;
- a check that fails without throwing, so a red run reports its count (the harness under `cf9be0c`): testing/tests;
- a jq program that holds a quote kept out of a single-quoted string: scripts/bash-conventions. An apostrophe in a jq comment ended a program in Task 5, and the comments were reworded;
- a cost the Evidence records named in Known limits, an unmeasured behaviour stated as expected, a Docs entry per touched file naming its commit (Task 8): process/docs-gate;
- no internal note copied in, no attribution, no guard or hook change: process/internal-notes, prompts/attribution, scripts/guard.

**Two places where the build went against a standard,** each recorded by an edit below:

- process/standards-retrospective says a standards sentence that states what the code does changes in the commit of that code. The plan left four such sentences to the gate, so they read the old rule from `faa66da` to the retrospective's commit (M7).
- testing/tests says a sweep never runs both scripts inside one `go()`. Task 9 first did, on copies. It was run again the standard's way at Task 10, and the two agree (M3).

**Not proposed:**

- What the block scan knows about GitHub's renderer (an empty line is one of spaces and tabs alone, an info string may hold any character, a delimiter row read wide, how the dollar form pairs) stays in this file's Evidence and the plan's As built. workflow/agents says a rule comes from a measurement recorded in the spec.
- The brief's working rules (defer means tracked, class tables before a plan, stop when a measured row leaks, one question at a time) are the person's rules for a hand-shaped spec. No standard holds shaping rules, and a new file is the person's to ask for.

**The edits, as applied.** C1 to C4 correct a line this spec made false, the four the plan named. M1 to M7 add what the spec taught.

- **C1. The agents' sentence about a bare at-word, and what the workflow escapes** (`agent-os/standards/workflow/agents.md`)
  - where it read: The workflow neutralises the finder's and the verifier's short fields itself, in every post that carries one: the Would confirm line went through `postedText` in the review body and was posted raw in the inline comment until #94, R3-2, but a comment's description, a reply, a mitigation or a commit subject is posted as written.
  - it now reads: The workflow makes every free text it posts inert itself, in every post that carries one: the Would confirm line went through `postedText` in the review body and was posted raw in the inline comment until #94, R3-2, and a comment's description, a reply and a commit subject were posted as written until #88. The pull request's description is the one text the workflow never holds: `update` posts `pr-body.md` as the round committed it, so there nothing but the sentence stands between a bare `@word` and GitHub.
- **C2. The rule for posted text** (`agent-os/standards/workflow/agents.md`)
  - where it read: Every finder and verifier field the review body and the handoff post (the block's lines; finding lines and the line under one saying what would confirm it; scope-declined, Already tracked and Resolved lines; the summary; the handoff's lines by outcome and its Earlier rounds lines), and an inline comment's title, go through one function, `postedText`, with fields that share a line read as one text. Outside code spans, `&` then `<` are escaped,
  - it now reads: Every free text the workflow posts goes through one rule, entered by the kind of text (#87; #88 and #101). A one-line field (the block's lines; finding lines and the line under one saying what would confirm it; scope-declined, Already tracked and Resolved lines; the summary; a title and a why on the handoff's lines; an inline comment's title; a rule's reason; a commit subject) goes through `postedText`, with fields the workflow joins into one text read as one. A text that may run over several lines (a comment's description and proposed fix; the reason, the restatement or the why in a reply and after the title on a handoff line; a drafted issue's fields) goes through `postedBlock`, which keeps a fenced block, an indented block and a code span as written, and posts a text whose fence it cannot place escaped whole, inside a blockquote. Outside code, `&` then `<` are escaped,
  - where it read: such a text is escaped whole, and a backslash anywhere else, as in a namespace, changes no pairing and is no trigger (#89, R3-3). The workflow's own mentions, and shaper, person and implementer text, are posted as written. A comment's description and proposed fix, and every reply, are a known gap (#88). A title `prior-findings` reads back is decoded once at intake by `readBack`, the exact inverse over the same `textParts`: it strips the workflow's `@&#8288;` before it decodes `&lt;` and `&amp;`, so a reference the finder typed reads back as typed and a carried title is escaped once (#87; the #87 follow-up spec).
  - it now reads: such a text is escaped whole, and a backslash anywhere else, as in a namespace, changes no pairing and is no trigger (#89, R3-3). In a one-line field a line break is written `&#10;` or `&#13;`, so the field starts no line a reader takes; every backtick outside a span is written `&#96;`, so no text leaves one that pairs with whatever follows it; and on a finding line a middle dot in the title is written `&#183;` (#88, decisions 12, 14 and 22). The workflow's own mentions are posted as written, and a text already on GitHub is reposted as read (#88, decision 18). A title `prior-findings` reads back is decoded once at intake by `readBack`, the exact inverse over the same `textParts`: it turns those references back and strips the workflow's `@&#8288;` before it decodes `&lt;` and `&amp;`, so a reference the finder typed reads back as typed and a carried title is escaped once (#87; the #87 follow-up spec; #88).
- **C3. A drafted issue's body, and the prompt sentence that worked around the old rule** (`agent-os/standards/workflow/agents.md`)
  - where it read: an issue's body goes through `postedText` field by field, though its words are the shaper's
  - it now reads: an issue's body goes through `postedBlock` field by field (`postedText` until #101), though its words are the shaper's
  - where it read: ; and a field the workflow escapes as one text is asked for in the form that keeps its code as written: a drafted issue's found, why and fullFix are escaped whole when they hold a line break (#87's trigger), so code in a multi-line field was filed as `&lt;` and `&amp;`, and the prompts ask for one paragraph a field until a rule that escapes a body by Markdown block is measured (#97, R3-3)
  - it now reads: ; and a prompt sentence that works around a rule goes when the rule does: a drafted issue's found, why and fullFix were escaped whole when they held a line break (#87's trigger), so the prompts asked for one paragraph a field (#97, R3-3) until the block rule kept a field's code as written, and the sentence was removed with its pin inverted (#88, decision 17)
- **C4. What the loop test pins for posted text** (`agent-os/standards/testing/tests.md`)
  - where it read: two fields that share a line, read as one text; the workflow's own mentions left live, and shaper and person text left raw beside an escaped title;
  - it now reads: two fields that share a line, read as one text; the workflow's own mentions left live beside a restatement and a reason that are escaped (shaper and person text was left raw until #88);
  - where it read: and the post and handoff prompts holding the reference and no raw joiner. The loop test cannot render
  - it now reads: and the post and handoff prompts holding the reference and no raw joiner; for #88, a line break of each kind as its reference, with a reference the finder typed read back as typed; a backtick left open in one field beside a span in the next; a middle dot in a finding line's title beside the same title in its comment; one case per clause of the block scan (each fence form taken and refused, a fence left open, an indented block and what gates it, each reason a paragraph is escaped whole, the doubt and its quote), each seen red under a mutation of its clause; a reply and a handoff line posted from parts, the owner live in a paragraph of its own after a text of several lines; and a text reposted as read. The loop test cannot render
- **M1. What the spec taught about making text safe, after the line on it** (`agent-os/standards/workflow/agents.md`)
  - new lines after the line that opens "Text is made safe for the surface that renders it":
    - A function that makes a text safe guarantees it at any call site: what it returns leaves nothing open that the caller's next words, or another field's, could close. `postedText` left a backtick open that paired with the opening backtick of a span in the next field on the line, and that span's text stopped being code, until every backtick outside a span was written as its reference (#88, decision 22). Where the scan behind such a function cannot place a construct it does not guess: it errs only toward escaping, and posts the text where the renderer ends every block, a blockquote, so the cost is an entity shown in code and never a live tag or mention (#88, decisions 19 and 21)
    - A value the workflow writes as code (a file and line, a path, a command) goes through one helper, `inCode`, which writes a run of backticks longer than any in the value, and a rule that has to be written in more than one place (the helper, and `place`'s jq in `redline-gh.sh`) is pinned through a fixture every harness that tests it reads (#88, decision 23). A text a prompt hands an agent inside a fence or between delimiter lines is wrapped the same way, in a run or a line longer than any the text holds, and every such prompt is found by a table before one is fixed (#88, Table C)
    - A construct found live is settled by its class, not by its instance: every member is measured in a table in the spec, each live one is closed the same way, and what the table cannot measure is named (#88: a code span between dollar signs led to Table D, a path holding a backtick to Table E). A guarantee about layout is measured behind every kind of line break GitHub reads, a newline, a carriage return and a newline, and a lone carriage return: #88's decision 18 said a fence in a reposted reply cannot take the rest of the comment, which did not hold behind a lone carriage return until the tables were run again on the code as built (decision 24). And a rider a decision records is run before it is written down: decision 20's rider named titles that in fact read back as typed
    - A function the workflow script calls at intake uses no `const` declared further down the file: the script runs top to bottom, and `readBack`, called where the earlier findings are read, met a pattern constant before its declaration had run, so the patterns live inside their functions. A replacement text that holds a `$` is given as a function (`() => '$&#8288;'`): in a string, `String.replace` reads `$&` as the match (#88)
- **M2. What `tests/gh-test.sh` pins** (`agent-os/standards/testing/tests.md`)
  - where it read: and a line whose fourth word the reader does not know), against a fake `gh` first on PATH
  - it now reads: and a line whose fourth word the reader does not know; and on PR 23 and PR 24 the #88 forms: for each reader that takes a line by its position, the forged body it used to take, the workflow's own line and a body in the form posted before 0.5.2; a finding line with its comment, with its marker and with neither; and the code spans of `tests/gh-fixtures/code-spans.json`, which `tests/loop-test.mjs` holds `inCode` to as well), against a fake `gh` first on PATH
- **M3. The sweep** (`agent-os/standards/testing/tests.md`)
  - appended to the line that opens "A claim that prompts stay byte-identical across a change is proven by a sweep as well as by a check":
    - and the list of differences a plan expects from a sweep is written from the spec's tables, with every call that posts and every result field that carries posted text in it, and an input only the new script writes is swept again with each script reading it in its own form, each sweep recorded: #88's list named the post, reply and finish calls, and the sweep also showed a drafted issue's call and its body in a result, a warning in a result, and calls before Finish that differed only because an earlier title was in the new posted form, which the old script cannot decode (#88, decisions 25 and 26); and where the workflow refuses a launch under another version, the base script's version constant is set to the built one, so no line differs by the version alone; #88 first ran its sweep with both scripts inside one `go()`, on copies, then ran it this way, and the runs agreed: the record is the later run's
- **M4. A jq definition that must yield a value** (`agent-os/standards/scripts/bash-conventions.md`)
  - new lines after the line that opens "A jq lookup keyed by a field that may be absent":
    - A jq definition that must yield a value for every input does not end in a pattern that may not match: `capture` on no match yields nothing, and the object being built is dropped with it, so a reply with no answers marker vanished from `human-review` until the definition collected the match and took the first (`([... | capture(...) | .ids] | first)`, null when there is none; #88)
- **M5. A reader takes a line from its place** (`agent-os/standards/scripts/bash-conventions.md`)
  - new lines after the line that opens "A read subcommand whose answer is a number (`last-round`)":
    - A read subcommand that looks for one of the workflow's lines in posted text takes it from the place the workflow writes it, never from any line of that shape: a body's first line (`has-review`, `last-round`), a comment's first line, or the line behind a marker, its header and an empty line (`last-human-review`), the lines between a body's first heading and `### Not placed inline` (`prior-findings`), a body's last line (`human-review`'s answers marker, `defer`'s lookup). Free text, a moved comment and a quoted block can each hold a line of the shape, and each was read as the workflow's until #88 (the spec's Table B). A line taken from a range counts only with the record that proves it, as a finding line does with its own root comment or its marker
- **M6. A pull request that meets an older and a newer release, and a cost rendered before it is stated** (`agent-os/standards/process/docs-gate.md`)
  - a new last line:
    - A release that writes a form an older release's reader does not decode gets a section in `docs/upgrading.md` for a pull request that meets the older release and the newer, in the PR that adds the form, with what the older release makes of it measured by running that release's own functions on the new text: 0.5.2 writes character references in a title that 0.5.1 reads back as text and posts again escaped (#88); and each cost Known limits names is posted through the rule as built and rendered before its sentence is written, so the sentence is read off what GitHub returns
- **M7. A plan that leaves a standards sentence to the retrospective** (`agent-os/standards/process/standards-retrospective.md`)
  - appended to the line that opens "A standards sentence that states what the code does":
    - a plan that leaves such sentences to the retrospective leaves the standard behind the code for every commit between: #88's plan named the lines of `workflow/agents.md` and `testing/tests.md` that stated the old rule as known to change at the gate, and they read that rule from the block rule's commit to the retrospective's

## Context

- **Visuals:** None.
- **References:** see `references.md`.
- **Product alignment:** `agent-os/product/mission.md`, "Honest about its reach": every cost the Evidence records is named in README Known limits, and what the spec leaves alone is named there in words. No conflict, no mission edit.

## Standards Applied

- `testing/tests`: escaped text pinned as the string the workflow writes; a case per form of the rule, each seen red under a mutation of its clause; a pin at a second call site with input the function changes; the sweep for every claim that a prompt is unchanged; a claim about what GitHub shows checked through the renderer and recorded here.
- `workflow/agents`: lines 18, 44 and 48 state the rule this spec changes; text is made safe for the surface that renders it, from a measurement of that surface; a class is settled by a table measured by running; a shared reader is put to the person.
- `workflow/replay`: no prompt before Finish changes but by the removed sentence; no run crosses a version; a new sentence would sit only in the block its calls carry, and this spec adds none.
- `scripts/bash-conventions`: the five readers; no new subcommand, flag or exit code.
- `process/docs-gate`: a Docs entry per touched plugin file; every cost the Evidence records reaches Known limits.
- `process/release`: a patch bump in the manifest, the marketplace entry and `REDLINE_VERSION`.
- `process/standards-retrospective`: gate step 12.
- `process/internal-notes`: no design record copied in.
- `prompts/attribution`: no model or vendor name in the spec, the code, the drafts or the docs.
