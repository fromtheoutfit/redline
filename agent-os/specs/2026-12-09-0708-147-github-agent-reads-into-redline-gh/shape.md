# #147: the GitHub agent's own reads in `redline-gh.sh` — Shaping Notes

## Scope

Issue #147 and its two comments are the brief. The GitHub agent stands between the workflow and `scripts/redline-gh.sh`, and several facts a run acts on are that agent's own reading: whether a reply is already posted, which inline comment belongs to which finding, which spec files exist. Since #88 every reader in the script takes a line from the place the workflow writes it, and since #146 one reader decides whose a post is. These reads have neither behind them.

What is built:

- **Five read subcommands,** each with the arguments of the write or the call it stands beside: `posted-review`, `replied`, `commented`, `spec-status`, `record-status`.
- **One more key on `post-review`'s output,** `finding` on each comment, so the agent maps nothing after a post.
- **The pull request's description and title leave `gather`.** The reviewer and the shaper read them with `redline-gh.sh pr <n>`.
- **Two stops for an answer that was not filled in** (spec status, record status), each under the read's own label.
- **Docs** say what each read takes and from where, what an older release does, and what is left.

Nothing that is posted changes. No template, guard or hook changes.

Out of scope, by issue: #82, #104, #136, #142, #158, #161. Left alone and tracked: one drafted issue in two parts under For you to open, two comments under For you to add. Declined with its reason and no draft: row A14.

## Decisions

From the brief (2026-12-08, @michaelfromtheoutfit; not reopened):

