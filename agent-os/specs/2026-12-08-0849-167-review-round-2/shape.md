# PR #167 Review Round 2 — Shaping Notes

Shaped by Redline in unattended mode, for review round 2 of PR #167 (issues #145, #151, #152), from the round's one finding (`redline/round-2-review.json`, `redline/round-2-findings.json`). Line numbers are at `33b8652`, the head of the branch. Corrected once after the plan approver's adjustment 1 (Decisions, R2-1, "After the plan approver's adjustment").

## Scope

One finding, R2-1: `postedBlock` in `workflows/redline-loop.js` reads an indented block as a line of four spaces or a line that begins with a tab (`const INDENTED = /^(?: {4}|\t)/`, line 1830). A line of one to three spaces and then a tab reaches column four too, as GitHub counts a tab, so after an empty line GitHub draws it as an indented code block while the scan escapes it as prose, and its code shows `&lt;b>` and `@&#8288;sam`. The pull request routes the review's summary through the block rule for the first time (#152, line 1496), so the summary now meets it too.

Nothing else is in scope.

## Unattended answers

1. **Is "four spaces or a tab" a choice a spec made, which a fix would undo?** No. The #88 spec's plan states the rule as a transcription of GitHub's, with no word on the spaces before a tab (`agent-os/specs/2026-11-30-0735-88-multi-line-posted-text-newline-rule/plan.md` line 147): "**indented block:** a line of four spaces or a tab after a blank line or at the start, when no list item and no footnote definition comes before it in the text". The code's own docblock for `untabbed`, in the same function's file (lines 1904-1905), says how GitHub counts: "A line with the tabs of its indent written as spaces, to the next multiple of four as GitHub counts them." And `DEEP_FENCE` (line 1828) already reads an indent of any spaces before a tab (`[ \t]*\t`). The code disagrees with its own stated reading of GitHub, so the disagreement is the finding to fix. No spec decision is undone.
   Decided by: redline
2. **Does the pull request promise the summary's code as written?** Yes. The PR description, "The summary in a quote (#152)": "A summary written as a list or as several paragraphs is shown as written, behind a quote bar, with its code as written." The fix makes that hold for a code line indented by spaces and a tab.
   Decided by: redline
3. **Visuals, references, product context.** No visuals. References are in `references.md`. Product context was not needed: the finding is one scan rule inside a function the pull request already changed, and no product goal turns on it.
   Decided by: redline
4. **Standards.** Read from `agent-os/standards/`: `workflow/agents.md` (lines 9 and 52), `testing/tests.md` (lines 30, 36 and 38), `process/docs-gate.md` (lines 5, 10, 18 and 25), `process/release.md` (line 5) and `prompts/attribution.md`. They are copied in `standards.md`.
   Decided by: redline
5. **Does an unrendered rendering the scan now keeps raw need a README Known limits line?** Yes. `process/docs-gate.md` line 18: "A behaviour a spec records as unmeasured is stated as expected, never as fact, everywhere a reader meets it (the README, `docs/`, a line the skill says), and README Known limits lists every case of it". This spec records GitHub's drawing of a line of up to three spaces and a tab as not rendered, and the #88 spec rendered only four spaces and a lone tab (`agent-os/specs/2026-11-30-0735-88-multi-line-posted-text-newline-rule/plan.md` line 128). So it is the first unrendered form the scan keeps raw instead of escaping, and Known limits lists it, as it already lists the title `@word` sentence and the R3-1 and R3-4 expectations. Settled by the plan approver's adjustment 1, applied in Task 2.
   Decided by: redline

## Decisions

### R2-1: read a line of up to three spaces and a tab as an indented block — fix

**What was checked.**

