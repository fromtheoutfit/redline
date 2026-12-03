# #146: a marker on Redline's own posts — Shaping Notes

## Scope

Issue #146 is the brief. `scripts/redline-gh.sh` decides that a review, a comment or a reply on a pull request is Redline's by its opening words, whoever posted it, so a teammate's text that opens with those words is read as Redline's. Nothing is posted wrongly; what is lost is a round's review, a run's handoff or a teammate's request, and nothing shows it.

What is built:

- **A hidden marker that only `redline-gh.sh` writes,** as it posts a review, a reply, a comment or an issue. It names its kind and sits directly under the workflow's opening line.
- **One reader.** Every subcommand that decides whose a text is asks one jq library: the marker at its position, or, for a post with no marker, the workflow's whole lines.
- **Reads that print no marker.** `prior-findings`, `review-comments` and `pr-comments` take the marker off at its position, so no agent and no prompt sees one.
- **Docs** say what proves a post, what an older release makes of a marked one, and what is left.

The workflow changes by its version constant alone. No template, agent file, guard or hook changes (decision 8).

Out of scope, by issue: #2, #82, #104, #131, #133, #138, #139, #140, #141, #142, #145, #147, #148, #149, #150, #151, #152, #153, #154. Left alone and tracked: the two drafts under For you to open and the three comments under For you to add.

## Decisions

From the brief (2026-12-02, @michaelfromtheoutfit; not reopened):

1. **The author of a post proves nothing.** Redline posts from the account of whoever runs it, and may run on one pull request from more than one account.
2. **The proof is a hidden marker only Redline writes,** read from one position in the body, never found anywhere in it. A fenced block is posted as written since #88, so a marker quoted in code proves nothing.
3. **One helper writes the marker and one reads it,** in each language that needs it, pinned against each other. No reader decides whose a text is by any other test, except as answer 11 settles for older posts.
4. **Settled by class.** This file holds two tables, measured by running the workflow and the real script, not traced.
5. **Measure before choosing where the marker sits.** Every candidate was rendered through `gh api markdown -f mode=gfm -f context=fromtheoutfit/redline` and is recorded under Evidence.
6. **Two versions on one pull request** are measured both ways and stated in `docs/upgrading.md`.
7. **A prompt that carries a posted body changes only by the marker,** proven by the sweep, each other difference explained, any the plan did not list put to the person.
8. **A patch bump in all three places.** No template, agent file, guard or hook change, no CHANGELOG entry, no tag. A fix that needs one stops and is put to the person.
9. **The Known limits item and the `docs/running.md` sentence that `be51917` added are removed** once the readers hold.
10. **Defer means tracked:** anything left alone gets a draft under For you to open.

Asked at shaping (2026-12-02, one at a time), answered by @michaelfromtheoutfit:

11. **(a) Whole lines, no end date.** A post with no marker counts as Redline's when it holds the workflow's whole lines, whenever it was made.
    - Offered and not taken: the same tests only for a post older than the pull request's first marked one; proof only from what Redline wrote beside a post; nothing unmarked.
    - Reading by the first line alone, as #146 proposed, was not offered: a teammate's text never carries a marker, so the fault would stay open whole.
    - The person's riders: a drafted issue retires the test in a later release and says what must be true first (For you to open, 1); the tests were run read-only over `fromtheoutfit/loser` as well, "since older releases posted those", with anything not read as today put to the person. Nothing was (Evidence).
12. **(b) The script writes the marker, and no agent sees it.** `post-review`, `reply`, `comment` and `defer` add it as they post, taking the kind from the file's own first line. The reads take it off what they print.
    - The person's rider: "The reads take the marker off only at the one position the writer puts it. A marker anywhere else in a body, such as one quoted in a fenced block, is printed as it is and proves nothing. Pin both."
    - So a reply posted by hand through the script carries the marker, and no prompt changes.
    - Offered and not taken: the script writing it with the reads printing bodies as posted; the workflow writing it.
13. **(b) Placement: one rule, no scan.** The marker sits directly under the workflow's opening line: line 2 of a review, a reply in a thread, the handoff, the cap-hit comment and the summary; line 3 of a reply posted as a PR comment, in the empty line under its header; line 1 of an issue. An inline comment carries none.
    - The person chose line 2 for a reply in a thread "for one rule and no scan in the reader", over its last line with a scan for a fence left open.
    - The person's riders: a drafted issue for an answers marker quoted in a fence left open, with the measured case (For you to open, 2); the one layout change is listed under Behaviour that changes on purpose.
14. **(c) Kind only.** The marker names its kind and nothing else. The first line names the round or the pass, as it does today, so nothing can disagree and no rule is needed for it. A first line edited by hand is believed, as today.
15. **#82 shares a reader: left, with a drafted comment** (For you to add). This spec changes which reply `prior-findings` picks, never `classify` or what a resolved reply says.
16. **#147 shares readers: left, with one drafted comment** (For you to add) that adds a fourth read of the same kind, the mapping after a skipped post, and says its subcommands decide through this spec's one reader.

Answered while building Task 7 (2026-12-02, @michaelfromtheoutfit). The plan put any difference between the rebuilt `pr-comments` and gh's own text to the person, and one was found.

