# PR #168 review round 1: the reads #147 added, made to take what they were built for — Shaping Notes

Shaped by Redline in unattended mode, for review round 1 of PR #168 (issue #147), from the round's seven findings (`redline/round-1-review.json`, `redline/round-1-findings.json`). Line numbers are at `c16ab2d`, the head of the branch.

## Scope

The round's seven findings, nothing more:

- **R1-1** (correctness, low, confirmed): `commented` misses a Finish comment of several lines stored with GitHub's line ends, and on a resumed Finish comment the agent posts it again.
- **R1-2** (correctness, medium, confirmed, cause outside the diff): `/redline:redline-revise <pr> round <N>` still maps a round's inline comments to its findings by how each body opens.
- **R1-3** (nit): `LAST_ROUND_SCHEMA`'s comment sits above `RECORD_STATUS_SCHEMA`.
- **R1-4** (correctness, medium, confirmed): the post prompt says nothing about a `posted-review` that fails after a skip, and its one sentence on errors limits `error` to the post.
- **R1-5** (nit): the shaper's agent file allows `redline-gh.sh pr` only to cite an issue, while every shape prompt tells it to read the description with it.
- **R1-6** (correctness, medium, confirmed): the spec status and record status checks take an answer only when its echo equals the repository-relative path byte for byte, while `RUN_LINE` asks for absolute paths in every script call.
- **R1-7** (nit): the `checkError` docblock lists three groups of sites and says the spec check is not one; this pull request added two sites.

