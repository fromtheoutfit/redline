# PR #144 review round 2: what is read of text posted before 0.5.2, a path's own leading space, and how far a reposted open fence reaches — Shaping Notes

Shaped by Redline in unattended mode, for review round 2 of PR #144 (issues #88 and #101), from the round's four findings (`redline/round-2-review.json`, `redline/round-2-findings.json`). Line numbers are at `f031620`, the head of the branch.

## Scope

The round's four findings, nothing more. All four came from the coverage pass over the whole pull request; the reviewer found that the round 1 fixes hold.

- **R2-2** (correctness): a title or a summary posted before 0.5.2 with a line break can still make `prior-findings` read a forged finding line, for an id that has its own comment or marker. `docs/upgrading.md` line 77 and `docs/running.md` line 285 say such lines are not read.
- **R2-3** (correctness): `prior-findings` drops a path's own leading space as if it were `inCode`'s padding.
- **R2-4** (correctness): `prior-findings` no longer reads a moved finding from a review body posted before `place` wrote markers.
- **R2-1** (nit): Known limits and `docs/running.md` understate how far a reposted description's open fence reaches once its comment is moved into the review body.

## Unattended answers

Every question Steps 1 to 5 would put to a person, answered from the findings and the code, with the evidence opened for each.

1. **What is being built?** Three fixes, one decline, no call for the person:
   - R2-1: the two sentences that state the reach, reworded.
   - R2-2: the six statements of what is read of text posted before 0.5.2, reworded, and the behaviour pinned.
   - R2-3: the reader made the exact inverse of the writer.
   - R2-4: declined.

   Evidence: the findings JSON in the invoking prompt and `redline/round-2-findings.json`.
2. **Visuals?** None. Three findings are about a reader, measured with the script's own jq; R2-1 is about rendering, traced through the code (below).
3. **Reference implementations?** The code each finding names, its callers and its tests (`references.md`).
   - The reviewer's reproduction is in this session's scratchpad: `pf.jq`, `reviews.json`, `comments.json` and `probe/`. `pf.jq` is `scripts/redline-gh.sh` lines 642-703; `diff` against those lines shows only indentation and the closing shell quote.
   - Mine are under `/tmp/redlinerepro/shaper-r2-144-*`.
   - `/tmp/redlinerepro/reviewer-r2-ReproTest.php` and `shaper-r2-ReproTest.php` are Pest tests of another repository, written before this run's launch. They are unrelated.
4. **Product context?** `agent-os/product/mission.md`: "The verifier states what is true; the shaper fixes what a careful author would fix without asking, defers what is worth doing outside this pull request, declines what is not worth doing with a reason a teammate can read". The sorting below follows it.
5. **Standards?** These apply (`standards.md`):
   - `scripts/bash-conventions`;
   - `workflow/agents`;
   - `testing/tests`;
   - `process/docs-gate`;
   - `process/release`;
   - `process/standards-retrospective`;
   - `prompts/attribution`.
6. **R2-2: what does the pull request's spec say is read of a title or a summary posted before 0.5.2?** Its `shape.md` (`agent-os/specs/2026-11-30-0735-88-multi-line-posted-text-newline-rule/`):
   - Decision 13 makes the rule: "A finding-shaped line above `### Not placed inline` is a finding only when a root inline comment opens `**<id>** · `, or the same review's body holds the marker". It adds: "So a body already on GitHub with a line break in a summary, title or ref is covered too."
   - Decision 18's rider: "a title posted before 0.5.2 with a line break still reads back cut at its first line, and the rest is no longer read as a finding".
   - Task 5's build default: "The summary is the one free text that begins a line of a review body, and it sits before that heading. So a summary that reads as a finding line is never one".

   The rule (decision 13) is the approach the person agreed. The sentences after it are its expected reach, and the measurement below shows that reach is narrower: a forged line naming an id that has its own proof is read. So the disagreement is the finding. The docs that repeat the reach are made true, and the rule stands (Decisions, R2-2).
7. **R2-1: what does the spec say of a carried description?** Decision 18: "An earlier comment body (the description of a fallback carry) and an earlier reply (the Earlier rounds line) are reposted byte for byte and never pass through the rule." Decision 24: "The carried description (A12) is left as read. A fence left open in it takes the last line of its own comment, behind any line break, and nothing outside the comment. Known limits says so."
   - The reviewer's code alternative, closing the fence and writing lone carriage returns as newlines in `commentBody`, would undo that deliberate choice. It is not taken.
   - "Nothing outside the comment" was measured inline only. The sentences that repeat it are the finding (Decisions, R2-1).
