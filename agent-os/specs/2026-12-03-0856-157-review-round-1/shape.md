# PR #157 review round 1: the whole-line tests read every shape the workflow writes, `pr-comments` leaves a pending review out, and `has-review` and `last-round` keep their temp files in a scratch folder — Shaping Notes

Shaped by Redline in unattended mode, for review round 1 of PR #157 (issue #146), from the round's five findings (`redline/round-1-review.json`, `redline/round-1-findings.json`). Line numbers are at `37b1d3d`, the head of the branch.

## Scope

The round's five findings, nothing more. Four of them say one thing in four places: a test of the marker library or of `pr-comments` is narrower than what the workflow writes, or than what is on the pull request.

- **R1-1** (correctness, low): the summary's opening test (`scripts/redline-gh.sh` 315) takes a login of `[A-Za-z0-9_-]+`, so a summary for a bot's review (`@coderabbitai[bot]`) is posted with no marker and no longer counts as a pass.
- **R1-2** (correctness, medium): `whole_review` (347) knows four of the five scope sentences `reviewBody` writes, so an unmarked review of a round after one that changed no code, with no inline comment and no moved marker, is not Redline's.
- **R1-3** (correctness, low): `whole_issue` (369-371) asks for the Where item, which `issueDraft` writes only for a finding with a file, so `defer`'s lookup does not find an older issue for a finding with no file and opens a second one.
- **R1-4** (nit, low): `redline_rounds` (706-719) makes two temp files for `has-review` and `last-round`, which make no scratch folder and set no `EXIT` trap, so an interrupt leaves both behind.
- **R1-5** (correctness, low, unconfirmed): `pr-comments` (752) keeps a review whose state is `PENDING`, which gh's own text may leave out.

## Unattended answers

Every question Steps 1 to 5 would put to a person, answered from the findings and the code, with the evidence opened for each.

1. **What is being built?** Four fixes and one deferral that ships its instance fix now, with no call for the person:
   - R1-1: the summary's login is read as any run of characters other than a space, so every login the script can print is one.
   - R1-2: the fifth scope sentence joins the four.
   - R1-3: an unmarked issue is Redline's by its Why and Proposed fix items; the Where item is not asked for.
   - R1-4: `has-review` and `last-round` make their temp files in a scratch folder their `EXIT` trap removes, as `place` and `post-review` do; the same gap in four older subcommands is deferred to a drafted issue.
   - R1-5: `pr-comments` leaves out a review not yet submitted.

   Evidence: the findings JSON in the invoking prompt and `redline/round-1-findings.json`. No finding carries `sameClassAs`, `knownAs`, `carriedFrom` or an ask rule, and the invoking prompt lists no repository ask rule.
2. **Visuals?** None.
3. **Reference implementations?** The code each finding names, its callers and its tests (`references.md`).
   - The reviewer's reproduction for this round is `/tmp/redlinerepro/reviewer-r1-checks.jq` and `/tmp/redlinerepro/reviewer-r1-pending.json`, both written at 09:14 and 09:15 today. I ran both, and each printed what the findings say.
   - `/tmp/redlinerepro/reviewer-r1-ReproTest.php` is a Pest test of another repository, written on 2026-11-30 before this run. It is unrelated.
   - Mine is `/tmp/redlinerepro/shaper-r1-ReproTest.php`, the path the invoking prompt names. This repository has no Pest, so the file holds a jq program that is appended after the marker library and run through `jq -n -f /dev/stdin`, once on the library as built and once with the three planned changes put in by `sed`. Its output is the tables under Decisions.