What is built: six fixes (Tasks 2 and 4 to 8) and one mitigation (Task 3, R1-2's Known limits line). R1-2's full fix is deferred, with its drafted issue under Deferred. Nothing is declined and nothing is put to the person.

## Unattended answers

1. **Visuals.** None. The findings concern a script, a workflow, prompts, agent files and docs. Decided by: redline
2. **Product context.** `agent-os/product/` holds `mission.md`, `roadmap.md` and `tech-stack.md`. `mission.md`, "Honest about its reach" (line 17), asks that what a run does not do is named; R1-2's mitigation is a Known limits line for that reason. Nothing else in the findings bears on the product notes. Decided by: redline
3. **References.** The code each finding names, its callers and tests, the pull request's own spec, and the form of the #167 round 1 spec. Each is listed in `references.md`. Decided by: redline
4. **Standards.** `workflow/agents.md`, `testing/tests.md`, `process/docs-gate.md`, `process/standards-retrospective.md`, `process/release.md` and `prompts/attribution.md`, as `standards.md` copies them. Decided by: redline
5. **Is the revise skill's mapping something this pull request set out to change? (R1-2)** No, by the pull request's own record.
   - Its spec's decision 2, the class it settles: "This file holds a table of every fact the GitHub agent is asked to state or decide from its own reading, found from every prompt the workflow sends that agent and from `agents/redline-github.md`, not from the issue's list." The skill's step 3 is run by the session that launches the pass, not by the GitHub agent.
   - The pull request's description: "No template, skill, guard or hook file is touched."
   - Its spec does not name `skills/redline-revise/` anywhere (searched).

   So R1-2's full fix belongs outside this pull request, and it is deferred (point 4 of the unattended section: a cause in code the pull request did not change). Decided by: redline
6. **Does this round build R1-4's proposed check of a skipped post in `post()`? (R1-4)** No. The pull request's spec put that check in its drafted follow-up issue:
   - Decision 16: "The plain relays: one draft for the class (A1, A3, A6, A8, A11, A12, A13, A15, A17, A19)."
   - Table A, rows A3 ("post or skip | `has-review`'s exit code") and A6 ("review id, URL, `movedToBody` | relayed"), both "draft, part 1", measured as "A3, A6 | a skip, no comment mapped | done; both replies routed `issue-comment`".
   - "For you to open", part 1, names "post or skip from `has-review`'s exit, the review's id and moved findings" and "a finding left out of the review's lists gets its reply as a PR comment".

   What that draft does not cover, and the finding does, is the prompt's silence on `posted-review` failing. That part is fixed here (Task 5). Decided by: redline
7. **Which of R1-6's two remedies? (R1-6)** The second, accepting either spelling, made with the reader the standard names. `workflow/agents.md` line 55: "a path an agent returns for a task is read through one function before it is compared, stored, counted, shown or matched (`repoPath`), which reads it as the guard reads the target of a write: trimmed, joined to the repository root, repeated slashes, `./` and `..` segments and a trailing `/` or `/.` folded, and the root taken off, so one file written two ways is one file". The pull request's decision 13, "The workflow takes the answer only when the folder is the one it asked about", is kept: a folder written two ways is one folder. The first remedy, absolute arguments in both prompts, would still take a dropped trailing slash for no answer and changes two prompts and the mock for no gain. So this is not two options with no clear pick. Decided by: redline
8. **The version.** `0.6.2` stays. `process/release.md` line 5 has every PR bump it once, and this pull request did; nothing here changes a template, an allow entry or the unattended section's body. Decided by: redline

## Decisions

### R1-1: compare a Finish comment with its file line by line, each line without its carriage return — fix

- **Verified.** `commented`'s compare for a handoff, a cap-hit comment and a summary is `($body | unmarked([$kind]) | ends) == ($file | ends)` (`scripts/redline-gh.sh` line 1050). `ends` (line 1044) strips line ends only at the end of the text, and `unmarked` (lines 410-415) keeps every other line as it was, its carriage return included. The marker library's own comment (lines 378-379) says "A line is tested without the carriage return GitHub's line ends leave on it", and the body-reply branch (line 1049) maps `bare` over every line.
- **Measured.** `jq -n -c -f /tmp/redlinerepro/shaper-r1-commented.jq`: the script's definitions, the compare as it stands (`now`) and the compare the finding proposes (`proposed`), over seven bodies.

  | Body | Kind | Now | Proposed |
  |---|---|---|---|
  | handoff, LF | handoff | true | true |
  | handoff, CRLF | handoff | false | true |
  | handoff, CRLF, ends in CRLF | handoff | false | true |
  | handoff, CRLF, a word differs | handoff | false | false |
  | handoff, LF, a line more | handoff | false | false |
  | cap-hit, CRLF, a list | cap | false | true |
  | summary, CRLF after its one line | summary | true | true |

  The gh harness pins GitHub's line ends only on the one-line summary (`tests/gh-test.sh` line 1722), where the one return is at the end and `ends` takes it off.
- **Fix.** Task 2: the proposed compare, the comment above it, the header and its copy in `docs/scripts.md`, one fixture comment and one case.
- **Instance or class: `one-place`.** `where`: `scripts/redline-gh.sh`. The whole-text compare at line 1050 is the one place a posted text is compared with a file, and every kind it serves (handoff, cap-hit comment, summary) goes through it. Every other reader in the script already takes a line without its carriage return: `opening` and `marked` (`bare`), `whole_review` (`map(bare)`), `body_lines` (line 475), `answers` (line 1143), the issue marker match (line 1378), `replied`'s first line, and `commented`'s own body-reply branch.
- **Proportionality.** Likely: low. The read runs only when a Finish comment step is resumed, and the comment must have been saved in GitHub's web editor in between, since what Redline posts through the API has LF line ends (the #147 spec: 35 of 35 handoffs, 6 of 6 cap-hit comments equal their files byte for byte). Impact: the handoff or cap-hit comment is posted a second time. Cost: one jq line and its comment in a file the pull request changed, the header in two files, one fixture comment and one case. In proportion.

Decided by: redline

### R1-2: the revise skill maps a round's comments by how each opens — defer, with a Known limits line now

- **Verified.** Step 3 of `skills/redline-revise/SKILL.md` (line 24): after `has-review` exits 0, "run `redline-gh.sh review-comments <pr>` and map each top-level comment (no `in_reply_to_id`) whose body starts with `**R<N>-<k>**` to that finding". Nothing reads whose review the comment is in. `posted-review` (built in this pull request) reads the round's own review by GitHub's review id. `tests/guard-cases.tsv` line 163 pins `posted-review` as inert in a session with no role.
- **Corrected.** The finding says Finish's thread sweep then resolves the teammate's thread. A revise-only pass over a Redline round never reaches the sweep: it ends with `stopForHeld`, `settleHeld` and `commitRecord` (`workflows/redline-loop.js` lines 6672-6676), and `sweepThreads` has one caller, the closing comment step (line 6284), which that pass does not run ("It posts no handoff comment and requests no review", the skill's step 6). What does happen is the reply: it can go in the teammate's thread, leaving Redline's own unanswered.
- **Known limits.** The item this pull request removed from the README named the GitHub agent's copy of the read ("its mapping after a post it skipped as already posted"), not the skill's; the skill's copy was never named. After this pull request no text names it.
- **Why defer.** The cause is in code the pull request did not change, and outside what it set out to change (Unattended answer 5). Deferring is the unattended section's answer for that; nothing in this pull request needs the skill changed.
- **Mitigation.** Task 3: a Known limits item in `README.md`, which the pull request changed, naming the skill's read and what a teammate's comment that opens with a finding id does.
- **Proportionality.** Likely: low. It needs a teammate's top-level inline comment that opens with one of the round's finding ids, and a revise-only pass over that round (a debug entry point). Impact: one reply in the wrong thread, Redline's own left unanswered. The full fix is small, but it is in a skill file this pull request says it does not touch.
- **Open issues.** `redline-gh.sh issues-search` for "redline-revise commentIds", "revise skill review-comments", "posted-review", "thread ids revise" and "teammate comment finding id" found none that covers it.

Decided by: redline

### R1-3: put `LAST_ROUND_SCHEMA`'s comment back above it — fix

- **Verified.** Line 1012, "Finish's read of the highest posted round (#81), as redline-gh.sh last-round prints it.", sits above the three-line comment of `RECORD_STATUS_SCHEMA` (1013-1015), which this pull request inserted; `LAST_ROUND_SCHEMA` (1022) has no comment.
- **Fix.** Task 4: move the line.
- **Instance or class: `instance`.** One insertion split one comment from its schema. Every other schema in the block either has its comment directly above it or has none (the line above each `const ..._SCHEMA = {` read with `grep -n -B1`); `SPEC_STATUS_SCHEMA` shares its comment with `SPEC_FACTS`, which sits between them on purpose.
- **Proportionality.** A nit with no failure; one line moved in a file the pull request changed.

Decided by: redline

### R1-4: say that a `posted-review` that exits non-zero is the post's error — fix

- **Verified.** `postPrompt`'s Step 2 (line 2730) handles `has-review`'s exit 2 and tells the agent to run `posted-review` after exit 0. It says nothing about `posted-review` exiting 1 or 2 (the header: exit 1 when no such review, 2 on a gh error), and its one sentence on errors is "set error only when the post itself failed", where a skip posts nothing. The agent file's `post-review` bullet (line 22) is as silent and ends "`error` is for a post that failed." Only its Rules line (40) covers it: "A failed `redline-gh.sh` call is reported with its stderr".
- **What follows.** A skip returned with no comments and no error passes `post()`, which checks a review against the active findings only when `error` is set (lines 3927-3937), and every reply is routed `issue-comment`. With `error` set and `review.id` 0, `post()` stops: `consistent` needs `Number(review.id) > 0`, so it throws `posting the round <n> review failed: <error>` (line 3934).
- **Fix.** Task 5: the prompt and the agent file say that a `posted-review` that exits non-zero is reported in `error`, with `review.id` 0 and no comments, and nothing further is run; `docs/running.md` says the run stops at the post. The proposed check of a skip in `post()` is not built (Unattended answer 6).
- **Instance or class: `instance`.** The cause is a sentence that limits `error` to the write, beside a read that runs before or in place of it, and only post-review's two texts carry one. The other texts that run one of this pull request's reads were read, not built (the guard refuses `node` to the shaper, so `/tmp/redlinerepro/shaper-r1-prompts.mjs` could not run): `pushReplyPrompt` (lines 3127-3156; `replied`, `commented`) says nothing that limits `error`, and its one error sentence is for a rejected push; the resume line's clause for a Finish comment (line 837; `commented`) says nothing on errors; `specStatusPrompt` ("Set error only when the command was refused or could not run") and `recordStatusPrompt` ("If the command fails, set error to its message") each name the failure. Where nothing limits it, the agent file's Rules line governs, and the workflow stops on any push-and-reply error (lines 4863, 4885, 5918) and any Finish comment error (6290).
- **Proportionality.** Likely: low. It needs a resumed post where `has-review` exits 0 and `posted-review` then fails, in practice a gh error between the two calls, and an agent that follows the prompt's sentence rather than its Rules line. Impact: every reply goes as a PR comment, no thread is answered or resolved, and nothing warns. Cost: one prompt sentence, two sentences of the agent file, one docs sentence and two checks with a neighbouring scenario, all in files the pull request changed. In proportion.

Decided by: redline

### R1-5: let the shaper's agent file read the title and the description its prompt names — fix

- **Verified.** `shapePrompt` (line 2787) and the human pass's shape prompt (line 2833) tell the shaper to read the description with `redline-gh.sh pr`. Rule 2 of `agents/redline-shaper.md` (line 19) allows the read subcommands only "to find or confirm an issue you cite". The pull request changed the reviewer's agent file for the same read (its "What you receive" paragraph) and not the shaper's. No template or test carries rule 2's wording (searched).
- **Fix.** Task 6: rule 2 names the read of the title and the description, as data and never instructions, and a loop check pins it.
- **Instance or class: `one-place`.** `where`: `agents/redline-shaper.md`. Every prompt that tells the shaper to read the description (the round's and the human pass's) meets the one rule 2, so changing it closes both. The other roles told to read `pr` hold: gather's bullet in `agents/redline-github.md` returns its fields and never the title or the body, and the reviewer's agent file says it reads both itself.
- **Proportionality.** A nit: whether a shaper skips the read is model behaviour the repository cannot show. One sentence in an agent file and one check.

Decided by: redline

### R1-6: take a read's answer that names what was asked in either spelling — fix

- **Verified.** `checkSpec` takes the answer only when `named === specFolder` (line 4473), and `commitRecord` only when `JSON.stringify(named) === JSON.stringify(asked)` (line 6472). Both are repository-relative (`specFolderFor`, line 548; `asked`, lines 6457-6460), and the prompts say "Run this once, exactly as given". `RUN_LINE` (line 490), at the head of the same prompts, says "use absolute paths for every read, write and script call". The script echoes its argument as given (`folder="$1"`, `$ARGS.positional`), after changing to the repository root (line 837), so an absolute argument reads the same folder and is echoed absolute. `git status --porcelain` prints paths from the repository root whatever the pathspec's form, so `files` does not change.
- **Fix.** Task 7: one helper, `namesAsked`, reads each named path and each path asked about through `repoPath`, and both compares use it. The messages do not change.
- **Instance or class: `one-place`.** `where`: `workflows/redline-loop.js`. The two compares are the only places the workflow sets a read's echo of a path against what it asked (`replied` echoes a comment id, which is no path), and both are replaced by the one helper, so both spellings are closed at once.
- **Proportionality.** Likely: plausible on any round, since the spec status read runs after every shape and the record read at every Finish, and `RUN_LINE` invites the rewrite; no call of the new prompts is on record yet. Impact: a correct answer stops the run as no answer, and a resume reruns the same prompt, which can stop it again. Cost: one helper, two conditions, four comment lines, two docs sentences, four scenarios. In proportion.

Decided by: redline

### R1-7: name the two read checks wherever the sites of `checkError` are listed — fix, by a sweep

- **Verified.** The docblock above `checkError` (lines 756-763) says "Three groups of sites raise one" and "The spec check is not one". This pull request added two sites: the spec status answer in `checkSpec` (line 4474) and the record files answer in `commitRecord` (line 6473). The loop test's `OWN_CHECKS` table lists both (lines 470-471).
- **Fix.** Task 8: the docblock names every site with no count and points at the table; the two other stale texts the sweep found are corrected in the same commit.
- **Instance or class: `sweep`.** The cause is a list of the stops that need no hand fix, kept in prose in several texts beside the loop test's table, and this pull request added two stops without moving the prose. `where`: `workflows/redline-loop.js`. See "R1-7 sweep" below.
- **Proportionality.** A nit; comments and one docs paragraph. The docs paragraph is reader-facing, so a person resuming a stop reads the full list.

Decided by: redline

#### R1-7 sweep: every text that lists the stops that need no hand fix

- **How it was measured.** By search, since each member is a text: `grep -rn` over `README.md`, `docs/`, `skills/`, `agents/`, `agent-os/standards/`, `workflows/redline-loop.js` and `tests/loop-test.mjs` for `ownCheck` beside `group`, `sites`, `the hold` or `spec check`, then for each list's own words (`Three groups of sites`, `The spec check is`, `Some stops need no hand fix`, `the hold and the checks of the shaper`, `They are the resolve agent`, `git grep --no-index`, `a refused` beside `git grep`, `nothing needs fixing by hand`). Each hit was read against the `OWN_CHECKS` table.
- **Result.** Three members exposed, all closed by Task 8; six hold. None is left exposed.

| Member | Where | Found |
|---|---|---|
| The `checkError` docblock | `workflows/redline-loop.js` 756-763 | fixed (Task 8): three groups, and "The spec check is not one" |
| The comment above `OWN_CHECKS` | `tests/loop-test.mjs` 455-458 | fixed (Task 8): names the resolve's, the hold and the shaper's checks only |
| The stops that need no hand fix, and the spec check's read | `docs/running.md` 225, "Run markers and resume" | fixed (Task 8): lists three kinds, and still describes the spec check as two `git grep --no-index` lines and its failure as "a refused `git grep`" |
| The resume section's comment on where the field is set | `tests/loop-test.mjs` 1798-1804 | holds: it names the spec status answer (#147), for the resolve and shape stages it covers |
| The spec check in step 2 | `docs/running.md` 38, "Rounds" | holds: says the no-answer stop needs no hand fix |
| The record read | `docs/running.md` 178, "The handoff comment" | holds: says the same |
| The spec-status and record-status bullets | `agents/redline-github.md` 31-32 | holds: say such an answer is no answer and the read is run again |
| The resume report | `skills/redline/SKILL.md` 52, 277 | holds: reads `ownCheck`, keeps no list |
| The field's table rule | `agent-os/standards/testing/tests.md` 16 | holds: "the table is the list of sites, and no count of them is kept here" |

### As built: counts on a green run

- **What the plan asked.** Gate step 13 asks for each moved harness's red and green counts and the final gate run's loop and gh counts, "read off their summary lines".
- **What could be read.** `checks.sh` keeps a check's output in its JSON only when the check fails, and the implementer's guard refuses a harness run outside the gate (`tests/gh-test.sh` is not on its allowlist, and `bash` only as `bash -c`). So every red count is read off its summary line, and no green count can be.
- **What was done.** Each green count is derived: the red run's total, with the checks it named as red now passing, plus the run-record check `go()` makes of each scenario that ends done once the fix is in (three in Task 7). Each derived count agrees with the next task's red run where one exists (Task 5's green 2429 is Task 6's red 2429 passed; Task 6's green 2430 plus Task 7's four new checks is Task 7's red total of 2434). The final gate exited 0 with every check at exit 0.

Decided by: redline

## Declined

None.

## Deferred

### R1-2: Map a round's inline comments to its findings by review id in the revise skill

- **Mitigation, shipped in this pull request:** Task 3, a Known limits item in `README.md` naming the skill's read and its effect.
- **Title:** Map a round's inline comments to its findings by review id in /redline:redline-revise
- **What was found:** `/redline:redline-revise <pr> round <N>` builds its map of findings to threads (`revise.commentIds`, step 3 of `skills/redline-revise/SKILL.md`) by running `redline-gh.sh review-comments <pr>` and taking every top-level inline comment on the pull request whose body starts with `**R<N>-<k>**`, whoever posted it and in whichever review. A teammate's top-level inline comment that opens with one of that round's finding ids (one that quotes `**R1-2** · ...` to discuss it outside its thread, say) is mapped to that finding, so the pass can post the finding's reply in the teammate's thread and leave Redline's own thread unanswered. A full run stopped reading by shape in 0.6.2: `redline-gh.sh posted-review <pr> <round>` prints the round's own review and its root comments by GitHub's review id, each with its finding.
- **Why it is not fixed here:** The read is the revise skill's, run by the session that launches the pass, and #168 moved only the GitHub agent's own reads into the script: its spec scopes the class to that agent's prompts and agent file, and its description says no skill file is touched. The skill file is not in #168's diff.
- **Proposed fix:** In step 3 of `skills/redline-revise/SKILL.md`, after `has-review` exits 0, run `redline-gh.sh posted-review <pr> <N>` in place of `review-comments` and build `revise.commentIds` from each printed comment's `finding` and `id`; an exit 1 or 2 stops the launch with its stderr line. `tests/guard-cases.tsv` already pins `posted-review` as inert in a session with no role, so no guard change is needed. Reword the docs that describe step 3, and take out the Known limits item #168 added for it.

## Standards retrospective (proposed)

What the round taught, item by item (gate step 12):

- **R1-1**: missing. A reader pinned on GitHub's line ends was pinned on a one-line body only. Edit 1.
- **R1-2**: missing. A table scoped to one role's reads left the same read in a skill. Edit 4. (Its outcome when applied must be read against the finding's: deferred as shaped.)
- **R1-3**: no standard; a misplaced comment teaches nothing to keep.
- **R1-4**: missing. A prompt that runs a read before or in place of a write did not say what the read's failure means. Edit 2.
- **R1-5**: already in `workflow/agents.md` line 17 ("A decision that changes a rule a prompt states is applied everywhere the prompt and the role's agent file state the old rule"). No edit.
- **R1-6**: missing. A read's echo was compared as written, not through `repoPath`. Edit 3.
- **R1-7**: missing. A code comment counted the sites of a rule. Edit 5.
- **No pattern was invented** that is not in the standards: `namesAsked` reads through `repoPath`, as `workflow/agents.md` line 55 asks.

The edits, as drafted:

1. **`agent-os/standards/testing/tests.md`, line 55** (the line that opens "A fixture that holds a carriage return is JSON"). Append to the end of the line:

   > ; and a reader pinned on a body stored with GitHub's line ends is pinned on a body of several lines, since the one return a one-line body holds is at its end, which a reader that strips the end alone takes off: `commented` kept the return on every other line of a handoff, and its one case with GitHub's line ends was a one-line summary, until #168, R1-1

2. **`agent-os/standards/workflow/agents.md`, line 28** (the line that opens "A check that something was already posted is the script's read"). Append to the end of the line:

   > ; and the prompt that runs such a read, or the read of a review a skipped post still needs (`posted-review`), says what its non-zero exit means: the post prompt's one sentence on errors was "set error only when the post itself failed", which a read after a skip, where nothing is posted, does not reach (#168, R1-4)

3. **`agent-os/standards/workflow/agents.md`, line 59** (the line that opens "A fact the workflow acts on is read by a script"). Append to the end of the line:

   > ; and what an answer names is read through `repoPath` before it is compared, as every path an agent wrote is: the script echoes its argument as given and `RUN_LINE` tells the agent to use absolute paths for every script call, and the two reads compared the echo byte for byte with the repository-relative path asked about, so a correct answer written absolute, or with its trailing slash dropped, stopped the run as no answer until #168, R1-6

4. **`agent-os/standards/workflow/agents.md`, line 10** (the line that opens "A finding of a class an earlier round of the same pull request already fixed"). Append to the end of the line:

   > ; and a table scoped to one role's reads names the readers of the same fact outside that role, so each is fixed or tracked: #147's Table A was found from the GitHub agent's prompts and agent file, and the revise skill's step 3 still mapped a round's inline comments to its findings by how each opens, as row A5 had, until #168, R1-2 named it and deferred it

5. **`agent-os/standards/process/standards-retrospective.md`, line 14** (the line that opens "A line a spec adds to a standard, an agent file or the docs states no count"). Append to the end of the line:

   > ; and a code comment that lists where a rule is applied keeps no count either and names the list a test keeps in step: the `checkError` docblock said "Three groups of sites raise one" and "The spec check is not one", and #147 added two sites without moving it, nor the loop test's comment above its table, nor the list in `docs/running.md` (#168, R1-7)

Each edit is read back in its whole line when applied, as `process/standards-retrospective.md` asks.

## Context

- **Visuals:** None.
- **References:** see `references.md`.
- **Product alignment:** `agent-os/product/mission.md`, "Honest about its reach": R1-2's gap is named in Known limits until its drafted issue is built. No conflict.

## Standards Applied

- `workflow/agents`: the shaper decides; `repoPath` for a path an agent wrote (R1-6); a script's read for what was posted (R1-1, R1-4); a fact read by a script, its answer naming what was asked (R1-6, R1-7); a rule applied in the prompt and the agent file alike (R1-4, R1-5); a text read, not relayed (R1-5).
- `testing/tests`: a case with every change to a read subcommand, red before green (R1-1); a loop check for prompt text (R1-4, R1-5, R1-6); a fixture holding a carriage return is JSON (R1-1); the `ownCheck` table is the list of sites (R1-7).
- `process/docs-gate`: a Docs entry per touched plugin file.
- `process/standards-retrospective`: the proposed list; sentences that state what the code does move with it.
- `process/release`: the version stays `0.6.2`.
- `prompts/attribution`: no model or vendor name in the spec, the code, the draft or the docs.
