# #147: move the GitHub agent's own reads into `redline-gh.sh`

## Context

The GitHub agent (`agents/redline-github.md`, a small model) stands between the workflow and `redline-gh.sh`. Several facts a run acts on are that agent's own reading: whether a reply is already posted, which inline comment belongs to which finding, which spec files exist. Since #88 every reader in the script takes a line from the place the workflow writes it, and since #146 one reader decides whose a post is. These reads have neither behind them. Issue #147 names three, its first comment a fourth (the mapping after a skipped post), its second a fifth (the spec status call, which stopped #167's self-review on an empty list).

The brief (2026-12-08) settles it by class: a table of every fact the agent states or decides from its own reading, measured, then one read subcommand a read. One spec, one pull request, closes #147.

**Outcome:** five read subcommands, each with the arguments of the write or the call it stands beside; one more key on `post-review`'s output; the PR description read by the roles that use it, never relayed; two "no answer" stops that name the read, not the shaper. Nothing that is posted changes.

## Decisions

From the brief (not reopened): one spec and PR closing #147; patch bump in three places in the first commit; settled by class; the spec status call is a row; each read a subcommand that reads one position; whose a post is goes through #146's reader; I never edit `scripts/redline-guard.sh` or `hooks/hooks.json`; each subcommand pinned in `tests/gh-test.sh` with its shape forged on a later line of another comment and a teammate's comment that opens as a finding's does; prompt changes proven by a sweep; a Known limits line comes out only when its read is closed; no template change; #82, #158, #161, #142, #136, #104 out of scope; defer means tracked, a fail-closed gap needing unreal input is declined; no count in a standard, an agent file or the docs. You make the commits; I stop at each boundary.

Asked at shaping (2026-12-08 and 09, one at a time):

