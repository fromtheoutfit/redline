# PR #157 review round 3: say what the reply's marker does to a link across its first line break, and name the two kinds an opening alone still proves — Shaping Notes

Shaped by Redline in unattended mode, for review round 3 of PR #157 (issue #146), from the round's two findings (`redline/round-3-review.json`, `redline/round-3-findings.json`). Line numbers are at `7523c4c`, the head of the branch. This is the final nit round: both findings are nits, and the plan covers them alone.

## Scope

The round's two findings, nothing more. Each is a sentence in docs this pull request wrote before round 1 that says less than the code does, and each comes from the coverage pass.

- **R3-1** (nit, low, confirmed): README Known limits (141) and `docs/running.md`, "The marker" (301), say the reply's marker costs a paragraph break under the first line of a reply whose free text runs on. They do not say what that break does to a link, bold, italics or strikethrough that opens on the first line and closes on a later one: it no longer pairs.
- **R3-2** (nit, low, confirmed): `docs/running.md`, "What each reader takes" (292), says a teammate's comment that opens with the workflow's own words is theirs and that `last-human-review` counts no pass from it. A teammate's comment that opens with a summary's opening is counted.

## Unattended answers

Every question Steps 1 to 5 would put to a person, answered from the findings and the code, with the evidence opened for each.

1. **What is being built?** Two docs fixes, each pinned by a loop-test statement check. No call for the person.
   - R3-1: the README item and the `docs/running.md` sentence name what the paragraph break does to a link or emphasis across it, as expected and traced.
   - R3-2: `docs/running.md` and `docs/upgrading.md` name the two kinds whose whole lines are an opening alone.

   Evidence: the findings JSON in the invoking prompt and `redline/round-3-findings.json`. No finding carries `sameClassAs`, `knownAs`, `carriedFrom` or an ask rule, and the invoking prompt lists no repository ask rule.
2. **Visuals?** None.
3. **Reference implementations?** The files each finding names, their callers and their tests (`references.md`).
   - **The reviewer's reproduction.** `/tmp/redlinerepro/reviewer-r3-ReproTest.php` is dated 2026-11-30, from PR #144's run, and is unrelated. For this round the reviewer left `/tmp/redlinerepro/reviewer-r3-tail.jq`, R3-1's reply body piped to `mark("reply")`.
   - **My measurements.** Four jq files, `/tmp/redlinerepro/shaper-r3-pass.jq`, `shaper-r3-reply.jq`, `shaper-r3-sweep.jq` and `shaper-r3-issue.jq`. Each runs on the script's own library, read from the script and never copied: `sed -n '310,381p' scripts/redline-gh.sh | cat - <file> | jq -n -c -f /dev/stdin`. Lines 310 to 381 are the body of the `MARKS` heredoc: line 309 opens it and line 382 closes it, both printed and checked first.
   - A fifth, `/tmp/redlinerepro/shaper-r3-answered.jq`, runs `human-review`'s answered-body capture as the script spells it.
   - A fake `gh` was not used: the guard refuses a `PATH=` prefix for every role.
   - This repository has no Pest, so there is no scratch Pest test.
4. **Product context?** `agent-os/product/mission.md`:
   - Line 17, "Honest about its reach": both findings are sentences that say less than the code does.
   - Line 15: the shaper "fixes what a careful author would fix without asking". Both are decided under it.
5. **Standards?** These apply (`standards.md`):
   - `process/docs-gate`, lines 16, 17, 18 and 23;
   - `testing/tests`, lines 17 and 36;
   - `process/standards-retrospective`, lines 7, 10 and 12;
   - `scripts/bash-conventions`, line 44;
   - `prompts/attribution`.
