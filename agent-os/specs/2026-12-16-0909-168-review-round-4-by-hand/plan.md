# PR #168, round 4 by hand: close the pull request after the cap

## Context

The Redline run on PR #168 (#147, 0.6.2) stopped at its round cap on 2026-12-14 with two findings open, both in reads this pull request added to `scripts/redline-gh.sh`: R4-1 (`posted-review` prints `line: null` for an outdated comment) and R4-2 (`replied` counts a teammate's unmarked reply). This round closes the pull request by hand, with no further run. It also carries three things the prompt decided: CI's macOS gate is red on this head for shellcheck 0.12.0's SC2337 at `scripts/redline-guard.sh:52`; #169 (the revise skill maps by shape) is built here; and the earlier rounds' cases stay as proof, each exception named.

Spec folder: `agent-os/specs/2026-12-16-0909-168-review-round-4-by-hand/`. Head the run left: `755edc1`. Version stays `0.6.2`. No template, hook or workflow file changes. I never edit `scripts/redline-guard.sh` or `hooks/hooks.json`; I never stage or commit.

## Answers (2026-12-16), not to reopen

- **a. R4-1's fix: the script.** `posted-review` prints `line` as `(.line // .original_line)`. The schema is left alone.
- **b, first row. `posted-review` is fixed here, by the marker alone**, as decision 1 says of a second one.
- **b, second row. `post-review`'s own print is fixed here too**, through one jq definition both prints share.

## Measurements (they become the tables in `shape.md`, rerun as built)

Scripts and copies are in the session's scratch folder (`setup.sh`, `measure.sh`, `mk-gh.py`, `mk-gh2.py`, `mk-sweep.py`, `cmp.py`, `mk-guard.py`, `mk-rows.py`, `race2.sh`); shellcheck 0.12.0 is unpacked beside them (Homebrew's bottle, the one CI poured; the installed 0.11.0 is untouched). A scratch folder does not last: rebuild from `shape.md`.

**Table 1: how each subcommand this pull request added tells whose a post is.** Run over a teammate's post with no marker, written as Redline's, through the gh harness's fake `gh`.

| Subcommand | Tells by | The teammate's post | At `755edc1` | With the fix (on a copy) |
|---|---|---|---|---|
| `replied` | `redline_reply`: marker, or whole lines | reply `Redline round 1: declined: by design · decided by: @marcamos` | counted: `{"comment":101,"id":111}` | `id` 0 |
| `posted-review` | `redline_review`: marker, or whole lines | review, scope sentence on line 3 | counted: review 200, comment 201 as R5-1 | exit 1 |
| | | review with its own root inline comment | counted: 210, 211 as R6-1 | exit 1 |
| | | review with its own marker under Not placed inline | counted: 220, R7-1 moved | exit 1 |
| | | older unmarked copy beside Redline's marked review | returns the copy, 240 | returns Redline's, 250 |
| `commented` | marker alone | handoff, cap-hit, summary, reply posted as a PR comment | none counted | unchanged |
| `spec-status`, `record-status` | read the working tree | no post is read | not applicable | unchanged |

