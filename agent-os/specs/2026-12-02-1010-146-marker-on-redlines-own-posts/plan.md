# #146: tell Redline's own posts apart from a teammate's text that opens with the same words

Closes #146. Shaped 2026-12-02 on branch `bugfix/146-…`. Release 0.5.3 (patch).

## Context

`scripts/redline-gh.sh` decides that a review, a comment or a reply is Redline's by its opening words, whoever posted it. A teammate's text that opens with those words is read as Redline's, and nothing shows it: a round is skipped as already posted, a run ends in an error at Finish, a teammate's request is read as Redline's own decision, a human review pass leaves comments out.

What is built: a hidden marker that only `redline-gh.sh` writes, as it posts, and that its readers take from one position. A post made before the marker existed counts only when it holds the workflow's whole lines. The workflow changes by its version constant alone.

## Decisions

From the brief (not reopened): 1 the author proves nothing; 2 a hidden marker at one position, a quoted one proves nothing; 3 one writer and one reader, pinned against each other; 4 settled by class, two measured tables; 5 measure the renders before placing it; 6 two versions measured both ways; 7 a prompt changes only by the marker, proven by the sweep; 8 a patch bump, no template, agent file, guard, hook, CHANGELOG or tag; 9 remove what `be51917` added; 10 defer means tracked.

Asked at shaping (2026-12-02, one at a time), answered by @michaelfromtheoutfit:

11. **(a) Whole lines, no end date.** An unmarked post counts when it holds the workflow's whole lines, whenever it was made. A drafted issue retires the test in a later release and says what must be true first. The tests were run over `fromtheoutfit/loser` too: nothing reads differently from today.
12. **(b) The script writes the marker, and no agent sees it.** `post-review`, `reply`, `comment` and `defer` add it as they post. The reads take it off what they print. Rider: "The reads take the marker off only at the one position the writer puts it. A marker anywhere else in a body, such as one quoted in a fenced block, is printed as it is and proves nothing. Pin both."
13. **(b) Placement: one rule, no scan.** The marker sits directly under the workflow's opening line. A reply in a thread carries it on line 2 like the rest. Riders: a drafted issue for an answers marker quoted in a fence left open, with the measured case; the one layout change is listed under behaviour that changes on purpose.
14. **(c) Kind only.** The marker names its kind. The first line names the round or the pass, as today, so nothing can disagree.
15. **#82: left, with a drafted comment** under For you to add.
16. **#147: left, with one drafted comment** that adds the fourth read (the mapping after a skipped post) and says its subcommands decide through this spec's one reader.

Shaping defaults (not asked; each follows from an answer, approved with this plan):

- **An inline comment carries no marker.** It is Redline's when its review is, by GitHub's own review id. No reader in the script takes one any other way (Table A, A2).
- **The review's whole-line test keeps both halves of answer 11:** its own comment or marker, or the scope sentence. Measured: the scope sentence alone reads all 147 real reviews, but a record older than these two could hold a review without one.
- **A reply posted as a PR comment keeps today's test when unmarked** (its finding's marker on line 1, its header on line 2). Seven replies posted by hand on #94 have no round before their text and read as today only that way.
- **The owner test is the words `· decided by: `,** not a list of owners. The records hold five forms (`redline`, `redline (autopilot)`, `@login`, `the person running Redline`, `the author`), and the owner can begin a line.
- **`pr-comments` is printed by the script from gh's JSON, in gh's own layout.** The position of a body's lines cannot be told from gh's text, where a `--` line or a header line can sit inside a body. Measured byte-identical to `gh pr view --comments` on 8 real pull requests; Task 7 runs it over all 46.
- **`place` is unchanged.** It prints the placement; `post-review` adds the marker after it. So no earlier `place` case moves.
- **A file that opens with none of Redline's first lines is posted as written,** with one line on stderr. The script is also a person's tool.
- **Steps 2 to 5 of shape-spec were answered from the brief:** no visuals; the references are the ones the brief names; the product notes ask nothing of this change beyond "honest about its reach"; the standards are listed at the end.