6. **R3-1: should the workflow lay a reply out so nothing spans the marker?** This was the reviewer's second option. No: the #146 spec answers it.
   - **Decision 13** (its `shape.md` line 43): "**(b) Placement: one rule, no scan.** The marker sits directly under the workflow's opening line: line 2 of a review, a reply in a thread, …". Line 44 adds: "The person chose line 2 for a reply in a thread "for one rule and no scan in the reader"". Line 45 adds that "the one layout change is listed under Behaviour that changes on purpose".
   - **Its scope** (line 14): "The workflow changes by its version constant alone. No template, agent file, guard or hook changes (decision 8)."
   - **The PR description:** "The workflow changes by its version constant alone, so no prompt changes". Under Behaviour that changes on purpose: "A reply whose free text runs on to a second line shows a paragraph break under its first line, since the marker sits between the two."
   - **The #146 renders** opened "a link, emphasis" on line 1 above the marker on line 2, and recorded only that the marker stays hidden (its `shape.md`, "Which constructs show or quote a marker", line 251).

   So the layout is the person's choice. Laying the free text out apart would change `postedSentence`, every reply of several lines and the prompts that carry them, and the spec ruled that out. What is left is that the docs name only part of that layout's cost. The docs disagree with what the code does, and that disagreement is the finding to fix (rule 4).
7. **R3-1: can a role in this run render the cost?** No.
   - The implementer's row in the guard table has no `gh` (`scripts/redline-guard.sh` 116-123: `implementer | read tests build checks git-add git-commit`).
   - The shaper runs no `gh` (rule 2).

   So both sentences state it as expected, with "(traced from CommonMark; not rendered; #157, R3-1)". `process/docs-gate.md` line 18 asks for exactly that, and Known limits already does it for #144, R3-1 and R3-4 (`README.md` 123). A render is under For the person.

   What is traced:
   - The marker line is an HTML block that opens with `<!--`, a kind that can interrupt a paragraph and ends on the line that holds `-->`. So the line above it and the line below it are two paragraphs. The #146 renders measured that split (its `shape.md` line 241: "`…applied upstream,<br>in the scope…` becomes two paragraphs").
   - A link and emphasis are inline content, which pairs inside one paragraph only.
8. **R3-2: which readers count a teammate's text that holds only an opening?** Measured on the library, under Decisions, R3-2. Every reader holds against an opening alone, except for the two kinds whose whole lines are an opening:
   - the summary's, read by `last-human-review`;
   - the reply posted as a PR comment's, read by `prior-findings`, by `last-human-review` and by `human-review`'s answered-body read.
9. **R3-2: is the code to change, so that a comment with the summary's opening is not counted?** No: the #146 spec decided that it counts. Decision 11 (its `shape.md` line 35): "**(a) Whole lines, no end date.** A post with no marker counts as Redline's when it holds the workflow's whole lines, whenever it was made". Its "Whole lines" list (line 98) gives the summary's as "line 1 opens `Redline human review N · review by @login: `", and the reply posted as a PR comment's as "lines 1 and 2 as today" (line 97). The code does what was decided; the sentence at 292 is the finding.
10. **Has either been raised before?**
    - `scripts/redline-gh.sh issues-search` for `paragraph break`, `last-human-review`, `marker reply link`, `summary opening`, `whole lines` and `human review pass number` finds no open issue covering either. The hits, #152, #50 and #149, are about the summary's layout, the guard and the block scan.
    - `scripts/redline-gh.sh pr-comments 157` holds this round's review and nothing earlier on either sentence.
    - Round 1's and round 2's folders disposition neither. Round 2's R2-2 completed the whole-line list in the README and the bash standard, and did not touch the sentence at 292.
11. **Version?** It stays `0.5.4`. R2-1 bumped it once in this pull request (`process/release.md` line 5: every PR bumps it). Nothing under `.claude-plugin/`, `templates/` or an allow entry changes (gate step 11).
12. **The PR description?** It is the person's. Its two lines that these fixes make incomplete are under For the person.
13. **Is the final nit round's plan the nits only?** Yes: Tasks 2 and 3, one per finding, then the gate.

Decided by: redline

## Decisions

### R3-1: name what the marker's paragraph break does to a link or emphasis across a reply's first line break (fix)

**Confirmed by running the library** (Unattended answer 3). `mark("reply")` puts `<!-- redline:reply -->` at index 1. That is between line 1 and line 2 of every reply in a thread whose free text runs on, and nowhere else would a paragraph split.

