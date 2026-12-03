# PR #157 review round 2: bump past the 0.5.3 that #155 merged, and complete two lists the docs give — Shaping Notes

Shaped by Redline in unattended mode, for review round 2 of PR #157 (issue #146), from the round's three findings (`redline/round-2-review.json`, `redline/round-2-findings.json`). Line numbers are at `5d5e9bc`, the head of the branch.

## Scope

The round's three findings, nothing more. Each sits in text the pull request wrote before round 1, and each comes from the coverage pass.

- **R2-1** (correctness, low, confirmed): the pull request ships `0.5.3`, a version `main` already carried with other code. #155 merged it at `538f5e4` and #156 reverted it at `d9eb5e2`. An install that took #155's 0.5.3 never moves to this one.
- **R2-2** (nit, low, confirmed): README Known limits (137) lists the whole lines that make a post with no marker Redline's, and leaves out the reply posted as a PR comment. `agent-os/standards/scripts/bash-conventions.md` line 44 does the same.
- **R2-3** (nit, low, confirmed): `docs/upgrading.md`, "0.5.2 on what 0.5.3 posts" (92), says one thing differs and leaves out that 0.5.2's `pr-comments`, gh's own text, shows its agents every marker 0.5.3 writes in a review body or a PR comment.

## Unattended answers

Every question Steps 1 to 5 would put to a person, answered from the findings and the code, with the evidence opened for each.

1. **What is being built?** Three fixes, with no call for the person:
   - R2-1: the version moves to `0.5.4` in its three places, and `docs/upgrading.md` says what 0.5.3 was.
   - R2-2: the reply posted as a PR comment joins the list in the README and in the bash standard.
   - R2-3: the upgrade paragraph names what 0.5.2's `pr-comments` shows.

   Evidence: the findings JSON in the invoking prompt and `redline/round-2-findings.json`. No finding carries `sameClassAs`, `knownAs`, `carriedFrom` or an ask rule, and the invoking prompt lists no repository ask rule.
2. **Visuals?** None.
3. **Reference implementations?** The files each finding names, their readers and their tests (`references.md`).
   - The reviewer wrote no reproduction for this round. `/tmp/redlinerepro/reviewer-r2-ReproTest.php` and `/tmp/redlinerepro/shaper-r2-ReproTest.php` are dated 2026-11-30, from PR #144's run, and are unrelated.
   - I wrote none. The three findings are a version value and two lists in the docs. Git, the code and the #146 measurements settle them, and the gate runs every test the change touches.
4. **Product context?** `agent-os/product/mission.md`:
   - Line 17, "Honest about its reach": R2-2 and R2-3 are lists that say less than the code does.
   - Line 15: the shaper "fixes what a careful author would fix without asking". All three are decided under it.
5. **Standards?** These apply (`standards.md`):
   - `process/release`, lines 5, 6 and 9;
   - `process/docs-gate`, lines 5, 16 and 22;
   - `process/standards-retrospective`, lines 10 and 11;
   - `scripts/bash-conventions`, lines 11 and 44;
   - `prompts/attribution`.
