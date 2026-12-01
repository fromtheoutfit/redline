# PR #144 review round 4: the upgrade section's list of what 0.5.2 reads differently, and a restatement posted from the workflow's parts — Shaping Notes

Shaped by Redline in unattended mode, for review round 4 of PR #144 (issues #88 and #101), from the round's two findings (`redline/round-4-review.json`, `redline/round-4-findings.json`). Line numbers are at `a6c4214`, the head of the branch.

## Scope

The round's two findings, nothing more. This is the final nit round: the reviewer found that round 3's fixes hold at this head and that nothing in their diff introduced a defect, and both findings are nits.

- **R4-1** (nit): `docs/upgrading.md` line 75 says 0.5.2 reads what an older release posted "with three differences", and the list under it names only titles, summaries and finding lines.
- **R4-2** (nit, `sameClassAs` R1-8): `notesParts` finds a decision's composed parts by the notes' text, so a restatement whose words equal a sentence the workflow composed in the same run is posted from the workflow's parts, its login live.

## Unattended answers

Every question Steps 1 to 5 would put to a person, answered from the findings and the code, with the evidence opened for each.

1. **What is being built?** Two fixes, with no call for the person:
   - R4-1: the upgrade section lists every reader whose reading of an older post changed, with no count, and names the finding line an older release cannot read.
   - R4-2: the composed parts are kept beside the object that carries the notes, keyed by that object and never by the words, and follow each copy of it.

   Evidence: the findings JSON in the invoking prompt and `redline/round-4-findings.json`. R4-2 carries `sameClassAs` R1-8; neither carries a `knownAs` or an ask rule.
2. **Visuals?** None.
3. **Reference implementations?** The code each finding names, its callers and its tests (`references.md`).
   - `/tmp/redlinerepro/reviewer-r4-ReproTest.php` is a Pest test of another repository (its PR 846), written on 2026-11-30 before this run's round 4. It is unrelated, and the reviewer wrote no other reproduction for this round.
   - Mine are under `/tmp/redlinerepro/shaper-r4-144-*`: base and head copies of each reader's jq program, and posts an older release could have made (R4-1's measurements, below).
   - The shaper's guard refuses `node` (round 3 of this pull request recorded it), so R4-2 is traced by reading; Task 3's red run is the run that measures it.