How the line comes to hold free text (`workflows/redline-loop.js`):
- `replyBody` (2224) composes `[pass.title + ': ', parts(), owner]` through `postedSentence`.
- `postedSentence` (2017) puts a free text of several lines on the workflow's line through `postedBlock(text, { inline: true })`.
- `inert` (1632) and `escaped` (1616-1618) write `&`, `<`, an `@` before a letter or a digit, and backticks as references. So `[`, `](`, `*`, `_` and `~` stay live.
- A code span never crosses lines: `postedBlock` (1849-1850) keeps a span only when every line of the paragraph pairs its own backticks.

| Body | Built by | Line 1 | The marker | Split |
|---|---|---|---|---|
| A round's reply, free text of several lines (the reviewer's decline) | `replyBody` | `Redline round 1: declined: the filter lives in [the` | line 2, above `query scope](https://example.com/x) and **not in` | yes |
| A decline of one line | `replyBody` | the whole reply | line 2, the last | no |
| A carried-forward reply whose reason runs on | `carriedReplies`, `priorReplyEntry` (2129-2148) | `Redline round 2: carried forward as R2-1; declined: see _the` | line 2, above `scope_ there.` | yes |
| A human pass's single reply whose why runs on | `replyBody` | `Redline human review 2: no change requested. ~~this is` | line 2, above `fine~~ as is.` | yes |
| A human pass's merged reply | `mergeThreadReplies` (2154-2186) | `Redline human review 2:` | line 2, above the empty line | no |
| A review | `reviewBody` (1462) | `Redline round 3` | line 2, above the empty line | no |
| The handoff | `handoffComment` (5852) | `Redline handoff` | line 2, above the empty line | no |
| The cap-hit comment | `capComment` (6116) | `Redline stopped at the round cap` | line 2, above the empty line | no |
| A human review summary | `humanSummary` (6050-6114) | the whole summary, one line | line 2, the last | no |
| A reply posted as a PR comment | `replyEntry` (2122), `priorReplyEntry` (2138) | the finding's marker | line 3, in place of the empty line; the reply, from line 4, stays one paragraph | no |
| A filed issue | `defer` | the marker | line 1, above the draft; a link across the draft's first two lines stays in one paragraph | no |

**Proportionality.** It is a nit, and the conditions are narrow:
- the free text of a reply must run over several lines;
- its first line break must fall inside a link or emphasis.

No real reply has free text of several lines: the PR description says none of the 440 real replies has that shape. What fires is a sentence of a reply shown with its marks as typed. The cost is two sentences in files this pull request wrote and one statement check in `tests/loop-test.mjs`, which it also changed. No code changes.

**Instance or class: sweep.** The cause is a statement of the marker's layout cost, kept in two places that say the same thing: README Known limits and `docs/running.md`. The class is every statement the docs make of what the marker does to a body's layout. Each was measured against the library's placement in every kind of body (the table above).

Every place that states it was found by searching: `git grep -n -i -e "paragraph break" -e "runs on to a second line" -e "one layout change" -e "layout changes" -- README.md docs scripts skills agents agent-os/standards agent-os/product CONTRIBUTING.md templates workflows tests`. It printed:
- `README.md` 141;
- `docs/running.md` 301;
- the two tests that pin them, which this task keeps green: `tests/gh-test.sh` 1228, the writer's placement, and `tests/loop-test.mjs` 5176, the `docs/running.md` sentence by its words.

#### Sweep for R3-1: every statement of what the marker does to a body's layout