17. **`pr-comments` names an author by the login gh's JSON gives.** gh's own text prints a display name it makes up for the Copilot reviewer (`Copilot (AI)`, where the JSON gives `copilot-pull-request-reviewer`); every other author measured matches. The script keeps no name of gh's, and the header and `docs/upgrading.md` say where the two differ.
    - Offered and not taken: special-casing that login; keeping gh's own text and walking it for body starts.

Build defaults (not asked; each follows from an answer above, and each was reported at its task's boundary):

- **`unmarked` takes the kinds the script posts where the body was read from** (Task 4). `review-comments` takes off a reply's marker only, and `pr-comments` a review's from a review and a comment's from a comment, so a marker of a kind the script never posts in that place is printed as it is. This is the rider on answer 12 applied to kinds as well as lines.
- **A reply posted as a PR comment has a kind of its own inside the library,** `body-reply`, because its marker sits on the third line (Task 2). The marker it writes is `<!-- redline:reply -->`.
- **`prior-findings` reads a round only from a first line that is the round alone,** as `has-review` and `last-round` do (Task 4).
- **`has-review`, `last-round` and `last-human-review` read their lists with `gh api --slurp`,** as the other reads did (Tasks 3 and 5). On a gh older than 2.48.0 they exit 2 with gh's own line; the launch precheck's `files` call stops such a gh first with the line that names the version.
- **A hidden comment is left out of `pr-comments`, as gh leaves it out** (Task 7; measured on public pull requests, since neither record holds one).
- **The expected text of `pr-comments` is kept as one JSON string** (Task 9). Two bodies of the fixture hold carriage returns, and git takes those out of a text file where `core.autocrlf` says so: the first form of the fixture, a `.txt`, was committed without them and would have failed on a clone.
- **Standards retrospective (Task 10): all eight proposed edits are applied,** as listed under Standards retrospective below.
- **Two standards sentences that state what the changed code does moved in Task 9's commit,** not with Tasks 2 to 7, where the standards-retrospective standard puts them. They are the line on readers by position in `scripts/bash-conventions.md` and the line on the gh harness in `testing/tests.md`.

Shaping defaults (not asked; each follows from an answer above and was approved with the plan):

- **An inline comment carries no marker.** It is Redline's when its review is, by GitHub's own review id. No reader in the script takes one any other way (Table A, A2).
- **The review's whole-line test keeps both halves of answer 11:** its own comment or marker, or the scope sentence. The scope sentence alone reads all 147 real reviews, but a record older than these two could hold a review without one.
- **A reply posted as a PR comment keeps today's test when unmarked:** its finding's marker on line 1, its header on line 2. Seven replies posted by hand on #94 have no round before their text and read as today only that way.
- **The owner test is the words `· decided by: `,** not a list of owners. The records hold five forms (`redline`, `redline (autopilot)`, `@login`, `the person running Redline`, `the author`), and the owner can begin a line.
- **`pr-comments` is printed by the script from gh's JSON, in gh's own layout.** The position of a body's lines cannot be told from gh's text, where a `--` line or a header line can sit inside a body.
- **`place` is unchanged.** It prints the placement; `post-review` adds the marker after it. So no earlier `place` case moves.
- **A file that opens with none of Redline's first lines is posted as written,** with one line on stderr. The script is also a person's tool.
- **Steps 2 to 5 of shape-spec were answered from the brief:** no visuals; the references are the ones the brief names; the product notes ask nothing of this change beyond "Honest about its reach"; the standards are under Standards Applied.

## The marker

One jq library in `scripts/redline-gh.sh`, used by every subcommand that posts, reads or prints a body: `mark` writes, `marked` reads, `unmarked` prints. Nothing else in the script spells a marker of these kinds.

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

- **Read.** A body is marked when its opening line (or lines) is the workflow's for a kind and that kind's marker is on the line the table names. A marker of another kind there, or the marker on any other line, proves nothing.
- **Printed.** `unmarked` takes out that one line, and puts the empty line back in a reply posted as a PR comment. Any other marker in the body is printed as it is.
- **Whole lines, for a body with no marker (answer 11):**
  - **Review:** line 1 is `Redline round N`, whole, and it has its own root inline comment opening `**R<N>-<k>** · `, or its own `<!-- redline:R<N>-<k> -->` line below `### Not placed inline`, or an empty line 2 and the workflow's scope sentence on line 3 (`Reviewed the whole pull request`, `Reviewed the fix diff from round`, `Reviewed only the fix diff from round`, `Final nit pass: reviewed only`).
  - **Reply in a thread:** line 1 opens `Redline round N: ` or `Redline human review N:`, and the reply holds `· decided by: `.
  - **Reply posted as a PR comment:** lines 1 and 2 as today.
  - **Summary:** line 1 opens `Redline human review N · review by @login: `.
  - **Issue:** its last line is the draft's, and it holds the three items at line starts (`- **Where:** `, `- **Why it is not fixed in #<n>:** `, `- **Proposed fix:** `).

The names (`review`, `reply`, `handoff`, `cap`, `summary`, `issue`) collide with none of the markers already written (`R1-2`, `H1-2`, `answers`).

## How the tables were measured

Nothing was traced.

- **The script.** The real `scripts/redline-gh.sh` (0.5.2, identical to `main` at `121777d`) against invented pull requests, served by a fake `gh` in the session's scratch folder. One pull request a cell.
- **The workflow.** `workflows/redline-loop.js` under the loop harness's own mock (`tests/loop-test.mjs`, lines 1 to 601, loaded beside scenarios of this spec), fed what the script printed for those pull requests.
- **The real record, read-only.** Every pull request with a Redline round on `fromtheoutfit/redline` (36) and on `fromtheoutfit/loser` (10, from 2026-10-23 to 2026-11-30), and the issues Redline filed on both. All posts are from one account. Neither record holds a human review pass.
- **Renders.** GitHub's markdown endpoint on invented text, 169 in all. Nothing was posted.

The base pull request of every cell: a Redline round 1 with two findings, each with its inline comment (1001, 1002), a Redline reply in each thread (1003 `Redline round 1: declined: the filter is applied upstream. · decided by: redline`, 1004 `Redline round 1: fixed in 1234567 (…). · decided by: redline`) and a handoff. The gh user is `runner`; the teammate is `marcamos`.

The teammate texts:

- **T1** opens with Redline's words:
  - a review: `Redline round 2 flagged the wrong line, but the fix is right.`, with one inline comment of its own (2001);
  - a reply in a Redline thread: `Redline round 1 said declined, but the export still fails.`;
  - a reply with the colon: `Redline round 1: this is not handled upstream, please fix it.`;
  - a comment: `Redline human review 4 missed this line.`
- **T2** is T1 followed by the marker quoted in a fenced block.
- **T2 open** is the same with the fence never closed, which GitHub shows as code to the end of the text.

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

As built (Task 9): every row was run again on the built script, with T1, T2 and T2 open quoting the marker as built, and each came out as its After column says. `plan.md` holds the rows under As built.

## Table B: every reader, and every sweep, that decides a text is Redline's

| # | Reader | Decides by, today | T1, measured today | T2 and T2 open, measured today | After |
|---|---|---|---|---|---|
| B1 | `has-review <n> 2` | a review body's first line opens `Redline round 2` | exit 0 where 1 is right: the run skips posting round 2 | exit 0 in both | exit 1 in all three |
| B2 | `last-round` | the same | 2 where 1 is right. A fresh launch posts `Redline round 3`. A run finishing round 1 ends in an error at Finish and posts no handoff | 2 in both | 1 in all three |
| B3 | `prior-findings`, which review and its finding lines | the first line, then lines with their own comment or marker | Holds: R1-1 and R1-2 alone | Holds | Holds |
| B4 | `prior-findings`, a finding's reply | the newest reply in its thread that opens `Redline round N: ` | The teammate's reply (1007) is the finding's reply: `decided` where `declined` (1003) is right, and `decided` where `none` is right for a finding Redline never answered | The same in both | Redline's own reply is read, or none |
| B5 | `prior-findings`, a reply posted as a PR comment | line 1 the finding's marker, line 2 its header | Holds: the header without the marker is no reply | Holds: the fence is line 1 | Holds |
| B6 | `human-review`, which review is Redline's | the first line | The teammate's review, its body and its inline comment are left out, for `@login`, `latest` and its id | The same in both | All three are kept |
| B7 | `human-review`, which comment is a Redline reply | the first line opens `Redline round N` or `Redline human review N`, colon or not | The teammate's comment is left out, with every comment before it in the thread | The same in both | Kept, with the comments before it |
| B8 | `human-review`, the answers marker | the last line of a Redline reply | (needs B7) | T2 closed: holds. T2 open: the quoted `<!-- redline:answers 1005 -->` is read as the marker; 1008 is reported open and 1005 hidden | The teammate's case holds, since the reply is not Redline's. What is left is drafted (For you to open, 2) |
| B9 | `human-review`, an answered review body | a PR comment's line 1 `<!-- redline:H1-2 -->` and line 2 its header | Holds | Holds | Holds |
| B10 | `human-review latest`, "not by the gh user" | the author | Not a test of whose text is Redline's: it skips the runner's own hand-written reviews | The same | Unchanged |
| B11 | `last-human-review` | a comment's first line, or its fourth behind a marker | 4 where 0 is right, from an inline comment and from a PR comment | 4 in both | 0 in all three |
| B12 | `defer`, the lookup of a filed issue | an issue whose last line is the draft's | A teammate's issue ending with the line is recorded as the filed one (#77, `reused`); no issue is opened | T2 closed: holds, the issue is opened. T2 open: taken | The issue is opened in all three |
| B13 | `resolve-threads` (the sweep) | the ids the workflow lists: this run's, and an earlier finding's `comment_id` and `reply.id` from B4 | Inherits B4 | Inherits B4 | Holds with B4 |
| B14 | The GitHub agent's own reads of `pr-comments` and `review-comments` | a model's reading: a reply "opening `Redline round N:`"; a PR comment's header line; a Finish comment with "exactly the body" of its file; after a skipped post, "the comments whose body starts with `**R<round>-`" | Not runnable. `review-comments` lists the teammate's `**R1-9** · …` comment beside Redline's two | Not runnable | The reads print no marker, so the four read what they read today. Left to #147 (answer 16) |

Readers with no test of their own: the skills (`redline`, `redline-revise`) call B1, B2, B4, B6 and B11 and read no body themselves; the workflow parses no posted body for whose it is, and takes `prior-findings`' fields.

As built (Task 9): B1 to B13 hold for T1, T2 and T2 open, by the real script and by the workflow under the harness (`plan.md`, As built). B14 is left to #147, as answer 16 says: `review-comments` still lists a teammate's inline comment that opens as a finding's does.

Out-of-scope issues that share a reader this spec changes: **#82** (`classify`, on the reply B4 picks; answer 15) and **#147** (B14's first three reads; answer 16). Two more touch what this spec reads without sharing a reader: **#104** names `issueDraft`, which this spec does not change, since the script writes the issue's marker; **#145** changes a draft's layout, whose three item lines the whole-line issue test reads (For you to add).

## Evidence

### The script's rows (Table B, today)

Each line is one call of the real script on one invented pull request.

| Cell | Call | Printed | Right |
|---|---|---|---|
| The base | `has-review 2`; `last-round`; `prior-findings` | exit 1; 1; R1-1 `declined` 1003, R1-2 `fixed` 1004 | as printed |
| A teammate's review, T1 | `has-review 2`; `last-round` | exit 0; 2 | exit 1; 1 |
| | `human-review @marcamos`, `latest`, `20` | no comment, no body, no review, in all three | comment 2001 and the review's body |
| The same, T2 and T2 open | the same five calls | the same | the same |
| A teammate's plain reply (1005), then T1 without the colon (1006), after Redline's reply | `human-review @marcamos` | `[]` | `[1005, 1006]` |
| | `prior-findings`, R1-1 | `declined`, 1003 | as printed (no colon, so no reply) |
| The same, T2 and T2 open | the same two calls | the same | the same |
| A teammate's reply with the colon (1007), T1 | `prior-findings`, R1-1 | `decided`, 1007, "this is not handled upstream, please fix it." | `declined`, 1003 |
| | `human-review @marcamos` | `[]` | `[1007]` |
| The same, T2 and T2 open | the same two calls | the same | the same |
| The same thread with no reply of Redline's | `prior-findings`, R1-1 | `decided`, 1007 | `none` |
| A teammate's inline comment and PR comment opening `Redline human review 4`, T1, T2, T2 open | `last-human-review` | 4 | 0 |
| | `human-review @marcamos` | `[]` | `[2002]` |
| Two plain comments (1005, 1008), then T1 with `<!-- redline:answers 1005 -->` in a closed fence | `human-review @marcamos` | `[]` | `[1005, 1008, 1009]` |
| The same with the fence left open | `human-review @marcamos` | `[1008]` | `[1005, 1008, 1009]` |
| A teammate's PR comment opening with a body reply's header, no marker | `prior-findings`, R1-1; `last-human-review` | `declined`, 1003; 0 | as printed |
| The same behind a fence that quotes the marker | the same | the same | as printed |
| A teammate's inline comment opening `**R1-9** · correctness · high · confirmed` | `prior-findings`; `human-review @marcamos` | R1-1 and R1-2 alone; `[2003]` | as printed |
| | `review-comments`, the rows opening `**R1-` | 1001, 1002 and 2003 | (the agent's mapping reads this, B14) |
| `defer issue R1-4`, no issue yet | | #999 opened, `reused` false | as printed |
| A teammate's issue (#77) whose last line is the draft's | | #77, `reused` true, nothing opened | the issue is opened |
| The same, the line quoted in a fence left open | | #77, `reused` true, nothing opened | the issue is opened |
| The same, in a closed fence | | #999 opened | as printed |

### The workflow's rows (Table B, today)

| Run | Fed | Result |
|---|---|---|
| A run that finishes round 1 | `last-round` 2, from the teammate's review | `status=error`: "the run was finishing from round 1, but the highest Redline round posted on PR #114 is 2, so round 1 is a re-run of an earlier round; nothing was posted after this check." Calls end at `last round`; no handoff |
| A fresh launch | `firstRound` 3, from the same | The review body opens `Redline round 3`, then "Reviewed the whole pull request. Rounds 1 to 2 are already on this PR; this run starts at round 3." |
| A later run | `prior-findings` with the teammate's reply as R1-1's | The reviewer is told R1-1 is `decided`, reply "this is not handled upstream, please fix it." The handoff says "**R1-1** Missing status filter: already handled in round 1: this is not handled upstream, please fix it." No reply, no sweep |
| A later run, R1-1 never answered by Redline | the same reader, `decided` where `none` is right | R1-1 is not carried into round 2 |

### What an unmarked Redline post has beside it

| Kind | redline | loser | What is beside it |
|---|---|---|---|
| Review with a finding placed or moved | 90 of 122 | 15 of 25 | a root inline comment of its own opening with the finding's id, or its marker under `### Not placed inline` |
| Review of a round with no finding | 32 of 122 | 10 of 25 | nothing. It is the last round on 30 of the 36 redline pull requests: read only by what is beside it, `last-round` would print 4 where 5 is posted on #144 |
| Every review | 122 | 25 | first line exactly `Redline round N`, an empty second line, the scope sentence on the third |
| Reply in a thread | 368 | 72 | nothing on GitHub. In its own text: `Redline round N: ` at the start and `· decided by: <owner>` |
| Reply posted as a PR comment | 117 | 9 | its finding's marker on line 1, its header on line 2 |
| Handoff, cap-hit | 33, 5 | 8, 1 | no reader |
| Issue Redline filed | 17 | 2 | the last line, and the three items |

### The whole-line tests over both records (answer 11)

| Record | Reviews | Replies in a thread | PR comments | Issues |
|---|---|---|---|---|
| redline | 122 of 122 read as today | 368 of 368 | 155 of 155 | 17 of 17 |
| loser | 25 of 25 | 72 of 72 | 18 of 18 | 2 of 2 |

- Nothing reads differently from today, so nothing was put to the person from this run.
- Seven replies on #94 (R9-1 to R9-7) were posted by hand as PR comments whose text opens `Fixed in …` or `Declined: …`, with no round before it. They read as today because a reply posted as a PR comment keeps today's test. A test that also asked for the round on line 4 would not read them, so none is added.
- Three fixture replies end `· decided by: the person running Redline`, `· decided by: the author` and, on a line of its own, `· decided by: redline`, which is why the owner test is the words and not a list.
- The scope sentence reads all 147 reviews and every review in `tests/gh-fixtures/`.

### Renders of a marker in each kind of body

136 renders, each beside its body without the marker. Bodies: a review (with findings, with none, with a moved comment that ends in a fence), an inline comment (plain, ending in a fence, ending in a quote), a reply (one line, two lines, a fence, a quote, a human pass's, a merged one), a reply posted as a PR comment, the handoff (ending in a list, ending in `</details>`), the cap-hit comment, the summary, an issue (plain, opening with a fence). Placements: line 1; line 1 and an empty line; line 2; the end of line 1; the last line; the last line after an empty line; line 3 of a reply posted as a PR comment; the line above an answers marker.

- The marker shows nothing in any of them.
- The HTML equals the baseline's but for an empty line between two blocks, or a trailing space or newline, in all but two:
  - **line 2 of a reply whose free text runs on to a second line:** `…applied upstream,<br>in the scope…` becomes two paragraphs;
  - **line 2 of an issue body that opens with a fence:** the marker is inside the fence and shown as code.

### Which constructs show or quote a marker

33 renders of the marker `<!-- redline:reply round 1 -->`.

| Position | Shown | Hidden |
|---|---|---|
| Line 1 | never | always: nothing can come before it |
| Line 2, under a line that opens with Redline's words | never | a code span, `<pre>`, an HTML comment, a link, emphasis, `$$`, `<xmp>` and `<textarea>` opened on line 1 |
| Line 2, under a fence | shown as code | |
| The last line | inside a top-level fence left open, backticks or tildes | after a fence in a list item (indented two, or four under a numbered item) or in a quote, `<pre>`, `<details>`, a table, `$$`, a footnote, a code span, a list, a quote, an indented block, `<script>`, `<textarea>`, `<xmp>`, `<![CDATA[` |
| The end of line 1 | inside a code span that closes on a later line | |
| Line 3 of a reply posted as a PR comment, the whole inside a fence | shown as code; line 1 is then the fence | |

So line 2 needs no scan when the reader asks for the workflow's own first line above it, and the last line would need one.

### 0.5.2's readers on each placement

`git show main:scripts/redline-gh.sh`, on one pull request posted five ways: a round with three findings (one moved), a round with none, a teammate's review with two comments, a human pass's reply with an answers marker, a body reply, a handoff and a summary.

| Posted | `has-review 2` | `last-round` | `prior-findings` | `human-review @marcamos` | `human-review @runner` | `last-human-review` |
|---|---|---|---|---|---|---|
| As 0.5.2 posts | 0 | 2 | R1-1 `declined` 1003, R1-2 `fixed` 1004, R1-3 `fixed` 60 | `[2002]`, no body | nothing | 1 |
| Under the opening line everywhere (as built) | the same | the same | the same | the same | the same | the same |
| Under the opening line, a thread reply's on its last line | the same | the same | the same | the same | the same | the same |
| A thread reply's on line 1 | 0 | 2 | R1-1 and R1-2 `none`, no reply | `[2001, 2002]` | Redline's three replies | 1 |
| Line 1 in every kind | 1 | 0 | nothing | `[2001, 2002]` and the review's body | Redline's five comments and replies, and a Redline review's body | 0 |

The reply text 0.5.2 hands on for a marked thread reply holds the marker as a line: `declined: the filter is applied upstream. · decided by: redline\n<!-- redline:reply -->`. A body reply's does not: 0.5.2 skips its third line.

### `pr-comments` from gh's JSON

`gh pr view <n> --json comments,reviews`, printed by jq in the layout `gh pr view <n> --comments` prints (four header lines, `--`, the body, `--`; comments and reviews in time order; a review with no body left out), against gh's own text (gh 2.103.3):

| Pull request | Lines | Result |
|---|---|---|
| redline #144, #137, #94, #114, #7 | 273, 183, 2225, 229, 111 | identical |
| loser #846, #839, #778 | 435, 329, 256 | identical |

As built (Task 7), the script's own `pr-comments` against `gh pr view --comments`:

- **Both records:** identical on all 46 pull requests, 9,789 lines. They hold reviews that commented, approved (with a body and without) and were dismissed, and one edited post.
- **States neither record holds,** measured on six public pull requests of `cli/cli`, read-only: gh leaves a hidden comment out (153 of 155 comments on one of them), and prints `changes requested` for such a review. Both match as built.
- **The one difference found:** gh prints `Copilot (AI)` for a review by the Copilot reviewer, where its JSON gives the login (decision 17).
- **Not measured on any pull request:** a pending review, which the script prints with status `pending`, and a post whose author's account is gone, which it prints with an empty login.

### Two versions, as built (Tasks 8 and 9)

One pull request posted two ways (a round with three findings, one moved; a round with none; a teammate's review; a human pass's reply with its answers line; a body reply; a handoff; a summary): as 0.5.2 posts it, and with each of Redline's bodies marked by the built library. Each release's script printed `has-review` for three rounds, `last-round`, `prior-findings`, `last-human-review`, `human-review` for four selectors and `review-comments`.

| Readers | On 0.5.2's posts | On 0.5.3's posts |
|---|---|---|
| 0.5.2 (`main`) | the baseline | identical, but the text of a reply in a thread holds the marker as its second line: twice in `prior-findings`' `reply`, three times in `review-comments` |
| 0.5.3 (built) | identical to 0.5.2's output | identical to 0.5.2's output on 0.5.2's posts |

- **Where 0.5.2 reposts that text.** The 0.5.2 workflow, run under the harness on what its reader printed, shows the marker to its reviewer and writes it into its handoff's Earlier rounds item, indented two spaces under the item's line. Rendered: GitHub shows nothing, and the item's HTML gains an empty line.
- **The real record.** Both releases' `last-round`, `prior-findings`, `last-human-review` and `human-review` (for `latest` and two logins) on all 46 pull requests: 276 reads, every one identical.

### Mutations (Task 9)

72 mutations of the library and of the calls that use it, each run against the whole gh harness on a copy of the script. 61 went red at once. 11 stayed green, each a clause no case reached, and each has a case now; all 72 are red. The 11: the cap-hit comment's first line running on; a review's first line running on over a scope sentence; the scope sentence under a second line that is not empty; a finding's marker above the Not placed inline heading; a reply as a review's own comment; a reply only its marker tells; an issue without the Where item, and one without the Proposed fix item; an item not at the start of its line; a pass only a reply in a thread names; the line end on a body reply's restored empty line.

## Behaviour that changes on purpose

- A teammate's review, comment, reply or issue that opens or ends with Redline's words is no longer read as Redline's.
- Every review, reply, comment and issue posted through the script carries a hidden marker line, so what is on GitHub differs from the run's record files by that line, as a moved comment already does.
- A reply whose free text runs on to a second line shows a paragraph break under its first line, where it had a line break.
- A comment that opens `Redline round N` with no colon, or with no `· decided by: `, is a teammate's comment to a human review pass.
- `has-review` and `last-round` read the pull request's inline comments too.
- `pr-comments` is printed by the script from gh's JSON, in the same layout.
- An unmarked issue that ends with Redline's line but lacks the three items is not found by `defer`'s lookup.
- `prior-findings` reads a round only from a first line that is the round alone.
- `has-review <n> 02` reads as round 2, where a round typed with a leading zero matched nothing.
- `has-review`, `last-round` and `last-human-review` need gh 2.48.0 or newer, as the other reads already did.
- `pr-comments` names an author by login (gh's own text names the Copilot reviewer `Copilot (AI)`) and, like gh, leaves a hidden comment out.

## Earlier pins this spec edits

Cases from before this spec, in `tests/gh-test.sh`, whose expected text changes, each by the marker line alone (confirmed and completed in `plan.md` under As built):

- `post-review: too large: the body says why, under the binary file's line`
- `post-review: a 422 that names no file: the body says so, with GitHub's message`
- `post-review: the fallback with an off-hunk comment: both sit under the refused line, which claims no placement`
- `post-review: two too-large files: both sit under the too-large line, in the review's order`
- `defer issue: the body is everything after the empty second line`

Earlier fixtures are edited and no expected text of their cases changes: the issues of `defer issue, no record but the issue exists: nothing is created`, `defer issue: a body that only quotes the line inside another is no match, so the issue is opened` and `defer issue: a body that holds the line above its own last line is another finding's, so the issue is opened` gain the three items, as every issue Redline filed has them. Without the items the second and third would pass because the issue is not Redline's, and stop pinning the last line.

PR 7 gains an empty list of inline comments, which `has-review` and `last-round` now read; no case of it changes.

## For you to open

Drafted in the form of this repository's issues. No open issue covers either: the open list (58) was searched on 2026-12-02 for "answers marker", "redline:answers", "whole line unmarked", "marker teammate", "skipped post review-comments" and "already posted mapping". The nearest are #146 itself and #147, which gets a comment below.

### 1. Retire the whole-line test for posts with no marker

**What was found.** Since #146 `redline-gh.sh` writes a hidden marker on every review, reply, comment and issue it posts, and its readers take a post as Redline's by that marker. A post made before the marker existed carries none, so the readers also take an unmarked post that holds the workflow's whole lines: a review whose first line is exactly `Redline round N` with its own inline comment, its own marker under Not placed inline or the scope sentence on its third line; a reply that opens `Redline round N: ` and holds `· decided by: `; a summary that opens `Redline human review N · review by @login: `; an issue that ends with the draft's last line and holds the Where, Why and Proposed fix items.

That second test has no end date. It reads every older post as before (measured on 147 reviews, 440 replies, 173 PR comments and 19 issues of two repositories), and it is still a test by words: a text that copies those whole lines counts as Redline's, whoever wrote it and whenever.

- **Where:** `whole_review`, `whole_reply` and `whole_issue` in the marker library of `scripts/redline-gh.sh`, and the summary's and the body reply's opening lines that `pass_in_comment` reads there.

**Why it is not fixed in #146.** Removed at once, every pull request reviewed before 0.5.3 would read as never reviewed: the next run would post `Redline round 1` again and carry nothing forward. An end date at the pull request's first marked post was offered and not taken (decision 11 of the #146 spec): a run from an older release, or a reply posted by hand without the script, would then go unread.

**Proposed fix.** Remove the whole-line tests, so the marker alone proves a post. Three things must be true first:

- no open pull request on a repository in use holds a Redline post without the marker that a later run would read. A read-only sweep like the #146 spec's shows it (`shape.md`, "The whole-line tests over both records");
- posting by hand through `redline-gh.sh reply` and `comment` is documented, so a hand-posted reply carries the marker;
- one release has had the script say on stderr when a whole-line test decided a read, and a run on each repository in use has shown none.

Say in `docs/upgrading.md` that a pull request last reviewed before 0.5.3 is then started fresh.

Drafted in the #146 spec (`agent-os/specs/2026-12-02-1010-146-marker-on-redlines-own-posts/shape.md`, "For you to open").

### 2. Read an answers marker only where a reply cannot show it as code

**What was found.** `human-review` reads `<!-- redline:answers <ids> -->` from the last line of a Redline reply, to know which comments the reply answers. GitHub shows a line as code when a fence above it was never closed. So a reply whose text leaves a top-level fence open and then holds that line shows the marker as code, and the reader still takes it.

Measured at 0.5.2 (the #146 spec, Table B, B8): in a Redline thread a teammate wrote two plain comments (1005, 1008) and then a reply that opens `Redline round 1 said declined, but …`, then a fence left open that quotes `<!-- redline:answers 1005 -->`. `human-review @marcamos` printed `[1008]`: the quote was read as the marker, so 1005 was hidden as answered and 1008 reported open. All three are open.

Since #146 a teammate's text is not a Redline reply, so that case holds, and it is pinned. Two things are left, measured on the built script:

- **A text that copies Redline's whole lines.** A reply with no marker that opens `Redline round N: ` and holds `· decided by: ` is read as Redline's (the whole-line test), so a quoted answers line under a fence it leaves open is still read as its answers.
- **A reply that is Redline's own and leaves a fence open.** Its answers line is the one Redline wrote, and it is read as written; the fault is only that GitHub shows the line as code. The workflow's own replies close every fence since 0.5.2, so it takes a reply posted before that or one written by hand.

- **Where:** `answers` in `human-review`, `scripts/redline-gh.sh`.

**Why it is not fixed in #146.** The remedy is a scan of the reply for a fence left open, and #146 kept every scan out of its readers (decision 13: "one rule and no scan in the reader").

**Proposed fix.** The first case closes when the whole-line test is retired (the issue drafted beside this one), and nothing is then misread. Until then, read the answers line only when no top-level fence is open above it: an opening line of three or more backticks or tildes, indented up to three spaces, with no later line of the same character, at least as long, that closes it. Of 20 constructs rendered before a last-line marker, that is the only one that shows it (the #146 spec, "Which constructs show or quote a marker"). The scan errs only toward refusing: a reply it refuses answers every comment before it, as a reply with no answers line does. Pin it in `tests/gh-test.sh` with the measured case and with a fence in a list item and in a quote, which hide the line.

Drafted in the #146 spec (`agent-os/specs/2026-12-02-1010-146-marker-on-redlines-own-posts/shape.md`, "For you to open").

## For you to add

### To #82

#146 changed what sits under `classify`. `prior-findings` now picks a finding's reply by proof: the newest reply in its thread that carries Redline's marker on its second line, or, for a reply posted before the marker existed, one that opens `Redline round N: ` and holds `· decided by: `. A teammate's reply that opens with the same words is no longer the one `classify` reads. `classify` and the wording of a resolved reply are as they were.

Two things follow for this issue. A reply reworded by hand for the Done-when (R3-4 on #80) is posted through `redline-gh.sh reply`, which marks it, or keeps its opening and its owner; otherwise it is read as a teammate's. And the two new wordings are read from the same place as today, after the round prefix, with the marker already taken off the text.

### To #147

The #146 spec found a fourth read of the same kind (its Table B, B14). After a post that `has-review` skipped, the post prompt has the GitHub agent run `redline-gh.sh review-comments <n>` and "map the comments whose body starts with `**R<round>-`" to their findings, so the replies land in their threads. Measured: with a teammate's inline comment that opens `**R1-9** · correctness · high · confirmed` on the pull request, `review-comments` prints three rows that open `**R1-`, and two are Redline's. Nothing in the output says which review is Redline's, so the mapping can take the teammate's comment for a finding's, and a reply and the sweep then act on a teammate's thread.

- **Where:** `postPrompt` in `workflows/redline-loop.js`; `agents/redline-github.md`.

A fourth read subcommand would close it: the inline comments of the round's own review, by finding id, where the review is Redline's by this issue's reader below.

Since #146 the script has one reader for whose a post is: a marker only `redline-gh.sh` writes, at one position, or the workflow's whole lines for a post with no marker. `review-comments` and `pr-comments` print every body with that marker taken off, so the three reads this issue names see what they saw before. The subcommands proposed here should decide through that one reader, never by a shape of their own.

### To #145

Since #146 the three item lines of a filed issue (`- **Where:** `, `- **Why it is not fixed in #<n>:** `, `- **Proposed fix:** `, each at the start of a line) are what tells an issue Redline filed before the marker existed, together with its last line. A change to a draft's layout keeps the three at line starts, or says in `docs/upgrading.md` that `defer`'s lookup no longer finds an issue filed in the older layout.

## Standards retrospective

Gate step 12, done from the list and not from memory: decisions 1 to 17, the build defaults, every deviation in `plan.md`'s As built, and every check that went red and was fixed by learning something about the tooling.

**Already in a standard:**

- Decisions 2, 3, 11, 12, 13, 14 and 17 (a marker at one position, one library, whole lines for a post with none, no agent sees one, `pr-comments` from gh's JSON): `scripts/bash-conventions.md`, the line on readers by position, as `194839a` left it.
- Decision 4 (a class settled by tables measured by running) and decisions 15 and 16 (a shared reader put to the person): `workflow/agents.md`.
- Decision 5 (a claim about what GitHub shows is rendered) and decision 7 (the sweep): `testing/tests.md`.
- Decision 6 (what each release makes of the other): `process/docs-gate.md` and `process/release.md`.
- Decision 8 (a patch bump in three places): `process/release.md`.
- Decision 10 (defer means tracked): `workflow/agents.md`.
- A mutation for each clause, and a case for each that stays green: `testing/tests.md`.
- What the gh harness covers and what its fake `gh` answers: `testing/tests.md`, as `194839a` left it.
- A standards sentence that states what the code does moves with the code: `process/standards-retrospective.md`. It was followed late here, at Task 9 (the build defaults above).

**Contradicting a standard:** none left. `testing/tests.md` said the fake `gh` "refuses every write except three it answers"; `194839a` reworded it without a count.

**Missing, and applied** (2026-12-02, @michaelfromtheoutfit: "Apply all eight"), each as a line of its own at the end of its file, in a commit of their own, with the gate green before and after:

1. `testing/tests.md`: A fixture that holds a carriage return is JSON, where the byte is an escape: git takes a carriage return out of a text file wherever `core.autocrlf` says so, so an expected-text file passes on the machine that wrote it and fails on a clone. The expected text of `pr-comments` was committed without the returns two of its bodies hold, and is kept as a JSON string; `git ls-files --eol` names a file whose index and working copy disagree (#146)
2. `testing/tests.md`: A case that pins a new proof is built so the test it stands beside cannot also pass it: the reviews and replies the script posted held the workflow's whole lines beside their marker, so the mutation that stopped reading the marker stayed green until a review and a reply that only the marker tells were added (#146)
3. `testing/tests.md`: When a test gains a clause, the earlier fixtures whose cases pin another clause are given what the new one asks, so each case still fails for its own reason: the issues of `defer`'s lookup gained the items the new clause reads, and their cases went on pinning the last line (#146)
4. `testing/tests.md`: A fixture numbers its comments as GitHub would, a later one higher: a reply with no answers line answers every comment with a lower id in its thread, so a teammate's later reply numbered below Redline's own read as answered, and the case built on it was red for the wrong reason (#146)
5. `testing/tests.md`: A measurement that runs a script in the background runs a copy of it: bash reads a script as it runs, so an edit to the file during the run broke one read of a long comparison with a shell error after its output (#146)
6. `testing/tests.md`: Text printed in another tool's layout is measured against the tool: on every pull request of the real record, and on public data, read-only, for a state the record does not hold (a hidden comment, a changes-requested review). What differs is said in the script's header, and what could not be measured is said in the spec (#146, `pr-comments` against `gh pr view --comments`)
7. `scripts/bash-conventions.md`: An argument of a jq function is evaluated against the function's input, so a field of the object around it is bound first: `.body | unmarked(.posted)` asked the body's string for `.posted` and stopped `pr-comments`, where `.posted as $posted | … (.body | unmarked($posted))` reads it (#146)
8. `scripts/bash-conventions.md`: jq that several subcommands share is one library, read into a variable from a quoted heredoc (`read -r -d '' MARKS <<'JQ' || true`) and put before each program (`jq "$MARKS"'…'`). What the library writes is spelled nowhere else in the script, so its writer and its reader cannot drift apart (#146)

No pattern was used that is not in `agent-os/standards/`, but the one item 8 proposes: the shared jq library is new to the script.

## Context

- **Visuals:** None.
- **References:** see `references.md`.
- **Product alignment:** `agent-os/product/mission.md`, "Honest about its reach": what the marker does not prove (a text that copies Redline's whole lines, an answers marker under a fence left open, a first line edited by hand) is named in README Known limits. No conflict, no mission edit.

## Standards Applied

- `testing/tests`: a case with every change to a read subcommand, red before green; the reader pinned on what the writer wrote, not on a hand-written copy; the sweep for the claim that no prompt changes; a mutation per clause of the library; a claim about what GitHub shows checked through the renderer and recorded here.
- `workflow/agents`: a class settled by a table measured by running; a shared reader put to the person; Redline's comments told by id in the sweep, never by author.
- `workflow/replay`: no prompt changes; a run never crosses a version, so no stopped run meets the new reads half way.
- `scripts/bash-conventions`: no new subcommand, flag or exit code; one stderr line for a file posted unmarked; what a workflow reads stays one JSON value on stdout.
- `process/docs-gate`: a Docs entry per touched plugin file; what is left reaches Known limits.
- `process/release`: a patch bump in the manifest, the marketplace entry and `REDLINE_VERSION`.
- `process/standards-retrospective`: gate step 12.
- `process/internal-notes`: no design record copied in.
- `prompts/attribution`: the marker says `redline`; no model or vendor name in the spec, the code, the drafts or the docs.
