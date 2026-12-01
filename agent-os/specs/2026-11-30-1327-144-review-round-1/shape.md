# PR #144 review round 1: a reply read past its start, a value posted as code across lines, two escapes that miss, and a finding line a quoted marker can prove — Shaping Notes

Shaped by Redline in unattended mode, for review round 1 of PR #144 (issues #88 and #101), from the round's eight findings (`redline/round-1-review.json`, `redline/round-1-findings.json`). Line numbers are at `2e69cb9`, the head of the branch.

## Scope

The round's eight findings, nothing more:

- **R1-1** (correctness): `prior-findings` reads a Resolved or an Already tracked line as a finding when its title copies a finding line's fields and a moved comment quotes that id's marker in a fenced block.
- **R1-2** (correctness): `prior-findings` cuts a reply at the first `Redline round N: ` anywhere in it, so a reason that quotes one changes the disposition read off it.
- **R1-4** (correctness): `inCode` and `place`'s `in_code` keep a line break in a value, so a file value can start a line the readers take.
- **R1-7** (correctness): `postedSentence` tests a free text trimmed and posts it untrimmed, so a one-line text with a line break at either end is escaped whole.
- **R1-8** (correctness): a left finding's notes that the workflow writes as a plain string are posted as free text, so its mention of the person is escaped.
- **R1-3** (nit): the intake comment still says a comment body and a reply are posted raw.
- **R1-5** (nit): a multi-line free text whose second line is a setext underline turns the workflow's words before it into a heading.
- **R1-6** (nit): a drafted issue's found that ends in a `-` list takes the draft's own Where, Why and Proposed fix items into that list.

## Unattended answers

Every question Steps 1 to 5 would put to a person, answered from the findings and the code, with the evidence opened for each.