8. **R2-3: what should the reader of a path's span do?** The script's header states the written form (`scripts/redline-gh.sh` 41-45): "`<file>:<line>` is in one backtick each side or, for a path that holds a backtick, in the longer run the workflow writes: one backtick more than the longest run in it, with a space each side when it begins or ends with one."
   - Task 5's build default in the spec: "`place` writes a path line by `inCode`'s rule ... A path line never ends with one, since it ends in the line number", and "`prior-findings` reads each form back".
   - So the reader is the writer's inverse. It drops a space the writer never added, so the code disagrees: fix.
9. **R2-4: did any release post a moved comment with no marker?** No.
   - `git merge-base --is-ancestor b649acd redline--v0.1.0` succeeds: `place` writes `<!-- redline:<id> -->` before every moved comment from b649acd (2026-10-24 17:22). The first release, 0.1.0 (`ad4b4d4`, 2026-11-03), already holds it.
   - `prior-findings` itself came later, in `80c6995` (2026-10-27).
   - This repository's pull requests reviewed by then are merged: `redline-gh.sh pr` gives #5, #7, #12 and #34 as `MERGED`.
10. **Version?** It stays `0.5.2`. The pull request bumped it once: `.claude-plugin/plugin.json` line 4 and `REDLINE_VERSION` line 24 read `0.5.2`, against `0.5.1` on `origin/main`. No template, allow entry or unattended-section body changes this round (gate step 11).
11. **Has any of this been raised before?**
    - `redline-gh.sh issues-search` for `prior-findings`, `fence reposted`, `Not placed inline`, `marker moved`, `upgrading 0.5.2` and `path space` finds no open issue covering a finding: #73, #77, #88 (this pull request's own), #129 and #130 are other matters.
    - Round 1's folder dispositions R1-1 to R1-8, none of them these.
    - The pull request's spec lists the deleted-comment cost (decision 13) and the inline reach (decision 24). It does not list the cases these findings name.
12. **May a jq comment in `prior-findings` hold an apostrophe?** No. The program sits in a bash single-quoted string (`scripts/bash-conventions.md` line 26), so every comment Tasks 3 and 4 write there is worded without one.

## Decisions

### R2-1: a carried description's open fence, once its comment is moved into the review body (fix)

**Confirmed by tracing.** No role in a Redline run can call GitHub's markdown endpoint, so nothing was rendered.
- `reconcilePrior` (`workflows/redline-loop.js` 3782-3795) carries a finding the reviewer did not account for. Its description is the earlier root comment's body after the first line, and `reposted` holds its id.
- `commentBody` (1902) posts that text as read, then `Could not confirm. Would confirm it: ...` (1911), since the carry is `unconfirmed`.
- When the old line has left the diff, `place` (`scripts/redline-gh.sh` 516-521) moves the comment under `### Not placed inline`. There each block is joined to the next and to the later causes' lines by an empty line, at the top level of the body, and nothing is written after the last one.

CommonMark ends a fenced block with no closing line at the end of its container, which here is the review body. So every later moved block (its marker, path line, bold id, title and description) and every later cause line is in the code block. Inline, the fence takes the comment's last line, as decision 24 measured.

The effect is on screen only: every reader in `redline-gh.sh` splits the raw text, and the markers stay on their own raw lines.

**Why the docs, not the code.** Closing the fence in `commentBody` would change a text decision 18 posts "byte for byte" and decision 24 leaves "as read" (Unattended answer 7). The docs are reworded, and the moved case is stated as expected, since it was not rendered (`process/docs-gate.md` line 18).

**Instance or class: sweep.** The reach is stated wherever the docs say what is posted as read. A search of `README.md`, `docs/`, `workflows/redline-loop.js`, `scripts/`, `agents/`, `skills/`, `CONTRIBUTING.md` and `CHANGELOG.md` for "leaves a code fence open", "leaves a fence open", "fence left open" and "last line of" found two statements of it (table below). Both are reworded.

#### R2-1 sweep: every statement of how far a carried description's open fence reaches

| Member | Statement | Moved comment | Found |
|---|---|---|---|
| `README.md:131` | "shows the last line of the new comment (`Could not confirm…`) as code" | not stated | fixed |
| `docs/running.md:280` | "takes the last line of its own comment into the code block" | not stated | fixed |

Decided by: redline

### R2-2: what is read of a title or a summary posted before 0.5.2 that holds a line break (fix)

