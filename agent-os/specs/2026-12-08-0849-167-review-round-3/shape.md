# PR #167 Review Round 3 — Shaping Notes

Shaped by Redline in unattended mode, for review round 3 of PR #167 (issues #145, #151, #152), from the round's five findings (`redline/round-3-review.json`, `redline/round-3-findings.json`). Line numbers are at `521e91c`, the head of the branch.

## Scope

Five findings:

- **R3-1** (nit): the `prior-findings` header in `scripts/redline-gh.sh`, the `body_lines` comment, the header's copy in `docs/scripts.md` and `docs/running.md` say a summary posted from 0.5.2 on sits before the body's first heading. A one-line summary posted by 0.5.2 to 0.6.0 that opens `### ` is itself that heading.
- **R3-2** (nit): the PR description is stale after round 1's R1-2 (reader code changed, a `docs/upgrading.md` section added) and the counts and gate head moved.
- **R3-3** (nit): under `quote`, `postedBlock` writes the tabs of a line inside a fenced block as spaces too, where the stated reason (an indented block) does not apply.
- **R3-4** (nit): `postedBlock`'s `laid` keeps a branch for a first line left on the item's line, which no call reaches since decision 15.
- **R3-5** (correctness, low): in `postedSentence`, a free text set apart after another free text that ends in a list is joined by an empty line only, so a drop reason that opens with the same bullet joins the restatement's list.

Nothing else is in scope.

## Unattended answers

1. **R3-3: does the pull request's own spec settle whether a tab inside a summary's fenced block is written as spaces?** Yes. The #145 spec, `agent-os/specs/2026-12-07-2034-145-151-152-rendering-batch/shape.md` line 65: "A tab that indents a line inside a fenced block of a summary is written as spaces too, since the layout does not tell the two apart; Known limits says so." README Known limits (line 126) says "in a summary's quote a tab that indents a line is posted as spaces", and the PR description's Known gaps says "In a summary's quote, a tab that indents a line is posted as spaces, inside a fenced block as well. Known limits says so." So the behaviour is the spec's, and a change to it is not this round's to make. Where the code and the docs disagree with that answer is the finding to fix: `postedBlock`'s comment (lines 1820-1822) and `docs/running.md` (line 277) give only the indented-block reason, so a reader takes the fenced case for an oversight. Those two say the fenced case and its reason, and a loop case pins it.
   Decided by: redline
2. **R3-2: does this repository have Redline redraft a stale PR description?** No. This repository's unattended section (`.claude/commands/agent-os/shape-spec.md`, lines 25-94) has no PR-description point: the template's point 11 (`templates/shape-spec-unattended.md` line 101, "When the round's spec redrafts a stale PR description as `pr-body.md` (per the repository's standard for agent-written PR descriptions)") is absent, and this repository's point 11 is the guard and the hook. `agent-os/standards/` has no such standard (`grep -rn -i "pr-body\|PR description"` over it found none). An earlier round recorded the same answer: `agent-os/specs/2026-11-11-1409-86-review-round-2/shape.md`, Unattended answer 7. A `pr-body.md` in this folder would be posted over the author's description at Finish (`workflows/redline-loop.js` lines 6214-6216), so the round writes none.
   Decided by: redline