`has-review` (#146's, tracked in #158) exits 0 for the same reviews. No open pull request on chalkboard, loser or redline holds a round review with no marker (three open; #168's four are marked).

**Table 2: every field the new reads print, against the schema that takes it (R4-1's class).**

| Print | Field | Can be null | Found |
|---|---|---|---|
| `posted-review` | `comments[].line` | yes: an outdated comment (7 of #168's 14 root comments today, each with an `original_line`) | fixed (Task 5) |
| `post-review` (its comments are read back after the POST) | `comments[].line` | yes: a push between the POST and the read; measured with a fake `gh` serving the first comment back outdated: `[9001,"R1-1","src/small.js",null]` | fixed (Task 5), same definition |
| both | `review_id`, `html_url` (`// ""`), `comments[].id`, `finding`, `path`, `moved` | no | holds |
| `replied`, `commented`, `spec-status`, `record-status` | every field | no | holds |

Left after the fix: a comment whose `line` and `original_line` are both null (a file-level comment, which `post-review` never posts). **Declined, no draft:** it fails closed (the schema rejects the return) and needs a hand-made comment in Redline's own review.

**Table 3: shellcheck 0.12.0 against 0.11.0 over the gate's 14 files.** One new finding at warning severity and at style severity alike:

| File:line | Code | Text |
|---|---|---|
| `scripts/redline-guard.sh:52` | SC2337 | In pipefail mode, the exit code of grep -q/-m/-L is subject to a race |

shellcheck reports no other. A line search of the 14 files agrees: the six other pipes into `grep` use `-c` or `-vc`.

**The race, measured.** A session with no role sends a multi-line command of read-only git, which the guard approves. Head's guard, 100 runs a size: allowed 100 of 100 up to 15 KB, inert 3 of 100 at 30 KB, 1 of 100 at 59 KB, inert 100 of 100 at 118 KB and above. A one-line command never races (`grep` reads to the line's end, the last byte `jq` writes). So the race could only make the guard answer **inert where it would answer allow**: the call falls to the permission prompt, or is refused where nothing answers prompts. Never a deny, never a wrongful allow, never a Redline role's call (a role skips that block). With line 52 rewritten (below), on a copy under bash 3.2.57: allowed at every size to 473 KB, 100 of 100 at each but one. At 15 KB one run of the 100 came back as neither allow nor inert, while two of my scripts were running at once and sharing a scratch file; that size run alone gave 400 of 400 under the rewritten line and 400 of 400 under the head's. Task 2 reruns the race one script at a time.

**Candidates swept before the plan** (testing standard): R4-1 by the schema, 1,390 of 15,715 calls differ, all `post r<n>`, all by schema alone, no check red; R4-1 by the script, gh harness 530 of 530, no workflow call differs; R4-2's fix, one gh case red (`tests/gh-test.sh:1683`); `posted-review` by the marker, one gh case red (`:1661`).

## The exceptions to "earlier cases and rows stay unedited" (named in `shape.md` and in each commit)

1. `tests/gh-test.sh:1683`: pins an unmarked reply as counted by `replied`. Its expectation becomes `id` 0 (Task 3).
2. `tests/gh-test.sh:1661`: pins a round with no marker as read by `posted-review`. It becomes the marked second post, `[3804,[],[]]` (Task 4). This one follows from answer b's first row.
3. `tests/guard-cases.tsv` rows 161 to 163: pin `posted-review` as refused to the reviewer and the shaper and inert with no role. Each becomes `allow` (Task 6).

Fixture changes that leave every earlier case's text unedited: comment 3812 in `comments-38.json` becomes outdated (`line` null, `original_line` 9), so the unedited case at `:1654` is red before Task 5's fix and green after; new entries are added for the new cases, with numbers and rounds no earlier case reads (checked by running the harness: only the named cases may turn red).

## The two guard edits, for you to apply by hand

**Stop A (Task 2), line 52.** Replace the one line with two, in the form of lines 44 and 50:

```bash
    command="$(jq -r '.tool_input.command // ""' <<<"$input" 2>/dev/null)" || command=""
    if [[ "$tool_name" == "Bash" ]] && grep -Eq "$main_shape" <<<"$command"; then
```

`grep` keeps the same pattern and the same line-by-line reading; only its input changes from a pipe to a here-string. No disable directive. On a copy: shellcheck 0.12.0 and 0.11.0 report nothing and `bash -n` passes. The existing table was run over the head's guard (635 of 635) and over a copy with both edits (632, the three mismatches being rows 161 to 163); it was not run over this edit alone, which Task 2 does.

Rows for `tests/guard-cases.tsv` (new decision first, then the neighbours that must not change). `PAST_PIPE` is a new token the harness expands inside its own `jq` to 12,000 lines of `git log -1 --format=%H` (about 276 KB: past any pipe, and never a command-line argument, so Linux's 128 KiB limit on one argument is not met):

```
-	allow	Bash	git status\nPAST_PIPE
redline:redline-reviewer	allow	Bash	git status\nPAST_PIPE
-	inert	Bash	git status\nPAST_PIPE\nrm -rf x
-	allow	Bash	git status\ngit log -1 --format=%H
-	inert	Bash	git status\nrm -rf x
```

Measured on copies: under the head's guard the first row reads inert (a mismatch, red), the other four pass; under the edited guard all pass.

**Stop B (Task 6), the read list.** Add `"posted-review"` after `"last-round"` in `GH_READ` (line 759 at `755edc1`, one lower after Stop A), and ` | posted-review` after `last-round` in the `gh-read` comment (line 78 at `755edc1`). Rows: 161 to 163 become `allow` (exception 3), and three are added:

```
redline:redline-plan-approver	allow	Bash	PLUGIN/scripts/redline-gh.sh posted-review 42 1
redline:redline-standards-approver	deny	Bash	PLUGIN/scripts/redline-gh.sh posted-review 42 1
redline:redline-checker	deny	Bash	PLUGIN/scripts/redline-gh.sh posted-review 42 1
```

Neighbours that must not change, already in the table and left unedited: row 160 (the GitHub agent, allow) and rows 164 to 175 (`replied`, `commented`, `spec-status`, `record-status`: allowed to the GitHub agent, refused to another role, inert with no role). Measured: under the head's guard the four new `allow` decisions mismatch; under the edited copy the whole draft table is 643 of 643.

## Tasks (one commit each, made by you; I stop at each boundary)

Each boundary message holds the file list, the red-then-green line, and any difference from this plan. Before a boundary where a `.sh` file changed: shellcheck 0.12.0 and 0.11.0 over the 14 files. Standards sentences that state what the code does move in the task's own commit (`process/standards-retrospective.md`), found by searching `agent-os/standards/` for the names the task changes.

**Task 1. Save spec documentation.** `plan.md`, `shape.md` (the decisions, the answers, Tables 1 to 3, the race, the exceptions, Declined, For you to add, For you), `standards.md`, `references.md`.

**Task 2. The guard's fast path reads the command without a pipe (decision 3).**
- Mine: `tests/guard-test.sh` (the `PAST_PIPE` token and its header paragraph), `tests/guard-cases.tsv` (the five rows under a comment naming SC2337 and what the race decided), any standards or docs sentence that lists the harness's tokens.
- Red: the guard table, one mismatch (allow expected, inert got). **Stop A.** After your edit: the table green, both shellchecks clean, the race rerun on the checkout's guard, one script at a time.
- Docs: `scripts/redline-guard.sh`, no reader-facing change (the fast path now decides what `docs/guard.md` already says it decides); `docs/guard.md` is swept for a sentence on the fast path or the harness tokens.

**Task 3. R4-2: `replied` counts a reply by its marker alone.**
- `scripts/redline-gh.sh`: the filter becomes `select(.in_reply_to_id == $comment and (((.body // "") | marked) == "reply"))`; its comment and the header entry say so, with the reason `commented` gives (a run reads back only what it posted, and never crosses a version).
- `tests/gh-fixtures/comments-38.json`: a teammate's unmarked reply with the owner words in R1-2's thread, and a marked human review reply of another pass number. `tests/gh-test.sh`: exception 1; a case for each new fixture entry; the fixture paragraph in the harness header. The unedited case at `:1680` is red before, green after.
- Docs: `docs/scripts.md` (the header's quote), `docs/running.md` "What each reader takes" (`replied`), README Known limits "A post with no marker" (one clause: the reads a run makes of its own posts take the marker alone). Standards: `workflow/agents.md` lines 28 and 30.

**Task 4. `posted-review` tells the round's review by the marker alone (answer b).**
- `scripts/redline-gh.sh`: the select becomes `((.body // "") | marked) == "review" and review_round == $round`; comment and header; the exit 1 line keeps its opening words (so the unedited case at `:1664` holds) and adds that the review must carry the marker and that a round posted before 0.5.3 has none.
- `tests/gh-fixtures/reviews-38.json` and `comments-38.json`: a teammate's unmarked reviews in the three whole-line forms. `tests/gh-test.sh`: exception 2; cases for the three forms (exit 1 while `has-review` exits 0).
- Docs: `docs/scripts.md`, `docs/running.md` (`posted-review`), `docs/upgrading.md` (one line, the one place for older behaviour: a round posted before 0.5.3 carries no marker). Standards: `testing/tests.md` line 22 (the PR 38 fixture).
- Left after the fix, **declined, no draft:** `has-review` still takes a hand-written copy as the round, so a run stops at the post instead of adopting it. It fails closed and needs a hand-written copy of Redline's whole lines; `has-review`'s test is #158's.

**Task 5. R4-1: one definition prints a posted comment, with the line it was posted on (answers a and b).**
- `scripts/redline-gh.sh`: `def posted_comment: {id, finding: (.body | finding_id), path, line: (.line // .original_line), side, body};` in the marker library beside `finding_id`, used by `posted-review` and by `post-review`; both header entries say an outdated comment's line is the line it was posted on, as `human-review`'s says.
- `tests/gh-fixtures/comments-38.json`: 3812 outdated. `tests/gh-test.sh`: a case naming the outdated comment; a flag on the fake `gh` that serves a just-posted comment back outdated, and a case that `post-review` prints the posted line. Red before: `:1654` (unedited) and both new cases.
- Docs: `docs/scripts.md`. Cause recorded as `one-place` (`where`: `scripts/redline-gh.sh`), with Table 2.

**Task 6. #169: the revise skill reads `posted-review` (decision 4).**
- `skills/redline-revise/SKILL.md` step 3: after `has-review` exits 0, run `posted-review <pr> <N>` and build `revise.commentIds` from each printed comment's `finding` and `id`; never from `review-comments` or from how a body opens; a finding under `moved` has no thread and is left out; exit 1 or 2 stops the launch with its stderr line.
- `tests/guard-cases.tsv`: exception 3, the three new rows, the group comment reworded. `README.md`: the Known limits item `4c5404a` added comes out. `docs/scripts.md` (who runs which read), `docs/guard.md` (its quote of the guard's `gh-read` line), `docs/upgrading.md` (the skill mapped by shape before 0.6.2). `tests/loop-test.mjs`: checks that the skill's step 3 names `posted-review` and no longer `review-comments`, and that the README no longer holds the item. Standards: `workflow/agents.md` line 10 says what landed.
- Red: the guard table, four mismatches. **Stop B.** After your edit: the table green, both shellchecks clean.

**Task 7. As built.** Tables 1 to 3 and the race rerun at the built head; the sweep (below); `plan.md` As built with every count; `redline/round-4-reply-R4-1.md` and `redline/round-4-reply-R4-2.md` in Redline's form (`Redline round 4: fixed in <sha> (<subject>). <one sentence>. · decided by: @michaelfromtheoutfit`), written once the fix commits exist. Nothing is posted.

**Task 8. Verification Gate.** `.claude/redline/checks.sh --baseline` until it exits 0; shellcheck 0.12.0 over the 14 files; `scripts/redline-gate.sh check .`; `scripts/redline-setup.sh version .` (0.6.2 in all three places); the Docs entries; the standards retrospective, put to you with AskUserQuestion, its edits in their own commit, no count in any line; `plan.md` and `shape.md` as built.

## The sweep (decision 7)

- **Prompts, the testing standard's way.** A copy of the loop harness in the scratchpad, its read of the workflow pointed at a file, run whole once under `755edc1`'s `workflows/redline-loop.js` and once as built; the two records compared by each call's label, prompt, options and schema, each result and each warning. **Expected differences: none.** No task changes the workflow file, a prompt or an agent file, and no task adds a `go()` run. `git diff 755edc1 -- workflows/ agents/` is recorded beside the counts. A difference of any kind is put to you before it is recorded.
- **The skill and the sentences, the docs gate's way.** Each file read with its lines joined, code and test comments included, searched for the words of: how `replied` tells a reply; how `posted-review` tells a review; the skill's mapping in step 3; who may run `posted-review`; what line a posted comment prints. Each hit is a table row, `fixed` or `holds`. A row the tasks above do not name is put to you.

## For you to add, and For you (written into `shape.md`)

- **To #158** (replaces the comment the #147 spec drafted, which named `replied` and `posted-review` as callers of the whole-line test): since #168's round 4 the three reads take the marker alone; `has-review` still takes an unmarked review, so for such a review `has-review` exits 0 and `posted-review` exits 1 until the test is retired.
- **For you, in order:** each commit at its boundary; the two guard edits at Stops A and B; the push; `Closes #169` in the pull request's description; the two replies from the drafts; the merge, the tag and the changelog.

## Verification

- `tests/gh-test.sh`, `tests/guard-test.sh` and `node tests/loop-test.mjs` red before each fix and green after, the red cases named at each boundary.
- Each fix reversed on a scratch copy turns exactly its named cases red (no git write, no edit to the checkout).
- Tables 1 to 3 and the race rerun at the built head, with the script as built.
- `.claude/redline/checks.sh --baseline` exits 0; shellcheck 0.12.0 reports nothing over the 14 files, which is what turns CI's macOS gate green.
- `git diff --stat 755edc1` shows no file under `templates/`, `hooks/`, `workflows/` or `.claude-plugin/`, and `scripts/redline-guard.sh` changed only by your two edits.

## Added when the spec folder was saved (Task 1)

The plan above is as approved. Two things were added to it from the standards, before any build:

- **The guard change is handed over as files** (`scripts/guard.md`, the by-hand line; `shape.md`, decision 15). `guard/stop-a-guard.patch` and `guard/stop-b-guard.patch` hold the two edits, for `git apply`; `guard/stop-a-rows.tsv` and `guard/stop-b-rows.tsv` hold the rows. Before each stop the rows file alone runs red against the guard as it stands (`tests/guard-test.sh <rows file>`), and the whole table runs green on a stand-in copy of the checkout under `~/.cache/redline/` with the patch and the rows applied. The rows then go into `tests/guard-cases.tsv` in the task's change, and the person applies the patch.
- **The Docs entries, one per touched plugin file** (gate step 10):

| File | Task | Where a reader meets it |
|---|---|---|
| `scripts/redline-guard.sh` (the person's edit) | 2 | No reader-facing change: the fast path decides what `docs/guard.md` says it decides; the race made it decide otherwise for a command past a pipe's size. `docs/guard.md` is swept for a sentence on the fast path. |
| `scripts/redline-gh.sh`, `replied` | 3 | `docs/scripts.md`, the header's quote; `docs/running.md`, "What each reader takes"; `README.md`, Known limits, "A post with no marker". |
| `scripts/redline-gh.sh`, `posted-review` | 4 | `docs/scripts.md`, the header's quote; `docs/running.md`, "What each reader takes"; `docs/upgrading.md`, "The GitHub agent's own reads (0.6.2, #147)". |
| `scripts/redline-gh.sh`, the print of a posted comment | 5 | `docs/scripts.md`, the header's quote (`posted-review` and `post-review`). |
| `skills/redline-revise/SKILL.md` | 6 | `README.md`, Known limits (the item comes out); `docs/scripts.md`, its opening paragraph (who runs which read); `docs/upgrading.md`, the same section. |
| `scripts/redline-guard.sh` (the person's edit), `GH_READ` | 6 | `docs/guard.md`, its quote of the guard's `gh-read` line. |

No file under `templates/`, `workflows/`, `agents/`, `hooks/` or `.claude-plugin/` is touched, and no config key, allow rule or exit code is added.

## As built

Built on 2026-12-16, on `755edc1`. The person made every commit. The tasks of the plan end at `ccd3aa7`; three commits the plan did not have follow it, the last being `063f219`. A line number below is at `755edc1`.

| Task | Commit | Subject |
|---|---|---|
| 1 | `966f9cd` | Save spec for PR #168 round 4 by hand (#147) |
| 2 | `7865f98` | Pin guard fast path on commands past a pipe's size |
| 3 | `87bbe08` | Count only marked replies in redline-gh replied |
| 4 | `88a0466` | Read only marked reviews in posted-review |
| 5 | `d2b7df2` | Print posted line for outdated review comments |
| 6 | `ccd3aa7` | Map revise-skill comments by posted-review |
| added: the guard harness (decision 18) | `858b809` | Stop guard harness when no case row can run |
| added: sentences Tasks 3 and 4 missed | `04a688c` | Document marker-only reads of a run's own posts |
| 8, the standards retrospective | `063f219` | Record PR #168 round 4 lessons in standards |

`858b809` also holds the first part of this record (the tables, the sweeps and the two reply drafts), which the person committed with it. The rest of the record is in the commit after `063f219`.

### Red, then green, task by task

| Task | Red | Green |
|---|---|---|
| 2 | The rows file alone against the guard as it stood: 4 passed, 1 mismatched (the `PAST_PIPE` row expects allow and read inert). The whole table in the checkout: 639 passed, 1 mismatched. | Stand-in copy with the patch and the rows: 640 passed, 0 mismatched. The checkout after the person's edit: 640 passed, 0 mismatched. |
| 3 | The two fixture replies alone: 529 passed, 1 failed, the unedited case at `tests/gh-test.sh:1680`. With the cases in: 529 passed, 3 failed (that case, exception 1, the new R4-2 case). | 532 passed, 0 failed. |
| 4 | The fixtures alone: 532 passed, 0 failed, so no earlier case reads them. With the cases in: 531 passed, 5 failed (exception 2 and the four new cases). | 536 passed, 0 failed. |
| 5 | 535 passed, 3 failed: the unedited case that pins round 1's comment lines, which got null for comment 3812, and the two new cases. | 538 passed, 0 failed. |
| 6 | The rows file alone against the guard as it stood: 2 passed, 4 mismatched. The whole table in the checkout: 639 passed, 4 mismatched. Loop harness on a scratch copy holding the head's skill, README and docs: the two new checks fail. | Stand-in copy with the patch: 643 passed, 0 mismatched. The checkout after the person's edit: 643 passed, 0 mismatched. Loop harness: 2444 passed, 0 failed. |

| added: the guard harness | `tests/setup-test.sh` with the three new cases and the harness as it stood: 683 passed, 3 failed. For a relative path, a file that is not there and a file with no row, the guard harness printed `0 passed, 0 mismatched` and exited 0. | 686 passed, 0 failed. The whole guard table: 643 passed, 0 mismatched. `guard/stop-b-rows.tsv` by a relative path, which ran nothing before: 6 passed, 0 mismatched. |

Before each boundary where a `.sh` file changed, shellcheck 0.12.0 and 0.11.0 reported nothing over the gate's files.

### The tables, run again at `ccd3aa7`

- **Table 1.** The same hand-made pages, served to the script as built. `replied` over the teammate's unmarked reply: `{"comment":101,"id":0}`. `posted-review` over the teammate's reviews of rounds 5, 6 and 7: exit 1 each, with the script's line, while `has-review` exits 0 for each. Round 9, the unmarked copy beside Redline's marked review: review 250 and its own comment 251. `commented`: `{"posted":false}` for each of the four. Each cell matches the table's last column.
- **Table 2.** `posted-review` over round 1 prints comment 102 with `"line":9`. `post-review`, with the fake `gh` serving its first comment back outdated, prints `[9001,"R1-1","src/small.js",10]`; that run is now a case of the gh harness.
- **Table 3.** Over the gate's 14 files: 0.12.0 and 0.11.0 each report nothing at warning severity and 302 lines at style severity, the same lines. No pipe in those files feeds `grep -q`.
- **The race.** The checkout's guard, 100 runs a size, one script at a time: allowed 100 of 100 at each of the nine sizes from 10 bytes to 473,573 bytes. No run was inert and none came back as anything else.

### The sweep of the prompts (decision 7)

The loop harness as built, its read of the workflow pointed at a file, was run whole under `755edc1`'s `workflows/redline-loop.js` and under the file as built: 944 runs and 15,715 calls each, 2444 checks passed under both. No call differs in its label, agent, prompt, options or schema, and no result differs. The two workflow files are the same bytes, and the record also matches the one made before the plan under the head's harness. `git diff 755edc1 -- workflows/ agents/ templates/ hooks/ .claude-plugin/` is empty.

### The sweep of the sentences (decision 7)

Each tracked file outside the spec folders and the fixtures was read with its lines joined and cut into sentences, and each sentence holding the words of one of these facts was read. `fixed` is a sentence a task changed; `holds` is one read and left.

| Fact | Where | Found |
|---|---|---|
| How `replied` tells a reply | `scripts/redline-gh.sh`, its header entry and the comment above its jq; `docs/scripts.md`, the quote | fixed (Task 3) |
| | `docs/running.md`, "What each reader takes"; `README.md`, Known limits, "A post with no marker"; `agent-os/standards/workflow/agents.md`, the duplicate-check item and the carried-finding item | fixed (Task 3) |
| | `agents/redline-github.md`, reply; the workflow's push-and-reply prompt ("`replied` does not count it") | holds: each says what `replied` answers, not how it tells whose a reply is |
| | `scripts/redline-gh.sh`, the marker library's comment on `redline_reply` | holds: `prior-findings`, `human-review` and `last-human-review` still call it |
| How `posted-review` tells a review | `scripts/redline-gh.sh`, its header entry, its comment and its exit 1 line; `docs/scripts.md`, the quote | fixed (Task 4) |
| | `docs/running.md`, "What each reader takes" and the paragraph on a skipped post; `docs/upgrading.md`, the 0.6.2 section; `README.md`, the same Known limits sentence; `agent-os/standards/testing/tests.md`, the PR 38 fixture | fixed (Task 4) |
| | The workflow's post prompt and `agents/redline-github.md`, post-review ("1: no such review after all") | holds |
| The revise skill's mapping | `skills/redline-revise/SKILL.md`, step 3 | fixed (Task 6) |
| | `README.md`, the Known limits item `4c5404a` added | removed (Task 6) |
| | `docs/upgrading.md`, a paragraph on what a release before 0.6.2 does; `agent-os/standards/workflow/agents.md`, the class item's last clause | fixed (Task 6) |
| | `docs/upgrading.md`, the bullet on the GitHub agent's reading before 0.6.2; the workflow's intake of `revise.commentIds` | holds |
| Who may run `posted-review` | `scripts/redline-guard.sh`, `GH_READ` and the header's `gh-read` line | the person's edit (Stop B) |
| | `docs/guard.md`, the quote of that line; `docs/scripts.md`, its opening paragraph; `tests/guard-cases.tsv`, the group's comment | fixed (Task 6) |
| | `docs/guard.md`, the role table; `agent-os/standards/scripts/bash-conventions.md`, the rule on a subcommand's group | holds |
| | `agents/redline-reviewer.md` and `agents/redline-shaper.md`, the read subcommands each is told to run | holds: neither is told to run `posted-review`, and the guard now lets a role with `gh-read` run it |
| The line a posted comment prints | `scripts/redline-gh.sh`, both header entries and the definition's comment; `docs/scripts.md`, both quotes | fixed (Task 5) |
| | `scripts/redline-gh.sh`, `human-review`'s header entry | holds: the rule the fix copies |

| The whole lines that tell a post with no marker, a list kept in more than one place | `README.md`, Known limits | fixed (Tasks 3 and 4) |
| | `docs/running.md`, "A post with no marker"; `agent-os/standards/scripts/bash-conventions.md`, the marker rule | fixed late, in `04a688c` |
| | `docs/upgrading.md`, "0.5.3 on what an older release posted" | holds: it says what 0.5.3 changed, and the 0.6.2 section says what the newer reads take |

Two sentences were outside what the tasks named. The paragraph on a skipped post in `docs/running.md` was changed in Task 4 and named at its boundary. The list of whole lines was not found by this sweep at all: it names neither `replied` nor `posted-review`, so no pattern above matched it, and only the README's copy had been given the sentence that the run's own reads take the marker alone. The retrospective's reading of the standards found the other two copies, and `04a688c` fixed them. `process/docs-gate.md` already says a list kept in more than one place is checked in every copy whenever one is written.

### The Verification Gate (Task 8)

- **Steps 1 to 9.** `.claude/redline/checks.sh --baseline` exits 0 with each of its eleven checks at exit 0, at `858b809` (243 seconds) and again at `063f219` (193 seconds). The harnesses' own lines at the built head: guard 643 passed, 0 mismatched; loop 2444 checks passed, 0 failed; prefs 254 passed, 0 failed; gate 117 passed, 0 failed; setup 686 passed, 0 failed; gh 538 passed, 0 failed; background 39 passed, 0 failed.
- **shellcheck 0.12.0**, the release CI's macOS job poured, over the gate's 14 files: nothing. That is what was red on `755edc1`.
- **The gate stamp.** `scripts/redline-gate.sh check .` exits 0, `match`. No backticked text of the gate changed.
- **Step 10, Docs.** Each entry of the table above names a section the task's commit updated: `7865f98` (the fast path: no reader-facing change, and `docs/guard.md` gained the `PAST_PIPE` token of the harness), `87bbe08`, `88a0466`, `d2b7df2` (`scripts/redline-gh.sh`), `ccd3aa7` (the skill, and the guard's read list). `858b809` changed no file under the plugin's folders; its harness change is in `docs/guard.md`.
- **Step 11, Version.** `0.6.2` in `.claude-plugin/plugin.json`, the marketplace entry and `REDLINE_VERSION`, kept on purpose (decision 8); `scripts/redline-setup.sh version .` exits 0.
- **Step 12, the standards retrospective.** In `shape.md`; its edits are `063f219`.
- **Step 13.** This section and `shape.md`, "Deviations as built".
- **Against `755edc1`:** no file under `templates/`, `hooks/`, `workflows/`, `agents/` or `.claude-plugin/` differs, and `scripts/redline-guard.sh` differs by the person's two edits alone.

### Differences from the plan

Each is recorded under "Deviations as built" in `shape.md`.