## The marker

One jq library in `scripts/redline-gh.sh`, used by every subcommand below: `mark` writes, `marked` reads, `unmarked` prints. Nothing else in the script spells a marker of these kinds.

| Kind | Posted by | The writer asks for | Marker | Position |
|---|---|---|---|---|
| Review | `post-review` | line 1 is `Redline round N`, whole | `<!-- redline:review -->` | line 2 |
| Reply in a thread | `reply` | line 1 opens `Redline round N: ` or `Redline human review N:` | `<!-- redline:reply -->` | line 2 |
| Reply posted as a PR comment | `comment` | line 1 `<!-- redline:<id> -->`, line 2 `**<id>** · `, line 3 empty | `<!-- redline:reply -->` | line 3, in place of the empty line |
| Handoff | `comment` | line 1 is `Redline handoff` | `<!-- redline:handoff -->` | line 2 |
| Cap-hit comment | `comment` | line 1 is `Redline stopped at the round cap` | `<!-- redline:cap -->` | line 2 |
| Human review summary | `comment` | line 1 opens `Redline human review N · review by @login: ` | `<!-- redline:summary -->` | line 2 |
| Filed issue | `defer issue` | the draft | `<!-- redline:issue -->` | line 1 of the issue body |
| Inline comment | `post-review` | | none | proved by its review |

- **Read:** a body is marked when its opening line (or lines) is the workflow's for a kind and that kind's marker is on the line the table names. A marker of another kind there, or the marker on any other line, proves nothing.
- **Printed:** `unmarked` takes out that one line (and puts the empty line back in a reply posted as a PR comment). Any other marker in the body is printed as it is.
- **Whole lines, for a body with no marker (answer 11):**
  - Review: line 1 is `Redline round N`, whole, and it has its own root inline comment opening `**R<N>-<k>** · `, or its own `<!-- redline:R<N>-<k> -->` line below `### Not placed inline`, or an empty line 2 and the workflow's scope sentence on line 3 (`Reviewed the whole pull request`, `Reviewed the fix diff from round`, `Reviewed only the fix diff from round`, `Final nit pass: reviewed only`).
  - Reply in a thread: line 1 opens `Redline round N: ` or `Redline human review N:`, and the reply holds `· decided by: `.
  - Reply posted as a PR comment: lines 1 and 2 as today.
  - Summary: line 1 opens `Redline human review N · review by @login: `.
  - Issue: its last line is the draft's, and it holds the three items at line starts (`- **Where:** `, `- **Why it is not fixed in #<n>:** `, `- **Proposed fix:** `). All 19 issues Redline filed on the two repositories hold them.

## How the tables were measured

Nothing was traced.

- **The script:** the real `scripts/redline-gh.sh` (0.5.2, identical to `main`) against invented pull requests served by a fake `gh` in the session's scratch folder, one pull request a cell.
- **The workflow:** `workflows/redline-loop.js` under the loop harness's own mock (`tests/loop-test.mjs`, lines 1 to 601), fed what the script printed for those pull requests.
- **The real record, read-only:** every pull request with a Redline round on `fromtheoutfit/redline` (36: 122 reviews, 381 inline comments, 368 thread replies, 155 PR comments) and on `fromtheoutfit/loser` (10: 25 reviews, 72 replies, 18 PR comments), and the 19 issues Redline filed. All from one account. Neither holds a human review pass.
- **Renders:** GitHub's markdown endpoint on invented text, 169 in all. Nothing was posted.

The teammate texts: **T1** opens with Redline's words (`Redline round 2 flagged the wrong line, but the fix is right.`; `Redline round 1 said declined, but the export still fails.`; `Redline round 1: this is not handled upstream, please fix it.`; `Redline human review 4 missed this line.`). **T2** is T1 followed by the marker quoted in a fenced block. **T2 open** is the same with the fence never closed, which GitHub shows as code to the end of the text.

## Table A: every kind of body Redline posts