6. **R2-1: may the pull request keep 0.5.3?** No. `agent-os/standards/process/release.md` line 9 answers it:

   > A version can be installed from the moment it merges, tag or no tag: an install that updated from that merge stays on those files while later PRs keep the version string, since `claude plugin update` finds nothing to move to, so being untagged is no reason for a PR to keep a merged version (#83, R2-1)

   `main` carried 0.5.3 for 69 minutes:
   - `git show 538f5e4:.claude-plugin/plugin.json` reads `0.5.3` (merge of #155, 07:39).
   - `git show d9eb5e2:.claude-plugin/plugin.json` reads `0.5.2` (merge of #156, 08:48).
   - `git log -p origin/main -- .claude-plugin/plugin.json` shows the two moves.
   - `git diff --stat 538f5e4 37b1d3d` prints nothing, so #155 merged exactly this branch's start.
   - `git diff --stat 538f5e4 HEAD -- scripts/ workflows/ .claude-plugin/` shows `scripts/redline-gh.sh` 55 lines in and 14 out: round 1's fixes, R1-1 to R1-5, which #155's build lacks.

   Round 1's answer 12 kept 0.5.3 because "the pull request bumped it once". It checked against the version `main` held then, 0.5.2, and never met #155's merge. The code disagrees with the standard, and that disagreement is the finding to fix (rule 4).

   The #146 spec does not set the number. Its decision 8 (its `shape.md` line 29) is "**A patch bump in all three places.**", and 0.5.4 is still a patch. So the fix keeps the spec's decision.
7. **R2-1: what does the bump do to this run?** It ends the run at its next relaunch, as the product means it to on its own repository.
   - This run loads the checkout in place. Its marker in `.claude/redline.local.json` records `pluginRoot` as the repository and `launch.version` as `0.5.3`, with the dial `guided`.
   - `run check` and `run drift` compare `--plugin`'s manifest with `args.launch.version` (`scripts/redline-prefs.sh`, `version_line`, 237-253), and refuse when the two differ.
   - So after Task 2's commit, the next relaunch of this run is refused: a round 3 ask or deferral under `guided`, or a resume after an error.
   - The run goes on to round 3 without a relaunch, since the workflow reads its version at startup only (`workflows/redline-loop.js` 20-24 and 40-74).

   `docs/running.md`, "Hand-off and relaunch" (170), says so:

   > On the plugin's own repository loaded in place, a round whose commits change the version in `plugin.json` ends the run at its next relaunch

   #137's round 1 declined to change that, as behaviour that pull request made on purpose (`agent-os/specs/2026-11-27-0922-137-review-round-1/shape.md`, R1-1, lines 33-46). Nothing on GitHub is lost: a fresh launch starts after the last posted round, and its first round carries the open findings forward (`docs/running.md` 161). A fresh launch in the same session is refused too, so the session is reopened with the checkout loaded in place first (`docs/running.md` 170, #137, R1-7).

   So the consequence is documented product behaviour, not one of rule 1's cases. Leaving the bump to a person after the run would leave the pull request on a merged version, which is how round 1 kept it. The consequence is named in R2-1's recommendation and under For the person, so the person can overrule the fix in its thread.
8. **R2-1: which `0.5.3` mentions change?** Only the three version strings. Every other mention names 0.5.3 as the first version that writes the marker, which stays true:
   - `README.md` 137;
   - `docs/running.md` 286 and 303;
   - `docs/scripts.md` 64 and 256, and `scripts/redline-gh.sh` 54 and 246, which it quotes;
   - `docs/upgrading.md` 88, 90, 92, 94 and 96;
   - `tests/gh-test.sh` 1459, 1464 and 1471;
   - `tests/loop-test.mjs` 5168 and 5178 (the second pins five strings of the upgrade section).

   #155's build wrote the marker: its `scripts/redline-gh.sh` is `6ba83be`'s, which holds the library. So did this branch's checkout, loaded in place at 0.5.3, for #157's own round 1 and round 2 reviews (`post-review` marks a review through `mark("review")`). Renamed to 0.5.4, "a post from a release before 0.5.4 has no such line" would be false for those posts.

   What does change: the readers the upgrade section describes as 0.5.3's are 0.5.4's, with round 1's fixes, which #155's 0.5.3 lacks. Task 2 adds one paragraph to the section to say so. `git grep -n -F "0.5.4"` over the plugin, the docs, the tests and the standards finds nothing today.
9. **R2-2: what does the code take as a reply posted as a PR comment, with no marker?** Its first two lines.
   - `opening("comment")` (`scripts/redline-gh.sh` 324-325) gives `body-reply` when line 1 is a finding's marker, line 2 opens with that finding's header, and line 3 is empty or the reply's marker.
   - `pass_in_comment` (369-373) then reads the pass off line 4.
   - `prior-findings` (912) takes an issue comment as a body finding's reply by its line-1 marker and line-2 header alone.

   `docs/running.md` 306 lists the form: "a reply posted as a PR comment: its finding's marker on line 1 and its header on line 2, as before". The script's header lists it for `prior-findings` (107-110) and `last-human-review` (164-166). The README's list and the standard's list do not.
10. **R2-3: what does 0.5.2's `pr-comments` print?** gh's own text. `git show origin/main:scripts/redline-gh.sh`, lines 566-570, runs `gh pr view "$1" --comments` with nothing after it.
    - This pull request measured its own printer, which prints `.body` with only the kind's marker taken off, as byte-identical to gh's text on 46 pull requests (`scripts/redline-gh.sh` 761-762). Their replies posted as PR comments open with a finding's marker, `<!-- redline:R… -->`, which the printer leaves in. So gh's text prints an HTML comment line of a body as it was posted.
    - 0.5.2's agents read it (`git show origin/main:agents/<file>`):
      - its reviewer, for review bodies and issue comments (`redline-reviewer.md`, line 19);
      - its GitHub agent, for a reply's second line in its duplicate check (`redline-github.md`, line 23);
      - its shaper, which may run it to confirm an issue (`redline-shaper.md`, line 19).
    - The #146 spec's two-version run did not run 0.5.2's `pr-comments`: its readers were `has-review`, `last-round`, `prior-findings`, `last-human-review`, `human-review` and `review-comments` (its `shape.md`, "Two versions, as built", line 291).
11. **Has any of this been raised before?**
    - `redline-gh.sh issues-search` for `0.5.3`, `version merged`, `pr-comments` and `Known limits whole lines` finds no open issue covering any finding. #147 (the GitHub agent's duplicate checks) and #27 (the plugin checks its own version at launch) cover neither.
    - `redline-gh.sh pr-comments 157` holds round 1's and this round's reviews and nothing else on the version or these lists.
    - Round 1's folder (`agent-os/specs/2026-12-03-0856-157-review-round-1/shape.md`) answers the version (answer 12), as above, and dispositions neither list.
12. **Version?** It moves to `0.5.4` in the three places (R2-1, Task 2). No template, allow entry or unattended-section body changes, so it stays a patch (gate step 11).
13. **The PR description?** It is the person's: this repository has no standard that has a round redraft it as `pr-body.md` (the unattended section names none), and round 1 wrote none. Its lines on the version are under For the person.

Decided by: redline

## Decisions

### R2-1: the version moves to 0.5.4, past the 0.5.3 #155 merged (fix)

**Confirmed by git** (Unattended answer 6). An install from #155's merge holds `0.5.3`, and after this pull request merges, `claude plugin update` finds nothing to move it to (`process/release.md` line 9).

**What it costs as built.** Such an install keeps #155's `scripts/redline-gh.sh`, without round 1's fixes, until a later version:
- a human review summary for a bot's review is posted with no marker and not counted (R1-1);
- an older review of a round after one that changed no code is not Redline's (R1-2);
- `defer` misses an older issue for a finding with no file (R1-3);
- six subcommands can leave a temp file behind on an interrupt (R1-4);
- `pr-comments` prints a review not yet submitted (R1-5).

A run launched from #155's build is also not refused when it is relaunched under this one, since the #135 check compares the version string (`process/release.md` line 6).

**Proportionality.**
- Likelihood: low. It takes an install that updated, by hand or by auto-update, inside the 69 minutes and has not updated since. Auto-update is off by default for this marketplace (`process/release.md` line 9). This machine's plugin cache holds eight versions, 0.2.0 to 0.5.2, and no `0.5.3` (`~/.claude/plugins/cache/redline/redline/`). Other machines cannot be checked from here.
- Impact: silent. The install reads and posts as #155's build, with nothing to say it is behind.
- Cost: three one-line version edits in files the pull request already changed, one paragraph in `docs/upgrading.md`, no test change. The tests read the version off its source: the setup test's last cases (`tests/setup-test.sh` 1203-1211) and the loop test's `RUNNING_VERSION` (`tests/loop-test.mjs` 407, the check at 3197).
- The run's cost: its next relaunch is refused (Unattended answer 7).

In proportion.

**Instance or class: one-place.** The cause lives in the manifest's version: it is the one value an install is moved on and the relaunch check compares. The marketplace entry and `REDLINE_VERSION` carry the same string by rule (`process/release.md` line 6), and the setup test holds the three equal. So moving it with its two copies closes every way the reused `0.5.3` is read.

Nothing else reads the number. The other `0.5.3` mentions name the first version that writes the marker, which stays true (Unattended answer 8).

**The change** (Task 2):
- `0.5.4` in `.claude-plugin/plugin.json` line 4, `.claude-plugin/marketplace.json` line 11 and `REDLINE_VERSION` at `workflows/redline-loop.js` line 24.
- One paragraph in `docs/upgrading.md`, "Two Redline versions on one pull request (0.5.3, #146)". It says what 0.5.3 was, that the readers the section describes are 0.5.4's, and that an install that took 0.5.3 moves at its next update.

**Round 1's answer 12 is superseded.** Round 1's folder is not edited: it is that round's record.

Decided by: redline

### R2-2: the reply posted as a PR comment joins the whole lines in Known limits and the bash standard (fix)

**Confirmed by reading the code and the lists** (Unattended answer 9). The form is accepted with no marker. `docs/running.md` and the header list it; the README's Known limits item and `scripts/bash-conventions.md` line 44 do not. The README is the list the handoff links.

So a teammate reading Known limits is told only four forms can be copied. Their PR comment that opens `<!-- redline:H1-2 -->`, `**H1-2** · …`, an empty line and `Redline human review 5: …` is counted by `last-human-review` as pass 5.

**Instance or class: sweep.** The cause is a list kept in several places: the whole lines that tell a post with no marker. Every place that states the list was found by searching, with these runs:
- `git grep -n "whole lines" -- README.md docs skills agents scripts agent-os/standards agent-os/product CONTRIBUTING.md`;
- `git grep -n -F "a summary's opening"` (outside the spec folders).

Each hit was read for the PR comment reply's form.

#### Sweep for R2-2: every place that states the whole lines

| Member | Names the reply posted as a PR comment | As planned |
|---|---|---|
| `README.md`, Known limits, "A post with no marker that holds Redline's whole lines" (137) | no | fixed |
| `agent-os/standards/scripts/bash-conventions.md` line 44 | no | fixed |
| `docs/running.md`, "A post with no marker" (303-308) | yes, line 306 | holds |
| `docs/upgrading.md`, "0.5.3 on what an older release posted" (94) and its closing paragraph (103) | links `docs/running.md`, lists none | holds |
| `scripts/redline-gh.sh` header, `prior-findings` (107-110) and `last-human-review` (164-166), quoted verbatim in `docs/scripts.md` | yes | holds |
| `README.md`, Known limits, "A reply or a comment posted by hand without the script" (140) | "the whole lines above": 137's list | holds |

**The wording.** The new item follows `docs/running.md`'s order: review, reply in a thread, reply posted as a PR comment, summary, issue. It reads "the finding's marker and header that open a reply posted as a PR comment", so "marker" is not read as the kind's hidden line.

**The standard's line moves with the README.** `process/standards-retrospective.md` line 11: a sentence that states what the code does changes in the commit of the change that corrects it, not in the retrospective's.

**No test.** `tests/loop-test.mjs` pins the Known limits item by its opening, "A post with no marker that holds Redline's whole lines** is read as Redline's, whoever wrote it and whenever.", which stays.

Decided by: redline

### R2-3: the upgrade paragraph names what 0.5.2's `pr-comments` shows (fix)

**Confirmed by reading the code and the measurement** (Unattended answer 10). A 0.5.2 run on a pull request 0.5.3 has posted to shows its agents, through `pr-comments`:
- `<!-- redline:review -->` on line 2 of each Redline review;
- `<!-- redline:handoff -->`, `<!-- redline:cap -->` and `<!-- redline:summary -->` on line 2 of those comments;
- `<!-- redline:reply -->` on line 3 of each reply posted as a PR comment.

The paragraph says one thing differs, and names only the thread reply. `process/docs-gate.md` line 22 asks that direction to name "every form the new release posts that the older reader cannot read".

**Instance or class: one-place.** The cause lives in the paragraph: it is the one place that says what 0.5.2 shows of a 0.5.3 post. Its list was built from the readers the #146 two-version run ran, which left out `pr-comments`. With `pr-comments` named, it names every 0.5.2 read that prints a posted body to an agent. 0.5.2's reads, from its header (`git show origin/main:scripts/redline-gh.sh`, lines 9-200):

- **Print a posted body:**
  - `prior-findings`: its `reply` text is named in the paragraph; its `body` is a root inline comment, which carries no marker.
  - `review-comments`: named.
  - `human-review`: prints a teammate's posts only. 0.5.2 leaves Redline's out by their opening, which 0.5.3 keeps, and the #146 run read it identical on 0.5.3's posts for four selectors.
  - `pr-comments`: not named. This task closes it.
- **Print no posted body:**
  - `has-review`, `last-round`, `last-human-review`: an exit code or a number; the paragraph's first sentence names them.
  - `threads`: `comments: [{id, user}]`.
  - `issues-search`: gh's list of open issues.
  - `pr`: the pull request's facts.
  - `defer`: the issue it found or opened, by number.
  - `diff`, `files`, `login`, `place`: no post is read.

**The wording keeps the loop test's pins.** `tests/loop-test.mjs` 5178 asks the section for "print for a 0.5.3 post what they print for 0.5.2's own" and "handed on with the marker as its second line". The first sentence is not touched, and the second phrase stays in the reworded sentence.

**What is stated.** That gh's text prints a body's HTML comment lines as posted is the #146 measurement, not an inference from gh's documentation. The paragraph says which agents read `pr-comments` and what they see, and nothing about what they do with it, which was not measured.

Decided by: redline

### Standards retrospective

Proposed below, under "Standards retrospective (proposed)". The standards approver approves the list and the implementer applies it in its own commit.

## Declined

None.

## Deferred

None.

## For the person (not a task)

- **This run's next relaunch is refused after Task 2's commit** (Unattended answer 7).
  - Round 3 runs without one. A round 3 ask or deferral under `guided`, or an error, stops the run, and the relaunch is refused with the line naming 0.5.3 and 0.5.4.
  - To go on, reopen the session with the checkout loaded in place (`claude --plugin-dir <checkout> --resume <session id>`), then start fresh. A fresh launch starts after the last posted round and carries the open findings forward.
  - To keep the run going instead, overrule R2-1 in its thread and make the bump by hand after the run.
- **The PR description** still names 0.5.3 as this pull request's version:
  - "The plugin goes from 0.5.2 to 0.5.3, a patch" becomes "The plugin goes from 0.5.2 to 0.5.4, a patch: 0.5.3 was #155's build, merged and reverted by #156, so this pull request bumps past it (#157, R2-1)".
  - "Two versions on one pull request" can say the same of 0.5.3 and 0.5.4 as Task 2's paragraph does.
- **At tag time**, `CHANGELOG.md` gets a `0.5.4` heading. #155, #156 and #157 go under it (process/release, line 8), with a line saying 0.5.3 was merged and reverted and never tagged, as the 0.5.1 entry says of template v6.
- **Round 1's answer 12** ("It stays `0.5.3`") is superseded by R2-1. Round 1's folder is that round's record and is not edited.

## Context

- **Visuals:** None.
- **References:** see `references.md`.
- **Product alignment:** `agent-os/product/mission.md`, "Honest about its reach" (line 17): the README, the bash standard and the upgrade guide say what the code reads and what an older release shows, in full. No conflict, no mission edit.

## Standards Applied

- `process/release`:
  - line 9 answers R2-1;
  - line 6 holds the three version strings equal and names the relaunch check;
  - line 5: a patch.
- `process/docs-gate`:
  - line 5: a Docs entry for each touched plugin file, Task 2's three;
  - line 16: `docs/` and the README need no entry of their own;
  - line 22: the upgrade section's other direction names every form, R2-3.
- `process/standards-retrospective`:
  - line 10: a clause added to a standards line is read back whole;
  - line 11: R2-2's standards sentence moves with its change.
- `scripts/bash-conventions`:
  - line 44: the list R2-2 completes;
  - line 11: every description of a list is found by searching, R2-2's sweep.
- `prompts/attribution`: no model or vendor name in the spec, the docs or the drafts.

## Standards retrospective (proposed)

Gate step 12, from the list: the three decisions above, every deviation the build records, and every check that goes red and is fixed by learning something. R2-2's sentence in `scripts/bash-conventions.md` line 44 moves with the README in Task 3, not here (`process/standards-retrospective.md` line 11).

Already in a standard:
- R2-1's answer: `process/release.md` line 9. Its cost to a self-hosted run: `process/release.md` line 6, and `docs/running.md` "Hand-off and relaunch".
- R2-3's rule: `process/docs-gate.md` line 22, applied late.
- R2-2's search: `scripts/bash-conventions.md` line 11 asks for one when a subcommand's selection changes, not when a list is first written.

Missing, proposed (each read back whole once applied):

1. `agent-os/standards/process/release.md` line 9, appended at its end, after `(#83, R2-1)`:

   ```
   ; and a version counts as merged however briefly `main` held it, so a pull request's version is checked against every version `main` has carried (`git log -p origin/main -- .claude-plugin/plugin.json`), not only the one it holds now: #155 merged 0.5.3 and #156 reverted it 69 minutes later, and #157, which lands #155's change again, kept 0.5.3 through its first review round because it was checked against `main`'s 0.5.2, until #157, R2-1
   ```

2. `agent-os/standards/process/docs-gate.md` line 22, appended at its end, after `until #144, R4-1`:

   ```
   ; and the forms in that other direction are found by running every read of the older release that prints a posted body to an agent, one that passes the tool's own text through included, not only the readers the new release changed: the #146 section named the reply text `prior-findings` and `review-comments` hand on and left out 0.5.2's `pr-comments`, gh's own text, which shows its reviewer, shaper and GitHub agent the marker 0.5.3 writes on a review, the handoff, the cap-hit comment, a summary and a reply posted as a PR comment, until #157, R2-3
   ```

3. `agent-os/standards/process/docs-gate.md`, a new last line:

   ```
   - A list a reader meets in more than one place (the whole lines that tell a post with no marker: README Known limits, `docs/running.md` and `scripts/bash-conventions.md`) is checked item by item against the code that decides it whenever any copy is written, not only when the code changes: the README and the standard left out a reply posted as a PR comment, which `opening("comment")` and `prior-findings` still take by its finding's marker and header and `docs/running.md` listed, until #157, R2-2
   ```