4. **Product context?** `agent-os/product/mission.md` line 17, "Honest about its reach": the PR says every older post reads as 0.5.2 read it, and three of these findings are older posts that do not. Line 15: the shaper "fixes what a careful author would fix without asking, defers what is worth doing outside this pull request". All five are decided under it.
5. **Standards?** These apply (`standards.md`): `scripts/bash-conventions` (lines 11, 14, 44, 56 and 62), `testing/tests` (lines 22, 30, 36, 53, 54 and 57), `process/docs-gate` (lines 5, 16, 18 and 22), `process/standards-retrospective` (lines 10 and 11), `process/release`, `prompts/attribution`.
6. **R1-2 and R1-3: what did the pull request's spec decide an unmarked post is?** The workflow's whole lines. Decision 11 of `agent-os/specs/2026-12-02-1010-146-marker-on-redlines-own-posts/shape.md` (line 35), answered by the person: "**(a) Whole lines, no end date.** A post with no marker counts as Redline's when it holds the workflow's whole lines, whenever it was made." The four scope sentences (its line 95) and the three items (its line 99) are that spec's rendering of the workflow's lines, built from 147 real reviews and 19 real issues (its lines 223-233). `reviewBody` writes a fifth sentence (`workflows/redline-loop.js` 1470) and `issueDraft` leaves the Where item out for a finding with no file (1952), so the code disagrees with the decision. That disagreement is the finding to fix (rule 4), not a question for the person: the fix keeps the decision and changes only the rendering. The spec's "Behaviour that changes on purpose" item on issues (its line 313) and the PR description's line "All 19 issues Redline filed hold them" rest on the same rendering, and are corrected with it.
7. **R1-1: which logins does the summary carry?** Any login the script prints for a review. The spec's table (line 88) gives the summary's first line as opening `Redline human review N · review by @login: `, naming no form of login. `skills/redline-revise/SKILL.md` line 22: "The reviewer login is the one the script printed, never the text as typed ... `body.user` when `body` is not null, else `comments[0].user`", and `human-review` prints `.user.login // ""` (`scripts/redline-gh.sh` 956-958), REST's login, which for a GitHub App ends in `[bot]`. `passOf` writes `@` before it (`workflows/redline-loop.js` 558) and `humanSummary` puts that after `review by ` (6113). So every login GitHub's REST can give, and the empty string the script prints for none, reaches the line. `scripts/bash-conventions.md` line 56 says a pattern that skips past a field the workflow wrote accepts every character the field's source lets through.
8. **R1-5: does the spec or the header settle what `pr-comments` prints for a pending review?** No. The header (lines 37-40): "As gh does, it leaves out a hidden comment and a review with no body that only commented". The spec's line 287 records the pending review as "Not measured on any pull request: a pending review, which the script prints with status `pending`". That records an unknown, not a decision to print one, so it is mine to decide (R1-5, below).
9. **R1-4: what does the repository ask of a subcommand's temp files?** `scripts/bash-conventions.md` line 14: "A subcommand that makes temp files, directly or through the functions it calls, makes them in one `mktemp -d` directory its `EXIT` trap removes (`place` and `post-review` point `TMPDIR` at it) ... a function that removes its own files on return leaves them behind when the subcommand stops inside it (#112, R1-2)". On `main` neither `has-review` nor `last-round` made a temp file (`git show main:scripts/redline-gh.sh`, lines 612-634).
10. **Has any of this been raised before?**
    - `redline-gh.sh issues-search` for `temp file interrupt`, `mktemp`, `pending review`, `bot login`, `whole-line`, `scope sentence`, `pr-comments`, `TMPDIR` and `defer lookup` finds no open issue covering any finding. #145 (a draft's layout) and #147 (the GitHub agent's reads) touch what R1-3 and R1-5 read and cover neither.
    - `redline-gh.sh pr-comments 157` holds this round's own review and nothing else; `pr-comments 155`, the pull request this one restores, holds no comment.
    - This is round 1, so no earlier round folder of #157 exists. The #146 spec (`agent-os/specs/2026-12-02-1010-146-marker-on-redlines-own-posts/`) dispositions none of the five.
