# PR #168, round 4 by hand — Shaping Notes

## Scope

Redline's run on pull request #168 (#147: the GitHub agent's own reads moved into `redline-gh.sh`; 0.6.2) stopped at its cap of 3 revise rounds on 2026-12-14. Round 4's review, of the fix diff `83f2213..7c0b3a7` and the coverage pass's candidates at `7c0b3a7`, left two findings open and unanswered. No further Redline run follows. This spec fixes both by hand, on the pull request's branch, and closes it. The record of the round is in `agent-os/specs/2026-12-09-1128-168-review-round-4/redline/`. The head the run left is `755edc1`, and every line number below is at that commit unless it says otherwise.

- **R4-1** (correctness, low, confirmed; `scripts/redline-gh.sh:990`): `posted-review` prints `line: null` for an outdated comment, which `POST_SCHEMA`'s comment items reject.
- **R4-2** (correctness, medium, confirmed; `scripts/redline-gh.sh:1020`): `replied` counts a teammate's unmarked reply in Redline's shape as the pass's own, and Finish's sweep can then resolve the teammate's thread.

Three more things are built here, by the decisions below:

- **The guard's line 52.** CI's macOS gate is red on this head for a cause outside the pull request: shellcheck 0.12.0 reports SC2337 there (Table 3).
- **#169**, the revise skill's mapping of a round's inline comments, deferred from round 1 as R1-2.
- **Two rows the tables showed that no finding names** (decisions 13 and 14).

Out of scope: `has-review` and the other readers of #146's whole-line test, which #158 tracks; #136; the drafted issue of the #147 spec.

## Decisions

Decisions 1 to 11 are the brief's, as given. Decisions 12 to 14 are answers given while shaping, on 2026-12-16. Decisions 15 to 17 follow from the standards and the measurements. Decision 18 is an answer given during the build.

1. **R4-2 is fixed as proposed:** `replied` counts a reply by its marker alone, as `commented` does. Before planning, this file holds a table of every subcommand this pull request added and how each tells whose a post is, measured by running it over a teammate's post with no marker written as Redline's; a second one that counts such a post is fixed the same way. (Table 1.)
2. **R4-1 by measurement:** `posted-review` is run over an outdated comment, and the choice between the two proposed fixes is put to the person with what each changes. (Decision 12.)
3. **CI's macOS gate** is red on this head for a cause outside the pull request: shellcheck 0.12.0 reports SC2337 at `scripts/redline-guard.sh` line 52. That shellcheck version is run over every script the gate checks and every new finding is listed in a table. The fix rewrites the line so no pipe feeds `grep -q`, never by a disable directive, and this file says what the race could have made the guard decide. (Table 3, "The race at line 52".)
4. **#169 is built here and closed by this pull request:** the revise skill reads `posted-review`, `posted-review` joins the guard's read list, and the Known limits item that `4c5404a` added comes out.
5. **The guard and the hook are a person's.** This spec never edits `scripts/redline-guard.sh` or `hooks/hooks.json`. For decisions 3 and 4 it drafts the exact edit and the rows for `tests/guard-cases.tsv` (each new decision and the neighbouring one that must not change), and stops for the person to apply the guard edit by hand before the commit that needs it.
6. **The earlier rounds' cases and rows stay unedited as proof.** Each exception is named here ("Earlier cases and rows this spec edits") and in its commit.
7. **Prompts and a skill change:** a sweep the standard's way against the head the run left, each difference explained. A difference the plan did not list is put to the person.
8. **The version stays `0.6.2`.** No template change; if a table says one is needed, the build stops and asks.
9. **A reply is drafted for R4-1 and R4-2** in this spec's `redline/` folder, in Redline's form. Nothing is posted.
10. **Defer means tracked:** a draft under "For you to open". A gap that fails closed and needs a hand-made, unreal input is declined with its reason and no draft. No count goes in a standard, an agent file or the docs.
11. **No commit message holds a literal character reference.**
12. **R4-1's fix is the script** (question a). `posted-review` prints `line` as `(.line // .original_line)`, as `human-review` does. `POST_SCHEMA` is left alone. The other candidate, dropping `path` and `line` from the schema's comment items, was measured and not taken ("The candidates").
13. **`posted-review` is fixed here, by the marker alone** (question b, first row). Table 1 showed it counts a teammate's unmarked review in every whole-line form; no finding names it. The person chose the fix over leaving it to #158, knowing that the case at `tests/gh-test.sh:1661` changes and that `/redline:redline-revise <pr> round <N>` over a round posted before 0.5.3 then stops at launch.
14. **`post-review`'s own print is fixed here too, through one definition** (question b, second row). Table 2 showed it prints a null line for a comment a push outdates between the POST and the read; no finding names it. One jq definition prints a posted comment for both subcommands.
15. **The guard change is handed over the standard's way** (`scripts/guard.md`: "The spec hands over the edit as a patch file and the rows as a file to append"). `guard/stop-a-guard.patch` and `guard/stop-b-guard.patch` hold the two edits; `guard/stop-a-rows.tsv` and `guard/stop-b-rows.tsv` hold the rows. Before each stop the rows file runs red against the guard as it stands, and the whole table runs green on a stand-in copy of the checkout under `~/.cache/redline/` with the patch and the rows applied. The rows go into `tests/guard-cases.tsv` in the task's own change, which the table is not forbidden to this spec; the person applies the patch.
16. **A row for the race needs a command past a pipe's size, so the harness writes it.** `PAST_PIPE` in a row of `tests/guard-cases.tsv` is expanded by `tests/guard-test.sh`, inside the `jq` call that builds the hook input, to lines of read-only git. A literal row of that size would be several times the table. Linux limits one command-line argument to 128 KiB, and the expansion happens inside `jq`, so no argument holds the long command.
17. **No workflow file, prompt or agent file changes.** Each fix is in the script, the skill, the docs or a test. The sweep of decision 7 is run all the same, and its expected result is no difference.