| # | Body | Written by | A teammate's T1, today | T2 and T2 open, today | After |
|---|---|---|---|---|---|
| A1 | Review body | `reviewBody` | Read as Redline's round (B1, B2, B6) | The same: no reader looks for a marker | Marked on line 2. T1, T2, T2 open: not Redline's |
| A2 | Inline comment | `commentBody` | Holds in the script: a finding's comment is a root comment of its own review. The agent's mapping after a skipped post lists it (B14) | The same | No marker. Holds in the script; B14 left (answer 16) |
| A3 | Comment moved under `### Not placed inline` | `place` | Inside A1's body | Inside A1's body | Unchanged |
| A4 | Reply in a thread, a round's | `replyBody`, `priorReplyEntry` | Read as Redline's reply (B4, B7) | The same | Marked on line 2. Not Redline's |
| A5 | Reply in a thread, a human pass's | the same, `mergeThreadReplies`, `withAnswers` | Read as Redline's reply (B7, B11) | T2 open: a quoted answers marker is read as the marker (B8) | Marked on line 2. Not Redline's, so its last line is never read for answers |
| A6 | Reply posted as a PR comment | `replyEntry` | Holds: the finding's marker is read on line 1 | Holds: a fence is line 1 | Marked on line 3. Holds |
| A7 | Handoff | `handoffComment` | No reader in the script | The same | Marked on line 2; taken off in `pr-comments` |
| A8 | Cap-hit comment | `capComment` | No reader | No reader | Marked on line 2; taken off in `pr-comments` |
| A9 | Human review summary | `humanSummary` | Counted as pass N (B11) | The same | Marked on line 2. Not counted |
| A10 | A human pass's final nit pass review | `reviewBody` | As A1 | As A1 | As A1 |
| A11 | Filed issue | `issueDraft`, posted by `defer` | A teammate's issue that ends with Redline's line is taken as the filed one (B12) | T2 open: the same. T2 closed: holds | Marked on line 1. Not taken; the issue is opened |
| A12 | PR description | an agent's `pr-body.md`, by `update` | Never read as Redline's by its text | The same | Out of scope (#148) |

Not posted, so not in the table: a dry run's files, a `file-only` reply, a draft printed for `defer to print`, the review request, the thread sweep's call.

## Table B: every reader, and every sweep, that decides a text is Redline's

| # | Reader | Decides by, today | T1, measured today | T2 and T2 open, measured today | After |
|---|---|---|---|---|---|
| B1 | `has-review <n> 2` | a review body's first line opens `Redline round 2` | exit 0 where 1 is right: the run skips posting round 2 | exit 0 in both | exit 1 in all three |
| B2 | `last-round` | the same | 2 where 1 is right. A fresh launch posts `Redline round 3` ("Rounds 1 to 2 are already on this PR"). A run finishing round 1 ends in an error at Finish and posts no handoff ("the highest Redline round posted on PR #114 is 2, so round 1 is a re-run") | 2 in both | 1 in all three |
| B3 | `prior-findings`, which review and its finding lines | the first line, then lines with their own comment or marker | Holds | Holds | Holds |
| B4 | `prior-findings`, a finding's reply | the newest reply in its thread that opens `Redline round N: ` | The teammate's reply is the finding's reply: a declined finding reads `decided`, the handoff says "already handled in round 1: this is not handled upstream, please fix it.", and a finding Redline never answered reads `decided` where `none` is right, so it is never carried forward | The same in both | Redline's own reply is read (`declined`, 1003), or none |
| B5 | `prior-findings`, a reply posted as a PR comment | line 1 the finding's marker, line 2 its header | Holds | Holds | Holds |
| B6 | `human-review`, which review is Redline's | the first line | The teammate's review, its body and its inline comment are left out, for `@login`, `latest` and its id | The same in both | All three are kept |
| B7 | `human-review`, which comment is a Redline reply | the first line opens `Redline round N` or `Redline human review N`, colon or not | The teammate's comment is left out, with every comment before it in the thread | The same in both | Kept, with the comments before it |
| B8 | `human-review`, the answers marker | the last line of a Redline reply | (needs B7) | T2 open: the quoted `<!-- redline:answers 1005 -->` is read as the marker; 1008 is reported open and 1005 hidden | The teammate's case holds, since the reply is not Redline's. What is left is drafted (For you to open, 2) |
| B9 | `human-review`, an answered review body | a PR comment's line 1 `<!-- redline:H1-2 -->` and line 2 its header | Holds | Holds | Holds |
| B10 | `human-review latest`, "not by the gh user" | the author | Not a test of whose text is Redline's: it skips the runner's own hand-written reviews | The same | Unchanged |
| B11 | `last-human-review` | a comment's first line, or its fourth behind a marker | 4 where 0 is right, from an inline comment and from a PR comment | 4 in both | 0 in all three |
| B12 | `defer`, the lookup of a filed issue | an issue whose last line is the draft's | A teammate's issue ending with the line is recorded as the filed one (#77, `reused`); no issue is opened | T2 closed: holds. T2 open: taken | The issue is opened in all three |
| B13 | `resolve-threads` (the sweep) | the ids the workflow lists: this run's, and an earlier finding's `comment_id` and `reply.id` from B4 | Inherits B4 | Inherits B4 | Holds with B4 |
| B14 | The GitHub agent's own reads of `pr-comments` and `review-comments` | a model's reading: a reply "opening `Redline round N:`"; a PR comment's header line; a Finish comment with "exactly the body" of its file; after a skipped post, "the comments whose body starts with `**R<round>-`" | Not runnable. `review-comments` lists the teammate's `**R1-9** · …` comment beside Redline's two | Not runnable | The reads print no marker, so the four read what they read today. Left to #147 (answer 16) |

Readers with no test of their own: the skills call B1, B2, B4, B6 and B11 and read no body themselves; the workflow parses no posted body for whose it is.

## Evidence (summarised here; `shape.md` holds the rows)

- **What an unmarked post has beside it:** 90 of 122 reviews have their own comment or moved marker; 32 (a round with no finding, the last round on 30 of 36 pull requests) have nothing. Every one of 147 reviews has the whole first line, an empty second and the scope sentence. Every one of 440 thread replies opens with the round and a colon and holds `· decided by: `. No reply has anything beside it on GitHub.
- **Whole-line tests over both records:** every review, reply and PR comment reads as today (147, 440, 173).
- **Renders:** the marker shows nothing in any placement. Line 2 is hidden inside a code span, `<pre>`, an HTML comment, a link, emphasis, `$$`, `<xmp>` and `<textarea>` opened on line 1; it is shown only when line 1 is itself a fence, which is not Redline's first line. The last line is shown inside a top-level fence left open. The end of line 1 is shown inside a code span that closes later.
- **The one layout change:** a reply whose free text runs on to a second line gets a paragraph break under its first line where it had a line break. None of the 440 real replies has that shape.
- **0.5.2's readers on these placements:** `has-review`, `last-round`, `prior-findings`, `human-review` (three selectors) and `last-human-review` print exactly what they print for 0.5.2's own posts. The reply text 0.5.2 hands on holds the marker as a line.

## Tasks

Each task is one commit of yours. The tasks share `scripts/redline-gh.sh` and `tests/gh-test.sh`, so I build one, stop, and you commit before the next. Every new case runs red before green. `docs/scripts.md` quotes the script's header and moves with it in the same commit. shellcheck (`-S warning`, as CI runs it) runs before each boundary.

### Task 1: Save spec documentation

`agent-os/specs/2026-12-02-1010-146-marker-on-redlines-own-posts/` with `plan.md` (this plan), `shape.md` (scope, decisions 1 to 16, the defaults, both tables, every evidence row, Behaviour that changes on purpose, For you to open, For you to add), `standards.md`, `references.md`.

### Task 2: The marker library and the four writers

- `scripts/redline-gh.sh`: the jq library (`mark`, `marked`, `unmarked`, the kinds and their opening lines); `post-review` marks the placed body; `reply` and `comment` mark the file's text; `defer issue` writes the issue's line 1. A file that opens with none of Redline's first lines is posted as written with one stderr line. Header updated.
- `tests/gh-test.sh`: the shim answers `reply`, `gh pr comment` and logs what each posted. Cases: each kind posted with its marker on its line; a file of another shape posted unmarked with the stderr line; a body that already holds the marker at its position is not marked twice.
- **Earlier pins this task edits,** each by the marker line alone: the four `post-review:` cases that pin a whole posted body, and `defer issue: the body is everything after the empty second line`.

### Task 3: `has-review` and `last-round`

- A round counts from a review that is marked or holds whole lines. Both read the pull request's inline comments as well, for the whole-line test.
- Fixtures: a pull request as this release posts it (made by the writers through the shim and served back, so the reader reads what the writer wrote), and one with a teammate's review in T1, T2 and T2 open.
- Cases: Redline's own review beside the teammate's of each text; an unmarked review by each half of the whole-line test; a marker on line 1, on line 3 and of another kind proves nothing.

### Task 4: `prior-findings` and `review-comments`

- Which review is Redline's, by the library. A finding's reply is the newest reply of a round in its thread that is marked or holds whole lines. `reply.body` and `review-comments`' `body` are printed without the marker at its position.
- Cases: a teammate's reply (T1 with the colon, T2, T2 open) beside Redline's own; a finding never answered stays `none`; a marker quoted in a reply's fenced block is printed as it is; a reply posted as a PR comment with its marker on line 3 reads from line 4.

### Task 5: `human-review` and `last-human-review`

- Redline's reviews and replies by the library; the answers marker is read only on a reply that is Redline's; a pass is counted from a Redline reply, a reply posted as a PR comment or a summary.
- Cases: a teammate's review, inline comment and reply that open with Redline's words, beside Redline's own of each kind (the cases #146 asks for); the comment before a teammate's reply stays open; `latest`, `@login` and an id.

### Task 6: `defer`'s lookup

- An issue is the filed one when its last line is the draft's and it carries the marker on line 1, or holds the three items.
- **Earlier fixture this task edits:** the issue of `defer issue, no record but the issue exists` gains the items, as every issue Redline filed has them. No expected text of that case changes.
- Cases: a teammate's issue ending with the line (plain, quoting the marker in a closed fence, in an open one) is not taken and the issue is opened.

### Task 7: `pr-comments` by position

- Printed from `gh pr view <n> --json comments,reviews` in gh's layout, each body through `unmarked`.
- Measured first, read-only: the output against `gh pr view --comments` on all 46 pull requests of the two records, with any state the 8 did not hold (an approval with no body, a hidden comment). A difference is put to you before the task goes on.
- Cases: the layout pinned on a fixture; the marker off at its position in a review, a handoff, a cap-hit comment, a summary and a reply posted as a PR comment; a marker quoted in a fenced block printed as it is.

### Task 8: Docs, and what `be51917` added

- `README.md`, Known limits: the item `be51917` added is removed. Added, in words and citing this spec: a text that copies Redline's whole lines still counts; an answers marker in a fence left open; a first line edited by hand is believed. The line on the GitHub agent's own checks names the mapping after a skipped post.
- `docs/running.md`: the sentence `be51917` added is removed. "What each reader takes" says what proves a post, where each marker sits, the whole-line tests, and how to post by hand (through the script). The posted-text section names the one layout change.
- `docs/upgrading.md`: "Two Redline versions on one pull request (0.5.3, #146)", from Task 9's measurements.
- `tests/loop-test.mjs`: the `statements:` check `be51917` added is removed; pins for the new statements.

### Task 9: Version, the sweep, the tables as built

- 0.5.3 in `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` and `REDLINE_VERSION`.
- **The sweep,** the testing standard's way (the whole harness once under each script, the base's version constant set to the built one): expected identical in every scenario, since the workflow changes by that constant alone. Any difference is put to you.
- **Tables A and B as built,** every row with T1, T2 and T2 open, by the real script and the workflow under the harness. Done when every row holds; B14 is recorded as left.
- **Two versions, both ways, on the built code:** 0.5.2's readers (`git show main:scripts/redline-gh.sh`) on what 0.5.3 posts, the reply text it hands on rendered where 0.5.2 reposts it; 0.5.3's readers on what 0.5.2 posted (the fixtures and both records).
- **Mutations:** each clause of the library is mutated and must go red: a marker's line, its kind, the opening-line test, each half of each whole-line test, `unmarked` at a position only.
- The case of For you to open, 2 is measured as built and its draft corrected to what is left.

### Task 10: Verification Gate

`.claude/redline/checks.sh --baseline` green; the Docs entries below each with its commit; the standards retrospective put to you (apply, adjust or none) and applied in its own commit; `plan.md`'s As built.

Docs entries:

- `scripts/redline-gh.sh`: `docs/scripts.md` (the header), `docs/running.md` ("What each reader takes", "How the review is posted"), `README.md` (Known limits), `docs/upgrading.md` (the new section).
- `workflows/redline-loop.js`: no reader-facing change; the version constant.
- `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json`: `docs/upgrading.md`, the new section.

## Behaviour that changes on purpose (for `shape.md` and the PR description)

- A teammate's review, comment, reply or issue that opens or ends with Redline's words is no longer read as Redline's.
- Every review, reply, comment and issue posted through the script carries a hidden marker line, so what is on GitHub differs from the run's record files by that line, as a moved comment already does.
- A reply whose free text runs on to a second line shows a paragraph break under its first line.
- A comment that opens `Redline round N` with no colon, or with no `· decided by: `, is a teammate's comment to a human review pass.
- `has-review` and `last-round` read the pull request's inline comments too.
- `pr-comments` is printed by the script from gh's JSON, in the same layout.
- An unmarked issue that ends with Redline's line but lacks the three items is not found by `defer`'s lookup.

## For you to open (drafted in `shape.md`, in the form of this repository's issues)

1. **Retire the whole-line test for posts with no marker.** What must be true first: no open pull request on a repository in use holds a Redline post without the marker that a later run would read (a read-only sweep like this spec's shows it); posting by hand through the script is documented; and one release in which the script says on stderr when a whole-line test decided a read has shown none.
2. **Read an answers marker only where a reply cannot show it as code.** The measured case: a reply that opens with Redline's words, then a fence left open that quotes `<!-- redline:answers 1005 -->`, was read as answering 1005 alone, so 1008 was reported open and 1005 hidden. After this spec that holds for a teammate's text. Left: a reply that is Redline's, marked or by whole lines, whose text leaves a top-level fence open above the answers line.

## For you to add

- **To #82:** the reply `classify` reads is now told by the marker or by whole lines; a reply reworded by hand goes through `redline-gh.sh reply` or keeps its opening and its owner.
- **To #147:** a fourth read of the same kind, the mapping after a skipped post, with its measured case; and that the new subcommands decide through this spec's one reader.
- **To #145:** the three item lines of a filed issue are now what tells an unmarked one, so a change to a draft's layout keeps them at line starts.

## Standards applied

`process/docs-gate`, `process/release`, `process/internal-notes`, `process/standards-retrospective`, `prompts/attribution` (the marker says `redline`, never a model or vendor), `scripts/bash-conventions`, `testing/tests` (a case with every change, red before green, the sweep, mutations, fixtures large enough), `workflow/agents` (Redline's comments are told by id in the sweep, never by author), `workflow/replay` (no prompt changes; a run never crosses a version).

## Verification

- `tests/gh-test.sh` after every task; `.claude/redline/checks.sh --baseline` at Task 10 (its nine commands).
- `shellcheck -S warning scripts/*.sh tests/*.sh .claude/redline/checks.sh` before every commit boundary.
- Task 9's four measurements: the sweep, both tables as built, two versions both ways, the mutations.
- Nothing is posted to GitHub by any test or measurement. I make no commit and stage nothing.

## As built

Built 2026-12-02 on `bugfix/146-…`, one commit a task, each made by @michaelfromtheoutfit.

| Task | Commit | What it holds |
|---|---|---|
| 1 | `9e583cf` | the spec folder |
| 2 | `7f8b131` | the marker library; `post-review`, `reply`, `comment` and `defer` write the marker |
| 3 | `30baca7` | `has-review`, `last-round` |
| 4 | `9e18a60` | `prior-findings`, `review-comments` |
| 5 | `80d40f9` | `human-review`, `last-human-review` |
| 6 | `9970b70` | `defer`'s lookup |
| 7 | `7e0834b` | `pr-comments` from gh's JSON |
| 8 | `30ee925` | README Known limits, `docs/running.md`, `docs/upgrading.md`, the loop test's statement pins |
| 9 | `194839a` | 0.5.3; the cases the mutations asked for; the `pr-comments` fixture as JSON; two standards sentences |

### Where the build differs from the plan

- **Task 2.** A reply posted as a PR comment has a kind of its own inside the library (`body-reply`); the marker it writes is `<!-- redline:reply -->` as planned. Two cases beyond the plan's list: a header that names another finding than its marker, and a third line that is not empty, are each posted as written.
- **Task 3.** PR 28 is made in the harness from what the writers sent the fake `gh`, not kept as a fixture file. The fake serves a pull request with no line of its own from its three files. `has-review` and `last-round` use `gh api --slurp`. `has-review <n> 02` reads as round 2.
- **Task 4.** `unmarked` takes the kinds the script posts where the body was read from. PR 28 was rebuilt with finding lines and with round 11, a review only its marker tells, and three of Task 3's cases changed with it (`last-round` on PRs 28 and 29 expects 11). `prior-findings` reads a round only from a first line that is the round alone.
- **Task 5.** `last-human-review` uses `gh api --slurp`. The teammate's later replies in the fixture were first numbered below Redline's own and read as answered; they are numbered above, as GitHub would number them.
- **Task 6.** Three earlier fixture issues gain the three items, where the plan named one.
- **Task 7.** Decision 17. A hidden comment is left out. The fake refuses `gh pr view --comments`. The count of lines first given to the person, 19,578, was wrong: gh's text on the 46 pull requests is 9,789 lines.
- **Task 8.** The two-version measurement was done here, since the upgrade note states it. The script's header spells the three markers `comment` writes. A sixth statement pin: the README naming the agent's mapping after a skipped post.
- **Task 9.** The expected text of `pr-comments` moved from a `.txt` to one JSON string: git had stored the `.txt` without its carriage returns (`core.autocrlf` is `input` here), so Task 7's layout case would have failed on a clone. Two standards sentences that state what the code does were brought in line here, not with the tasks that changed the code. The first mutation run was stopped after four mutations and all 72 were run six at a time.

### The harnesses

| Harness | Before | As built |
|---|---|---|
| `tests/gh-test.sh` | 313 passed | 429 passed, 0 failed |
| `node tests/loop-test.mjs` | 2284 passed | 2289 passed, 0 failed |

The gh cases by task: 31, 19, 17, 14, 12, 14 and, from the mutations, 9. The loop test lost the check `be51917` added and gained six statement pins.

### Tables A and B as built (Task 9)

Run on the built script against the shaping run's pull requests, with T2 and T2 open quoting the marker as built. 0.5.2's script on the same texts printed what it printed at shaping.

| Row | Call | 0.5.2 | As built |
|---|---|---|---|
| B1 | `has-review 2`, a teammate's review T1, T2, T2 open | 0, 0, 0 | 1, 1, 1 |
| B2 | `last-round`, the same | 2, 2, 2 | 1, 1, 1 |
| B2 | the workflow, finishing round 1 | error at Finish, no handoff | `done`, handoff posted |
| B2 | the workflow, a fresh launch | `Redline round 3` | `Redline round 2`, "Round 1 is already on this PR" |
| B3 | `prior-findings`, the findings | R1-1, R1-2 | R1-1, R1-2 |
| B4 | `prior-findings`, R1-1 after a teammate's `Redline round 1: …` | `decided`, 1007 | `declined`, 1003 |
| B4 | the workflow's handoff, Earlier rounds | the teammate's words as Redline's decision | Redline's own reply |
| B4 | R1-1 never answered by Redline | `decided`, never carried | `none`, carried into round 2 |
| B5 | a teammate's PR comment opening with a body reply's header, bare and behind a fence | `declined`, 1003 | the same |
| B6 | `human-review @marcamos`, `latest`, the review's id | nothing | comment 2001 and the review's body, in all three, for T1, T2 and T2 open |
| B7 | `human-review @marcamos`, a plain comment then T1 | `[]` | `[1005, 1006]`, for T1, T2 and T2 open |
| B8 | the same with an answers marker in a fence left open | `[1008]` | `[1005, 1008, 1009]` |
| B9 | an answered review body | holds | holds (the gh harness, PR 12) |
| B11 | `last-human-review`, T1, T2, T2 open | 4 | 0 |
| B12 | `defer`, a teammate's issue ending in Redline's line, T1, T2, T2 open | taken, taken (open), opened (closed) | opened in all three |
| B13 | the sweep's line for the carried finding | no sweep (the finding read `decided`) | `resolve-threads 114 1001 200`: the root and this run's reply, not the teammate's 1007, so the script leaves the thread open |
| B14 | `review-comments`, the rows opening `**R1-` | 1001, 1002, 2003 | the same; left to #147 |
| A2 | a teammate's inline comment opening as a finding's | not a finding; kept by `human-review` | the same |

The second draft's case, on the built script: a reply that is Redline's (marked, and again by whole lines alone) leaves a fence open above `<!-- redline:answers 1105 -->`; `human-review` reads the line as written, so 1105 is answered and 1108 open. `shape.md`, For you to open, 2 says what that leaves.

### The sweep (Task 9)

The whole loop harness once under `main`'s workflow with its version constant set to 0.5.3, and once under the built one, each call hashed over its label, prompt and options, and each result hashed: 889 scenarios, 14,721 calls, every scenario identical. With the constant set, the two scripts are the same bytes. No difference was put to the person.

### Docs entries (gate step 10)

- `scripts/redline-gh.sh`: `docs/scripts.md`, the quoted header, in each of `7f8b131`, `30baca7`, `9e18a60`, `80d40f9`, `9970b70`, `7e0834b` and `30ee925`; `docs/running.md` ("What each reader takes", "The marker"), `README.md` (Known limits) and `docs/upgrading.md` ("Two Redline versions on one pull request (0.5.3, #146)") in `30ee925`.
- `workflows/redline-loop.js`: no reader-facing change; the version constant (`194839a`).
- `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json`: `docs/upgrading.md`, the section above (`30ee925`); the version itself in `194839a`.

### The gate (Task 10)

- `.claude/redline/checks.sh --baseline` at `194839a`: `ok` true, each of its nine checks exit 0 (syntax, validate, guard, loop, prefs, gate, setup, gh, background).
- The same again over the working tree with the eight standards lines applied: `ok` true, each of the nine exit 0.
- `shellcheck -S warning` over `scripts/*.sh`, `tests/*.sh` and `.claude/redline/checks.sh`, as CI runs it: clean, before every commit boundary and after the last edit.
- Docs (step 10): the entries above, each with its commit.
- Version (step 11): 0.5.3 in the manifest, the marketplace entry and `REDLINE_VERSION`; the setup test holds the three to each other.
- Standards retrospective (step 12): eight lines proposed, all applied on the person's answer, in a commit of their own (`shape.md`, Standards retrospective).
- Spec folder (step 13): this section, and the decisions and defaults taken while building in `shape.md`.

Left to the person: the standards commit and this record's commit; the pull request and its description; the two drafted issues under For you to open and the three comments under For you to add in `shape.md`; the tag and the changelog entry after the merge.