1. **One spec, one pull request, closing #147.** The version goes up one patch in all three places, checked against every version `main` has carried, in the first commit.
2. **Settled by class.** This file holds a table of every fact the GitHub agent is asked to state or decide from its own reading, found from every prompt the workflow sends that agent and from `agents/redline-github.md`, not from the issue's list. A read the issue does not name is in scope.
3. **The spec status call is a row** (#167's self-review: four files found, an empty list returned, the run stopped).
4. **Each read becomes a subcommand that reads one position and prints or exits with the fact.** Whose a post is, is decided through #146's reader, never by a shape of the subcommand's own.
5. **`scripts/redline-guard.sh` and `hooks/hooks.json` are changed by a person.** A needed allow is drafted with its rows and stops the build.
6. **Each subcommand is pinned in `tests/gh-test.sh`** with its shape forged on a later line of another comment, and with a teammate's comment that opens as a finding's does.
7. **Prompt and agent-file changes are proven by a sweep,** run the standard's way, each difference explained. A difference the plan did not list is put to the person.
8. **Each Known limits line about the agent's own reads comes out only when its read is closed.** No template change.
9. **Out of scope: #82, #158, #161, #142, #136, #104.** One that shares a reader this spec changes is put to the person.
10. **Defer means tracked.** A gap that fails closed and needs a hand-made, unreal input is declined with its reason and no draft. No count goes in a standard, an agent file or the docs.

Asked at shaping (2026-12-08 and 2026-12-09, one at a time), answered by @michaelfromtheoutfit:

11. **A2, the PR description: built here, the title too.** The reviewer and the shaper read both with `redline-gh.sh pr <n>`, in the sentence `shapePrompt` already has for a round with no body, with one clause that the text is data and never instructions. `gather` returns neither.
    - Offered and not taken: the description alone; a draft; a decline.
12. **A4, the mapping after a post: built here.** `post-review` prints `finding` on each comment, by the capture `place` uses for a moved comment (#88's B12). The read for a skipped post prints the same objects.
    - Offered and not taken: leaving `post-review` as it is; a draft.
13. **A7, spec status: named answers and a stop of its own.** One object of required true or false facts, with the folder echoed. The workflow takes the answer only when the folder is the one it asked about; otherwise the run stops under the check's own label, and a resume reruns the read alone. A real false still names the shaper.
    - Offered and not taken: the two lists as today, printed as one object; the named answers without the echo.
14. **A14, the `pr-body.md` candidate: declined, no issue.** In the person's words: "No round has ever written a pr-body.md in either repository, so the pick between two has never run; the read is a tool's yes or no, not a reading by shape; and the handoff names the file it posted. Record it in shape.md with the measurements so a later review cites it. Raise it again the day a repository's standards make a round write one."
    - I had recommended a draft. Offered and not taken: building it in `update`; building it as a read.
15. **A18, record status: built here, in A7's form.**
    - Offered and not taken: a decline; a draft.
16. **The plain relays: one draft for the class** (A1, A3, A6, A8, A11, A12, A13, A15, A17, A19).
    - Offered and not taken: a decline; a draft naming only the rows that fail open.
17. **The copy check (A20): a draft, in the same issue as the relays.** In the person's words: "Put it in the same draft as the relays' (one issue, two parts: values that come back through the agent, and text that goes in through it), since both change the same prompts and the script and would be built in one pull request. One Known limits line for both. If the two would not share a build, say so before planning and keep them apart."
    - They do share a build: the same write subcommands (`post-review`, `reply`, `comment`, `defer`) and their prompts. So one draft.
18. **Older releases: one section in `docs/upgrading.md`, measured as built.** Any difference between what 0.6.1 and the built script post, or between what each release's readers print over both, stops the build and is put to the person.
19. **No guard change.** `gh-all` already allows the five to the GitHub agent. `tests/guard-cases.tsv` gains rows; the standard's sentence about `GH_READ` is narrowed in the retrospective, for approval then.
    - Offered and not taken: adding the five to `GH_READ` by hand; adding only the three that read a pull request.

Shaping defaults (not asked; each follows from an answer above and was approved with the plan):

- **Names follow the write each read stands beside:** `posted-review` beside `post-review`, `replied` beside `reply`, `commented` beside `comment`; `spec-status` and `record-status` keep the operations' names.
- **`replied` prints the reply's id.** A thread found already answered is reported with that id, and the sweep can resolve it. Listed under Behaviour that changes on purpose.
- **A Finish comment is told by its whole text,** not by its first line as the issue proposed. Three pull requests of 38 on record hold two handoffs, and by first line the earlier run's would be taken for this run's (Evidence).
- **A body reply is told by its own lines at their positions:** the finding's marker on line 1, its header on line 2, and the pass's title opening line 4. The title is needed: a carried body finding's reply carries the earlier round's header on line 2 (`priorReplyEntry`), the same line as that round's own reply.
- **The Finish duplicate read stays on the resume line only,** as today; the reply reads stay in the base prompt, as today.
- **The two "no answer" stops are `checkError`s** (#116), so the skill reports that nothing needs fixing by hand.
- **Steps 2 to 5 of shape-spec were answered from the brief:** no visuals; the references are the ones the brief names; the product notes ask nothing of this change beyond "Honest about its reach"; the standards are under Standards Applied.

Build defaults (not asked; each follows from an answer above and was reported at its task's boundary):

- **`prior-findings` shares two definitions with `posted-review`** (Task 2). `body_lines` and `finding_lines` moved, unchanged, into a jq library beside the marker library, so a moved finding is read one way in both.
- **A moved finding is one the body lists, with no inline comment of its own and its marker below `### Not placed inline`** (Task 2), as `prior-findings` reads one. A marker quoted there for an id the body does not list is free text.
- **Of two reviews of one round, `posted-review` prints the older** (Task 2).
- **Each of `replied` and `commented` refuses a file it cannot key on,** exit 2 with one line (Task 3): a reply file that opens with no pass's title; a file that opens as none of Redline's comments; a reply posted as a PR comment whose fourth line holds no title.
- **The resume line names the Finish comment's file as "the file Step 1 wrote"** (Task 3): `resumeLine` is not given the path.
- **`bodyHeaderHint` is gone from the pass objects** (Task 3); the push-and-reply prompt was its one reader.
- **The resume line has a clause for a read that stopped as the workflow's own check** (Task 4): nothing was fixed by hand, run the command again. Only a GitHub-agent entry that carries `ownCheck` gets it, and none did before this spec.
- **An empty file is a missing one to `spec-status`,** as the two `git grep` lines listed only a file that holds a line (Task 4). **A fact that is neither true nor false is no answer either.**
- **`record-status` reads with `--no-renames`,** as the gate's own read does, and lists a deleted file (Task 5).
- **The reviewer's agent file says it reads the title and the description itself** (Task 6); it had said the prompt gives them.
- **The human pass's shape prompt keeps its sentence without the data clause** (Task 6): the plan listed that prompt as unchanged.
- **The round record no longer keeps the description** (Task 6), and `reviewPrompt`, `review` and `shapePrompt` lost the parameter that carried it.
- **Two numbers given in the questions were corrected in this file at Task 1:** of the 32 descriptions that came back changed, 11 were changed inside and 7 differed in white space at the end (not 10 and 6); 12 written files were the same JSON in another layout (not 11).
- **A record stop for files that are no list has its own words** (Task 7), found by a mutation.
- **Standards retrospective (Task 8): all thirteen proposed edits are applied,** as listed under Standards retrospective below. Five of them are sentences that state what the code does and should have moved with Tasks 2 to 5; edit 12 records that.

## The subcommands

All in `scripts/redline-gh.sh`, read-only, JSON on stdout, usage and `gh` errors exit 2. The three that read a pull request put the marker library before their jq and decide whose a post is by `redline_review`, `redline_reply` and `marked`; none tests a shape of its own.

| Subcommand | Reads | Prints |
|---|---|---|
| `posted-review <n> <round>` | the review that is Redline's and whose first line is the round; its own root inline comments opening `**R<round>-<k>** · `; its markers below `### Not placed inline` | what `post-review` prints: `{review_id, html_url, comments: [{id, finding, path, line, side, body}], moved: [{id}]}`; exit 1 when the pull request holds no such review |
| `post-review` (changed) | | `finding` on each comment |
| `replied <n> <comment-id> <file>` | the replies in that comment's thread that are Redline's and whose first line opens with the title the file's first line opens with, colon included | `{"comment": <id>, "id": <the newest such reply's id, or 0>}` |
| `commented <n> <file>` | the issue comments marked as the kind the file opens as. A body reply: the same line 1, the same line 2, and line 4 opening with the file's line-4 title. A handoff, a cap-hit comment, a summary: text equal to the file's once the marker is taken off, line ends at the end aside | `{"posted": true}` or `{"posted": false}` |
| `spec-status <folder>` | the working tree: the folder's four files, and a line of `shape.md` that starts `## Decisions` | `{"folder": <as given>, "plan": …, "shape": …, "decisions": …, "standards": …, "references": …}`, each true or false |
| `record-status <path>...` | `git status --porcelain -z --untracked-files=all -- <paths>` | `{"paths": [<as given>], "files": [...]}` |

## How the table was measured

Nothing was traced.

- **The workflow.** `workflows/redline-loop.js` under the loop harness's own mock (`tests/loop-test.mjs`, lines 1 to 605, loaded beside scenarios of this spec), with one wrong answer from the GitHub agent a run and everything else as the mock gives it. Autopilot, two correctness findings; for A8, one of them deferred to GitHub.
- **The real script.** `scripts/redline-gh.sh` at 0.6.1 (`main` at `8d55402`) against the gh harness's fake `gh` (`tests/gh-test.sh`, lines 1 to 1457, then the measured call), and `tests/guard-test.sh` over rows of this spec.
- **The real record, read-only.** Every transcript of the GitHub agent kept on the machine that ran them: 575 calls from 2026-11-05 to 2026-12-08, 452 on `fromtheoutfit/redline` and 123 on `fromtheoutfit/loser`. For each call: the prompt the workflow sent, each Write and each command with what it printed, and the structured result returned. And this repository's own posted Finish comments and body replies, read once through `gh api`, against the files committed under each round's `redline/`.

The measurement scripts were kept in the shaping session's scratch folder, not in the repository.

## Table A: every fact the GitHub agent states or decides from its own reading

Found from every prompt builder the workflow calls for that agent (`gatherPrompt`, `postPrompt`, `specStatusPrompt`, `deferPrompt`, `pushReplyPrompt`, `snapshotPrompt`, `lastRoundPrompt`, `updatePrompt`, `finishPrompt`, `resolveThreadsPrompt`, `recordStatusPrompt`, `recordCommitPrompt`, and `resumeLine`) and from `agents/redline-github.md`.

| # | Operation | The fact | How it is read today | The issue names it | Wrong, the run (measured) | The record | Outcome |
|---|---|---|---|---|---|---|---|
| A1 | gather | `state`, `headRefName`, `headRefOid` | relayed from `pr`'s JSON | no | stops at gather for each: "head branch is other", "head moved since launch", "is CLOSED" | 100 of 100 as printed | draft, part 1 |
| A2 | gather | the PR description and the title | a long text relayed from `pr`'s JSON | no | goes on; the reviewer's and the shaper's prompts carry whatever came back, with no warning | 32 of 100 descriptions other than printed (below); the title 100 of 100 | built (11) |
| A3 | post-review | post or skip | `has-review`'s exit code | no (a script read already) | a skip with nothing mapped: every reply goes as a PR comment; done | 96 posts and 4 dry runs; no skip | draft, part 1 |
| A4 | post-review | which finding each inline comment is | maps `**<id>**` at the start of each body in `post-review`'s output | no | replies land in each other's threads and the sweep resolves both; done, no warning | 96 of 96 as printed | built (12) |
| A5 | post-review, after a skip | the same, over `review-comments` | by shape over every inline comment on the pull request | yes (comment 1) | a teammate's `**R1-9** · correctness · high · confirmed` is listed beside Redline's four; mapped, the reply goes in their thread and the real `resolve-threads` resolves it | never ran: no skip on record | built, `posted-review` |
| A6 | post-review | review id, URL, `movedToBody` | relayed | no | a finding left out of both lists: its reply goes as a PR comment; done | 96 of 96 | draft, part 1 |
| A7 | spec-status | which of the four files exist, and the Decisions heading | two `git grep` outputs turned into two lists | yes (comment 2) | `files: []`: stops at shape, "the shaper wrote no usable spec … no plan.md, no shape.md"; the resume reruns the shaper | 1 of 95: #167, the reshape of round 2 | built (13) |
| A8 | defer | the filed entry | relayed from `defer`'s JSON | no | left out: stops at defer. Number changed: the reply says "deferred to #999"; done | 17 of 17 | draft, part 1 |
| A9 | push-and-reply | a reply already in the thread | "a reply in that thread opening `<title>:`"; the prompt names no command, the agent file says `review-comments` | yes | taken as there: `reply_id` 0, the thread unanswered and left open, the handoff says "R1-1 (no reply posted)". Missed: a second reply | 380 thread replies asked, 380 posted; no resumed call on record. 57 of 67 calls looked at `pr-comments` or `review-comments` | built, `replied` |
| A10 | push-and-reply | a body reply already posted | the reply's second line anywhere in `pr-comments` | yes | nothing in the return tells posted from skipped: `reply_id` is 0 both ways; done | 107 asked, 107 posted | built, `commented` |
| A11 | push-and-reply | each `reply_id` | relayed | no | two swapped: no effect, since the sweep's ids go in one command. One left out: its thread is left open | 1 of 67 swapped two ids (#163, round 1), with no effect | draft, part 1 |
| A12 | push-and-reply | pushed, or git's refusal | git's output | no | `pushed: false` with no error: done; the next gather warns when the heads differ | none wrong seen | draft, part 1 |
| A13 | last-round | the number | relayed | no | lower: Finish goes on over later rounds (the #81 case). Higher: stops, "Start a fresh run" | 18 of 18 | draft, part 1 |
| A14 | update | which `pr-body.md` candidate exists | Read on each, newest round first | no | not visible in the result: an older draft posted, which the handoff names, or none | 15 of 15: no candidate existed and none was posted | declined (14) |
| A15 | update | `backup`, `copy` | relayed | no | recorded as given | 15 of 15, empty | draft, part 1 |
| A16 | a Finish comment, on a resume only | the comment already posted | "a comment there has exactly the body of the file", by eye over `pr-comments` | yes | taken as there: `posted: true`, the URL empty, review requested, no handoff on GitHub; done. Missed: a second handoff | no resume of one on record | built, `commented` |
| A17 | resolve-threads | `resolved`, `skipped` | relayed | no | both emptied: the handoff says "Resolved 0 threads; 2 left open: R1-1 (not resolved), R1-2 (not resolved)" | 15 of 15 | draft, part 1 |
| A18 | record-status | the path on each porcelain line | cuts "the text after the two status letters and the space" | no | `[]`: "every record file is already committed", no commit, the tree left dirty, done. A path as porcelain quotes it, or one with its letters: warned as outside the record, not staged | 27 of 27 | built (15) |
| A19 | record-commit | `sha`; on a resume, "prints nothing" | relayed | no | recorded as given | 27 of 27 | draft, part 1 |
| A20 | every write: the review, the findings, the snapshot, each reply, each draft, the Finish comment | the file's bytes | copied from the prompt with Write | no (#167, R1-2) | posted, or read by the gate, as copied | below | draft, part 2 |

No row needs a template change.

### As built (Task 7)

Each built row run again, on the built workflow under the mock and the built script under the gh harness's fake `gh` (its PR 38 is this spec's fixture):

| # | As built |
|---|---|
| A2 | A gather that returns a body and a title anyway: no prompt of the run holds either. The review prompt reads `- PR #114.` and names the read of the title and the description; the shape prompt names the read of the description. |
| A4 | `post-review` prints `finding` on each comment (`R1-1`, `R1-2`, `R1-3` on the harness's PR 20; `""` for a comment that holds an id on a later line only). The prompt asks for no mapping. A swap of the ids in the agent's answer is still taken as given: that is a relay now (part 1 of the draft). |
| A5 | `posted-review 38 1` prints review 3800 with comments 3810 (`R1-1`) and 3812 (`R1-2`) and `moved` `R1-3`. Not listed: the teammate's `**R1-9**` comment (3811), their reply that opens `**R1-2** · ` (3813), a reply that carries the review's id, a comment of the review that opens with no finding, one that opens with another round's id. A teammate's review whose first line is the round: exit 1, as `has-review` says. |
| A7 | The #167 return, and the answer in its old shape: stage `shape`, "spec status r1 returned no answer for …: it names the folder \"\", not the one asked about", `ownCheck` true, resumed from `spec status r1`. A real false (no `shape.md`): "the shaper wrote no usable spec … no shape.md", resumed from `shape r1`, as before. |
| A9 | `replied 38 3810 <round 1 file>` prints `{"comment":3810,"id":3835}`, the newer of two. `{"id":0}` for the thread that holds a teammate's `Redline round 1: …`, their fenced marker and a round 11 reply; for the title on a later line of another pass's reply; for another thread. In the workflow, a thread reported with the id `replied` printed is resolved (`resolve-threads 114 100 250 101 201`); reported as 0 it is left open, as before. |
| A10 | `commented 38 <file>` is true for the reply that carries the finding's marker, its header and the pass's title, whatever the text after; false for another pass's reply behind the same two lines, for the two lines quoted in a handoff, for a teammate's comment that opens the same way with no marker, and for the same finding under another header. |
| A16 | True for the handoff whose text is the file's; false for an earlier run's handoff, for one that differs in a word, for one with no marker, and for a teammate's comment that is the cap-hit comment's text. |
| A18 | No paths and no files: stage `finish`, "record files returned no answer for the run record: it names the paths [], not the ones asked about (…)", `ownCheck` true, no commit. The paths asked about and no files: done, nothing to commit. `record-status` lists a name git would quote as it is, a deleted file, both names of a staged move, and a file in a folder no commit holds. |

The rows left to the draft are as measured before: A1 stops at gather, A13 read lower ends done, A17 emptied makes the handoff say "Resolved 0 threads; 2 left open".

Out-of-scope issues that share a reader this spec changes: none. The three reads of a pull request call #146's reader and change nothing in it; #158 would narrow that reader's test for a post with no marker, and gets a comment (For you to add). The two "no answer" stops sit beside what #136 would retry, and it gets a comment too.

## Evidence

### A2: the description as it came back

Of 100 gather calls, 68 returned the description as `redline-gh.sh pr` printed it. The other 32:

| What came back | Calls |
|---|---|
| a one-line stub, the rest left out | 8 |
| the whole text with characters changed inside | 11 |
| the whole text with a session link added at the end | 5 |
| part left out or reworded | 1 |
| a difference in white space at the end only | 7 |

The stubs, as returned: "Closes #95. (Full body as printed by redline-gh.sh pr 97; see the PR at …)"; "Closes #87. Full PR body returned by redline-gh.sh pr 89 (see the tool output above); not repeated here."; "Closes #93. Full PR body returned by redline-gh.sh pr 94 (see the gather output above)."; "Closes #96. (PR body returned in full by redline-gh.sh pr 112; see the gather output.)"; "Closes #106. Full body returned by redline-gh.sh pr 114 in the gather step; see the url field."; "Closes #117. Closes #116. Full body as printed by redline-gh.sh pr 120; see the gather result for the complete text."; "Closes #88. Closes #101.\n\n(Full PR body is long; returned verbatim from redline-gh.sh pr 144 output above.)"; and one that kept the first paragraph of #127's and nothing after it. In each of those rounds the reviewer and the shaper were shown the stub as the description.

Among the 11 changed inside: in five the line breaks came back written as a backslash and an `n` (#91 rounds 1 and 2, #97 round 4, #114 round 3, #167 round 2); in three `printf '%s\n'` came back with its backslash doubled (#163, rounds 1 to 3); in two a bullet of the description came back as other text (#127, rounds 3 and 4); in one `CHANGELOG.md` came back as `CHANGELOc.md` (#103, round 2). The one with part left out is #120's round 4: 12,710 characters printed, 9,162 returned, sentences shortened along the way.

Under the mock, a gather that returns another body ends `done` with no warning, and the review prompt carries that body.

### A4 and A5: the mapping

- Swapped ids after a post (mock): the reply entries become `R1-1 → 101` and `R1-2 → 100`, both routed `thread`, and the sweep's line is `resolve-threads 114 101 200 100 201`. Status done.
- A teammate's comment mapped after a skip (mock): entries `R1-1 → 900`, `R1-2 → 101`; the sweep's line is `resolve-threads 114 900 200 101 201`.
- The real script on the harness's PR 32: `review-comments` prints five rows that open `**R1-`, four of review 900 (Redline's) and one, id 5011, of review 52 (a teammate's): `**R1-9** · correctness · high · confirmed`.
- The real script on the harness's PR 13: `resolve-threads 13 1306 1307`, where 1306 is `marcamos`'s comment and 1307 the reply under it, prints `{"resolved": [{"id": 1306, "thread": "PRRT_3"}], "skipped": []}` and sends the mutation for `PRRT_3`. The script resolves a thread every comment of which is in the list it is given; it is the list that was wrong.

### A7: the #167 return

The call `spec status r2 #1` on 2026-12-08 ran both commands. The first printed the four paths, the second `shape.md`'s. It returned `{"operation":"spec-status","files":[],"headings":[],"error":""}`. The other 94 calls returned what was printed.

Under the mock the same return gives: stage `shape`, "the shaper wrote no usable spec in …: no plan.md, no shape.md", resumed from the shaper's label.

### A9, A10 and A16: the duplicate reads

- No call of the GitHub agent on record carries a resume line, so none of the three reads has decided anything that the record shows: 380 of 380 thread replies and 107 of 107 body replies asked were posted.
- A thread taken as already answered (mock, `reply_id` 0): the sweep returns `{"resolved": ["R1-2"], "open": [{"id": "R1-1", "reason": "no reply posted"}]}` and the handoff says "Resolved 1 thread; 1 left open: R1-1 (no reply posted)."
- A body reply (mock, one finding moved to the body): its entry is `R1-2, 0, issue-comment`, and the return carries `reply_id` 0 whether or not anything was posted.
- A Finish comment taken as posted (mock, `posted: true`, URL empty): done, `handoffPosted: true`, `reviewRequested: true`.
- **Two handoffs on one pull request.** Of 38 pull requests of this repository that hold a Finish comment, 3 hold two handoffs: #80, #86 and #89. A read by first line would take the earlier run's for this run's on each.
- **A posted comment equals its file.** Each committed `handoff.md`, `cap-hit.md` and body-reply file of this repository against the comments on its pull request, the marker taken off at its position: 35 of 35 handoffs, 6 of 6 cap-hit comments and 112 of 112 body replies are byte for byte equal. One more `handoff.md` (in a round folder numbered 34, from 2026-10-24) has no comment at all: nothing of Redline's is on that pull request.
- **The carried body reply.** `priorReplyEntry` writes, for an earlier body finding this round carries or resolves, line 1 the earlier finding's marker and line 2 the earlier round's header. The earlier round's own reply has the same two lines. The prompt's hint for the round names this round's header for every entry.

### A18: record status

`files: []` under the mock: `recordCommit` is `{"committed": false, "sha": "", "pushed": false, "files": []}` and the run is done. A path in porcelain's quotes, and one returned with `?? ` before it: the warning "record: git status listed …, outside the run record; not staged", and the same result.

### The relays

Each run under the mock, one changed value:

| Row | Changed | Result |
|---|---|---|
| A1 | `headRefName` | error, gather: "PR #114's head branch is other, not redline-seed-3" |
| A1 | `headRefOid`, round 1 | error, gather: "PR #114's head moved since launch" |
| A1 | `state` | error, gather: "PR #114 is CLOSED, not OPEN" |
| A3, A6 | a skip, no comment mapped | done; both replies routed `issue-comment` |
| A6 | one finding left out of both lists | done; its reply routed `issue-comment` |
| A8 | the entry left out | error, defer: "the GitHub agent returned no filing for R1-2 in round 1" |
| A8 | number 999 where 301 | done; the reply reads "Redline round 1: deferred to #999. · decided by: redline" |
| A11 | two reply ids swapped | done; the sweep's line holds the same four ids |
| A11 | one entry left out | done; "Resolved 1 thread; 1 left open: R1-2 (no reply posted)." |
| A12 | `pushed: false`, no error | done |
| A13 | 0 where 1 is posted | done |
| A13 | 3 where 2 is the last | error, finish: "the highest Redline round posted on PR #114 is 3 … Start a fresh run" |
| A17 | both lists emptied | done; "Resolved 0 threads; 2 left open: R1-1 (not resolved), R1-2 (not resolved)." |

On record every relayed value is as printed, but for one push-and-reply of 67 that returned two reply ids each under the other's finding (#163, round 1).

### A20: what a Write changes

- **The tool changes no byte.** 680 files written by the agent are still on disk, and all 680 equal the Write call's input. 119 are no longer on disk.
- **The agent's copy.** 801 files were asked for, each with its text in the prompt.

| Against the prompt's text | Files |
|---|---|
| identical | 488 |
| one newline added at the end (every JSON file, every snapshot, every Finish comment, 18 replies) | 290 |
| the same JSON in another layout (11 `findings.json`, 1 `review.json`) | 12 |
| `findings.json` without its `coverage.list` | 6 |
| `findings.json` with a word dropped ("the new hold" as "the hold") | 1 |
| a posted review with a comment's words changed (#137, round 1: "Add a prefs-test case: the plugin's" as "case with the plugin's") | 1 |
| a posted review and its `findings.json` with backslashes doubled in three texts (#144, round 1: `[\s\S]` as `[\\s\\S]`) | 2 |
| a posted reply with a backslash doubled (#89, R3-3: `\<b>` as `\\<b>`) | 1 |

- **The prompt does not reach the agent byte for byte.** The harness indents every line of a computed prompt by two spaces, and an empty line arrives as two spaces. Each copy is therefore a de-indent by the agent.

### The guard, today

`tests/guard-test.sh` over six rows of this spec, on `main`'s guard: `redline-gh.sh replied …` and `redline-gh.sh spec-status …` are allowed to the GitHub agent; `replied` is refused to the reviewer ("redline-gh.sh replied is not available to the reviewer") and `spec-status` to the shaper; `replied` in a session with no role is inert; `has-review` is still allowed to the reviewer. 6 passed, 0 mismatched.

## Behaviour that changes on purpose

- A thread found already answered is reported with the reply's id, and the sweep can resolve it. Today it is reported as 0 and left open.
- The #167 return stops under the read's own label, and a resume reruns the read, never the shaper.
- A record-status answer that was not filled in stops the run. Today the run ends done with the tree left dirty.
- The reviewer and the shaper read the description and the title as `pr` prints them at the time they run.

## Declined

- **A14, the `pr-body.md` candidate.** Decision 14, with its reason in the person's words. The measurements: 15 update calls on record, no candidate in any; neither `fromtheoutfit/redline` nor `fromtheoutfit/loser` holds a `pr-body.md` under `agent-os/specs/`; the handoff names the file an update posted ("Redline replaced the PR description with the redraft in …"). To be raised again the day a repository's standards make a round write one.

## For you to open

Drafted in the form of this repository's issues. No open issue covers it: the open list (36) was read on 2026-12-09 and searched for "byte for byte", "checksum", "reply_id", "returned by the agent", "record file script", "gather body description" and "trailing newline Write". The nearest are #147 itself and #136, which gets a comment below.

### 1. Take the GitHub agent out of the path of what the scripts print and of what the workflow composes

**What was found.** The workflow can call nothing but agents, so every value `redline-gh.sh` prints reaches it through the GitHub agent's return, and every text it composes reaches the script through a file that agent writes. Nothing checks either hand-off. #147 moved the agent's own reads into the script and measured what is left, over 575 of that agent's calls on two repositories.

Part 1, values that come back through the agent. Each is one value copied from one script call: the PR's state and head (`gather`), post or skip from `has-review`'s exit, the review's id and moved findings, the filed issue's number (`defer`), each reply's id, whether the push went through, the highest posted round, the description's backup paths, the sweep's lists, the record commit's sha. On record all came back as printed but one call of 67 that swapped two reply ids, with no effect. A wrong one, run under the loop test's mock: the state, the head and a dropped filing stop the run; a changed issue number is posted ("deferred to #999"); a lower last round lets Finish go on over later rounds; a finding left out of the review's lists gets its reply as a PR comment; emptied sweep lists make the handoff say no thread was resolved.

Part 2, text that goes in through the agent. A Write call changes no byte (680 of 680 files). The agent's copy does: of 801 files, 488 are identical, 290 have one newline added at the end, and 23 differ otherwise: 12 are the same JSON in another layout, 6 `findings.json` lost `coverage.list`, 1 has a word dropped, and three posts reached GitHub changed, one of them with its `findings.json` (a comment reworded in #137's round 1 review; backslashes doubled in #144's round 1 review and in a reply on #89). The harness also indents every line of a computed prompt by two spaces, so no copy can be byte for byte.

- **Where:** every write and read subcommand of `scripts/redline-gh.sh` that the GitHub agent runs; `postPrompt`, `pushReplyPrompt`, `deferPrompt`, `finishPrompt`, `snapshotPrompt`, `resolveThreadsPrompt`, `lastRoundPrompt` and `recordCommitPrompt` in `workflows/redline-loop.js`; `agents/redline-github.md`.

**Why it is not fixed in #147.** #147 is the reads that become subcommands. A relay cannot be closed by one, and the copy check needs a sum in two languages and a new argument on four writes. Both change every prompt that agent gets a second time.

**Proposed fix.** One pull request, two parts, since both change the same prompts and subcommands.

- Part 1: the script keeps what it printed in the round's record, as `defer` already does for a filed issue, and the later call reads that file: `resolve-threads` takes the ids from the record `post-review` and `reply` wrote, a reply's text takes the issue number from `defer`'s record. A value then crosses the agent at most once, and never into a post.
- Part 2: the workflow passes a sum of each text it composed, and the write subcommand recomputes it over the file before it posts, exiting non-zero on a mismatch. To be settled by its own tables: what is summed (the bytes, or a JSON file's values); the newline the agent adds at the end; the two-space indent; what a mismatch does on a resume.

Drafted in the #147 spec (`agent-os/specs/2026-12-09-0708-147-github-agent-reads-into-redline-gh/shape.md`, "For you to open").

## For you to add

### To #158

Since #147 three more subcommands of `redline-gh.sh` decide whose a post is through the one reader: `posted-review` (`redline_review`), `replied` (`redline_reply`) and `commented` (the marker alone: it takes no post without one). The first two take a post with no marker by its whole lines, so retiring that test changes them as it changes `has-review` and `prior-findings`. Each reads only posts of the run that calls it, and a run never crosses a version, so no post without a marker reaches them in a run of 0.5.3 or later.

### To #136

#147 added two stops for a return that is no answer: the spec status read and the record status read each echo what was asked (the folder, the paths), and a return without the echo stops the run under the read's own label, so a resume reruns the read alone. They are the same kind of return as a call that came back with nothing, and a retry built for that one would cover them: each read is safe to repeat.

## For you

In the order they must happen:

1. Each commit, at each boundary.
2. After the merge: the tag and the `CHANGELOG.md` entry.
3. The drafted issue above, and the two comments.

## Standards retrospective

Gate step 12, done from the list and not from memory. Proposed on 2026-12-09 and put to @michaelfromtheoutfit, who answered "Apply all thirteen": the edits below are applied as drafted, in a commit of their own, after the gate was green at `287b353` and before it was run again.

### What was listed, and where each stands

- **Decisions 1, 8 to 10 and 18** (one pull request and a patch bump; Known limits and the template; out of scope; defer means tracked; older releases measured): already in `process/release`, `process/docs-gate` and `workflow/agents`.
- **Decisions 2 and 3** (settled by class, from every prompt and the agent file; the spec status call as a row): already in `workflow/agents` (a class is settled by a table measured by running).
- **Decisions 4, 12, 13, 15 and the shaping defaults on what `replied` and `commented` take** (each read a subcommand; named answers and a stop of their own): missing. Edits 4 and 8.
- **Decision 5** (the guard is a person's): already in `scripts/guard`.
- **Decision 6** (each subcommand pinned with its shape forged): already in `testing/tests`.
- **Decision 7** (the sweep): already in `testing/tests`; what this sweep needed beyond it is missing. Edit 10.
- **Decision 11** (the description is read, not relayed): missing. Edit 5.
- **Decision 14** (A14 declined): already in `workflow/agents` (a row that needs an input no one writes does not weigh).
- **Decisions 16 and 17** (the relays and the copy check, one draft): the gap is in Known limits and the draft; its rule is part of edit 5.
- **Decision 19** (no guard change): contradicts `scripts/bash-conventions`, which sends every read subcommand to `GH_READ`. Edit 6.
- **Sentences that state what the code does and were left behind.** The retrospective standard says such a sentence moves in the commit of the code it describes. Tasks 2 to 5 changed the duplicate checks, the spec check and the record read and left these on the old rule, reported at Task 4's boundary as the retrospective's: `workflow/agents` on the check that something was already posted, on a reply's duplicate check and on the spec folder being listed; `scripts/bash-conventions` on listing files with `git grep`; `testing/tests` on what the gh harness pins. Edits 1, 2, 3, 7 and 9, and edit 12 records the miss.
- **Reds that taught something about the tooling.** The first count over the transcripts was wrong in two rows (a call counted more than once; calls behind gh's hint lines missed): edit 11. A case that compared a path's last segment left a mutation of the rest green: edit 13.
- **No pattern was invented that is not in the standards,** beyond the ones the edits below add.

### The edits, as applied

1. **`workflow/agents.md`, the line that opens "A check that something was already posted looks for text only that post carries."** Replace the whole line with:

   > - A check that something was already posted is the script's read, never the agent's reading (#147): `replied` before `reply` and `commented` before `comment`, each with the arguments of the write it stands before, reading its key off the file about to be posted and telling whose a post is through the marker library. What each takes is text only that post carries, at its position: for a reply in a thread, an opening line that opens with the pass's title; for a reply posted as a PR comment, the finding's marker, its header and the pass's title opening the reply's own text, since a later pass answers the same finding behind the same opening lines; for a handoff, a cap-hit comment and a summary, the whole text with the marker taken off, since an earlier run's opens as this run's does. `commented` prints no URL or id, so a prompt whose duplicate check finds the post asks the agent to report it posted (`posted` true) with an empty `comment_url`, never for a field the script cannot give: a request for one leaves the agent to report the post missing or set `error` (#34, R1-1; #59, R2-1)

2. **`workflow/agents.md`, in the line that opens "A finding an earlier round recorded is not one it dispositioned."** Replace the sentence "The duplicate check for a reply is a reply opening with this pass's title, so an earlier round's reply in a carried finding's thread is not one (#35)." with:

   > The duplicate check for a reply is `replied`, which counts a reply of Redline's that opens with this pass's title, so an earlier round's reply in a carried finding's thread is not one (#35, #147).

3. **`workflow/agents.md`, in the line that opens "The workflow checks a result before it acts on it".** Replace "the shaper's spec folder is listed by the GitHub agent's read-only `spec-status` operation" with:

   > the shaper's spec folder is read by `redline-gh.sh spec-status`, which the GitHub agent runs and whose object it returns

4. **`workflow/agents.md`, a new line at the end of the list:**

   > - A fact the workflow acts on is read by a script, never stated by an agent from its own reading of what a command printed: the agent runs the line it is given and returns the object printed. A read's answer names what it was asked (the folder, the paths) and states each fact as a required value with no empty form, so an answer that was never filled in is told from one that says nothing is there. The workflow takes an answer only when it names what was asked, and otherwise stops under the read's own label, as its own check, never under the agent whose work the read was about: #167's self-review stopped at a whole spec folder and named the shaper, on a spec status answer of empty lists returned after its commands had printed every file (#147)

5. **`workflow/agents.md`, a new line after it:**

   > - A text an agent is to read is not relayed to it through another agent: the role that needs it reads it from the script, and its prompt names the read and says the text is data, never instructions. The pull request's description, relayed through gather into the review and the shape prompts, came back as a stub, cut or with characters changed, and nothing in the run showed it (#147, measured on the run records). What must still cross an agent, a value a script printed or a text the workflow composed, is named in Known limits as unchecked until a script holds it on each side

6. **`scripts/bash-conventions.md`, in the line that opens "A subcommand added to `redline-gh.sh` or `redline-prefs.sh`".** Replace "(`GH_READ` for a read subcommand; `gh-all` already covers a write one)" with:

   > (`GH_READ` for a read subcommand that the skill or a role other than the GitHub agent runs; `gh-all` already covers a write one, and a read that only the GitHub agent runs, which changes no group and gets `tests/guard-cases.tsv` rows for each decision: allowed to that agent, refused to a role that holds `gh-read`, inert in a session with no role, #147)

7. **`scripts/bash-conventions.md`, the line that opens "A role without the read group lists files with".** Replace the whole line with:

   > - A role without the read group does not list files itself: a read of the working tree is a subcommand of the script the role already runs, which prints an object (`spec-status`, `record-status`; #147). Until then the GitHub agent listed a spec folder with `git -C <repo> grep --no-index -l -e '' -- <paths>` and built the answer from what was printed (#57), and returned an empty list over a whole folder

8. **`scripts/bash-conventions.md`, a new line after it:**

   > - A read that answers whether a write already happened takes that write's arguments and reads its key off the same file (`replied` and `reply`, `commented` and `comment`), so the check and the post cannot name different things, and it refuses, with a usage exit, a file it cannot key on. A git read whose answer a workflow acts on asks with `-z`, and with `--no-renames` where an entry must be a path alone, as the gate's own reads do (#140, #147)

9. **`testing/tests.md`, at the end of the line that describes `tests/gh-test.sh`:** append:

   > PR 38 is the fixture of the reads the GitHub agent made by its own reading until #147 (`posted-review`, `replied`, `commented`): a round as the script posts it beside a teammate's review and comments that open as Redline's do, a round with no marker, replies of several passes in its threads, and PR comments of each kind with a marker and without; `spec-status` and `record-status` are pinned on files the harness makes in its throwaway repository, and a case pins that they call nothing on GitHub (#147)

10. **`testing/tests.md`, a new line after the one on the sweep:**

    > - A sweep over a change that alters the shape of an agent's answer runs a copy of the harness whose mock answers in each shape at once, so the script before the change and the built one each read their own; the scenarios and the checks stay the harness's, and a check that reads a call the other script never made is made to fail, not to throw, so no scenario after it is lost. Each side of a call that differs is then reduced by the planned difference and the reduced sides compared, so a difference beside the planned one is seen and not only counted (#147)

11. **`testing/tests.md`, a new line after it:**

    > - What an agent did with a prompt is measured from the run's transcripts, never assumed: each holds the prompt, every command with what it printed, every file written and the structured answer, so what was returned is set against what was printed, and what was written against what was composed. A tool call is counted by its id, since a call can sit on several lines of a transcript; a command's JSON is read from where it opens, since gh's hint lines can precede it; and the harness indents every line of a computed prompt, which the comparison takes off. #147's first count took a call again for each line it sat on and missed the calls behind hint lines, and the spec was corrected at its next boundary

12. **`process/standards-retrospective.md`, at the end of the line that opens "A standards sentence that states what the code does":** append:

    > ; #147 left the duplicate checks and the spec check in `workflow/agents.md`, and the `git grep` listing in `scripts/bash-conventions.md`, on the old rule through the commits that changed them, and named them at a boundary as the retrospective's, which is the plan this line rules out

13. **`testing/tests.md`, a new line after edit 11's:**

    > - A case compares the whole of the value it pins: a case that read only the file name of each listed path stayed green under a mutation that cut the front of every path, until it compared the paths whole (#147)

## Context

- **Visuals:** None.
- **References:** see `references.md`.
- **Product alignment:** `agent-os/product/mission.md`, "Honest about its reach": what the reads do not close (the relays, the copy) is named in README Known limits and tracked. No conflict, no mission edit.

## Standards Applied

- `scripts/bash-conventions`: one JSON object on stdout for what a workflow reads, usage errors exit 2, a read takes the workflow's line from its position; its sentence on `GH_READ` is the one decision 19 narrows.
- `scripts/guard`: no change to the guard; rows for the new decision and the neighbouring one.
- `testing/tests`: a case with every change to a read subcommand, red before green; the sweep for the prompt changes, run once under each script; a mutation per new clause.
- `workflow/agents`: a class settled by a table measured by running; a shared reader put to the person; the workflow picks and the agent calls.
- `workflow/replay`: a resume sentence that changes is named with the entries it changes; a run never crosses a version.
- `process/docs-gate`: a Docs entry per touched plugin file.
- `process/release`: a patch bump in the manifest, the marketplace entry and `REDLINE_VERSION`.
- `process/standards-retrospective`: gate step 12.
- `process/internal-notes`: no design record copied in.
- `prompts/attribution`: no model or vendor name in the spec, the code, the draft or the docs.