1. **What is being built?** Fixes for the five findings sorted `fix` (R1-2, R1-3, R1-4, R1-7, R1-8), a drafted issue for R1-6, a decline for R1-5 and one call for the person (R1-1). Evidence: the findings JSON in the invoking prompt and `redline/round-1-findings.json`.
2. **Visuals?** None. The findings are about posted text and readers, measured with the script's own jq (below).
3. **Reference implementations?** The code each finding names, its callers and its tests, listed in `references.md`, and the reviewer's reproductions under `/tmp/redlinerepro/` (`reviewer-r1-prior.jq`, `reviewer-r1-c1-*`, `reviewer-r1-c2-*`, `reviewer-r1-c3-*`, `reviewer-r1-c4.mjs`). `reviewer-r1-ReproTest.php` is a Pest test of another repository, unrelated to this round.
4. **Product context?** `agent-os/product/mission.md` holds: "The verifier states what is true; the shaper fixes what a careful author would fix without asking, defers what is worth doing outside this pull request, declines what is not worth doing with a reason a teammate can read, and returns to the person ... what turns on the product, the spec's assumptions, the pull request's scope, or a choice with no clear pick." The sorting below follows it.
5. **Standards?** `scripts/bash-conventions`, `workflow/agents`, `testing/tests`, `process/docs-gate`, `process/release`, `process/standards-retrospective`, `prompts/attribution` (`standards.md`).
6. **R1-2: is a reply read from its start?** The script's own header answers it (`scripts/redline-gh.sh` 54-59): "reply is the newest "Redline round N: " reply in that thread, else the issue comment opening <!-- redline:<id> --> ... as {id, body} with the text after the prefix", and "disposition reads the reply's first words". `scripts/bash-conventions.md` line 44: "A read subcommand that looks for one of the workflow's lines in posted text takes it from the place the workflow writes it, never from any line of that shape". The lazy `sub("^[\\s\\S]*?Redline round [0-9]+: "; "")` at line 692 reads past the start, so the code disagrees with its header: that is the finding to fix.
7. **R1-8: does the workflow's own mention stay live in a left finding's notes?** The PR's spec answers it, Build defaults of Task 4: "A sentence the workflow composes and then carries as a decision's notes is posted from the parts it was composed of ... Its own mention stays live". The PR description: "The workflow's own mentions stay live." The no-decision fallback and `decisionSentence`'s no-notes fallback (`workflows/redline-loop.js` 3881, 2031-2035) are plain strings, so the code disagrees: fix.
8. **R1-7: is a free text of one line posted by the one-line rule?** `docs/running.md` 267: "A text of one line is posted as a one-line field is." `postedSentence` (2007) posts the untrimmed text, whose edge line break escapes it whole: fix.
9. **R1-4: may a value posted as code hold a line break?** Decision 12 of the PR's spec: "Each reader in Table B takes a line only from the place the workflow writes it", and "No free text can then start a line the readers in redline-gh.sh take" (the `postedText` comment, 1590-1593). `workflow/agents.md` line 49: "A function that makes a text safe guarantees it at any call site: what it returns leaves nothing open that the caller's next words, or another field's, could close." Decision 23 and Table E measured backticks in a value, never a line break. A file value is a model's (the finder's `file`, `coverageCandidates` 2436; the verifier's), so the helper that writes it as code is held to the same guarantee: fix.
10. **R1-3: is the comment's premise stale?** Yes: `commentBody` (1892) posts a description through `postedBlock`, and `replyBody` (2246) a reply through `postedSentence`. Fix.
11. **R1-5 and R1-6: can a fix be made in this run?** `workflow/agents.md` line 48: "the rule for a new surface comes from a measurement of that surface, recorded in the spec's Evidence, never from the Markdown specification", and `testing/tests.md` line 10: "The loop test cannot render, so a claim about what GitHub shows is checked once through `gh api markdown -f mode=gfm` on invented text and recorded in the spec". Both findings are about what GitHub draws and were traced from CommonMark, not rendered (the reviewer says so of R1-5). No role in a Redline run can call the markdown endpoint: the guard gives the shaper and the reviewer `redline-gh.sh`'s read subcommands only, and the implementer no `gh` at all (`scripts/redline-guard.sh` 114-123). So neither can be fixed to the repository's own bar here. R1-6 is worth doing and is deferred; R1-5 is not worth doing and is declined (below).
12. **R1-1: which side closes it?** The evidence points two ways, and one of the two fixes reopens a decision the person made, so it is a call (Decisions, R1-1):
    - Decision 14 of the PR's spec: "On a finding line only, a middle dot in the title outside code spans is written `&#183;` ... Other lines keep their dots as written". Round trip 16 of the loop test (`tests/loop-test.mjs` 2626, checked at 2642) pins "a dot · on this line stays a dot" on a Resolved line.
    - Decision 13 proves a finding line by "its own comment or its marker", and the PR's own fixture accepts a marker quoted in a moved comment's fence (`tests/gh-fixtures/reviews-23.json`, review 72; the case "a summary that reads as a finding line is not one, though a moved comment quotes its marker", `tests/gh-test.sh` 970). The design it rests on is that no free text can make a line of the lists finding-shaped: the header says "an "Already tracked" line has no such fields and is not one" (`scripts/redline-gh.sh` 32-33).
    - `docs/running.md` 283 says the opposite of the fixture for a quote: "a quoted block that reads like one of them is not one".
13. **Version?** It stays `0.5.2`: the pull request bumped it once (`.claude-plugin/plugin.json` line 4, `REDLINE_VERSION` line 24), and no template, allow entry or unattended-section body changes this round (gate step 11).
14. **Has any of this been raised before?** `redline-gh.sh issues-search` for `prior-findings`, `list draft`, `setext heading`, `notes mention`, `classify reply` and `resolved reply fixed` finds no open issue covering a finding. #82 is the `resolved` reply read as fixed, a different cause from R1-2's cut. This is the pull request's first round, so no earlier round folder exists.

## Decisions

### R1-1: a Resolved or Already tracked line whose title copies a finding line's fields, proven by a marker quoted in code (fix)

Put to the person as a judgment call, and decided by them (below). Case: **spec assumption** (the recommended fix reopens decision 14 of the PR's spec for two lines; the other changes what decision 13's proof accepts).