18. **The guard harness's vacuous pass is fixed here.** Found at Stop A: `tests/guard-test.sh <file>` with a relative path, or with a path that is not there, ran nothing, printed `0 passed, 0 mismatched` and exited 0, because the harness moves to a repository before it reads the table. `docs/guard.md` shows the relative form. The gate passes no path and was never affected; the red run `scripts/guard.md` asks for before a hand-over was. No open issue covered it. Put to the person with a draft as the recommendation; the person chose the fix. The path is resolved from where the harness is started, and a file it cannot read, or one with no row, exits 2 with one line. `tests/setup-test.sh` holds the cases, since the guard harness has no harness of its own.

Decided by: @michaelfromtheoutfit (1 to 14, and 18), and by this spec from the standards and the measurements (15 to 17), approved with the plan on 2026-12-16.

### Deviations as built

Each was named at its task's boundary. None changes a decision above.

1. **Task 2's commit was first made without the guard edit.** At Stop A the commit went in as `ed27240` with the rows and the harness token only, so that head's guard table was red by one row and shellcheck 0.12.0 still reported SC2337. The person then applied `guard/stop-a-guard.patch` and amended; nothing had been pushed.
2. **Two commit messages were reworded once the build was done**, at the person's request and by a scripted rebase that changed no file: Task 2's, which still said the guard was unchanged, and Task 6's, which did not name exception 3. The tree at `ccd3aa7` is the tree at the head before the rebase. The ids in `plan.md`, As built, are the ones after it.
3. **`posted-review`'s exit 1 line** reads `no Redline round <n> review on pull request <pr> carries the review's marker (a round posted before 0.5.3, or written by hand, has none)`. The plan fixed its opening words, which the unedited case still finds, and what it must say; the wording is the build's.
4. **`docs/running.md` has a sentence the plan did not list** (Task 4), in the paragraph on a skipped post: a round `has-review` takes by its whole lines alone stops the run at the post. The sentence sweep found it.
5. **The teammate's scope-sentence review has no inline comment in the fixture** (Task 4), so each whole-line form is shown alone. In Table 1's measurement it had one.
6. **The skill does not name `review-comments`** (Task 6). The plan's wording for step 3 named it ("never from `review-comments`") and its check asked that the step no longer name it; the skill says "never map one yourself, from another read or by how a body opens", and the check holds for the whole file.
7. **`docs/upgrading.md` says what to do about a round posted before 0.5.3** (Task 6): a revise pass over it stops at launch, and a full run still reads it and carries forward each finding with no reply. The plan had the stop and not the pointer.
8. **`README.md`'s sentence on the reads a run makes of its own posts** was written in Task 3 for `replied` and `commented`, and Task 4 added `posted-review` to it.
9. **A task the plan did not have: the guard harness** (decision 18), `858b809`. The person committed the first part of this record with it.
10. **Two copies of a list were left behind by Tasks 3 and 4.** The whole lines that tell a post with no marker are listed in the README, `docs/running.md` and `scripts/bash-conventions.md`. Only the README's copy was given the sentence that `posted-review`, `replied` and `commented` take the marker alone, so the other two stated the old rule for every read from `87bbe08` until `04a688c`. The sentence sweep did not find them, since the list names none of the three reads; the retrospective's reading did.

## How the tables were measured

- **By running the script, never by reading it.** `tests/gh-test.sh` writes a fake `gh` that serves a pull request's reviews, inline comments and issue comments from files. That fake was copied out of the harness into the session's scratch folder, and hand-made pages for pull request 38 were served to `scripts/redline-gh.sh` as it stands at `755edc1`. Nothing reached GitHub and nothing in the checkout changed.
- **The teammate's posts.** Each is by the login `marcamos`, carries no marker and is written as Redline's: a reply, a review in each of the three forms `whole_review` accepts, and the four kinds of PR comment `commented` reads, each with the text of the file it is compared with.
- **Each fix, on a copy.** The script was copied, one expression changed, and the same pages served again; the whole gh harness was then run over each copy to see which existing cases the change turns red.
- **shellcheck 0.12.0** is Homebrew's bottle, the one CI's macOS job poured, unpacked into the scratch folder. The installed 0.11.0 was left as it is. Both were run with the gate's own command.
- **The live pull requests.** `gh api` read-only, on 2026-12-16: the root inline comments of #168, and the reviews of every open pull request on chalkboard, loser and redline.

## Table 1: how each subcommand this pull request added tells whose a post is

| Subcommand | Tells by | The teammate's post | At `755edc1` | With the fix, on a copy |
|---|---|---|---|---|
| `replied` | `redline_reply`: the marker, or whole lines | a reply, `Redline round 1: declined: by design · decided by: @marcamos` | counted: `{"comment":101,"id":111}` | `{"comment":101,"id":0}` |
| `posted-review` | `redline_review`: the marker, or whole lines | a review with the scope sentence on its third line | counted: review 200, its comment 201 as R5-1 | exit 1, the script's line |
| | | a review with its own root inline comment | counted: review 210, its comment 211 as R6-1 | exit 1 |
| | | a review with its own marker under Not placed inline | counted: review 220, R7-1 as moved | exit 1 |
| | | an older unmarked copy (240) beside Redline's marked review of the round (250) | returns 240 and the teammate's comment 241 | returns 250 and its own comment 251 |
| `commented` | the marker alone | a handoff, a cap-hit comment, a summary, a reply posted as a PR comment | none counted: `{"posted":false}` for each | unchanged |
| `spec-status`, `record-status` | they read the working tree | no post is read | not applicable | unchanged |

- A review whose first line only begins with the round (`Redline round 8 is what I would call this.`) is no round to either `has-review` or `posted-review`: exit 1 from both, before and after.
- `has-review`, which is #146's and tracked in #158, exits 0 for each of the teammate's whole-line reviews. After the fix it still does, and `posted-review` exits 1 (see Declined).
- **Does the marker alone stop reading anything real?** No open pull request on the three repositories holds a round review with no marker: chalkboard has none open, loser's two open ones hold no Redline round, and #168's four round reviews are all marked.
- **R4-2's cause:** `sweep`. `where`: `scripts/redline-gh.sh`. The cause is a read a run makes of its own posts that also takes a post with no marker; the members are the reads this pull request added. `replied`: fixed (Task 3). `posted-review`: fixed (Task 4). `commented`: holds. `spec-status`, `record-status`: hold, no post read.

## Table 2: every field the new reads print, against the schema that takes it

R4-1's class is a field one of the reads prints that the workflow's schema cannot take.

| Print | Field | Can it be null | Found |
|---|---|---|---|
| `posted-review` | `comments[].line` | yes: an outdated comment. Measured: `{"id":102,"finding":"R1-2","path":"src/a.js","line":null,"side":"RIGHT"}` | fixed (Task 5) |
| `post-review`, whose comments are read back from GitHub after the POST | `comments[].line` | yes: a push that outdates a comment between the POST and the read. Measured with a fake `gh` that serves the first comment back outdated: `[9001,"R1-1","src/small.js",null]` | fixed (Task 5), by the same definition |
| both | `review_id`, `html_url` (`// ""`), `comments[].id`, `finding`, `path`, `moved` | no, in every run measured | holds |
| `replied` | `comment`, `id` (`max // 0`) | no | holds |
| `commented` | `posted` | no | holds |
| `spec-status`, `record-status` | every field | no | holds |