**Confirmed.** I ran the script's jq (`pf.jq`) on the reviewer's fixture, then on four review shapes of my own (`/tmp/redlinerepro/shaper-r2-144-forged-*.json`).
- **The reviewer's fixture:** R1-1's title is cut, and a forged `R1-3` line (whose id has root comment 101) is read before the real one, both with comment 101.
- **A later finding's title forging an earlier id:** the real `R1-1` comes first and the forged one second.
- **A summary as 0.5.1 posted it, with a line `### Note` before a forged `R2-1` line:** `body_lines` starts at the summary's heading, so the forged line is read before the real one.
- **A summary as 0.5.2 posts it, one line with `&#10;`:** only the real line is read.
- **A forged line naming an id with no comment of its own:** not read. `tests/gh-test.sh` 974 pins this already.

The fallback carry walks `carryList` in order and posts the first (`workflows/redline-loop.js` 3782-3795). So which line a later run posts depends on the order.

**Proportionality.**
- **Likelihood:** very low. It needs all of these:
  - a pull request reviewed by 0.5.1 or earlier and continued with 0.5.2;
  - a title or a summary of that review with a raw line break (the spec's Evidence counts line breaks in 3 summaries and 0 titles across this repository's run records);
  - a later line of it with the whole finding-line shape for an id of the same review that has its own comment or marker;
  - for a summary, also a line opening `### ` before it.

  From 0.5.2 a title and a summary are one line, so no new body can hold such a line.
- **Impact:** Redline's own history holds two lines for one finding. A fallback carry may post the forged file, line and title, with the real comment's description. The reviewer and the shaper's second look see it. Nothing is lost and nobody is notified.
- **Cost of the docs:** six sentences in five files, a fixture, a gh case and a loop check.
- **Cost of a code fix:** none is exact and cheap.
  - Keeping the last line per id, the reviewer's option, keeps the forged line when a later finding's title forges an earlier id (measured above).
  - Proving a line by its comment's place too (path and line) adds a second proof to decision 13's rule. It still leaves a forged title at the true place, and it serves only bodies posted before 0.5.2, whose number only shrinks.
  - Neither is worth doing anywhere, so nothing is deferred.

**Mutation planned for the pin.** Add the place proof (`$root.path == $f.file`) to the `select` at 686. The pin goes red, because the forged lines drop. That shows the pin turns on the documented reach.

**Instance or class: sweep.** The reach of the position-and-proof reader over text posted before 0.5.2 is stated in several places. Each was found by a search (for "never one", "first heading", "summary before", "no longer read", "later lines") and run against the shape it describes, using the measurements above (table below). Every exposed statement is reworded. The three that hold stay.

#### R2-2 sweep: every statement of what is read of text posted before 0.5.2

| Member | Statement | Run against | Found |
|---|---|---|---|
| `docs/upgrading.md:77` | a later line of a title posted before 0.5.2 is no longer read as a finding line | the reviewer's fixture; the later-title shape | fixed |
| `docs/running.md:283` | a line of free text that reads like a finding line is not one | the title and 0.5.1 summary shapes | fixed |
| `docs/running.md:285` | the summary is never read as a finding line | the 0.5.1 summary shape | fixed |
| `scripts/redline-gh.sh:35` (with its verbatim copy, `docs/scripts.md:45`) | "so the summary before it is never one" | the 0.5.1 summary shape | fixed |
| `scripts/redline-gh.sh:647` (the jq comment) | "The summary sits before the first heading, so no line of it is listed" | the 0.5.1 summary shape | fixed |
| `README.md:131` | Known limits, "Text posted before 0.5.2": names the cut title, not the forged line | the reviewer's fixture | fixed |
| `scripts/redline-gh.sh:40` | "A line of that shape anywhere else, or with neither, is free text" | the no-comment shape | holds |
| `tests/gh-test.sh:974` | the case "a title posted before 0.5.2 with a line break reads back cut at its first line, and the rest is no finding" (its forged id, `R1-9`, has no comment) | PR 23 as served | holds |
| a summary posted from 0.5.2 on | one line before the first heading | the 0.5.2 summary shape | holds |

Decided by: redline

### R2-3: `prior-findings` keeps a path's own leading space (fix)