**Confirmed.** I ran the script's jq (`reviewer-r1-prior.jq`, compared with `scripts/redline-gh.sh` 641-699 by `diff`: identical but for comments) on `reviewer-r1-c1-*`: R1-3 (round 1, fixed), R2-1, then R2-2 and R1-3 again (round 2, `none`). At intake, `carryList` (`workflows/redline-loop.js` 150) carries both round-2 entries, and `priorById` (152) keeps the last, so the next run carries a fixed finding and a tracked one as open.

**Proportionality.** Likelihood: very low; it needs a verifier title that opens with the finding line's own fields (` · correctness · high · confirmed · ` then a backticked place) and a moved comment of the same review that quotes the id's marker inside a fenced block. Neither occurs on its own; a self-review of this repository is the likeliest place for the quoted marker, not for the title. Impact when it fires: a fixed or tracked finding is carried into the next run and verified again; nothing is posted wrong and nothing is lost. Cost: option 1 is two arguments in one function, one moved test expectation, a loop check, a gh-test fixture and one docs sentence; option 2 is a fence scan of about a dozen lines in `prior-findings`' jq with its header, docs and a fixture.

**Measured, each option's form at the reader.** The same fixture with the two lines' middle dots written `&#183;` (option 1's form), run through the same jq: R1-3 (round 1, fixed) and R2-1 alone. The quoted markers then prove nothing, since no line of the lists but a finding line has the shape.

Options, each with its end:

1. **Write the dots as references on both lines** — ends in `fix`. `postedText(..., true)` on the Resolved line (1516) and the Already tracked line (1519), as `findingLine` already does for its title. Round trip 16's expected line moves to the form a finding line posts, and decision 14's "every other line keeps its dots" stays pinned by the inline comment's title (`newline rule: the inline comment's title is one line and keeps its dots`, 2678) and the set-aside lines. GitHub shows `&#183;` as the dot, so nothing changes on the page; a body posted before keeps its lines as they were.
2. **Take no marker from inside a fenced block** — ends in `fix`. `prior-findings` reads its proof only from moved lines outside a fenced block, read as the block rule reads a fence. Decisions 13 and 14 stand, and every body, old or new, is covered. A new edge: a comment moved after a carried earlier comment (reposted as read) that leaves a fence open is no longer read back, since its marker then sits in that code block, as GitHub shows it.
3. **Accept** — ends in `accept`. No change; a body that holds both still makes a later run carry a settled finding.

Recommended: **Write the dots as references on both lines.** It is the reference the finding line already uses, invisible on GitHub, with no reader code and no new failure mode, and it makes the header's sentence that an Already tracked line "has no such fields" true. Its only cost is the scope sentence of decision 14, whose stated reason (no set-aside pin moves) it does not touch.

**Decision (2026-11-30).** Chosen, in the person's own words: "Settle it for the class: every line above Not placed inline that opens with a bold id before a free text; if any line besides Resolved and Already tracked is in it, give it the same argument and say so before planning." That is option 1, **Write the dots as references on both lines**, taken for the class of lines rather than for the two the call named. It ends in `fix`: Task 7 of `plan.md`.

Notes: The author settles this for the class: every review-body line above Not placed inline that opens with a bold id before a free text writes its title's middle dots as references, as a finding line already does, which today is the Resolved and Already tracked lines, and any other line the plan finds in that class gets the same argument and is named before its task, so a marker quoted in a moved fence proves nothing on any of them; this reopens decision 14 for those lines.

**The class, searched before planning.** `reviewBody` (`workflows/redline-loop.js` 1462-1533) is the one function that writes a review body (its one caller is at 3792), and `place` (`scripts/redline-gh.sh` 518-519) only appends `### Not placed inline` and the moved comments below it, so every line above that heading is one `reviewBody` writes. Of those, by line:
- the finding line (`findingLine`, 1443: the finding lists, Could not confirm, Carried forward) opens with a bold id before the workflow's own fields, and already writes its title with `postedText(..., true)`;
- an unconfirmed finding's second line opens `  Would confirm it: `, a scope-declined line (`scopedLine`, 1450) opens with an id that is not bold, and a set-aside line (`personLine`, 1540) opens with a backticked place;
- the round line, the scope and coverage sentences, the summary, the headings, `No findings.`, the closing sentence and the set-aside block's tags open with no id;
- the Resolved line (1516) and the Already tracked line (1519) open with a bold id before a free text.

So the class is the Resolved line and the Already tracked line, and no other line is in it: no further line gets the argument. Outside the class, and keeping their dots under decision 14: the handoff's lines that open with a bold id (`workflows/redline-loop.js` 6000, 6016, 6255) sit in an issue comment, not a review body, and `prior-findings` reads review bodies only. In either line of the class a finding line's fields can come only from a literal ` · ` straight after the id, which only the free text's prose can supply (a code span opens with a backtick), so with every prose dot written `&#183;` the class is closed.

Decided by: @michaelfromtheoutfit

### R1-2: `prior-findings` reads a reply's text from its start and takes the round prefix off once (fix)

**Confirmed.** On `reviewer-r1-c2-*`, the script's jq reads `Redline round 1: declined: the Redline round 1: fixed reply ...` as `decided` and `Redline round 1: declined: an earlier draft said Redline round 1: not changed in this round. ...` as `not-changed`, which is in `CARRY` (`workflows/redline-loop.js` 129). Measured with the two expressions side by side (jq, the cut as it stands and the cut planned): as it stands `decided` and `not-changed`; planned, `declined` and `declined`. On four more bodies (an issue-comment reply plain and with a quoted prefix, an inline reply over two paragraphs, a plain decline) both give the same text, so the planned cut changes nothing else.

**Proportionality.** Likelihood: plausible in this repository, whose reasons and restatements discuss Redline's replies; any free text a reply carries reaches the reader (a decline's reason, a restatement, a why, a commit subject). Impact: a declined finding read as `not-changed` is carried and verified again in the next run, its earlier reply is shown to the reviewer cut (2318) and reposted cut on the handoff's Earlier rounds line (6254). Cost: one jq expression in a file this pull request changed, a gh-test fixture and four cases, one docs sentence. In proportion.