- On #168 itself, on 2026-12-16: of Redline's 14 root inline comments, 7 read back with `line` null, each with an `original_line`; 4 more have a `line` that moved from where it was posted; 3 are where they were.
- With the fix, on a copy: the outdated comment prints `"line":9`, the line it was posted on, and `post-review` prints `[9001,"R1-1","src/small.js",10]`.
- **R4-1's cause:** `one-place`. `where`: `scripts/redline-gh.sh`. Both prints build a comment with the same expression, written out twice; one definition in the marker library, beside `finding_id`, is where the line is chosen.

## Table 3: shellcheck 0.12.0 against 0.11.0, over the gate's files

The gate's command, `shellcheck -S warning -f gcc scripts/*.sh tests/*.sh .claude/redline/checks.sh`, over its 14 files at `755edc1`:

| Version | At warning severity | At style severity |
|---|---|---|
| 0.11.0 | nothing | 302 lines |
| 0.12.0 | one finding | 303 lines, the same 302 and the one below |

| File:line | Code | Text |
|---|---|---|
| `scripts/redline-guard.sh:52` | SC2337 | In pipefail mode, the exit code of grep -q/-m/-L is subject to a race. Use a non-pipe input like '< <(cmd)' or '<<<' instead. |

A line search of the 14 files agrees: the six other pipes into `grep` use `-c` or `-vc`, which read their whole input.