- `workflows/redline-loop.js` lines 1826-1879 (`postedBlock`), 1886-1915 (`fenceOpening`, `emptyLine`, `delimiterRow`, `untabbed`), 1609-1650 (`postedText`, `escaped`, `inert`, `unfenced`), 1485-1497 (`reviewBody`'s summary). The trace in the finding holds line by line: for `Notes:\n\n  \t<b>x</b> for @sam`, line 3 fails `INDENTED` (it begins with a space, and ` {4}` needs four) and `fenceOpening`, so the prose loop collects it and `postedText` escapes it. Under `quote: true`, `inQuote` writes it through `untabbed` as `>     &lt;b>x&lt;/b> for @&#8288;sam`.
- The reviewer's reproduction, `/tmp/redlinerepro/reviewer-r2-repro.mjs`, runs exactly those inputs. It could not be run here: the guard refuses `node` to the shaper. Task 2's red run is the measurement.
- `tests/loop-test.mjs` lines 2726-2812 (the block cases) and 2850-2860 (the summary cases). The indented cases use four spaces and a lone tab only (lines 2762-2763), so no case reaches the form.
- `tests/gh-fixtures/summary-quote.json` and `tests/gh-fixtures/draft-line.json` hold no line of a space before a tab (`grep -c " \\t"` printed 0 for each), so no fixture's posted body moves and `tests/gh-test.sh` is not touched.
- Open issues: `scripts/redline-gh.sh issues-search "indented tab"` and `issues-search "INDENTED"` returned nothing.

**Proportionality.**

- **Likelihood and visibility.** Low. It needs an agent's free text to indent a line with one to three spaces and then a tab, after an empty line or inside such a block. When it fires, a code line shows `&lt;`, `&amp;` and `@&#8288;` where the writer typed `<`, `&` and `@`. No live tag or mention results. Not observed on a posted review.
- **Cost.** One character class in one regex constant, a comment of the rule, one sentence of `docs/running.md`, one sentence of README Known limits, and three loop-test cases. Every code and test file is one the pull request already changed; the README and `docs/running.md` are its docs. No new dependency, helper or abstraction.
- The fix is in proportion.

**Instance or class.** The cause is the constant `INDENTED` in `workflows/redline-loop.js`: it lists two literal indents where GitHub counts columns. It is read in two places, the opening test (line 1866) and the loop that keeps a block through its last indented line (line 1867). Both go through the constant, so changing it closes both. Every call of `postedBlock` goes through the same scan: a description, a proposed fix, a draft's found, why and fix, a reply's text, a handoff item and the summary. So they are all closed at the one place too. The scan's other indent tests were read against GitHub's rule, and none counts a tab wrong:

- `DEEP_FENCE` (line 1828) already takes `[ \t]*\t`.
- `untabbed` (line 1906) counts a tab to the next multiple of four.
- `fenceOpening`, the closing-fence pattern (line 1855), `LIST_OR_NOTE` (line 1829) and `unfenced` (line 1648) allow up to three spaces and no tab, which is right: a tab there reaches column four, and a fence, a list marker or a footnote label indented four is none.

Those were read, not run (the shaper cannot run `node`), so this is not recorded as a sweep. The outcome is `one-place`, where `workflows/redline-loop.js`.

**The change (Task 2).**

- `const INDENTED = /^(?: {4}| {0,3}\t)/`.
- The rule's comment above `postedBlock` (lines 1787-1789) and the indented block's sentence in `docs/running.md` ("How the review is posted", line 269) say the same thing: four columns, by four spaces or by up to three spaces and a tab.
- What GitHub draws for the spaces-and-tab form is CommonMark's tab rule (its Tabs examples), which `untabbed` and `DEEP_FENCE` already follow. It is not rendered, so the docs state it as expected (`process/docs-gate.md` line 18).
- README Known limits gains one sentence, in the fence sub-bullet of "Free text is posted escaped, and that has costs.", right after the R3-4 sentence. The reason is `process/docs-gate.md` line 18: the same line that has the docs state the rendering as expected also has Known limits list every case of it (Unattended answer 5). The sentence says the line is posted as written, that GitHub is expected to draw it as code by CommonMark's tab rule, that this was not rendered (#167, R2-1), and that if GitHub drew it as prose its tag would be live and its `@word` would notify.
- The sentences that state the rule were swept (`process/docs-gate.md` line 25) in `docs/`, `README.md`, `CONTRIBUTING.md`, `agents/`, `skills/`, the workflow and the tests' comments, for `spaces or a tab`, `four spaces or`, `or by a tab` and `indented by a tab`. The two that state it are the comment at line 1787 and `docs/running.md` line 269, and both change. The others are about a fence indented by a tab, which `DEEP_FENCE` already reads with spaces before it (`docs/running.md` line 271, README line 124, `tests/loop-test.mjs` line 2771), or about a tab kept inside a list item, which `untabbed` already counts (`tests/loop-test.mjs` lines 4047 and 4060). They hold.
- The version stays `0.6.1`. The pull request bumped it once, and a review round adds no bump.

**After the plan approver's adjustment.** Adjustment 1 named Task 2: the plan applied only half of `process/docs-gate.md` line 18, stating the rendering as expected in `docs/running.md` while saying README Known limits gains nothing. Decided again: still `fix`, cause still `one-place` in `workflows/redline-loop.js`, and Task 2 now also changes `README.md` (Change 6, its proof greps, its Docs entry and Task 3 step 10). The earlier line "README Known limits gains nothing, since the fix closes the gap instead of naming it" is replaced by the README bullet above: the fix closes the scan's gap, but the rendering it relies on is unmeasured, and that is what Known limits lists. `README.md` is removed from the plan's "What this plan does not touch"; Change 6 says that no other line of it changes. The anchors were read again at `33b8652` on the resumed attempt: `grep -c "R3-4);" README.md` printed 1, `grep -c "#167" README.md` printed 0, `grep -c "(#167, R2-1)" tests/loop-test.mjs` printed 0, and `grep -c "lines of four spaces or a tab"` printed 1 in each of `workflows/redline-loop.js` and `docs/running.md`, so every proof grep's count after the change follows from those.

Decided by: redline

### As built: the loop count rose by four, not three

The plan's "Counts" said Task 2 adds three loop checks. The runs read otherwise: round 1 ended at `2358`, the red run read `2360 checks passed, 2 failed` and the green run `2362 checks passed, 0 failed`, four more. The fourth is not a case this round wrote: every scenario run through `go` in `tests/loop-test.mjs` that reaches Finish adds `the run-record commit is the last call, after the closing step`, and the summary case is one new scenario. The cases and the code are as the plan gives them; only the expected count differed.

Decided by: redline

## Declined

None.

## Deferred

None.

## Standards retrospective (proposed)

- **R2-1:** a missing line. Nothing in `agent-os/standards/` says that a test for a Markdown indent counts columns: `grep -rn "multiple of four\|columns" agent-os/standards` found nothing. Proposed: a new bullet at the end of `agent-os/standards/workflow/agents.md` (after line 55), this drafted wording:

  > - A test the workflow makes of a Markdown indent counts columns as GitHub does, a tab to the next multiple of four, never a list of literal indents: `postedBlock`'s `INDENTED` knew four spaces and a lone tab, so a line of up to three spaces and a tab after an empty line was escaped as prose while GitHub draws it as code, its entities showing, and the summary's quote met it once #152 sent the summary through the block rule; `DEEP_FENCE` and `untabbed` in the same file already counted columns (#167, R2-1)

  Already in a standard: the fix's test lands red before green (`testing/tests.md` line 36), a neighbouring case beside it (line 30), a sentence that states the behaviour is swept in the code's comments and the docs (`process/docs-gate.md` line 25), which is why the comment at 1787 and `docs/running.md` change with the code, and an unrendered behaviour is listed under README Known limits (`process/docs-gate.md` line 18), which the plan approver's adjustment applied; that line already says it, so the slip is not a missing standard.

## Context

- **Visuals:** None.
- **References:** see `references.md`.
- **Product alignment:** N/A (Unattended answer 3).

## Standards Applied

- `workflow/agents.md`: the shaper decides, and a person is asked in named cases only (line 9). A construct is settled by its class (line 52): here the class is one constant, closed where it lives.
- `testing/tests.md`: a case and a neighbouring case (line 30), red before green (line 36), counts read off the run (line 38).
- `process/docs-gate.md`: the Docs entry (lines 5 and 10). A behaviour that was not rendered is stated as expected, and README Known limits lists it (line 18). The sentences that state the rule are swept in comments and docs (line 25).
- `process/release.md`: the version stays 0.6.1 (line 5).
- `prompts/attribution.md`: the commit and the spec carry Redline's label only.