**Instance or class: one-place.** `prior-findings` cuts every reply's prefix in one expression (`scripts/redline-gh.sh` 692), which `classify`, `carried_to`, the reviewer's prompt and the handoff's repost all read. The script has no other `[\s\S]*?` pattern and no other prefix strip on a reply (searched), and `last-human-review` already reads the fourth line behind a marker (`TITLE_LINES`, 219). Reading the reply by its place there closes every reply at once.

The line predates the pull request (`80c69954`, 2026-10-27), but the pull request's Table B lists it (B6: "the start of a body ... holds ... unchanged") and its claim is that every reader takes Redline's line from its place, so it is fixed here, in a file the pull request already changed.

Decided by: redline

### R1-3: the intake comment says a comment body and a reply are posted raw (fix)

**Instance or class: instance.** One comment (`workflows/redline-loop.js` 147-148) states a premise #88 changed. No other comment in `workflows/redline-loop.js` or `scripts/redline-gh.sh` says a description or a reply is posted raw (searched for `raw`, `posted as written` and `as GitHub returned`).

Decided by: redline

### R1-4: a value posted as code is written on one line (fix)

**Confirmed.** On `reviewer-r1-c3-*`, the script's jq returns R2-1 twice, the second with `carried_from` R1-4, and gives the open R1-4 the disposition `carried`. The same body with the set-aside line's line breaks written as spaces (this fix's form), through the same jq: R1-4 `none` (carried, as it should be) and R2-1 once.

**Proportionality.** Likelihood: very low; it needs a model to return a `file` holding a line break, or a pull request that touches a path with one (git allows it; no path in this repository has one). Impact when it fires: an open earlier finding read as settled and never carried, a minted finding's own line split so it is not read back at all, and an issue-comment reply's header (`bodyHeader`, 571) no longer matched by the reply lookup (`scripts/redline-gh.sh` 688), so its finding reads as unanswered. Cost: one replacement in `inCode`, one `gsub` in `in_code`, a shared fixture, a case in each harness, two docs sentences and the header with its verbatim copy. In proportion.

**Instance or class: one-place.** Every value the workflow posts as code goes through `inCode` (decision 23; Table E's twelve workflow sites, the finding line, the scope-declined line, the set-aside line and its note, the reply header, the draft's Where line and the rest), and `place`'s `in_code` is its jq twin, pinned to it through a shared fixture (`workflow/agents.md` line 50). Writing a line break as a space in the two closes every site at once. A space is what a reader of the span would see for the break, and a code span with a space in it is the form Table E already rendered (the padded spans).

Refusing such a value at intake, the reviewer's alternative, is not taken: it would stop or reshape a run over a model's stray character, where the space keeps the value readable and the line whole.

Decided by: redline

### R1-7: `postedSentence` posts the text it tested (fix)

**Confirmed by reading** (no role here may run `node`; the reviewer's guard refused it too). `postedSentence`'s one-line branch (2007) tests `part.said.trim()` for a line break and posts `postedText(part.said)`. `leftToYou` (6015) passes the call's recommendation untrimmed (`forced.recommendation`, from the shaper's own call at 4441 and 4522; a call the workflow builds trims its own, 4449), so a recommendation with a line break at either end is escaped whole and its code span shows as backticks.

**Proportionality.** Likelihood: low; a shaper's call recommendation, or another said text, with a line break at an edge. Impact: display only, a code span shown as plain backticks and the break shown as a space. Cost: one argument and one loop check. In proportion.

**Instance or class: one-place.** `postedSentence` is the one place a `said` part of one line is posted; its other two branches already post the trimmed text, so posting it in this branch too closes every caller (2234, 2241, 2243, 3919, 3941, 3945, 3947, 4558, 6015).

Outside the finding: `leftToYou` strips a final period before it trims, so a recommendation that ends in a period and then a line break keeps its period. The plan's case uses a leading line break, so its expectation is the fixed form alone.

Decided by: redline

### R1-8: a left finding's notes are composed through `ownNotes` (fix)

**Confirmed by reading.** At 3881 a left finding with no decision gets ``No change made; ${personLabel} makes it.``, and one with a decision gets `decisionSentence(decision)`, which for a decision with no notes returns `<personLabelStart> chose: <choice>.` from `plainSentence` (2031-2035). Neither is registered by `ownNotes`, so `notesParts` (2025) reads each as free text, and `replyBody`'s `left` case (2239) and `outcomeParts`' (3943) post `@&#8288;author`. `leftDecision` (2069) and `droppedOutcome` (3910) register theirs.

**Proportionality.** Likelihood: a left finding whose decision carries no restatement (a decision with no notes is a shape the harness already runs, `layout: no login, a decision with no notes`, 3594). Impact: display only; the same comment still mentions the person live in `left to @author under ...` and in `decided by: @author`, so no notification is missed. Cost: two small edits in one function's call path and a loop check. In proportion.

**Instance or class: one-place.** A left finding's notes are made in one expression, the `left` outcome in `outcomes` (3881), the only caller of `decisionSentence` (searched). Composing both of its branches through `ownNotes` closes every left reply and every Left to line at once, as `leftDecision` and `droppedOutcome` already do.

Decided by: redline

### R1-5: a setext underline after the workflow's words (decline)

Reason, as posted: not worth doing: it needs a free text whose second line is a bare run of `=` or `-`, or a table in its first paragraph, and none of this repository's recorded replies (none of which holds a line break) or multi-line proposed fixes holds one, so a display-only heading that nothing has produced does not earn a layout change GitHub's renderer would first have to confirm.

Evidence: the PR's spec, Evidence, "This repository's run records": "A line break in 3 summaries, 0 titles, 0 set-aside refs or summaries, 100 descriptions, 9 proposed fixes, 0 replies and 1 draft field" (458 replies). Measured here: the 9 multi-line proposed fixes and every description in `agent-os/specs/*/redline/*findings.json` (118 files) searched with jq for a line of `=` or `-` alone or a delimiter row after a line break: none. A reason and a restatement are asked for as one sentence. Nothing in the heading is live, and the readers take the raw text, so nothing is misread.

Decided by: redline

### R1-6: a drafted issue's found that ends in a list (defer)

Worth doing: the pull request removed the sentence that asked for each draft field as one paragraph (decision 17), so a found that ends in a `-` list is now expected, and the draft's three items would join that list on every such issue. Not in this pull request: the separator that ends the list has to be chosen by rendering candidates through GitHub's markdown endpoint (`workflow/agents.md` line 48; `testing/tests.md` line 10), which no role in a Redline run can call (Unattended answer 11). Nothing ships now: no mitigation exists that is not itself a rendering claim. Display only: `defer`'s lookup reads the body's last line, which this does not change.

The drafted issue is under Deferred below.

Decided by: redline

### Build deviations

Recorded by the round 1 implementer. Each is in `plan.md`, As built. None changes a finding's disposition or a check's expectation.

- **Task 4, where its loop checks sit.** (f), (g) and (h) are after the posted value block's last check, not directly after the check at 2938, since (h) runs on `covArgs`, which the block declares after 2938. They take the names `lineBreaks`, `oneLineRun`, `oneLineBody` and `oneLineReply`, since the block already declares `broken` and `brokenReply`.
- **Comments the plan did not ask for.** Task 2 has a two-line jq comment by the reply read in `prior-findings`. Task 6 has a two-line comment above `decisionSentence`. Each names the finding.
- **Task 7's green run.** Task 7 was committed after its mutation run and the two `cmp`s that undid it. The gate run after the standards commit is its green run.
- **Task 7's round trip name.** The plan's "round trip 16" is the check the harness names `round trip 15`: the fifteenth entry of `modes`, at line 2626.
- **Task 6's branch with no decision.** No scenario reaches it: a temporary probe that made it throw never fired, and it was undone. So no further check pins it.
- **Standards item 4.** A period was added after "(#88, decisions 19 and 21)" on `workflow/agents.md` line 49, before the appended sentence.
- **Standards item 6.** It was not among the approved edits and was not applied.


## Declined

- **R1-5**: not worth doing: it needs a free text whose second line is a bare run of `=` or `-`, or a table in its first paragraph, and none of this repository's recorded replies (none of which holds a line break) or multi-line proposed fixes holds one, so a display-only heading that nothing has produced does not earn a layout change GitHub's renderer would first have to confirm. No task.

## Deferred

### R1-6: end a drafted issue's found before the draft's own Where, Why and Proposed fix items

- **Mitigation:** none; nothing ships now.
- **Title:** End a drafted issue's found before Redline's Where, Why and Proposed fix items, so a found that ends in a list does not take them in
- **Found:** Redline files a deferred item's drafted issue as the shaper's `found` text, an empty line, and then a list of its own: `- **Where:**`, `- **Why it is not fixed in #N:**` and `- **Proposed fix:**` (`issueDraft` in `workflows/redline-loop.js`). In CommonMark, list items with the same bullet that are separated by an empty line form one loose list, so when `found` ends in a `-` list the three items are drawn as more items of that list: a found of "Two callers miss the guard:" followed by the items `a.php` and `b.php` is filed as one list of five. Since 0.5.2 the shaper and the resolve agent are no longer asked to write each field as one paragraph, so a found that ends in a list is expected. Nothing in it is live, and the duplicate lookup reads only the body's last line, so only the display is affected. This was traced from CommonMark's list rules and has not been rendered through GitHub's markdown endpoint.
- **Why:** The separator that ends the list has to be chosen by rendering candidates through GitHub's markdown endpoint, as the repository's `workflow/agents` standard asks of every rule for a rendered surface, and no role in a Redline run can call that endpoint, so the review round that found it could not make the fix to that bar.
- **Full fix:** Render a found that ends in a `-` list, a `*` list and an ordered list, each followed by the draft's three items, through `gh api markdown -f mode=gfm` with candidate separators (an `<!-- -->` line between the found and the items, or a heading over the items); adopt the one that ends every kind of list and shows nothing extra, write it in `issueDraft`, record the renders in the spec's Evidence, and pin the posted draft in `tests/loop-test.mjs`.

## Context

- **Visuals:** None.
- **References:** `references.md`.
- **Product alignment:** `agent-os/product/mission.md`, Solution, "Every verified item is decided, and the real decisions stay with people" (Unattended answer 4).

## Standards Applied

- `scripts/bash-conventions` — line 44 (readers by position) is the rule R1-2's fix restores and R1-1's call turns on; line 37 (a jq definition that must yield a value) applies to any jq the tasks write.
- `workflow/agents` — line 18 (the workflow's own mentions stay live; free text made inert), line 48 (a rendered surface's rule comes from a measurement), line 49 (a safe text's guarantee at any call site), line 50 (`inCode`, one helper, pinned through a fixture).
- `testing/tests` — line 10 (escaped text pinned byte for byte; a render claim checked through the endpoint), line 22 (`tests/gh-test.sh` over its fixtures), line 30 (a case per change, and its neighbour).
- `process/docs-gate` — every touched file under `scripts/` and `workflows/` names its docs section or "no reader-facing change".
- `process/release` — the version stays `0.5.2`; the pull request bumped it.
- `process/standards-retrospective` — the proposed list below, and a standards sentence that states what the code does changes with the code (none does this round; searched for `inCode`, `ownNotes`, `postedSentence`, `prior-findings` and `middle dot`).
- `prompts/attribution` — commits open `redline:`; nothing carries a model or vendor name.

## Standards retrospective (proposed)

Classified from this file's Decisions. No drafted line states a count.

1. **R1-2: missing.** `agent-os/standards/scripts/bash-conventions.md` line 44. Insert after "a body's last line (`human-review`'s answers marker, `defer`'s lookup)": ", and a reply's own text from its first line, or from the line behind a marker, its header and an empty line, with its round prefix taken off there once (`prior-findings`)". Append to the line: "A pattern that reaches past that place to find the shape (`^[\s\S]*?Redline round [0-9]+: `) is a reader by shape: it cut a reply at a round prefix its own reason quoted and changed the disposition read off it, until #144, R1-2."
2. **R1-4: missing.** `agent-os/standards/workflow/agents.md` line 50. After "which writes a run of backticks longer than any in the value", insert: ", on one line: a line break in the value is written as a space, since a file value that held one started a line the readers take (#144, R1-4)".
3. **R1-8: missing.** `agent-os/standards/workflow/agents.md` line 18. Append: "The workflow's own words are never posted as free text: a sentence it carries as a decision's notes is registered with `ownNotes` in every branch that builds one, a fallback included, so its mention of the person stays live; a left finding's notes with no decision, and a decision with no notes, were escaped until #144, R1-8."
4. **R1-7: missing.** `agent-os/standards/workflow/agents.md` line 49. Append: "Such a function posts the text it tested: `postedSentence` tested a free text trimmed and posted it untrimmed, so a line break at either end escaped a one-line text whole and its code spans showed as backticks, until #144, R1-7."
5. **R1-2 and R1-4: missing.** `agent-os/standards/testing/tests.md` line 22. Inside the prior-findings parenthesis, after "which `tests/loop-test.mjs` holds `inCode` to as well", insert: "; and on PR 25 a reply whose free text quotes a round prefix, in a thread and as an issue comment (#144, R1-2); and the line breaks of `tests/gh-fixtures/code-line-breaks.json`, which `place` and `inCode` each write as a space (#144, R1-4)". Read the whole line back after the edit: its parentheses close as before.
6. **R1-1: missing** (drafted for the person's decision, option 1 for the class of lines). `agent-os/standards/scripts/bash-conventions.md` line 44. After "as a finding line does with its own root comment or its marker", the line's last words today and before the sentence item 1 appends, insert: "; and since a marker can be quoted in a moved comment's code, every line the workflow writes in that range that opens with a finding's bold id before a free text writes that text's middle dots as references, as a finding line's title is written, so no line but a finding line can take its shape (a Resolved and an Already tracked line whose text opened with a finding line's fields were proven by a quoted marker until #144, R1-1)". Read the whole line back after items 1 and 6: this sentence ends with a period before item 1's.
7. **R1-5 and R1-6: already in a standard.** `workflow/agents.md` line 48 and `testing/tests.md` line 10 require the render; no change.
8. **R1-3: no change.** A stale comment; nothing a standard should say.