4. **Product context?** `agent-os/product/mission.md` line 15: "The verifier states what is true; the shaper fixes what a careful author would fix without asking, defers what is worth doing outside this pull request, declines what is not worth doing with a reason a teammate can read". Both findings are fixed under it.
5. **Standards?** These apply (`standards.md`):
   - `process/docs-gate` (lines 5, 16, 18 and 22);
   - `workflow/agents` (line 18, the workflow's own words and `ownNotes`);
   - `workflow/replay` (line 3: no prompt before a stop changes);
   - `testing/tests` (lines 30, 36 and 37);
   - `process/release`;
   - `process/standards-retrospective` (lines 10 and 11);
   - `prompts/attribution`.
6. **R4-2: what do the pull request's description and spec say a restatement is?** Free text, whatever its words:
   - the PR description: "**A decision's restatement and a dropped draft's reason are free text.** A login the session wrote inside one no longer notifies.";
   - the spec's `shape.md` line 115: "**A decision's restatement and a drop's reason are free text** (decision 1). The session writes them, so a login it wrote in one is no longer a mention";
   - `docs/running.md` line 281: "A login the session wrote inside a decision's restatement is free text and no longer does", and `README.md` line 129: "a login the session wrote in a decision's restatement no longer notifies".

   The code disagrees for a restatement whose words equal a sentence the workflow registered, so the disagreement is the finding to fix (rule 4 of the shaper's instructions), not a question for the person.
7. **R4-2: where does the spec say the composed parts live?** Beside the decision, never on it. The spec's `shape.md` line 116: "**A sentence the workflow composes and then carries as a decision's notes** is posted from the parts it was composed of, kept beside the decision and never on it". The code's own comment gives the reason (`workflows/redline-loop.js` 2025-2026): "never on the decision, which the record and the result hold". So the fix keys the parts by the object in a `WeakMap`, the reviewer's first proposal, which keeps them beside it: nothing is added to a decision or an outcome, and no record, result or prompt changes (`workflow/replay.md` line 3). A property on the object, a symbol key included, would be "on it", against that build default, and is not taken.
8. **R4-1: does any decision of the spec or of an earlier round settle what the upgrade section lists?** No. `process/docs-gate.md` line 22 asks for the section, and asks that a sentence about what the new release no longer reads be run against every proof the reader asks for. No decision bounds the list. Round 2's decline of R2-4 cited the list as covering what an older release posted; R4-1 measures that it did not, and that decline's reason (a body no release posted) is unaffected.
9. **Version?** It stays `0.5.2`: the pull request bumped it once (`.claude-plugin/plugin.json` and `REDLINE_VERSION` read `0.5.2`, `origin/main` reads `0.5.1`). No template, allow entry or unattended-section body changes this round (gate step 11).
10. **Has any of this been raised before?**
    - `redline-gh.sh issues-search` for `upgrading`, `restatement`, `ownNotes`, `three differences`, `older release`, `mention live`, `decision notes` and `0.5.2` finds no open issue covering either finding. #88 is this pull request's own; #145 and #146 are rounds 1 and 3's deferrals, other matters.
    - `redline-gh.sh pr-comments 144` names R4-1 only in this round's own review. Rounds 1 to 3 (`agent-os/specs/2026-11-30-1327-144-review-round-1/` to `-round-3/`) dispositioned R1-1 to R3-5. R1-8 is R4-2's earlier instance (Decisions, below); R1-2 is the reply change R4-1 says the list leaves out.
11. **What may no role here do?** No role may run an interpreter in a Bash command, and the shaper may not run `node`. The readers in `scripts/redline-gh.sh` are jq and grep, which ran (R4-1). `readBack` is JavaScript, so its decode of a title from before 0.2.3 is read off the code and the loop test's intake checks, and the docs say so.
12. **When are Task 3's mutations made?** After Task 3's commit. `testing/tests.md` line 37 has a Redline round make a mutation in place and put it back "before the commit with `git diff` on the file printing nothing, so the mutation is the first edit the round makes to that file". That form was made for a pin whose code the round does not change. Task 3's mutations are of lines Task 3 itself writes, so they can only come after them. Made after its commit and put back, `git diff --stat workflows/redline-loop.js` printing nothing shows what the clause is there to show: the round commits nothing of a mutation. Round 3 of this pull request ran its mutations after its finding commits the same way (its `plan.md`, As built, runs 6 to 8).

Decided by: redline

## Decisions

### R4-1: the upgrade section lists every reader whose reading of an older post changed (fix)

**Confirmed by measurement.** I ran each reader the pull request changed, its program as `origin/main` has it and as the head has it, on posts an older release could have made (`/tmp/redlinerepro/shaper-r4-144-*`):

| Member | Post an older release could have made | `origin/main` reads | Head reads | Listed at 75-79 |
|---|---|---|---|---|
| `prior-findings`, a reply's disposition (B6, R1-2) | `Redline round 1: declined: an earlier draft said Redline round 1: not changed in this round.` | `not changed in this round.`, so `not-changed`, which is in `CARRY` (`workflows/redline-loop.js` 129): carried | `declined: ...`: settled | no |
| `has-review <pr> 2` (B1) | a review body whose summary holds a line break and then `Redline round 2 is what ...` | matches (exit 0): round 2 is skipped as posted | no match (exit 1) | no |
| `last-round` (B2) | the same | 2 | 1 | no |
| `last-human-review` (B7) | an inline reply whose free text holds a line `Redline human review 3 asked for the same.` | 3 | 1 | no |
| `human-review`, the answers marker (B8) | a reply whose free text quotes `<!-- redline:answers 777 -->`, its own marker `<!-- redline:answers 900 -->` on its last line (0.5.1 wrote it there too, `origin/main` 1880) | `[777]` | `[900]` | no |
| `defer`, the lookup (B10) | an issue whose body ends with the draft's last line, then a line someone added | `#301` | not found | no |
| `prior-findings`, a finding line whose path holds a backtick, as 0.5.1 posted it | `` - **R1-2** · nit · low · confirmed · `app/we`ird.php:4` · ... `` | not read | read, file `` app/we`ird.php `` | no |
| the other direction: 0.5.1's pattern on the line as 0.5.2 posts it | ``` - **R1-2** · ... · ``app/we`ird.php:4`` · ... ``` | not read (nor its own line) | read | no (paragraph 1 names titles only) |
| `prior-findings`, the title's tail (B4) | a title ending ` · first reported as R1-1` | the suffix pattern | the same pattern (head 689, base 627) | holds: nothing differs |
| `prior-findings`, later lines of a title or summary (B3) | measured in round 2 (R2-2) | | | yes, item 1 |
| `readBack`, a `&#10;` typed in a span (intake) | measured in round 2 | | | yes, item 2 |
| `readBack`, a title posted raw before 0.2.3 (#87) | `a &#96; b`, outside a span | read back as typed (`origin/main` 1604 decodes only `@&#8288;`, `&lt;` and `&amp;`) | the character (head 1700) | no |

The last row is read off the code, since no role here may run `node`. `readBack` cannot tell which release posted a title, and its decode of each reference outside a span is pinned by the loop test's intake checks (`tests/loop-test.mjs` 2640-2652).

The `defer` row is reached across releases only by a revise pass over a round an older release posted (`/redline:redline-revise <pr> round <N>`), whose pass is named `round <N>` (`passOf`, 569), so its draft's last line equals the older run's, and only when the round's record of the filing (`redline/round-<N>-deferred.json`, untracked) is not on disk. A resume never crosses a version (`docs/upgrading.md` line 81).

**Proportionality.** Likelihood: anyone continuing a pull request a 0.5.1 run reviewed reads the section; R1-2's case is plausible in this repository, whose replies discuss Redline's own replies. Impact: display and expectation only; a carried finding settled, or a round numbered differently, with no word in the section. Cost: one section of one document and a statements check. In proportion.

**Instance or class: one-place.** The cause is the section's list: it is the one place the docs say what 0.5.2 reads differently of what an older release posted (`README.md` line 132 points to it, and `docs/running.md`, "What each reader takes", states the new behaviour alone). Rewriting that list from every reader the release changed, each row of the table above, closes every missing entry at once: the four the reviewer named, the answers marker, the lookup, the finding line with a backtick in its path, the raw title's decode, and the count. A search of `README.md`, `docs/`, `CONTRIBUTING.md`, `CHANGELOG.md` and `agent-os/standards/` for "three differences" finds line 75 alone.

**Pins.** A statements check over `docs/upgrading.md`, red first. The behaviour of each reader is already pinned by its own cases in `tests/gh-test.sh` and `tests/loop-test.mjs`; the existing checks on the section (`tests/loop-test.mjs` 5141 and 5150) keep their strings.

Decided by: redline

### R4-2: the composed parts follow the object, never the words (fix)

**Confirmed by reading.**
- `ownNotes` (2030-2034) sets `composedNotes`, a module-level `Map`, keyed by the sentence's plain text; `notesParts` (2035) looks any notes text up in it.
- Four sentences are registered: a left finding's with no decision (3894, `No change made; @<login> makes it.`), a decision's with no notes (`decisionSentence`, 2047, `@<login> chose: <choice>.`), a dropped draft's with no reason (3923, `@<login> does not want this tracked.`), and the autopilot's under a rule (`leftDecision`, 2082).
- Every reader of a decision's or an outcome's notes calls `notesParts` with the text: `decisionParts` (2041), so the decided reply (2241, 2243) and the handoff's decided lines (3950, 3952), and the left reply (2252) and the Left to line (3956).

So a person's restatement whose words equal one of the four, in a run that registered it, is posted from the workflow's parts, and its `@<login>` goes as written. The loop harness builds each scenario with `new Function` (`tests/loop-test.mjs` 483), so the map is fresh per scenario, and a pin needs the sentence and the restatement in one run.

The verifier's account of the harm holds: every registered string part holds only `personLabel` (270), the login the reply is posted from, already live in the same reply's `decided by:`. Display only; nobody else is notified.

**The class, with R1-8.** R1-8 (round 1) and R4-2 have one cause: whether a decision's notes are the workflow's words or a free text is decided by looking the notes' text up in `composedNotes`, not carried with the notes.
- R1-8 was the direction where a sentence of the workflow's was not registered, so its mention was escaped. Round 1 closed it by registering every branch (`500157c`).
- R4-2 is the other direction: a free text with the same words is taken for the workflow's.

The search for other text-keyed registries in `workflows/redline-loop.js` (every `new Map(`, `new Set(` and `new WeakMap(`) finds none that decides a posted text's kind by its words: `reposted` (3751) and `outcomeShown` (3972) are keyed by finding id, which is carried with the finding.

**The fix.** `composedNotes` becomes a `WeakMap` keyed by the object that carries the notes:
- `ownNotes(holder, parts)` keeps the parts beside `holder` and returns it;
- `sameNotes(copy, from)` carries them to a copy;
- `notesParts(holder)` reads them, falling back to the trimmed notes as one free text.

Each producer composes its sentence, writes its plain text as the notes, and registers the object: `leftDecision`, the left outcome (always, from its decision's parts or the workflow's sentence), and `droppedOutcome` when the person gave no reason. `decisionSentence` goes, since the left outcome was its only caller. The three copies a composed decision or outcome passes through carry the parts: `withOwner` (2058), and the two spreads in `settleHeld` (4724, 4725).

Each object keeps its keys in their order, so the plan and reshape prompts (which serialise the decisions, 2892 and 2970), the record and the result are byte for byte as they were.

**Proportionality.** Likelihood: low. It needs a restatement equal, word for word, to one of four sentences the workflow composed in the same run. `@<login> does not want this tracked.` is the likeliest, a restatement of "don't track it" in a run where another draft was dropped with no reason. Impact: display only, as above. Cost: about twenty lines in `workflows/redline-loop.js`, all but three of them lines this pull request wrote (`76f49dc`, `500157c`), and seven checks in three scenarios in `tests/loop-test.mjs`, with no new dependency, no file outside the pull request, and no change to a record, result, prompt or doc. In proportion.

**Instance or class: one-place.** The cause lives in `notesParts` and its map, which every reader calls. Keying the map by the object closes every reader at once, the decided reply and line and the left reply and line, and both directions of the class: R1-8's (a composed sentence on an object that lost its parts would post as free text, which the copies now carry) and R4-2's (a free text is never found by its words).

**Pins** (`plan.md`, Task 3):
- one scenario, red before the fix, where a left finding's decision with no notes composes `@author chose: Make the change by hand after the run.`, and a second left finding and a decided finding give that sentence as their restatement. The two restatements are posted with `@&#8288;author`, and the composed sentence beside them keeps `@author` live, in the replies and on the handoff lines. The record holds no entity.
- two scenarios, a left finding picked with no restatement and its draft held to the end of the run, then filed and then dropped: the late reply keeps `@author chose: Defer to an issue.` live. Each holds before the fix (the text map finds it) and is seen red under a mutation that drops the carry at its `settleHeld` spread.
- the carry in `withOwner` is pinned by the existing autopilot checks under a rule (`rules: the autopilot reply`, 1569, and those at 2885, 2886, 2888 and 5575), seen red under a mutation that drops it.

Decided by: redline

## Declined

None.

## Deferred

None.

## Context

- **Visuals:** None.
- **References:** `references.md`.
- **Product alignment:** `agent-os/product/mission.md`, Solution, "Every verified item is decided, and the real decisions stay with people" (Unattended answer 4).

## Standards Applied

- `process/docs-gate`:
  - line 5: Task 3 alters `workflows/redline-loop.js`, so the plan names `docs/running.md`, "How the review is posted", with "no reader-facing change" and its reason;
  - line 16: a change to `docs/` needs no Docs entry of its own (Task 2);
  - line 18: what was not run is said so (the raw title's decode, R4-1);
  - line 22: the upgrade section, and a sentence about what the new release reads differently run against every reader.
- `workflow/agents`, line 18: the workflow's own words are never posted as free text, registered with `ownNotes` in every branch that builds one. The fix keeps the name and that rule, so the line stays true in Task 3's commit (`process/standards-retrospective.md` line 11); what the round taught is item 1 below.
- `workflow/replay`, line 3: no prompt before a stopping point changes; the objects keep their keys.
- `testing/tests`: line 30, a case per change and its neighbour (the composed sentence beside the restatement); line 36, a pin that holds before the change is seen red under a mutation; line 37, the mutation made in place and `git diff` on the file read after it (Unattended answer 12).
- `process/release`: the version stays `0.5.2`.
- `process/standards-retrospective`: lines 10 and 11, and the proposed list below. A search of `agent-os/standards/` for `ownNotes`, `composedNotes`, `decisionSentence`, `notesParts` and "three differences" finds `workflow/agents.md` line 18 alone, which Task 3 keeps true.
- `prompts/attribution`: commits open `redline:`, and nothing carries a model or vendor name.

## Standards retrospective (proposed)

Classified from this file's Decisions. No drafted line states a count.

1. **R4-2: missing.** `agent-os/standards/workflow/agents.md` line 18. The line holds "a sentence it carries as a decision's notes is registered with `ownNotes` in every branch that builds one, a fallback included, so its mention of the person stays live; a left finding's notes with no decision, and a decision with no notes, were escaped until #144, R1-8." Replace "as a decision's notes" with "as a decision's or an outcome's notes", and append after "until #144, R1-8.":

   " The parts are kept beside the object that carries the sentence, keyed by that object and carried to each copy of it (`sameNotes`), never found by the notes' words, so a restatement that reads word for word like such a sentence is still free text: they were found by the words, and such a restatement was posted with its login live, until #144, R4-2."

   Read the whole line back after the edit: it opens no parenthesis it does not close.
2. **R4-1: missing.** `agent-os/standards/process/docs-gate.md` line 22. The line ends "which held only for a line naming a finding with no comment or marker of its own, until #144, R2-2". Append:

   "; and that section's list of what the new release reads differently of what an older one posted is built from every reader the release changed (the spec's table of readers, and each round fix that changed one after it), each run on a post the older release could have made, and states no count, and its other direction names every form the new release posts that the older reader cannot read, not only a title's: it said 0.5.2 reads an older post with three differences, all of titles and finding lines, while a reply's disposition, the first-line readers, the answers marker and the issue lookup read one differently too, and it named no finding line whose path 0.5.2 posts in a longer run of backticks, until #144, R4-1"
3. **Unattended answer 12: no change.** `testing/tests.md` line 37 states the in-place mutation for a pin whose code the round does not change; a mutation of a line the round writes, made after its commit, meets the clause's purpose (`git diff` on the file prints nothing) and is the form round 3 already used.