## The race at line 52

Line 52 is the fast path's test for a session with no Redline role: `jq -r '.tool_input.command // ""' <<<"$input" 2>/dev/null | grep -Eq "$main_shape"`, under `set -euo pipefail`. When it is true the call goes to Python, which may approve it; when it is false the guard exits 0 with no output, inert.

- **What it could make the guard decide: inert where it would answer allow.** `grep -q` exits at the first line that matches. If `jq` is still writing then, it dies of SIGPIPE, `pipefail` fails the pipeline, and the test reads false. The call is then left to the permission prompt, or refused where nothing answers prompts.
- **Never a deny, never a wrongful allow, never a role's call.** In this block Python never denies (a reason leaves the call inert), a false test only ever withholds an approval, and a call from a Redline role skips the block.
- **Measured**, a multi-line command of read-only git that the guard approves, 100 runs a size, under the head's guard:

  | Command | Allowed | Inert |
  |---|---|---|
  | 10 bytes to 14,773 bytes (1 to 400 lines) | 100 | 0 |
  | 29,573 bytes | 97 | 3 |
  | 59,173 bytes | 99 | 1 |
  | 118,373 bytes and above, to 473,573 | 0 | 100 |

- **A one-line command never races.** `grep` reads to the line's end, which is the last byte `jq` writes: 100 of 100 allowed at every size to 512 KiB.
- **With the line rewritten** (decision 15's patch), on a copy, under bash 3.2.57: allowed at every size to 473,573 bytes. One run of the 900 came back as neither allow nor inert, at 14,773 bytes, while two of the measuring scripts ran at once and shared a scratch file; that size run alone gave 400 of 400 allowed under the rewritten line and under the head's. Task 2 runs the race again one script at a time.

## The candidates

Each candidate rule was run on a copy before the plan, as `testing/tests.md` asks.

| Candidate | Loop harness (944 runs, 15,715 calls) | gh harness (530 cases) |
|---|---|---|
| R4-1 by the schema: `path` and `line` out of `POST_SCHEMA`'s comment items | 1,390 calls differ, each a `post r<n>` call, each by its schema alone; no prompt, option or result differs; no check red | not run: the script is unchanged, and it still prints null |
| R4-1 by the script: `line: (.line // .original_line)` in `posted-review` | not run: the workflow is unchanged | 530 pass |
| The same, through one definition both prints share | not run | 530 pass |
| R4-2: `replied` by the marker | not run | 529 pass; red: `:1683` |
| `posted-review` by the marker | not run | 529 pass; red: `:1661` |

## Earlier cases and rows this spec edits

The exceptions to decision 6, each named in its commit:

1. `tests/gh-test.sh:1683`, `replied: a reply with no marker that holds its owner is found, as prior-findings reads one, ...`. It pins what R4-2 corrects. Its expectation becomes `id` 0 (Task 3).
2. `tests/gh-test.sh:1661`, `posted-review: a round with no marker, as a release before 0.5.3 posted it, is read by its whole lines, as has-review reads it; ...`. It pins what decision 13 corrects. It becomes the round's marked second post, `[3804,[],[]]` (Task 4).
3. `tests/guard-cases.tsv` rows 161 to 163: `posted-review` refused to the reviewer and to the shaper, and inert in a session with no role. Decision 4 puts it in the read list, so each becomes `allow` (Task 6).

Fixtures this spec changes while every earlier case's text stays as it is:

- Comment 3812 in `tests/gh-fixtures/comments-38.json` becomes outdated (`line` null, `original_line` 9). The unedited case at `:1654`, which expects line 9, is red before Task 5's fix and green after it.
- New entries are added for the new cases, with ids and round numbers no earlier case reads. Each task runs the whole harness to show that only the cases it names turn red.

## The guard edits

Both are in `guard/`, as patches against `scripts/redline-guard.sh`, with their rows beside them.

- **Stop A, line 52** (`guard/stop-a-guard.patch`, `guard/stop-a-rows.tsv`). The one line becomes two, in the form of lines 44 and 50: the command is read into a variable, and `grep` reads the variable from a here-string. The pattern and the line-by-line reading are unchanged. On a copy: shellcheck 0.12.0 and 0.11.0 report nothing, and `bash -n` passes.
- **Stop B, the read list** (`guard/stop-b-guard.patch`, `guard/stop-b-rows.tsv`). `posted-review` joins `GH_READ` and the `gh-read` line of the header comment, after `last-round`. The patch is written against the guard with Stop A applied.
- **Measured on copies before the plan:** the existing table is 635 of 635 under the head's guard. Under a copy with both edits it is 632, the three mismatches being rows 161 to 163. With the drafted rows in the table: five mismatches under the head's guard (the four new `allow` decisions for `posted-review`, and the `PAST_PIPE` row, which reads inert), and 643 of 643 under the edited copy.

## Declined

No draft for any of these (decision 10): each fails closed and needs a hand-made input.

- **A posted comment whose `line` and `original_line` are both null.** That is a file-level comment. `post-review` never posts one: every comment it sends carries a line. `posted-review` would print null for it and the schema would reject the return, so nothing is mapped wrongly. It needs a comment made by hand inside Redline's own review.
- **`has-review` and `posted-review` disagree about a review with no marker.** `has-review` still takes one that holds Redline's whole lines, so a run that meets a hand-written copy of its round's review skips the post and then stops at it, with `posted-review`'s line, instead of adopting the copy. It stops; it maps nothing. It needs a teammate to write Redline's whole lines by hand, or a round posted before 0.5.3, which only `/redline:redline-revise <pr> round <N>` can reach and which `docs/upgrading.md` names. `has-review`'s test is #158's; the comment below tells that issue.

## For you to open

Nothing.

## For you to add

### To #158

This replaces the comment the #147 spec drafted for #158 (its `shape.md`, "For you to add"), which said `posted-review` and `replied` take a post with no marker by its whole lines. That stopped being true in #168's last round.

> Since #168 (0.6.2) the three reads a run makes of its own posts take the marker alone: `replied`, `commented` and `posted-review`. None of them calls a whole-line test, so retiring the test changes none of them.
>
> One thing follows while the test stands. `has-review` still takes a review with no marker that holds the whole lines, and `posted-review` does not. For such a review `has-review` exits 0 and `posted-review` exits 1: a run skips the post and then stops at it with the script's line, and `/redline:redline-revise <pr> round <N>` stops at launch. That takes a round posted before 0.5.3, or a hand-written copy of Redline's whole lines. Retiring the test makes the two agree again.
>
> Read on 2026-12-16: no open pull request on the three repositories in use holds a round review with no marker.

## For you

In the order they come:

1. Each task's commit, at its boundary. Done, through `063f219` and the commit that holds this line.
2. **Stop A**, in Task 2: `git apply agent-os/specs/2026-12-16-0909-168-review-round-4-by-hand/guard/stop-a-guard.patch`. Done.
3. **Stop B**, in Task 6: `git apply agent-os/specs/2026-12-16-0909-168-review-round-4-by-hand/guard/stop-b-guard.patch`. Done.
4. The push. The branch's commits after `755edc1` are local only.
5. `Closes #169` in the pull request's description, which is also stale for rounds 1 to 4.
6. The two replies, from the drafts in `redline/`, and the threads.
7. The comment for #158, above, in place of the one the #147 spec drafted for it (#158 holds no comment on 2026-12-16).
8. After the merge: the tag and the `CHANGELOG.md` entry.

## Standards retrospective

Read on 2026-12-16 against every decision above, every deviation and every check that went red for a reason worth keeping. Put to the person, who approved each of the proposed lines. The edits are `063f219`, a commit of their own.

**Landed in `063f219`:**

- `scripts/guard.md`, the by-hand hand-over: a stop is steps in order (the command that applies the patch, a word to send back, the spec's check of the checkout, then the commit), and a commit amended to take the edit has its message read again. From deviations 1 and 2.
- `workflow/agents.md`, the duplicate-check item: a read added to those a run makes of its own posts is run over a teammate's unmarked post in each whole-line form before its plan, and takes the marker alone. From decisions 1 and 13 and Table 1.
- `scripts/bash-conventions.md`, a new line: a field a read prints is never null where the schema takes a value, and an object more than one subcommand prints is built by one definition. From decisions 12 and 14 and Table 2.
- `scripts/bash-conventions.md`, the shellcheck line: no pipe feeds `grep -q` under pipefail; a newer shellcheck is run over every file the gate checks, each new finding listed, before one is fixed by rewriting. From decision 3 and Table 3.
- `scripts/bash-conventions.md`, the line on a subcommand's group: a read that gains a second caller joins `GH_READ` in that change, its pinned rows rewritten as a named exception. From decision 4.

**Already in a standard, or put there by a task's own commit:**

- Decision 5, the guard and the hook are a person's: `scripts/guard.md`. Decision 15, the patch file and the rows file: the same line.
- Decision 6, earlier cases stay unedited and an exception is named: `testing/tests.md` has it for a pair of pins (#164); the three exceptions here are named in this file and in their commits.
- Decision 7 and decision 17, the sweep run whole under each script: `testing/tests.md`.
- Decision 8, the version kept on purpose: `process/release.md`.
- Decision 10, no count in a standard, an agent file or the docs: `process/standards-retrospective.md`.
- Decision 16, the `PAST_PIPE` token: `testing/tests.md`, in `7865f98`.
- Decision 18, the harness and a case file it cannot read: `testing/tests.md`, in `858b809`.
- How `replied` and `posted-review` tell a post: `workflow/agents.md` in `87bbe08`, `testing/tests.md` in `88a0466`, `scripts/bash-conventions.md` in `04a688c`.
- R4-1's cause, a treatment written out in two places: `workflow/agents.md`, "a copy is a list kept in two places" (#127, R5-3).
- Deviation 10, a list kept in more than one place is checked in every copy: `process/docs-gate.md` says so already; it was not followed, and nothing is added.

**Nothing to record:** decisions 2, 9 and 11 are this round's own; deviations 3 to 8 are wordings and one fixture choice.

No pattern was used that is not in `agent-os/standards/`.

## Context

- **Visuals:** None.
- **References:** see `references.md`.
- **Product alignment:** `agent-os/product/mission.md`, "Honest about its reach": the round that cannot be revised by `round <N>` is named in `docs/upgrading.md`, and the Known limits item for a gap that is closed comes out. No conflict.

## Standards Applied

- `scripts/bash-conventions`: the header is the documentation and `docs/scripts.md` quotes it (Tasks 3 to 5); a read subcommand the skill runs is in `GH_READ` (Task 6); shellcheck is a check of the gate (Task 2).
- `scripts/guard`: the guard is a person's file; a patch file and a rows file; rows red against the guard as it stands, the whole table green on a stand-in copy; a row for each new decision beside its neighbour (Tasks 2 and 6).
- `testing/tests`: a case with every change to a read subcommand, red before green; candidate rules swept before the plan; the sweep run whole under each script; a stand-in checkout outside the temp directory; a main-session row expects `allow` or `inert`, never `deny`.
- `workflow/agents`: a class is fixed as the class (R4-2's sweep, R4-1's one place); the script says whose a post is.
- `process/docs-gate`: a Docs entry for each touched plugin file; older behaviour in one place, `docs/upgrading.md`; a sweep for sentences reads each file with its lines joined.
- `process/standards-retrospective`: a sentence that states what the code does moves in the task's own commit; no count in a standards line.
- `process/release`: the version stays `0.6.2`.
- `prompts/attribution`: no model or vendor name in the spec, the code, the drafts or the docs.