11. **What may no role here do?** The shaper may not run `gh`, `node`, `mdfind` or an interrupt of a subcommand under a fake `gh` (the guard refuses each, or the fake `gh` lives only inside the harness's run). So:
    - R1-5's gh half is read, not run: the gh 2.103.3 binary at `/opt/homebrew/Cellar/gh/2.103.3/bin/gh` holds the symbol `api.(*PullRequest).DisplayableReviews`, the function the reviewer recalls, but its filter cannot be read from a binary, and no copy of gh's source is on this machine.
    - R1-4's older subcommands are found by reading; the drafted issue's first step measures them.
12. **Version?** It stays `0.5.3`: the pull request bumped it once (`.claude-plugin/plugin.json` line 4 and `REDLINE_VERSION`, `workflows/redline-loop.js` 24, read `0.5.3`). No template, allow entry or unattended-section body changes this round.

Decided by: redline

## Decisions

### R1-1: the summary's login is any run of characters other than a space (fix)

**Confirmed by measurement.** On the library as built (`/tmp/redlinerepro/shaper-r1-ReproTest.php`), `mark("comment")` of `Redline human review 1 · review by @<login>: fixed H1-1 in 1 commit (pushed).`:

| Login | As built: kind, pass | As planned: kind, pass |
|---|---|---|
| `marcamos` | `summary`, 1 | `summary`, 1 |
| `sam_corp` (an Enterprise Managed User) | `summary`, 1 | `summary`, 1 |
| `Copilot` | `summary`, 1 | `summary`, 1 |
| `coderabbitai[bot]` | null, null | `summary`, 1 |
| empty (`human-review`'s `// ""` for no user) | null, null | `summary`, 1 |

- The same summary with no marker, as 0.5.2 posted it, gives pass 1 for `marcamos` and null for `coderabbitai[bot]` as built; 1 for every login as planned. 0.5.2 counted any first line opening `Redline human review N` (`git show main:scripts/redline-gh.sh`), so as built the pull request stops counting an older bot summary too.
- As built, `comment` posts such a summary with no marker and its stderr line, and `last-human-review` reads no pass from it. A pass that left a reply in a thread or a reply posted as a PR comment is still counted from that reply.
- Neighbours, unchanged as planned: `review by @marcamos and @sam: ` and `review by marcamos: ` are no summary.

**Reachable.** `/redline:redline-revise <pr> review latest` picks the newest review that is not Redline's and not the gh user's (`scripts/redline-gh.sh` 940-943), which on a pull request a review bot commented on is often the bot's.

**Proportionality.** Likelihood: any human review pass over a bot's review. Impact: the summary is posted with no marker, its pass is not counted when the pass left no reply, so the next pass reuses its number, and `pr-comments` shows the summary as a teammate's comment. Cost: one pattern in one line of the library, and gh-test cases. In proportion.

**Instance or class: one-place.** The cause is the summary's test in `opening` (315), the one place the script reads the summary's first line: `mark`, `marked`, `unmarked` and `pass_in_comment` all call `opening("comment")`. Every input that reaches it (the five logins above) is closed there at once. The other readers that hold a teammate's login were run and do not read its characters, so they are not this cause:
- a reply posted as a PR comment, header `**H1-3** · from review 50 by @coderabbitai[bot]`: `body-reply`, pass 1;
- a reply in a thread ending `· decided by: @coderabbitai[bot]`: `whole_reply` true, pass 1;
- `human-review`'s answered-body capture over that header: review 50.

The two login patterns in `prior-findings` (866, 873) read `personLabel`, the login of the person running Redline (`workflows/redline-loop.js` 265-270, from `redline-gh.sh login`), never a reviewer's, so they are no member either.

**The pattern.** `@[^ ]*: ` rather than the reviewer's `@[A-Za-z0-9_-]+(\[bot\])?: `: the field is whatever login the script printed, and `scripts/bash-conventions.md` line 56 asks a pattern that skips past such a field to accept every character its source lets through. A login holds no space, so the test still stops at the first `: ` after one run, and a teammate's comment that opens with those words was already read as a summary before this change.

**Pins.** In `tests/gh-test.sh`: the writer marks a bot's summary and one with an empty login, and posts the two-login neighbour as written; `last-human-review` counts a pass from a marked bot summary alone, and from an unmarked one alone. Red first.

Decided by: redline

### R1-2: the fifth scope sentence joins the whole-line test (fix)

**Confirmed by measurement**, and swept (below). `{id: 5, body: <the body>} | redline_review([])` of `Redline round 2`, an empty line, the scope sentence, then `No findings.`: false for `Round 1 changed no code; reviewed the coverage pass's candidates over the whole pull request at bbbbbbb.` as built, true for each of the other seven.

**What it costs as built.** For such a review on a pull request a release from 0.4.0 to 0.5.2 reviewed:
- `last-round` leaves it out, so a fresh `/redline:redline` posts a second `Redline round N` (`skills/redline/SKILL.md` line 100 takes `firstRound` from it);
- `has-review <pr> N` exits 1, so `/redline:redline-revise <pr> round N` treats the round as not posted;
- `human-review` holds it among a teammate's reviews (`$humans`, 939), so `@<login>` of the account that posted it, or `latest` run from another account, takes Redline's own review body for a teammate's.

These are the faults #146 set out to remove, in the other direction.

**Proportionality.** Likelihood: a round with no fix commit is bought when its finding is asked about or decided (`b4e08d7`, #93), and with the coverage pass on the next round gets this sentence; with no finding placed inline or moved, nothing else in the review is Redline's. The 46 pull requests the PR measured hold none (the spec's line 233), so it is uncommon. Impact: a duplicate round on the pull request, or a skipped post. Cost: one alternative in one pattern, two header lines, one doc line and gh-test cases. In proportion.

**Instance or class: sweep.** The cause is a list kept in two places: the scope sentences `reviewBody` writes on line 3 and the alternatives `whole_review` accepts (347). Every member is a sentence some release wrote, read off each tag (`git grep` of `workflows/redline-loop.js` at `redline--v0.1.0`, `v0.2.1`, `v0.2.3`, `v0.4.0`, `v0.4.5`, `v0.5.1` and at the head; `git log -G` finds the scope lines changed only in `dbb27ec`, `d46e771` and `b4e08d7`), and each was run through `redline_review([])`:

#### Sweep for R1-2: every scope sentence a release wrote

| Member | Written since | As built | As planned |
|---|---|---|---|
| `Reviewed the whole pull request.` | v0.1.0 | Redline's | Redline's (holds) |
| `Reviewed the whole pull request. Round 1 is already on this PR; this run starts at round 2.` | v0.1.0 | Redline's | holds |
| `Reviewed only the fix diff from round 1 (...).` | v0.1.0 | Redline's | holds |
| `Reviewed the fix diff from round 1 (...), and the coverage pass's candidates ...` | v0.2.1 | Redline's | holds |
| `Final nit pass: reviewed only the nit fixes (...) ...` | v0.1.0 | Redline's | holds |
| `Final nit pass: reviewed only the fixes from Redline human review 1 (...) ...` | v0.1.0 | Redline's | holds |
| `Final nit pass: reviewed only round 1's fixes (...) ...` | v0.4.0 | Redline's | holds |
| `Round 1 changed no code; reviewed the coverage pass's candidates ...` | v0.4.0 | not Redline's | Redline's (fixed) |

The second line is empty in every release: each tag's `reviewBody` opens its lines with ``[`Redline round ${round}`, '', scope]``. Neighbours, unchanged as planned: the fifth sentence under a second line that is not empty, and under a first line that runs on past the round, is not Redline's.

**Pins.** In `tests/gh-test.sh`: an unmarked review of this shape with no comment, beside an unmarked round 1, read by `has-review`, `last-round` and `human-review @author`, and the not-empty second line beside it. Red first.

Decided by: redline

### R1-3: an unmarked issue is Redline's by its Why and Proposed fix items (fix)

**Confirmed by measurement**, and swept (below). `{body} | redline_issue` of an issue that ends with `Deferred from pull request #12 by Redline (human review 1, finding H1-1).`: false as built for every draft with no Where line.

**Reachable.** `issueDraft` writes the Where line only when `f && f.file && f.file !== NO_FILE` (`workflows/redline-loop.js` 1952), and has since `b0063d8`, before v0.4.0. A human review pass's body finding has `file: ""` (`skills/redline-revise/SKILL.md` 22), and a coverage candidate the verifier left out is kept at `(no file)` (`workflows/redline-loop.js` 2614-2619). A 0.5.3 `defer` then misses the older issue when its draft's last line equals that issue's and no record entry holds it. The record is the round's own file under a spec folder named by the launch timestamp, so a fresh launch after a run an older release stopped (#135 refuses to resume across the version) starts with none; the draft's last line repeats when the pass or round number repeats, which the older pass's missing replies (for `last-human-review`) or R1-2's undercount (for `last-round`) can cause.

**Proportionality.** Likelihood: low, it needs a repeated number and a deferral of a finding with no file. Impact: a second issue for the same finding, visible and closed by hand. Cost: one clause out of one definition, the header, three docs, one standards line and the lookup cases. In proportion.

**Instance or class: sweep.** The cause is a list kept in two places: the items `issueDraft` writes and the items `whole_issue` asks for (369-371). Every member is a draft layout a release could post with the fixed last line, read off `issueDraft` at `b0063d8`, `478cee7` (#95, R2-5), each tag from v0.4.0 and the head, each run through `redline_issue`. Issues filed before `b0063d8` went through `issue-create` with an agent's own body and no fixed last line (`git grep issue-create redline--v0.2.3`), so no release's lookup could find one, and they are no member.

#### Sweep for R1-3: every draft layout the lookup can meet

| Member | Written since | As built | As planned |
|---|---|---|---|
| Where `file:line`, Why, Proposed fix | `b0063d8`, v0.4.0 | Redline's | Redline's (holds) |
| Where `file` alone (no line), Why, Proposed fix | `478cee7`, v0.4.0 | Redline's | holds |
| Where, a Why of two lines (later lines indented two spaces) | 0.5.2 (#88) | Redline's | holds |
| no Where (a finding with no file), Why, Proposed fix | `b0063d8`, v0.4.0 | not Redline's | Redline's (fixed) |
| no Where, a Why that opens with a block (the item line ends after `:** `) | 0.5.2 (#88) | not Redline's | fixed |
| no Where, GitHub's line ends | as above | not Redline's | fixed |

Neighbours, unchanged as planned (each not Redline's): the Where item alone; Where and Proposed fix with no Why; Where and Why with no Proposed fix; the Why item, or the Proposed fix item, after other words on its line; a teammate's text that only ends with the line.

**The two lookup cases that change.** `tests/gh-test.sh` 1437 (`without the Where item it is not`) and 1440 (`an item counts only at the start of a line: the Where item after other words`) pin the Where item. The #146 spec's mutations gave them cases (its line 303), on the rendering answer 6 above corrects. They are reworded and expect the issue taken; the Why and Proposed fix cases beside them are kept as they are.

**The drafts the #146 spec leaves for the person.** Its "For you to open" item 1 and its comment for #145 name the three items; the corrected wording is under For the person, below.

Decided by: redline

### R1-4: the scratch folder for `has-review`, `last-round` and the four older subcommands (fix, by the person's disposition override)

The shaper sorted it as `defer`: the scratch folder for `has-review` and `last-round` now, as the mitigation, and the four older subcommands to a drafted issue. Its reasoning, as the person saw it, follows; the override is at the end of this entry.

**Confirmed by reading.** `redline_rounds` (703-719) makes `reviews` and `comments` with `mktemp` in `TMPDIR` and removes them on return; `has-review` (804) and `last-round` (814) call it in a command substitution, with no `mktemp -d` folder and no `EXIT` trap. An interrupt during either `gh api --paginate` call ends the subshell before line 717, leaving two `redline-gh.XXXXXX` files that hold the pull request's reviews and inline comments. On `main` neither subcommand made a temp file. `scripts/bash-conventions.md` line 14 names this shape as the one that leaks.

**Instance or class: a class, with members this pull request did not touch.** The cause is the rule of line 14 applied at some subcommands and not at their siblings. Reading every `mktemp` in the script (`grep -n 'mktemp\|trap '`):

| Subcommand | Temp files | Folder and trap | Changed by #157 |
|---|---|---|---|
| `place`, `post-review` | through `pr_files`, `recover_hunks`, `place_comments` | `mktemp -d` and `EXIT` (788, 998) | no |
| `prior-findings`, `human-review`, `last-human-review`, `comment` | their own, in the subcommand | an `EXIT` trap naming each, set before the first gh call | `last-human-review` and `comment` gained theirs |
| `defer` | `defer_body`, `defer_tmp` | `EXIT`, `INT`, `TERM` traps first (1103-1105) | no |
| `has-review`, `last-round` | through `redline_rounds` | none | yes: this finding |
| `diff`, `files` | through `pr_files` (452) | none | no |
| `threads`, `resolve-threads` | through `review_threads` (692) | none | no |

The four in the last two rows have the same gap on `main` (`git show main:scripts/redline-gh.sh`, lines 295 and 535). I could not measure an interrupt: the fake `gh` lives only inside the harness's run (answer 11). So the class is not closed here and this is not a sweep: by rule 3 the finding is `defer`, its mitigation the instance fix, and its drafted issue names the four left exposed and measures them first.

**Proportionality.** The instance fix is three lines in each of two case arms, a widened watch in the harness's fake `gh` and one case: in proportion, and it closes what this pull request introduced. The four older subcommands are in code the pull request did not change, so their fix belongs outside it (`defer`, rule 6).

**The mitigation.** `has-review` and `last-round` make one `mktemp -d` folder, set `trap 'rm -rf "$scratch"' EXIT` and point `TMPDIR` at it before calling `redline_rounds`, as `place` does (788-790). The harness's watch also logs on a reviews read, which `place` and `post-review` never make, so the existing watch case keeps its two entries; the new case expects `0 0` for the two subcommands and sees `2 2` before the change.

Decided by: redline

**Disposition override (2026-12-03): `fix`.** The author has the scratch folder applied to `diff`, `files`, `threads` and `resolve-threads` in this round as well, each first measured to leave a temp file behind, because it is the same pattern in the same file that this round already applies to `has-review` and `last-round`, and it closes the standard's class without a separate issue.

The fix planned (Task 5) is the shaper's mitigation and its drafted issue's proposed fix, in one commit:

- **Measured first.** The harness's fake `gh` logs its temp watch on a reviews read and on a review-threads query, as well as on a files read. One case runs `has-review` and `last-round` under the watch. A second runs `diff`, `files`, `threads` and `resolve-threads`. The red run gives one count per subcommand: the temp files each has directly in the temp directory while its gh call is in flight, which is what an interrupt then would leave behind. This is the harness's measurement of an interrupt, as for `place` and `post-review` (#112, R2-3). Expected: `2 2` and `1 1 1 1`.
- **The change.** Each of the six arms makes one `mktemp -d` folder, sets `trap 'rm -rf "$scratch"' EXIT` and points `TMPDIR` at it before its first call that makes a temp file, as `place` does (788-790). Both cases then read all zeros.
- **The class, closed.** The cause is a function that makes temp files and removes them on return, called from a subcommand with no folder (`scripts/bash-conventions.md` line 14). Every caller of such a function is a member, and the sweep below lists each with the run that measures it. The subcommands that make their own temp files (`prior-findings`, `human-review`, `last-human-review`, `comment`, `defer`) set a trap naming each file before their first gh call, as the shaper's table shows. They call no such function, so they are not members, and they are unchanged.
- **The standards that state what the code does** change in Task 5's commit (`process/standards-retrospective.md` line 11):
  - `scripts/bash-conventions.md` line 14 names the subcommands that point `TMPDIR` at the folder;
  - `testing/tests.md` line 22 names the reads the watch logs on.
- **The drafted issue is not filed.** It is kept under Overruled deferral (not filed), below, and the finding is no longer under Deferred.

#### Sweep for R1-4: every subcommand that calls a function that makes temp files

| Member | Through | Measured by | As built (expected) | As planned |
|---|---|---|---|---|
| `place` | `pr_files`, `recover_hunks`, `place_comments` | the existing watch case | 0 | holds |
| `post-review` | as `place` | the existing watch case | 0 | holds |
| `has-review` | `redline_rounds` | Task 5, case (a) | 2 | fixed |
| `last-round` | `redline_rounds` | Task 5, case (a) | 2 | fixed |
| `diff` | `pr_files` | Task 5, case (b) | 1 | fixed |
| `files` | `pr_files` | Task 5, case (b) | 1 | fixed |
| `threads` | `review_threads` | Task 5, case (b) | 1 | fixed |
| `resolve-threads` | `review_threads` | Task 5, case (b) | 1 | fixed |

The callers are every line that calls one of the five functions (`grep -n` of `pr_files "`, `review_threads "`, `redline_rounds "`, `recover_hunks "` and `place_comments "` in `scripts/redline-gh.sh`: 737, 772, 791, 793, 794, 804, 814, 966, 1001, 1009, 1020, 1221). The "As built" column is what the red run is expected to read. As Built records what it did read, and a count that differs is explained before the change is made.

Decided by: @michaelfromtheoutfit

### R1-5: `pr-comments` leaves out a review not yet submitted (fix)

**Second look: unconfirmed.** What would confirm it is a run of `gh pr view <n> --comments` against `redline-gh.sh pr-comments <n>` on a pull request where the gh user holds an unsubmitted review. No Redline role may run `gh`. The gh 2.103.3 binary holds the symbol `api.(*PullRequest).DisplayableReviews`, which the reviewer recalls as dropping `PENDING`, but its filter is not readable there, and no copy of gh's source is on this machine. The script's half is confirmed: lines 750-754 with the library, over `/tmp/redlinerepro/reviewer-r1-pending.json`, print both pending reviews first, with status `pending`.

**Why a fix whether or not gh drops it.** A review not yet submitted is on no one's page of the pull request but its author's: GitHub shows it to that account alone. `pr-comments` is read by the reviewer, the shaper and the GitHub agent as what is on the pull request, and the header says it prints the pull request's comments and reviews. If gh drops a pending review, the printer differs from gh where the header says it does not, and the fix makes them agree; if gh prints one, a draft the person running Redline has not posted is shown to the run's agents as a review on the pull request, and leaving it out is right all the same. The guard is one clause. So rule 3's "a cheap guard is right whether or not the claim holds" applies, and the header states it as Redline's own choice, not as gh's (`process/docs-gate.md` line 18).

**Proportionality.** Likelihood: the person running Redline has started a review in the browser and not submitted it. Impact: an extra block, most often empty, among the comments the agents read. Cost: one clause, three header lines, one doc line, two fixture entries. In proportion.

**Instance or class: one-place.** The cause is the review select in `pr-comments` (752), the one place the script reproduces which reviews gh's text shows. Run on the harness's `tests/gh-fixtures/pr-view-33.json` (approved, changes requested, dismissed and three commented reviews, one with no body, and a hidden comment), the select as planned prints the same text as built, which is the pinned `pr-comments-33.json` but for the final newline the harness's `$(...)` strips. The REST reads (`has-review`, `human-review`) decide whose a review is, not what is on the pull request's page, and are not this cause.

**Pins.** Two `PENDING` reviews by `author` in `tests/gh-fixtures/pr-view-33.json` (one with no body, one with a draft's text, `submittedAt` null), with the expected text unchanged: the layout case goes red first, then green.

Decided by: redline

### Standards retrospective

Proposed below, under "Standards retrospective (proposed)"; the standards approver approves the list and the implementer applies it in its own commit.

Applied: the standards approver approved all three items as drafted, and they landed in `1dbd537` (`redline: record the round 1 review lessons in the standards (#146)`), each edited line read back whole. None carries a finding's fix, so the message names no finding.

### Deviations at build time

Recorded in full under As built in `plan.md`. None changes what a task ships.

- **Task 5's measurement was read off a second gate run.** The gate keeps the last 200 lines of a check's output and Task 5's cases sit before them, and the guard refuses running the harness directly. So for that one run the harness's `bad()` also printed to stderr, and it was put back before Task 5's commit. The counts read are the plan's: `2 2` and `1 1 1 1`.
- **CI's shellcheck was not run.** The guard refuses `shellcheck` to the implementer, so it is left to CI or the person before the push.
- **Two case names in `tests/gh-test.sh` still say `three items`.** Each names the `THREE` fixture's items, not the rule, and still holds as stated, so neither was changed; the plan names no change to them.

Decided by: redline

## Declined

None.

## Deferred

None. The shaper deferred R1-4; the person overruled it to `fix` (Decisions, R1-4), so no issue is drafted for filing.

## Overruled deferral (not filed)

The shaper's draft for R1-4, kept as the record of what the person saw. It is not filed: Task 5 plans its proposed fix, together with the mitigation.

### R1-4: the four older subcommands that make temp files with no scratch folder

- **Mitigation, in this pull request (Task 5):** `has-review` and `last-round` make their temp files in a scratch folder their `EXIT` trap removes, pinned by the harness's temp watch on the reviews read.
- **Title:** Keep the temp files of `diff`, `files`, `threads` and `resolve-threads` in a scratch folder their `EXIT` trap removes
- **Found:** `scripts/redline-gh.sh diff` and `files` read the pull request's files through `pr_files`, which writes gh's stderr to a temp file in the system temp directory while the call runs. `threads` and `resolve-threads` read the review threads through `review_threads`, which writes the GraphQL pages to one. None of the four makes a scratch folder or sets an `EXIT` trap, so an interrupt during the gh call leaves a `redline-gh.XXXXXX` file behind, holding gh's error output or the pull request's review threads. This was found by reading the code and has not been measured. `agent-os/standards/scripts/bash-conventions.md` asks every subcommand that makes temp files, directly or through the functions it calls, to make them in one `mktemp -d` folder its `EXIT` trap removes, as `place`, `post-review`, `has-review` and `last-round` do.
- **Why it is not fixed here:** The four subcommands and the two functions predate pull request #157, which changed none of them. #157 gave `has-review` and `last-round` their scratch folder, since it was the change that gave them temp files.
- **Proposed fix:** Measure each first, in `tests/gh-test.sh`: the fake `gh`'s `GH_FAKE_TMP_WATCH` already logs on a files read, so `diff` and `files` can be run under it and seen to leave a file in the watched folder; extend it to the GraphQL threads read for `threads` and `resolve-threads`. Then, in each of the four subcommands, before its first call that makes a temp file, make one `mktemp -d` folder, set an `EXIT` trap that removes it and point `TMPDIR` at it, and see each case go from a file left to none.

Decided by: redline

## For the person (not a task)

- **The PR description** says three things this round changes. The round writes no `pr-body.md`.
  - "a review: ... or an empty second line and the scope sentence on the third": still true, and the sentence list now has five.
  - "an issue: it ends with the draft's last line and holds the `Where`, `Why it is not fixed` and `Proposed fix` items at line starts" and, under Behaviour that changes on purpose, "An unmarked issue that ends with a draft's last line but lacks the three items is not found by `defer`'s lookup. All 19 issues Redline filed hold them.": after Task 4, an unmarked issue is Redline's by its Why and Proposed fix items, since a draft for a finding with no file has no Where item.
  - Known gaps, "Not measured on any pull request: how gh prints a pending review": still unmeasured, and after Task 6 `pr-comments` leaves a pending review out either way.
  - The gh harness's count in "Tests" moves; As built records the new summary line.
- **The #146 spec's drafts** (`agent-os/specs/2026-12-02-1010-146-marker-on-redlines-own-posts/shape.md`, not edited by this round):
  - "For you to open", item 1, says the whole-line test takes "an issue that ends with the draft's last line and holds the Where, Why and Proposed fix items". After Task 4 it reads: "an issue that ends with the draft's last line and holds the Why and Proposed fix items (and the Where item when the finding had a file)".
  - "For you to add", the comment for #145, says the three item lines are what tells an older issue. After Task 4 it reads: "the Why and Proposed fix item lines of a filed issue (`- **Why it is not fixed in #<n>:** `, `- **Proposed fix:** `, each at the start of a line), with its last line, are what tells an issue Redline filed before the marker existed; the Where item is written only for a finding with a file and is not read. A change to a draft's layout keeps those two at line starts, or says in `docs/upgrading.md` that `defer`'s lookup no longer finds an issue filed in the older layout."
- **No deferred item.** The person overruled R1-4's deferral to `fix` (Decisions, R1-4), so the run files no issue for it.

## Context

- **Visuals:** None.
- **References:** see `references.md`.
- **Product alignment:** `agent-os/product/mission.md`, "Honest about its reach" (line 17): the docs' list of what 0.5.3 reads of an older post is corrected by Tasks 3 and 4, so it says what the code does. No conflict, no mission edit.

## Standards Applied

- `scripts/bash-conventions`: line 14 (R1-4's scratch folder, whose list of the subcommands that point `TMPDIR` at it Task 5 changes in its own commit); line 44 (the readers by position and the whole-line tests, whose issue clause Task 4 corrects in its own commit); line 56 (R1-1's pattern accepts every value its source lets through); line 11 (every description of what a subcommand selects is reworded, searched across `README.md`, `docs/`, `skills/` and `agents/`); line 62 (one library).
- `testing/tests`: line 22 (the gh harness and its temp watch, whose sentence Task 5 changes in its own commit); line 30 (a form refused beside each form accepted); line 36 (red before green); line 53 (a case the neighbouring test cannot also pass); line 54 (the earlier lookup cases keep pinning their own clause); line 57 (what `pr-comments` differs from gh by is said in the header, and what could not be measured is said here).
- `process/docs-gate`: lines 5 and 16 (a Docs entry per touched plugin file, `docs/scripts.md` with any header change); line 18 (an unmeasured behaviour is stated as expected); line 22 (the upgrade section's list built from every reader, each run on a post an older release could make).
- `process/standards-retrospective`: line 10 (a clause appended is read back whole); line 11 (a sentence stating what the code does moves with the code).
- `process/release`: the version stays `0.5.3`.
- `prompts/attribution`: no model or vendor name in the spec, the code, the drafts or the docs.

## Standards retrospective (proposed)

Gate step 12, from the list: the five decisions above, every deviation the build records, and every check that goes red and is fixed by learning something. The three sentences that state what the changed code does move with the code in Tasks 4 and 5, not here (`process/standards-retrospective.md` line 11): `scripts/bash-conventions.md` line 44's issue clause, `scripts/bash-conventions.md` line 14's list of the subcommands that point `TMPDIR` at the folder, and `testing/tests.md` line 22's watch.

Already in a standard:
- R1-1's pattern: `scripts/bash-conventions.md` line 56, applied late.
- R1-4: `scripts/bash-conventions.md` line 14, applied late.
- R1-5's header wording: `process/docs-gate.md` line 18 and `testing/tests.md` line 57.

Missing, proposed (each read back whole once applied):

1. `agent-os/standards/scripts/bash-conventions.md`, a new last line:

   ```
   - A test that tells a post an older release made by the workflow's whole lines is built from what each release's writer could write, every branch of the line's condition read off the release tags (`git grep <words> <tag> -- workflows/redline-loop.js`) and run through the test, never from the posts a record holds alone: the #146 tests read every Redline review, reply and issue of two repositories as before and still missed the scope sentence of a round after one that changed no code, a drafted issue for a finding with no file and a summary for a bot's review, none of which those records held (#157, R1-1, R1-2, R1-3); a field the workflow writes into such a line (a login) is read as line 56 says, accepting every value the script can print for it
   ```

2. `agent-os/standards/scripts/bash-conventions.md` line 14, appended at its end, after `(#112, R1-2)`. Line 14's list of subcommands is changed by Task 5 first. This item is redrafted for the person's override of R1-4, which closes the class this round; the shaper's draft named `redline_rounds` alone.

   ```
   ; and the rule is checked at every subcommand that calls a function that makes temp files, both when the rule is written and when such a function is added: the round that wrote it (#112, R1-2) gave `place` and `post-review` their folder and left `diff` and `files`, which call `pr_files`, and `threads` and `resolve-threads`, which call `review_threads`, with none, and `redline_rounds` (#146) gave `has-review` and `last-round` two temp files with no folder, all six until #157, R1-4
   ```

3. `agent-os/standards/testing/tests.md` line 57, appended at its end:

   ```
   ; and a state the record does not hold and the tool cannot be run on (a pending review, which only its author's account sees) is decided by what the reader is for, and the header says it is the script's choice, not the tool's: `pr-comments` leaves a pending review out whether or not gh's own text does (#157, R1-5)
   ```