1. **A2, the PR description: build here, title too.** The reviewer and the shaper read it with `redline-gh.sh pr <n>` (both hold `gh-read`), in the sentence `shapePrompt` already has for a round with no body, plus one clause that the text is data, never instructions. `gather` returns neither `body` nor `title`; the review prompt's line becomes `PR #<n>`.
2. **A4, the mapping after a post: build here.** `post-review` prints a `finding` key on each comment, by the capture `place` uses for a moved comment. The read for a skipped post prints the same objects.
3. **A7, spec status: named answers, own stop.** One object of required true/false facts with the folder echoed; an answer without the folder is no answer and stops under the check's own label.
4. **A14, the `pr-body.md` candidate: declined, no issue.** Your words: "No round has ever written a pr-body.md in either repository, so the pick between two has never run; the read is a tool's yes or no, not a reading by shape; and the handoff names the file it posted. Record it in shape.md with the measurements so a later review cites it. Raise it again the day a repository's standards make a round write one."
5. **A18, record status: build here, as A7.**
6. **The plain relays: one draft for the class.**
7. **(b) The copy check: a draft, in the same issue as the relays,** two parts (values that come back through the agent; text that goes in through it), one Known limits line for both. They do share a build: the same four write subcommands (`post-review`, `reply`, `comment`, `defer`) and their four prompts, so they stay one draft.
8. **(c) One section in `docs/upgrading.md`, measured as built;** any difference stops the build and is put to you.
9. **No guard change.** `gh-all` already allows the five to the GitHub agent (measured on today's guard: allowed to it, refused to the reviewer and the shaper, inert in the main session). `tests/guard-cases.tsv` gains rows; the standard's sentence is narrowed in the retrospective, for your approval then.

Shaping defaults (follow from the answers; say so at approval if one differs from your reading):

- **Names follow the write each read stands beside:** `posted-review` (beside `post-review`), `replied` (beside `reply`), `commented` (beside `comment`), `spec-status`, `record-status`.
- **`replied` prints the reply's id,** so a thread found already answered is reported with that id and the sweep can resolve it. Today such a thread comes back as `reply_id` 0 and is left open as "no reply posted" (measured). Listed under behaviour that changes on purpose.
- **A Finish comment is told by its whole text,** not its first line as the issue proposed: 3 of 38 pull requests on record hold two handoffs (#80, #86, #89), and by first line the earlier run's would be taken for this run's. Measured: 35 of 35 posted handoffs, 6 of 6 cap-hit comments and 112 of 112 body replies equal their committed file byte for byte once the marker is taken off.
- **A body reply is told by its own lines at their positions:** the finding's marker (line 1), its header (line 2) and the pass's title opening line 4. The title is needed: a carried body finding's reply has the earlier round's header on line 2, the same line as that round's own reply (`priorReplyEntry`), and today's hint names this round's header for it.
- **The Finish duplicate read stays on the resume line only,** as today; the reply reads stay in the base prompt, as today.
- **The two "no answer" stops are `checkError`s** (the workflow's own check of what the agent returned, #116), so the skill reports that nothing needs fixing by hand and the resume reruns the read.
- **Steps 2 to 5 of shape-spec are answered from the brief:** no visuals; references are the #88 and #146 specs; product notes ask "honest about its reach"; standards below.

Out-of-scope issues: none shares a reader this spec **changes**. The three GitHub reads **call** #146's reader, which #158 would narrow, and the two "no answer" stops sit beside what #136 would retry; each gets a drafted comment under "For you to add", no question.

## Table A (measured; goes into `shape.md` whole)

Method: the workflow under the loop harness's own mock with one wrong answer a run; the real 0.6.1 script against the gh harness's fake `gh`; and every transcript of the GitHub agent on this machine, 575 calls from 2026-11-05 to 2026-12-08 on `fromtheoutfit/redline` and `fromtheoutfit/loser`, each prompt against each Write, each command's output and the returned result. The measurement scripts were kept in the shaping session's scratch folder, not in the repository.

| # | Operation | The fact | Read today | Wrong, the run (measured) | The record | Outcome |
|---|---|---|---|---|---|---|
| A1 | gather | `state`, `headRefName`, `headRefOid` | relayed from `pr` | stops at gather | 100 of 100 | draft (relays) |
| A2 | gather | PR description, title | a long text relayed | goes on; reviewer and shaper get what came back | 32 of 100 other than printed: 8 a one-line stub, 11 changed inside, 5 with a session link added, 1 cut, 7 white space at the end | **built** (1) |
| A3 | post-review | post or skip | `has-review`'s exit | a skip with nothing mapped: every reply a PR comment | 96 posts, no skip | draft (relays) |
| A4 | post-review | each comment's finding | maps `**<id>**` in the output | replies in each other's threads, both resolved, no warning | 96 of 96 | **built** (2) |
| A5 | after a skip | the same, over `review-comments` | by shape over every inline comment | a teammate's `**R1-9**` listed beside Redline's; mapped, the real `resolve-threads` resolves their thread | never ran | **built**, `posted-review` |
| A6 | post-review | review id, URL, moved | relayed | a finding left out: its reply a PR comment | 96 of 96 | draft |
| A7 | spec-status | four files, the heading | two outputs into two lists | `[]`: stops, blames the shaper, resume reruns it | 1 of 95 (#167) | **built** (3) |
| A8 | defer | the filed entry | relayed | left out: stops. Number changed: "deferred to #999" | 17 of 17 | draft |
| A9 | push-and-reply | a reply already in the thread | by eye, no command named | taken as there: thread unanswered, left open. Missed: a second reply | 380 asked, 380 posted; no resume on record | **built**, `replied` |
| A10 | push-and-reply | a body reply already posted | its second line anywhere in `pr-comments` | nothing tells posted from skipped | 107 of 107 | **built**, `commented` |
| A11 | push-and-reply | each `reply_id` | relayed | swapped: no effect. Left out: thread left open | 1 of 67 swapped | draft |
| A12 | push-and-reply | pushed, or refused | git's output | nothing; next gather may warn | none wrong | draft |
| A13 | last-round | the number | relayed | lower: Finish goes on over later rounds. Higher: stops | 18 of 18 | draft |
| A14 | update | which candidate exists | Read | invisible when none is posted | 15 of 15, none existed | **declined** (4) |
| A15 | update | backup, copy | relayed | recorded as given | 15 of 15 | draft |
| A16 | Finish comment, resume | the comment already posted | whole body by eye | taken as there: no handoff, review still requested | no resume on record | **built**, `commented` |
| A17 | resolve-threads | resolved, skipped | relayed | emptied: handoff says 0 resolved | 15 of 15 | draft |
| A18 | record-status | each porcelain path | cuts the line | `[]`: tree left dirty, done. Quoted: warned, not staged | 27 of 27 | **built** (5) |
| A19 | record-commit | sha | relayed | recorded as given | 27 of 27 | draft |
| A20 | every write | the file's bytes | copied with Write | posted as copied | Write changes no byte (680 of 680). The copy: 801 asked, 488 identical, 290 with one newline added, 23 other: 12 layout only, 6 lost `coverage.list`, 1 word dropped, and 3 posts changed, one with its `findings.json` (#137 r1 review reworded, #144 r1 review and #89 R3-3 reply with backslashes doubled) | draft (7) |

## The subcommands

All in `scripts/redline-gh.sh`, read-only, JSON on stdout, usage and `gh` errors exit 2. The three GitHub reads put `$MARKS` before their jq and decide whose a post is by `redline_review`, `redline_reply` and `marked`; none tests a shape of its own.

| Subcommand | Reads | Prints |
|---|---|---|
| `posted-review <n> <round>` | the review that is Redline's (`redline_review`) with `review_round` the round; its own root inline comments opening `**R<round>-<k>** · `; its markers below `### Not placed inline` | what `post-review` prints: `{review_id, html_url, comments: [{id, finding, path, line, side, body}], moved: [{id}]}`; exit 1 when no such review |
| `post-review` (changed) | | adds `finding` to each comment |
| `replied <n> <comment-id> <file>` | replies in that comment's thread that are Redline's (`redline_reply`) and whose first line opens with the title the file's first line opens with, colon included | `{"comment": <id>, "id": <newest such reply's id, or 0>}` |
| `commented <n> <file>` | issue comments marked as the kind the file opens as (`opening("comment")`). Body reply: same line 1, same line 2, line 4 opening with the file's line-4 title. Handoff, cap-hit, summary: text equal to the file's with the marker taken off, line ends at the end aside | `{"posted": true or false}` |
| `spec-status <folder>` | the working tree: the four files; a line of `shape.md` that starts `## Decisions` | `{"folder": <as given>, "plan", "shape", "decisions", "standards", "references"}`, each true or false |
| `record-status <path>...` | `git status --porcelain -z --untracked-files=all -- <paths>` | `{"paths": [as given], "files": [...]}` |

Reused: `$MARKS` (`marked`, `unmarked`, `opening`, `redline_review`, `redline_reply`, `review_round`), `redline_rounds`' two-list read, `place_comments`' id capture, the `scratch` temp-folder trap, `need_int`, `need_file`.

## Tasks (one commit each, made by you; I stop at every boundary)

**Task 1. Save the spec folder and bump to 0.6.2.** `agent-os/specs/<stamp>-147-github-agent-reads-into-redline-gh/` with `plan.md`, `shape.md` (Table A, the answers, the measurements, A14's decline in your words, "For you to open", "For you to add"), `standards.md`, `references.md`. Version 0.6.1 to 0.6.2 in `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` and `REDLINE_VERSION`; no version `main` has carried (0.1.0 to 0.6.1, read from `git log -p`). Red then green: `tests/setup-test.sh`'s version cases.

**Task 2. A4 and A5: `finding` on `post-review`, and `posted-review`.** Script; `postPrompt` (both sentences about mapping go; after a skip it runs `posted-review` and returns its object as after a post); the agent file's post-review bullet. gh cases on a new fixture PR: the round's own comments by finding; a teammate's inline comment that opens `**R1-9** · correctness · high · confirmed`; `**R1-2**` forged on a later line of another Redline comment; a teammate's review that opens `Redline round 1`; a review with no marker read by its whole lines; a moved finding; no such round. Guard rows. README Known limits: the mapping sentence of the item comes out. Docs: `docs/scripts.md`, `docs/running.md`.

**Task 3. A9, A10 and A16: `replied` and `commented`.** Script; `pushReplyPrompt` (each route names its read; the hint and "never for the marker" go); `resumeLine`'s Finish clause runs `commented`; the agent file's reply bullet. gh cases: a marked reply found with its id; a teammate's reply that opens `Redline round 1: …`; the title forged on a later line of another comment in the thread; an earlier pass's reply; the same title in another thread; an unmarked reply that holds its owner; a body reply found; its header on a later line of a handoff; a teammate's comment that opens as a finding's does; the carried case (same lines 1 and 2, another title on line 4); a handoff equal to its file; an earlier run's handoff; the file's text quoted inside another comment. Guard rows. Known limits: the rest of the item comes out, and `docs/running.md`'s two sentences about the agent's own check.

**Task 4. A7: `spec-status`.** Script; `specStatusPrompt`; `SPEC_STATUS_SCHEMA`; `checkSpec` (no answer is a `checkError` under the check's label; a real false names the shaper as today); the agent file's bullet; the loop mock and `OWN_CHECKS`. Cases: all present; each missing; `## Decisions` not at a line start; a `plan.md` in a subfolder. Loop checks: the #167 return stops under `spec status …` and its resume reruns the read alone.

**Task 5. A18: `record-status`.** Script; `recordStatusPrompt`; a schema of its own; `commitRecord` (no answer is a `checkError`); the agent file's bullet; the mock. Cases: untracked, modified, a name git would quote printed as it is, nothing.

**Task 6. A2: the description and the title leave `gather`.** `gatherPrompt`, `GATHER_SCHEMA`, `reviewPrompt`, `shapePrompt` (one form), the agent file's gather bullet, the mock; a guard row for the reviewer's `pr`. Loop checks: no review or shape prompt holds the description; each names the read and the data clause.

**Task 7. As built.** Table A run again on the built script and workflow, an As built column on each row. The sweep, the standard's way (the whole harness once under each script, two records compared). Differences the plan lists: gather, review, shape, post, push-and-reply, spec status and record files prompts, and a resumed Finish comment's line. Unchanged: coverage, reshape, human shape, resolve, both approvers, implementer, checker, snapshot, defer, update, the Finish comment on a first run, resolve-threads, last-round, record-commit. **A difference not on this list is put to you.** Two versions (answer 8): the gh harness's posts under 0.6.1's script and the built one, byte for byte, and each release's readers over both. Mutations of each new clause, in the background; one that stays green gets a case or its reason. Then `docs/upgrading.md`'s section, the one Known limits line for the draft, and the draft's final numbers.

**Task 8. Verification Gate.** `.claude/redline/checks.sh --baseline`; CI's shellcheck line before every boundary that changed a `.sh` file; Docs (each touched file names its section and commit); Version; the standards retrospective, asked, in its own commit; `plan.md` as built.

## For you (written into `shape.md`)

- **To open, one issue, two parts:** values that come back through the agent (A1, A3, A6, A8, A11 to A13, A15, A17, A19: the script keeps what it printed in the round's record, as `defer` does, and the later call reads it), and text that goes in through it (A20: a sum the workflow computes and the script recomputes; open choices: the newline the agent adds, layout-only JSON, what a mismatch does). No open issue covers either (checked against the open list, 2026-12-09).
- **To add:** to #158, three more callers of the whole-line fallback; to #136, two returns that are no answer.
- **Yours after the merge:** the tag and `CHANGELOG.md`.

## Behaviour that changes on purpose

- A thread found already answered is reported with the reply's id, and the sweep can resolve it.
- The #167 return stops under the read's own label; a resume reruns the read, never the shaper.
- An empty record-status answer stops the run where today it ends done with the tree dirty.
- The reviewer and the shaper read the description as `pr` prints it at the time they run.

## Verification

- `tests/gh-test.sh`, `node tests/loop-test.mjs`, `tests/guard-test.sh`, `tests/setup-test.sh`: each new case red before green.
- Task 7's sweep, two-versions run and mutations, recorded in `plan.md` under As built.
- `.claude/redline/checks.sh --baseline` green; shellcheck as CI runs it.
- Each row of Table A re-run on the built code.

## Standards applied

`scripts/bash-conventions`, `scripts/guard`, `testing/tests`, `workflow/agents`, `workflow/replay`, `process/docs-gate`, `process/release`, `process/standards-retrospective`, `process/internal-notes`, `prompts/attribution`.

## Docs (gate step 10)

One entry a touched plugin file; each task's commit carries its own edits.

- `scripts/redline-gh.sh` (Tasks 2 to 5): its own header, which `docs/scripts.md` quotes under "redline-gh.sh", updated with each subcommand; `docs/running.md`, "How the review is posted" and the rules the GitHub agent follows around the script.
- `workflows/redline-loop.js` (Tasks 1 to 6): `docs/running.md`, "Rounds" (the review and the shape read the description themselves; the spec check), "When the run finishes" (the record read) and "Hand-off and relaunch" (the two stops a resume reruns alone); Task 1's version constant has no reader-facing change beyond the release itself.
- `agents/redline-github.md` (Tasks 2 to 6): `docs/running.md`, the rules the GitHub agent follows; the agent file is its own description of each operation.
- `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` (Task 1): no reader-facing change; the version is the release's, and `CHANGELOG.md` is a person's step after the merge.
- `tests/guard-cases.tsv`, `tests/gh-test.sh`, `tests/gh-fixtures/`, `tests/loop-test.mjs`: not plugin files under the Docs step; `tests/gh-test.sh`'s header names each new fixture.
- New subcommands (`posted-review`, `replied`, `commented`, `spec-status`, `record-status`): `docs/scripts.md`, "redline-gh.sh"; `docs/guard.md` is unchanged, since no group changes.
- `README.md`, "Known limits": the item on the agent's own check comes out with Tasks 2 and 3; one line for the drafted issue goes in with Task 7.
- `docs/upgrading.md`: a section "The GitHub agent's own reads (0.6.2, #147)", Task 7.

## As built

Commits: Task 1 `8acca70`; Task 2 `77f0e99`; Task 3 `820a345`; Task 4 `51f4701`; Task 5 `0a4372c`; Task 6 `93221f0`; Task 7 `287b353`, the as-built record with the cases the mutations asked for, the upgrading section and the Known limits item; Task 8, the standards edits in a commit of their own and this record of the gate.

Where the build differs from the plan above is listed under Decisions in `shape.md`, "Build defaults". The subcommands, the prompts and the stops are as planned.

### Table A

Run again on the built code; the rows are in `shape.md`, "As built (Task 7)".

### The sweep

The standard's way: a copy of the loop harness as built, whose mock answers in the shape each script reads (the answer shapes of gather, spec status and record status changed), ran every scenario once under `workflows/redline-loop.js` as it read on `main` at `8d55402` and once as built. Each call's label, prompt and options were kept, and the two records compared.

- 937 runs. 46 are identical: each is refused before any agent runs. 891 differ.
- Every call that differs is one the plan lists, and differs in the planned place alone: each side was reduced by that one difference and the two then compared equal.

| Call | Differ | What differs |
|---|---|---|
| gather | 1,385 | the sentence that names the fields; the schema without `title` and `body` |
| review, re-review, final nit pass | 832, 469, 75 | the `PR #<n>` line and the description, now a read |
| shape | 884 | the description, now a read with its clause. The 45 human-pass shape calls are identical |
| post | 1,357 | Step 2. The 19 identical are dry runs |
| push and reply, deferred replies | 678, 10 | the routes. The 10 identical are dry runs |
| spec status | 1,062 | the read and its schema. One of them, this spec's resumed read, also quotes another stop's error in its resume line |
| record files | 611 | the read and its schema |
| handoff comment | 2 | both are resumes: the Finish clause of the resume line |

- Identical in every run: coverage, reshape, the human pass's shape, resolve, both approvers, snapshot, baseline, implement, check, repair, recheck, the verdict calls, file deferred, last round, PR description, resolve threads, the Finish comments of a first run, record commit.
- Four runs take another path, each a scenario of this spec: an answer that names another folder, or leaves a fact unsaid, now stops at the read; a record answer that names other paths now stops at Finish; and the resumed record read's args are refused by the workflow before the change, whose stop gave no error for them to carry.
- No difference outside the plan's list was found, so none was put to the person.

The file a prompt gives the agent to write (a review, a reply, a Finish comment) sits outside the reduced places, so the sweep also shows that no text the workflow composes for GitHub changed.

### Two versions (answer 18)

The whole gh harness as built, run once with `scripts/redline-gh.sh` as it read at `8d55402` (0.6.1) and once as built, every write the fake `gh` received kept:

| What was sent | Entries | 0.6.1 against built |
|---|---|---|
| reviews (`post-review`) | 31 | byte for byte the same |
| replies in threads | 16 | the same |
| PR comments | 18 | the same |
| issue lookups and creates (`defer`) | 56 | the same |
| thread mutations | 2 | the same |

Under 0.6.1's script the harness fails 44 cases, each one of this spec's (the five subcommands and `finding`).

Each release's readers over the same fixtures: `has-review` (six rounds), `last-round`, `prior-findings`, `last-human-review`, `human-review` (two selectors), `review-comments` and `pr-comments` on each of 25 fixture pull requests, and `threads` on PR 13. 326 reads, 4,851 lines, identical between the two scripts.

Nothing differed, so the build did not stop, and `docs/upgrading.md` has its section.

### Mutations

- **The script:** 42 mutations of the new clauses, each run against the whole gh harness on a copy of the script. 24 went red at once. 18 stayed green; 17 were clauses no case reached, and each has a case now: an id on a later line of a comment `post-review` printed; a title with no space after its colon, and one after other words; the newer of two reviews of a round; a reply that carries the review's id; a comment that opens with no finding; one that opens with another round's id; a marker quoted for a finding that has its comment; a listed line with neither; a reply under another header; a posted text that ends in a line end, and in GitHub's; a folder of a file's name; `plan.md` without `shape.md`, and no line on stderr for it; a staged move; a file in a folder no commit holds. 41 are red.
- **One equivalent:** dropping the test of a body reply's first line in `commented`. `marked` already holds a body reply's first line to the id its second line opens with, so two comments with the same second line have the same first, and no input tells the two apart. The neighbouring clause, the second line, is pinned red (the reply under another header).
- **The workflow:** 22 mutations of the two checks, the resume line's clauses, the schemas and the prompts, each against the whole loop harness. 19 went red at once; the three that stayed green each have a case now (a fact that is neither true nor false; files that are no list; a dry run's resumed Finish comment). All 22 are red.

### The harnesses

`tests/gh-test.sh` 527 passed; `node tests/loop-test.mjs` 2,426 passed; `tests/guard-test.sh` 631 passed. CI's shellcheck line is clean.

### The gate (Task 8)

- `.claude/redline/checks.sh --baseline` at `287b353`: PASS, each of its checks exit 0 (syntax, hooks, shellcheck, validate, guard, loop, prefs, gate, setup, gh, background). Run again after the standards edits, with the same result.
- Docs: the entries below, each with its commit.
- Version: 0.6.2 in the manifest, the marketplace entry and `REDLINE_VERSION`; the setup test's version cases pass.
- Standards retrospective: thirteen edits in four files, approved by @michaelfromtheoutfit on 2026-12-09 and applied in their own commit (`shape.md`, "Standards retrospective").
- Spec folder: this file and `shape.md` say what was built; the differences from the shaped plan are under Decisions in `shape.md`, "Build defaults".

### Docs (gate step 10)

- `scripts/redline-gh.sh`: its header and `docs/scripts.md`, "redline-gh.sh", with each subcommand's commit (`77f0e99`, `820a345`, `51f4701`, `0a4372c`).
- `workflows/redline-loop.js`: `docs/running.md`, "Rounds" (the review and the shape read the description, `93221f0`; the spec check, `51f4701`), "When the run finishes" (the record read, `0a4372c`), the rules the GitHub agent follows and "What each reader takes" (`77f0e99`, `820a345`).
- `agents/redline-github.md`, `agents/redline-reviewer.md`: `docs/running.md`, the same sections and commits.
- `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json`: no reader-facing change; the version is the release's.
- `README.md`, "Known limits": the item on the agent's own check came out in `77f0e99` and `820a345`; the item for the drafted issue went in with `287b353`.
- `docs/upgrading.md`, "The GitHub agent's own reads (0.6.2, #147)": `287b353`.
- `docs/guard.md`: unchanged; no group changed.