| Member | Its claim | Measured by | Found |
|---|---|---|---|
| `README.md`, Known limits, "A reply whose free text runs on to a second line" (141) | a paragraph break under the first line | `mark("reply")` on the three replies that run on: a link, emphasis or strikethrough opened on line 1 closes below the marker | fixed (Task 2) |
| `docs/running.md`, "The marker", "One layout changes" (301) | the same | the same | fixed (Task 2) |
| The same sentence's "One layout changes", for a human pass's merged reply | no layout change | marker above the empty line | holds |
| The same, for a review, the handoff and the cap-hit comment | no layout change | marker above the empty line | holds |
| The same, for a human review summary | no layout change | one line; marker after it | holds |
| The same, for a reply posted as a PR comment | no layout change | marker in place of the empty line | holds |
| The same, for a filed issue | no layout change | marker on line 1, above the draft (the #146 renders: line 1 always hidden) | holds |

**The change** (Task 2):
- Each sentence gains what the break does to a link or emphasis across it, stated as expected and traced.
- A new loop-test check pins the phrase in both documents.
- The existing pins keep their words: `tests/loop-test.mjs` 5173 (the README item's opening) and 5176 (the `docs/running.md` sentence).

**Not taken:** laying a reply's free text out in a paragraph of its own (Unattended answer 6).

Decided by: redline

### R3-2: name the two kinds whose whole lines are an opening alone, where the docs say an opening proves nothing (fix)

**Confirmed by running the library** (Unattended answer 3).

`pass_in_comment` (`scripts/redline-gh.sh` 369-373) reads a pass off `opening("comment")`. `opening("comment")` gives `summary` for any first line matching `^Redline human review [0-9]+ · review by @[^ ]*: ` (323), and the marker is not read. So for the summary, the whole-line test is its opening. The same holds for a reply posted as a PR comment:
- `opening("comment")` gives `body-reply` for its finding's marker, its header and an empty third line (324-325);
- `prior-findings` takes an issue comment for a body finding's reply by its marker and header alone (912);
- `human-review` takes a review's body as answered by an H finding's marker and its header naming the review (962).

#### What each reader makes of a teammate's text (measured)

| Reader | A teammate's text | Result | Opening alone counts? |
|---|---|---|---|
| `last-human-review` | PR comment `Redline human review 3 · review by @sam: two things I'd change before merge` | 3 (`marked` null) | yes: the summary's whole lines |
| `last-human-review` | PR comment `Redline human review 4 missed this line.` (the #146 shape) | null | no |
| `last-human-review` | PR comment opening `<!-- redline:H2-1 -->`, `**H2-1** · …`, an empty line, `Redline human review 9: …` | 9 | yes: a reply posted as a PR comment's whole lines |
| `prior-findings` | PR comment opening `<!-- redline:R1-3 -->`, R1-3's header, an empty line | taken as R1-3's reply | yes: the same |
| `prior-findings` | reply in a thread `Redline round 1: this is not handled upstream, please fix it.` | not taken | no |
| `prior-findings` | reply in a thread that also holds `· decided by: ` | taken | whole lines, more than an opening |
| `has-review`, `last-round` | review `Redline round 2 flagged the wrong line, …` | not Redline's | no |
| `has-review`, `last-round` | review `Redline round 2`, an empty line, `Reviewed the whole pull request. …` | Redline's | whole lines, more than an opening |
| `human-review` | inline comment with the summary's opening | kept | no |
| `human-review` | reply `Redline human review 3: rename this`, no owner | kept | no |
| `human-review`, answered bodies | PR comment opening `<!-- redline:H1-2 -->`, then `**H1-2** · from review 5 by @sam` | review 5's body answered | yes: a reply posted as a PR comment's whole lines |
| `defer` | issue ending with the draft's last line, no items | not Redline's | no |
| `defer` | the same with the Why and Proposed fix items | Redline's | whole lines, more than an ending |

`git show origin/main:scripts/redline-gh.sh` (783-791 and 59) shows 0.5.2 read both forms the same way. Its `last-human-review` greps `^Redline human review [0-9]+` on a comment's first line, or its fourth behind a marker. Its `prior-findings` took the PR comment reply by its marker and header. So both read as they did before 0.5.3.

**Proportionality.** It is a nit.
- A teammate would have to type a summary's whole opening, the login and its colon included, or a hidden marker line with a finding's header.
- Then `last-human-review` prints that pass, and the next human review pass numbers itself one past it.
- The cost is two sentences in files this pull request wrote, and one statement check.

**Instance or class: sweep.** The cause is a rule stated without its exception: "a teammate's text that opens with the workflow's own words is theirs". It is stated in several places. The class is every place that states it.

Each place was found by searching: `git grep -n -i -e "is theirs" -e "counts no pass" -e "no longer read as Redline" -e "opens with Redline's words" -e "opens with the workflow's own words" -e "opens or ends with" -e "is not Redline's" -- README.md docs scripts skills agents agent-os/standards agent-os/product CONTRIBUTING.md templates workflows`. The `last-human-review` and `prior-findings` lines of "What each reader takes" and "A post with no marker" were added by reading those sections whole.

Each place was then measured by running the readers it names on the texts above.

#### Sweep for R3-2: every statement that a teammate's opening proves nothing

| Member | Its claim | Measured by | Found |
|---|---|---|---|
| `docs/running.md`, "What each reader takes", the paragraph on whose a post is (292) | a teammate's comment or reply that opens with the workflow's words is theirs; `prior-findings` does not take it, `last-human-review` counts no pass from it | the summary's opening: pass 3; a reply posted as a PR comment's opening: taken by `prior-findings`, pass 9, a review body answered | fixed (Task 3) |
| `docs/upgrading.md`, "Two Redline versions on one pull request (0.5.3, #146)", the first item under "What reads differently is meant to" (98) | "A review, comment, reply or issue that only opens or ends with Redline's words is not Redline's" | the same runs: both kinds are only an opening, and still read as Redline's | fixed (Task 3) |
| `README.md`, Known limits, "A post with no marker that holds Redline's whole lines" (137) | "a teammate's text that opens with Redline's words is theirs", then the whole lines, naming "the finding's marker and header that open a reply posted as a PR comment" and "a summary's opening", and "a text that copies those whole lines still counts" | the same runs | holds |
| `docs/running.md`, "What each reader takes", `last-human-review` (286) | the first line "of the summary", and the fourth of a reply posted as an issue comment; no claim that either is marked | the same runs | holds |
| `docs/running.md`, "A post with no marker" (303-308) | lists the summary's opening and the reply posted as a PR comment's first two lines | the same runs | holds |
| `scripts/redline-gh.sh` header, `prior-findings` (102-110), quoted verbatim in `docs/scripts.md` | a thread reply that opens with the words is not one without the marker or the owner; a PR comment is taken by its opening marker and header | thread reply with the colon only: not taken; with the owner: taken; PR comment: taken | holds |
| `scripts/redline-gh.sh` header, `human-review` (125-157), quoted in `docs/scripts.md` (154) | a Redline reply is the marker or the owner; "a teammate's review, comment or reply that opens with Redline's words is theirs, and is kept"; an answered body is an issue comment opening with an H marker and its header | the summary's opening and a reply with no owner: kept; the H marker and header: review 5's body answered | holds |
| `scripts/redline-gh.sh` header, `last-human-review` (158-167), quoted in `docs/scripts.md` (176) | the summary is read by its opening; "a comment that only opens with the words" is free text | the summary's opening: 3; `Redline human review 4 missed this line.`: null | holds |
| `agent-os/standards/scripts/bash-conventions.md` line 44 | a post with no marker counts only by the whole lines, naming both | the same runs | holds |

**The change** (Task 3):
- `docs/running.md` 292 and `docs/upgrading.md` 98 each gain one sentence that names the two kinds, so the claim the item makes stays true.
- A new loop-test check pins the phrase in both documents.
- The existing pins keep their words:
  - `tests/loop-test.mjs` 5175 asks for "A reader tells whose a post is by a marker, never by who posted it or by how it opens (#146)";
  - 5178 asks for "is not Redline's. Before 0.5.3 such a review counted as a posted round". The new sentence follows that item's last sentence.

**`docs/upgrading.md` 98 is fixed with 292.** Read alone, "only opens or ends with Redline's words" takes in a comment that opens with a summary's opening, since that opening is all its whole lines are. The paragraph above it, "A post with no marker is Redline's when it holds the workflow's whole lines" (96), does not say which kinds are an opening alone. So the item states the exception itself.

Decided by: redline

### Standards retrospective

Proposed below, under "Standards retrospective (proposed)". The standards approver approves the list and the implementer applies it in its own commit.

### As built: the last green run is recorded by its summary

The gate's JSON keeps no output for a check that exits 0, and the plan runs the harnesses only through `checks.sh`, so the loop summary line of the last green run (after step 12) was not read. It is recorded by its summary, `checks.sh: done: PASS` with `loop` at exit 0, as round 2's As built records its passing runs. The red runs' lines were read off the runs (`plan.md`, As built). The build itself follows the plan word for word.

Decided by: redline

## Declined

None.

## Deferred

None.

## For the person (not a task)

- **The PR description** has two lines these fixes make incomplete. Under "Behaviour that changes on purpose":
  - "A reply whose free text runs on to a second line shows a paragraph break under its first line, since the marker sits between the two." can add: "A link or emphasis that opens on that first line and closes on a later one is expected to show its marks as typed (traced, not rendered; R3-1)."
  - "A teammate's review, comment, reply or issue that opens or ends with Redline's words is no longer read as Redline's." can add: "except a comment that copies a summary's opening, or a reply posted as a PR comment's marker and header, the two kinds whose whole lines are an opening alone (R3-2)."
- **A render would turn R3-1's "expected" into a measurement.**
  - What to render: the reviewer's decline body, `redline/round-3-review.json`'s R3-1 comment, through `gh api markdown` in `gfm` mode, with and without `<!-- redline:reply -->` on line 2.
  - If it shows `[the` and `**not in` as typed, "is expected to show" can become "shows" in both documents, with "(rendered; #157, R3-1)".
- **This run** launched under 0.5.3, and the checkout has read 0.5.4 since round 2's `e17e5e0`. Round 2's For the person covers it, and nothing in this round changes it.

## Context

- **Visuals:** None.
- **References:** see `references.md`.
- **Product alignment:** `agent-os/product/mission.md`, "Honest about its reach" (line 17). After this round, the README and `docs/` say what the marker costs a reply in full, and which teammate texts still read as Redline's. No conflict, no mission edit.

## Standards Applied

- `process/docs-gate`:
  - line 16: `docs/` and the README need no Docs entry of their own;
  - line 17: a cost a render records is named in Known limits, which R3-1 completes;
  - line 18: a behaviour not measured is stated as expected, R3-1;
  - line 23: a list a reader meets in more than one place is checked item by item, R3-2's sweep.
- `testing/tests`:
  - line 17: Known limits entries and the statements a reader meets are pinned by key phrase in the loop test;
  - line 36: red before green; each new check is seen to fail before its doc edit.
- `process/standards-retrospective`:
  - line 7: the shaper proposes;
  - line 10: a clause appended to a standards line is read back whole;
  - line 12: the headings stay.
- `scripts/bash-conventions` line 44: the whole lines R3-2's sweep reads, as they stand.
- `prompts/attribution`: no model or vendor name in the spec, the docs or the commits.

## Standards retrospective (proposed)

Gate step 12, from the list: the two decisions above, every deviation the build records, and every check that goes red and is fixed by learning something.

Already in a standard:
- Stating an unrendered cost as expected: `process/docs-gate.md` line 18.
- Pinning a Known limits entry by key phrase: `testing/tests.md` line 17.
- Checking a list met in several places item by item: `process/docs-gate.md` line 23, applied to R3-2's statement of the rule as well as to the list.

Missing, proposed. Each is read back whole once applied (`process/standards-retrospective.md` line 10):

1. `agent-os/standards/process/docs-gate.md` line 17, appended at its end, after `until #144, R3-1, R3-3 and R3-4`:

   ```
   ; and a cost Known limits names is followed to what it does to each construct it reaches, not stated as the layout alone: the #146 renders found that the marker between a reply's first two lines makes them two paragraphs, and Known limits and `docs/running.md` named the paragraph break and not a link, bold, italics or strikethrough that opens on the first line and closes on a later one, which then no longer pairs, until #157, R3-1
   ```

2. `agent-os/standards/process/docs-gate.md` line 23, appended at its end, after `until #157, R2-2`:

   ```
   ; and a sentence that states the rule the list is the exception to (a teammate's text that opens with the workflow's words is theirs) is run reader by reader against the kinds whose whole lines are an opening alone, and names them: `docs/running.md` said `last-human-review` counts no pass from such a comment and `docs/upgrading.md` that it is not Redline's, false for one that opens with a summary's opening or with a reply posted as a PR comment's marker and header, until #157, R3-2
   ```