3. **R3-4: does the pull request's spec keep the first-line branch on purpose?** No. The #145 spec's decision 15 retired the layout it served ("A text of several lines starts a paragraph of its own under it, whatever its first line is", restated in `postedBlock`'s comment, lines 1809-1811). `f7cca14` turned `own` from `after && Boolean(fenceOpening(lines[0]))` (main) into `after`, which is what left the branch unreachable.
   Decided by: redline
4. **Visuals, references, product context.** No visuals. References are in `references.md`. Product context was not needed: every finding is a comment, a docs sentence, one unreachable branch or one layout cost, and no product goal turns on them.
   Decided by: redline
5. **Standards.** Read from `agent-os/standards/`: `workflow/agents.md` (lines 9, 50 and 52), `testing/tests.md` (lines 17, 30, 36 and 38), `process/docs-gate.md` (lines 5, 10, 16, 17, 18, 20, 23 and 25), `process/release.md` (line 5) and `prompts/attribution.md`. They are copied in `standards.md`.
   Decided by: redline
6. **The version.** It stays `0.6.1`: the pull request bumped it once, and a review round adds no bump (round 2's plan, Task 3 step 11).
   Decided by: redline

## Decisions

### R3-1: say a one-line summary that opens a heading is that heading — fix, by a sweep

**What was checked.**

- `main`'s `reviewBody` (`git show main:workflows/redline-loop.js`, line 1492): `lines.push('', unfenced(postedText(review.summary.trim())))`. `postedText` escapes `&`, `<`, an `@`, backticks, and writes a line break as `&#10;`; it leaves a leading `#` as written. `unfenced` writes only a leading tilde run as references. So 0.5.2 to 0.6.0 posted a summary of one line, and `### Two fixes` is posted as `### Two fixes`.
- `scripts/redline-gh.sh` `body_lines` (lines 874-879): `$from` is the index of the first line that `startswith("### ")`, and `listed` runs from `$from + 1`. For that summary `$from` is the summary's own line. The workflow's `### Correctness (n)` line and the finding lines under it are listed as before, and the summary line is not listed. So what every reader returns is unchanged; only the stated position is wrong.
- The claim, as written: header lines 82-86 ("a summary posted from 0.5.2 on, which sits before it, is never one"), the `body_lines` comment lines 869-873 ("sits before the first heading and holds none"), `docs/scripts.md` lines 92-96 (the header's copy, verbatim) and `docs/running.md` line 287 ("sits before the first heading and holds none").
- Two loop-test statement checks pin these sentences: line 5313 holds `docs/running.md` to `A summary posted from 0.5.2 on sits before the first heading and holds none`, and line 5346 holds the header and `docs/scripts.md` to `from 0.6.1 a blockquote, every line`. The rewording keeps the second key phrase and changes the first (`testing/tests.md` line 17: a plan that rewords a docs sentence names every statement check that pins it).

**Proportionality.** No failure: every reader's output is unchanged. The cost is four comment and docs sentences and two loop checks (one changed, one added), all in files the pull request changed. In proportion.

**Instance or class.** The cause is one claim kept in four places, a list in more than one place (`process/docs-gate.md` line 23). So it is a class, settled by a sweep of every sentence that says where a summary sits, run as `process/docs-gate.md` line 25 asks. Table under "R3-1 sweep" below. Outcome `sweep`, where `scripts/redline-gh.sh`.

**The change (Task 2).** Each of the four places says that until 0.6.1 a summary is one line, before the first heading or, when it opens `### `, that heading itself, so the lists are read from the line after it; and that from 0.6.1 it is a blockquote. The check at line 5313 follows the new wording, and one statement check is added for the four places.

Decided by: redline

### R3-1 sweep

Searched with `grep -n "sits before\|before the first heading\|one line until 0.6.1\|is never one: it"` over `scripts/*.sh`, `docs/*.md`, `README.md`, `CONTRIBUTING.md`, `workflows/redline-loop.js`, `tests/*.mjs`, `tests/*.sh`, `agents/*.md` and `skills/*/*.md`, and with `grep -n -i "summary"` over `docs/upgrading.md` and `README.md`, each hit read against `main`'s `reviewBody`:

| Member | Where | Found |
|---|---|---|
| `prior-findings` header | `scripts/redline-gh.sh` lines 82-86 | fixed |
| `body_lines` comment | `scripts/redline-gh.sh` lines 869-873 | fixed |
| The header's copy | `docs/scripts.md` lines 92-96 | fixed |
| What each reader takes, `prior-findings` | `docs/running.md` line 287 | fixed |
| The statement check that pins it | `tests/loop-test.mjs` line 5313 | fixed (follows the wording) |
| A summary posted before 0.5.2 | `docs/upgrading.md` line 77 | holds: it speaks of a summary before 0.5.2, which can hold a line break |
| Text posted before 0.5.2 | `README.md` line 131 | holds: the same |
| `reviewBody`'s comment | `workflows/redline-loop.js` line 1492, "Until #152 it was one line" | holds: says nothing of where it sits |

### R3-3: say that a tab inside a summary's fenced block is written as spaces too — fix, by a sweep

**What was checked.**

- `postedBlock`, `workflows/redline-loop.js` lines 1829-1886. `inQuote` (line 1835) maps every non-empty row of the laid result through `untabbed`. Traced for `Run:\n\n```make\nall:\n\techo hi\n````: the scan keeps the fence's lines as written (lines 1852-1866), `laid` joins them (line 1885), and `inQuote` writes `>     echo hi`. The trace holds.
- The reason given, comment lines 1820-1822 and `docs/running.md` line 277: "since after `> ` a tab no longer makes an indented block". A line inside a fenced block is not an indented block, so the reason does not reach it. Neither place says the fenced case is written so too.
- The #145 spec decided the behaviour (Unattended answer 1). Keeping the tab inside a quoted fence would be a new form that no role in a Redline round can render, where the #145 spec rendered every form it changed (its decision 2). So this round states the behaviour; it does not change it.
- No loop case pins a tab inside a summary's fence: `grep -n -i "tab inside\|tab.*fence"` over `tests/loop-test.mjs` found none, and `tests/gh-fixtures/summary-quote.json` holds a tab only mid-line (`author:\tmallory`).

**Proportionality.** Not a correctness finding. The change is one comment, one docs sentence and two loop checks, in files the pull request changed. In proportion.

**Instance or class.** The cause is the stated rule for the summary's tabs, kept where a reader meets it. Table under "R3-3 sweep" below. Outcome `sweep`, where `workflows/redline-loop.js`.

**The change (Task 3).** The comment and `docs/running.md` say that the tabs of a line inside a fenced block are written as spaces too, a case the indented-block reason does not reach, because the quote is laid over the rule's whole result, which does not mark its fenced lines (the #145 spec). A loop case pins the posted form, and a statement check pins the docs sentence. The pin held before the change, so it cannot be red first (`testing/tests.md` line 36); the statement check is.

Decided by: redline

### R3-3 sweep

Searched with `grep -n -i "tab"` over `README.md` and the #145 spec's `shape.md`, `grep -n -i "as spaces\|summary's quote\|code as written"` over `docs/running.md`, and the `quote` paragraph of `postedBlock`'s comment, read:

| Member | Where | Found |
|---|---|---|
| `postedBlock`'s comment on `quote` | `workflows/redline-loop.js` lines 1820-1822 | fixed |
| "The summary's quote" | `docs/running.md` line 277 | fixed |
| A pin of a tab inside a summary's fence | `tests/loop-test.mjs` | fixed (no case held it) |
| Known limits, "inside code, a carriage return …" | `README.md` line 126 | holds: "in a summary's quote a tab that indents a line is posted as spaces" covers a fenced line |
| The decision | the #145 spec's `shape.md` line 65 | holds |

The PR description's "with its code as written" (its #152 section) is the author's text; it is listed under R3-2 below.

### R3-4: drop `postedBlock`'s unreachable first-line branch — fix

**What was checked.**

- `workflows/redline-loop.js` line 1839, `const own = after`; line 1834, `const after = inline || item`. `laid` (line 1840) is called twice, `laid([...], after)` in `quoted` (line 1841) and `laid(out, own)` (line 1885), so `apart` is always `after`. With `item` set, `after` is true, so `i === 0 && !apart ? row` never runs; without `item` the map is not reached. `grep -n "own)"` and `grep -n "laid("` found no other use.
- On `main`, `own` was `after && Boolean(fenceOpening(lines[0]))` and the branch ran. `f7cca14` (decision 15) made `own` an alias.

**A small refactor (unattended point 4).** Behaviour unchanged: every posted body is the same byte for byte, and no test's expectation is edited. Inside the pull request: the one file is one it changed. Code the pull request wrote: the `own` line and `return inQuote(laid(out, own))` are lines it changed. The `laid` line is not, but its branch is dead only because of the pull request's own change to `own`, so the removal finishes that change and touches no older behaviour. One idea, a few characters on three lines.

**Instance or class.** The cause lives in `laid`, whose every caller passes `after`. The one other place that keeps a text's first line on the workflow's line is `postedSentence`'s `inItem(part.read, 1)`, for a reposted text, which is live by design. Outcome `one-place`, where `workflows/redline-loop.js`.

**The change (Task 4).** Drop `own`, pass `after` at line 1885, and have `laid` indent every non-empty row two spaces when `item` is set. The loop count is unchanged and green.

Decided by: redline

### R3-5: a reason after a restatement that ends in a list — defer, Known limits now

**What was checked.**

- `postedSentence`, `workflows/redline-loop.js` lines 2049-2071; `draftCloseParts`, line 3992; its callers in `replyBody` (lines 2296, 2305) and `outcomeParts` (lines 4012, 4016).
- The trace holds. For restatement `Track it:\n- in an issue\n- after the merge` and drop notes `- not worth it`: the restatement is not set apart, so `postedBlock(text, { inline: true, item })` returns `\n\nTrack it:\n- in an issue\n- after the merge` and `apart` becomes true. The `' '` part strips to empty and is skipped. The drop notes go through `inItem(postedBlock(text), 0)` as `- not worth it` and are joined with `\n\n`. A `-` item after an empty line continues the list, so GitHub draws the reason as its third item. Then `No issue was opened.` starts a paragraph of its own.
- Three places reach it: a `left` reply (`replyBody`, line 2305), a `left` handoff line (`outcomeParts`, line 4016), and a human pass's `decided` line (line 4012, whose `''` part is skipped too). A `decided` reply outside a human pass is not reached: ` No code change.` or ` Applied in …` sits between (line 2296).
- `main`'s `postedSentence` joined set-apart pieces the same way and set `apart` from `piece.includes('\n')`, so the gap predates the pull request.
- The #145 spec's Table F measured each free text's endings against the lines the workflow writes after it, not against a second free text, so this place was not one of its rows.
- No open issue covers it: `scripts/redline-gh.sh issues-search` for `postedSentence`, `restatement list`, `drop` and `item` found none.
- The guard refuses `node` to the shaper and the reviewer, so nothing was run; it is a trace from the code and CommonMark's list rules.

**Proportionality.**

- **Likelihood and visibility.** Low. It needs a finding left to the person (or decided in a human pass), a restatement of several lines that ends in a list, and a dropped draft whose reason opens with the same marker. When it fires, every word still shows; only the block the reason sits in changes.
- **Cost of the full fix.** A separator between the two texts changes the body of a reply and a handoff line. A reply is read by `redline-gh.sh`'s readers (`prior-findings`' reply text, `classify`, `whole_reply`) and by each older release's, and the #145 spec measured every body it changed under thirteen older releases and through GitHub's renderer. No role in a Redline round can run either. The cause is in code the pull request did not change.
- Out of proportion here: `defer`. A cheap mitigation exists inside the pull request: README Known limits names the case, stated as expected since it was not rendered (`process/docs-gate.md` line 18), pinned by a statement check (`testing/tests.md` line 17).

Decided by: redline

## Declined

### R3-2: the PR description is stale — decline

**Reason (posted in the thread):** This repository has no standard for an agent-written PR description (its unattended section has no PR-description point, as round 2 of #86 recorded in its Unattended answer 7), so a Redline round writes no `pr-body.md` and the description stays the author's own text; the statements it now gets wrong are listed in round 3's `shape.md`.

The finding's facts hold. `3123611` (R1-2) changed reader code in `scripts/redline-gh.sh` (`opening("reply")`, `whole_reply`, `prior-findings`' reply pick and its `sub`, `classify`'s `declined`) and added `docs/upgrading.md`'s section "A round reply whose first line ends at the colon (0.6.1)" (`git show --stat 3123611`; `docs/upgrading.md` line 143). For the author, the statements in the description that this round's head no longer bears out:

- "no reader's code changes", in "What this is" and in the #145 section;
- "0.6.1 reads an older post as 0.6.0 does, since no reader's code changes";
- "So `docs/upgrading.md` gains no section for a new form", and the Docs bullet that names one new upgrading section (there are two: "A reply posted by 0.5.3 to 0.6.0 (0.6.1)" and "A round reply whose first line ends at the colon (0.6.1)");
- "No reader's behaviour changes here, so none of them shares a changed reader": #158 ("Retire the whole-line test for posts with no marker") is about the whole-line test, and R1-2 changed `whole_reply`;
- "with its code as written" in the #152 section: a tab that indents a line of the summary is posted as spaces, inside a fenced block too (R3-3);
- "No other ending did, and no other place leaks at its end" in the #145 bullet: a reason after a restatement that ends in a list can join that list (R3-5, deferred);
- the test counts (`tests/loop-test.mjs` 2,355 and `tests/gh-test.sh` 451) and the gate head (`99b99af`): round 2's As built read 2,362 and 457 at `521e91c`, and this round moves the loop count again;
- the commit list under "For the reviewer", which ends at `99b99af`.

Decided by: redline

## Deferred

### R3-5: set a dropped draft's reason apart from a restatement that ends in a list

- **Mitigation (Task 5):** README Known limits names the case, as expected and not rendered, and a loop-test statement check pins the sentence.
- **Drafted issue:**
  - **Title:** Set a dropped draft's reason apart from a restatement that ends in a list
  - **Found:** When a finding is left to the person (or decided in a human review pass) and its drafted issue is then dropped with a reason, Redline posts the decision's restatement and then that reason, in the finding's reply and on its handoff line. `postedSentence` in `workflows/redline-loop.js` joins the two free texts with only an empty line when the restatement has several lines. So a restatement that ends in a list (`Track it:` then `- in an issue` and `- after the merge`) followed by a reason that opens with the same marker (`- not worth it`) is drawn as one list, the reason as its third item; on a handoff line it becomes an item of the nested list. Every word still shows; only the block the reason sits in changes. An ordered list followed by a reason with the same delimiter does the same. This was traced through the code and CommonMark's list rules, not rendered.
  - **Why not here:** The join predates the pull request where it was found (#167): `main`'s `postedSentence` joined set-apart pieces the same way. A separator between the two texts changes the body of a reply and a handoff line, which `redline-gh.sh`'s readers and each older release's readers read, and the layout GitHub draws. That pull request measured every body it changed under thirteen older releases and through GitHub's renderer, which no role in a Redline round can run. README Known limits names the case meanwhile.
  - **Proposed fix:** In `postedSentence`, write the workflow's `<!-- -->` line between a set-apart free text and the free text that follows it, indented two inside a handoff item, on every such join and never after a test of the text, as `issueDraft` does under a draft's found (#145). Run this release's readers and the older releases' on the new reply bodies, render a left reply, a left handoff line and a human pass's decided line with a restatement ending in each kind of list, pin it with a loop case (a left finding whose notes end in `- after the merge` and whose drop notes are `- not worth it`, the reply holding `- after the merge`, an empty line, `<!-- -->`, an empty line and `- not worth it`), and take the Known limits line out.

Decided by: redline

## Standards retrospective (proposed)

- **R3-5:** a missing line. Nothing in `agent-os/standards/` says that a table of the places a free text is laid beside measures it against another free text as well as against the workflow's lines: `workflow/agents.md` line 50 says a layout holds by what the writer always writes, and line 52 that a construct is settled by its class, but neither names the neighbour this round found. Proposed: a new bullet at the end of `agent-os/standards/workflow/agents.md` (after line 56), this drafted wording:

  > - The places a free text is laid beside are measured against every neighbour it can have, another free text included, never only the workflow's own lines: the #145 spec's Table F ran each text's endings against the lines the workflow writes after it, and missed a decision's restatement of several lines followed by the reason the person gave for dropping its draft, two free texts `postedSentence` sets apart by an empty line only, so a reason that opens with the restatement's list marker is drawn as one more item of its list (#167, R3-5, deferred; README Known limits names it)

- **R3-1:** already in a standard. `process/docs-gate.md` line 20: "A sentence the docs keep about what a reader was shown before a change is read off the base's code, through every branch of its condition, never off a summary of it". The four sentences said where a summary sits without reading `main`'s `reviewBody` for a summary that is itself a heading line. Line 23 (a list a reader meets in more than one place is checked item by item whenever any copy is written) and line 25 (the sweep) are what Task 2 applies.
- **R3-3:** already in a standard. `process/docs-gate.md` line 17 has every build default that says what the rule does with a kind of input read against the docs, for every form the rule treats apart, and line 25 the sweep.
- **R3-4:** no change. One unreachable branch left by one change, found by review; a rule that a change removes the branches it makes unreachable would restate ordinary review.
- **R3-2:** no change. Whether this repository adopts a standard for agent-written PR descriptions is the person's choice, not a lesson of this round.

## Context

- **Visuals:** None.
- **References:** see `references.md`.
- **Product alignment:** N/A (Unattended answer 4).

## Standards Applied

- `workflow/agents.md`: the shaper decides, and a person is asked in named cases only (line 9); a layout holds by what the writer always writes (line 50); a construct is settled by its class (line 52).
- `testing/tests.md`: statements pinned by key phrase, and a plan that rewords one names its check (line 17); a case and a neighbouring case (line 30); red before green, and a pin that already held is said so (line 36); counts read off the run (line 38).
- `process/docs-gate.md`: the Docs entry (lines 5 and 10); `docs/scripts.md` quotes every script header verbatim (line 16); a build default is read against the docs (line 17); an unmeasured behaviour is stated as expected and listed under Known limits (line 18); a sentence about what an older release posted is read off the base's code (line 20); a list a reader meets in more than one place is checked whenever any copy is written (line 23); a sweep searches the words such a sentence uses (line 25).
- `process/release.md`: the version stays 0.6.1 (line 5).
- `prompts/attribution.md`: the commits and the spec carry Redline's label only.