**Confirmed.** Each candidate reader was run on eleven finding lines (`/tmp/redlinerepro/shaper-r2-144-spans.jq` on `shaper-r2-144-spans.json`). Each line's span is what `place`'s `in_code` writes for its path (`shaper-r2-144-incode.jq`: `true` for all eleven).
- **The pattern as it stands** reads ` x.php`, ` a`b.php`, `` ` `x.php`` `` and `` ` `g` `` without their leading space. The other seven are read right.
- **The reviewer's proposed pattern**, `(?<run>`+)(?: (?=`))?(?<file>.+?):(?<line>[0-9]+)\k<run>`, matches neither padded span (`` `` `gen`:5 `` `` and `` `` `x.php:7 `` ``). Its premise, "no closing pad is written", is wrong: `inCode` and `in_code` pad both ends together (`tests/gh-fixtures/code-spans.json` holds `` `` `gen`:5 `` ``). It would also turn the existing case at `tests/gh-test.sh` 993 red, and it still drops the space of `` ` `x.php`` ``.
- **A lookahead with the closing pad kept** still drops the space of `` ` `x.php`` `` and `` ` `g` ``.
- **Reading the span between the runs, then taking one space off each end only when both ends carry one**, is exact on all eleven. The value ends in its line number, so a span that ends in a space was padded, and the writer pads both ends or neither.

That last reader, as a whole copy of the jq (`/tmp/redlinerepro/shaper-r2-144-pf-candidate.jq`), gives the same output as the reader as it stands, compared by hash, on every `prior-findings` fixture: PRs 10, 14, 15, 16, 17, 18, 19, 22, 23, 24, 25 and 26. On a body built from the plan's fixture it reads every path back with its space. On PR 27's fixture (Task 3) it gives the same as the reader as it stands, so Task 3's pin holds through Task 4.

**Proportionality.**
- **Likelihood:** very low. It needs a finding on a file whose path begins with a space; git allows it, and this repository has none.
- **Impact:** the next run carries the finding with the path trimmed. Its comment then targets a path the pull request does not hold, so `place` moves it into the body, and the known-finding comparison sees another file.
- **Cost:** one jq expression and its comment, in lines this pull request wrote, a fixture, two gh cases and a loop check.
- **The base branch:** its pattern, `` `(?<file>[^`]+):(?<line>[0-9]+)` `` (`origin/main` `scripts/redline-gh.sh` 604), kept the leading space. This pull request's line dropped it, so putting it back is cheap. In proportion.

**Instance or class: one-place.** `finding_lines` in `prior-findings` is the one reader that takes a value `inCode` or `in_code` wrote back out of its span. A search of `scripts/` and `workflows/redline-loop.js` for a backtick-run pattern finds one other, `SPAN` in `scripts/redline-gate.sh`, which reads the gate's text, not a posted value. The issue-comment lookup reads past the path with `[^\n]*`. So fixing the reader closes every path form at once.

Decided by: redline

### R2-4: a moved finding from a body posted before `place` wrote markers (decline)

Reason, as posted: not worth doing: no release ever posted such a body, since `place` has written the marker before every moved comment since b649acd (2026-10-24), which the first release, 0.1.0 (2026-11-03), already held, so it needs a pull request still open after a round a pre-release checkout posted more than five weeks ago (this repository's, #5, #7, #12 and #34, are merged), and `docs/upgrading.md`'s list of what 0.5.2 reads differently covers what an older release posted, which stays true.

Evidence: Unattended answer 9. The reviewer's own reproduction confirms the drop on such a body. The proposed code alternative would accept a `**<id>** · ` line among the moved lines as proof, and that line can be quoted in any moved comment's description. It would loosen decision 13's proof for every body to serve bodies no release wrote.

Decided by: redline

### Build deviations

Recorded by the round 2 implementer. Each is in `plan.md`, As built. None changes a finding's disposition or a check's expectation.

- **Green runs.** Task 2 was committed before a green run of its own; Task 3's red run (run 2) is its green. Task 4 was committed after its mutation run (run 6), where (f) passed with the change; the gate run after the standards commit (run 7) is its green run.
- **Task 3's header re-wrap.** The new text in `scripts/redline-gh.sh`'s `prior-findings` entry takes five lines within the entry's 99 columns and rejoins the unchanged lines at "a root". So the line "its own comment, a root" is short. `docs/scripts.md` holds the same lines.
- **Task 4's fixture layout.** `tests/gh-fixtures/code-spans-leading-space.json` is laid out as `code-spans.json` is, one field a line. Its values are the plan's.
- **Task 4's loop check (g)** runs with no `moved` knob, since it checks no reply; the `lineBreaks` run passes one for its reply check.
- **A load failure in run 5.** The background harness's rerun case returned 3 (still running) against its 240 s slice, while the machine ran single gate steps for many minutes. No file it reads changed this round, and it passed in runs 6 and 7.

## Declined

- **R2-4**: not worth doing: no release ever posted such a body, since `place` has written the marker before every moved comment since b649acd (2026-10-24), which the first release, 0.1.0 (2026-11-03), already held, so it needs a pull request still open after a round a pre-release checkout posted more than five weeks ago (this repository's, #5, #7, #12 and #34, are merged), and `docs/upgrading.md`'s list of what 0.5.2 reads differently covers what an older release posted, which stays true. No task.

## Deferred

None.

## Context

- **Visuals:** None.
- **References:** `references.md`.
- **Product alignment:** `agent-os/product/mission.md`, Solution, "Every verified item is decided, and the real decisions stay with people" (Unattended answer 4).

## Standards Applied

- `scripts/bash-conventions`:
  - line 26: a jq program in a single-quoted string holds no quote, so Tasks 3 and 4 write no apostrophe in the jq comments;
  - line 37: Task 4's `capture` on the span drops a line that does not end in `:<line>`, as the pattern did;
  - line 44: readers by position, a line taken from a range counts only with the record that proves it. R2-2 states its reach; R2-4's decline keeps its proof.
- `workflow/agents`:
  - line 48: a surface's rule comes from a measurement. R2-1 is stated as expected, since it was not rendered;
  - line 50: `inCode` and `place` pinned through a fixture every harness reads. Task 4 adds one and holds the reader to it.
- `testing/tests`:
  - line 10: a render claim is checked through the endpoint, which no role here can call;
  - line 11: escapes in fixtures;
  - line 22: `tests/gh-test.sh` over its fixtures;
  - line 30: a case per change and its neighbour, each seen red, under a mutation where it holds before.
- `process/docs-gate`:
  - line 5: every touched file under `scripts/` names its docs section or "no reader-facing change";
  - line 16: `docs/scripts.md` follows the header in the same commit;
  - line 18: what was not measured is stated as expected;
  - line 19: a class of sentences is settled by a table before any is reworded;
  - line 22: `docs/upgrading.md` for a pull request that meets two releases.
- `process/release`: the version stays `0.5.2`.
- `process/standards-retrospective`: the proposed list below. No standards sentence states what the tasks change: a search of `agent-os/standards/` for "summary before", "never read as a finding", "no longer read", "later lines", "leading space", "left open takes" and "last line of its own" finds none.
- `prompts/attribution`: commits open `redline:`, and nothing carries a model or vendor name.

## Standards retrospective (proposed)

Classified from this file's Decisions. No drafted line states a count.

1. **R2-3: missing.** `agent-os/standards/workflow/agents.md` line 50. The line ends "(#88, Table C)". Add a period after it, then append: "The reader of such a value is its exact inverse, held to the same fixtures: it takes the padding spaces off only together, since a value that ends in its line number is padded at both ends or at neither, and `prior-findings` took one space off after the opening run whatever the value began with, so a path that began with a space lost it, until #144, R2-3."
2. **R2-2 and R2-3: missing.** `agent-os/standards/testing/tests.md` line 22. Inside the prior-findings parenthesis, after "which `place` and `inCode` each write as a space (#144, R1-4)", insert: "; and the paths of `tests/gh-fixtures/code-spans-leading-space.json`, which `place` and `inCode` write with their leading space and `prior-findings` reads back with it (#144, R2-3); and on PR 27 a title and a summary posted before 0.5.2 whose later line reads as a finding line for a finding with its own comment, read as one more line for it, beside a summary as 0.5.2 posts it (#144, R2-2)". Read the whole line back after the edit: its parentheses close as before.
3. **R2-2: missing.** `agent-os/standards/process/docs-gate.md` line 22. Append: "; and a sentence that says what the new release no longer reads of what an older one posted is run against every proof the reader asks for, not only against the line it reads: `docs/upgrading.md` said the later lines of a title posted before 0.5.2 are no longer read as finding lines, which held only for a line naming a finding with no comment or marker of its own, until #144, R2-2".
4. **R2-1: missing.** `agent-os/standards/workflow/agents.md` line 48. Append: "; and a text posted as read is described for every surface it can land on: a carried description is posted in an inline comment or, once `place` moves that comment, in the review body, where a fence it leaves open is expected to run to the end of the body, and the docs named only the comment until #144, R2-1".
5. **R2-4: already in a standard.** `process/docs-gate.md` line 22 scopes the upgrading section to what an older release posted, and no release posted a moved comment without its marker. No change.
6. **Task 4's jq comment: already in a standard.** `scripts/bash-conventions.md` line 26. No change.
