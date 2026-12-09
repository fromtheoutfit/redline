# PR #167 review round 2: read a line of up to three spaces and a tab as an indented block

Spec folder: `agent-os/specs/2026-12-08-0849-167-review-round-2/`

Shaped by Redline in unattended mode, for review round 2 of PR #167 (issues #145, #151, #152), from the round's one finding (`redline/round-2-review.json`, `redline/round-2-findings.json`). Corrected once after the plan approver's adjustment 1 (`shape.md`, Decisions, R2-1, "After the plan approver's adjustment").

## Dispositions

- **`fix`**, one task:
  - R2-1 (Task 2): `postedBlock`'s `INDENTED` takes a line of up to three spaces and a tab as an indented block, as GitHub counts a tab. Its cause is `one-place` (`shape.md`, Decisions, R2-1). README Known limits states the expected rendering of that line, since it was not rendered.
- No `decline`, no `defer`, no `ask`.

## Conventions

- **Commits** follow "Git rules for Redline agents" in `README.md`. That means:
  - the `redline:` prefix;
  - one commit per finding, files staged by name;
  - the spec folder in its own first commit, and the As built notes in the last.
  - The finding commit opens `redline: R2-1` and ends `(#145)`. No commit subject holds a bare `@word`.
- **Line numbers** are at `33b8652`, the head of the branch. Each change also names its anchor by text.
- **Text in this plan that holds a backtick** is given in a fenced block, so what is quoted is exactly what is meant. In these blocks `\t` and `\n` are the two characters as they stand in the JavaScript source, never a typed tab or line break.
- **New comment lines** are written line for line as given, never reflowed, since the proof greps one line.

## What this plan does not touch

- `agents/`, `skills/`, `templates/`, `hooks/`, `.claude-plugin/`, `.claude/`, every file under `scripts/`, and every file under `docs/` but `docs/running.md`.
- `tests/gh-test.sh` and the fixtures under `tests/gh-fixtures/`. No fixture holds a space before a tab, so no posted body a reader is held to moves.
- The gate's backticked text: nothing is restamped.
- The version. It stays `0.6.1`: the pull request bumped it once, and a review round adds no bump.
- The pull request's own spec folder (`agent-os/specs/2026-12-07-2034-145-151-152-rendering-batch/`), round 1's spec folder and the pull request's description.

## The plugin's own files

Task 2 changes:

- one regex constant in `postedBlock` in `workflows/redline-loop.js`, and the comment above it that states the rule;
- one sentence of `docs/running.md`;
- one sentence added to a sub-bullet of README "Known limits";
- three cases in `tests/loop-test.mjs`.

No other file under `scripts/`, `workflows/`, `agents/`, `skills/`, `templates/`, `hooks/` or `.claude-plugin/` changes, and no task adds a config key, subcommand, allow rule or exit code.

## Running the plan

- **Snapshot for the gate:** `/Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-12-08-0849-167-review-round-2/redline/snapshot.json`.
- Run every command below from the repository root. Each is a plain pipeline. The harnesses run only through `.claude/redline/checks.sh`.
- **Task 2 is red before green.**
  1. Add its cases first.
  2. Run the gate, and see the two cases it names as red fail and its neighbour pass.
  3. Then change the code and the docs, and run the gate again.
- **Counts.** Round 1's As built read `tests/loop-test.mjs` at `2358 checks passed, 0 failed` and `tests/gh-test.sh` at `457 passed, 0 failed`. Task 2 adds three loop checks and no gh case. The counts recorded are the ones read off each run's summary line, never these.

---

## Task 1: Save spec documentation

Commit the spec folder as it stands (`plan.md`, `shape.md`, `standards.md`, `references.md`; never anything under `redline/`) on its own: `redline: save review round 2 spec for PR #167 (#145)`.

**Files:**
- `agent-os/specs/2026-12-08-0849-167-review-round-2/plan.md`
- `agent-os/specs/2026-12-08-0849-167-review-round-2/shape.md`
- `agent-os/specs/2026-12-08-0849-167-review-round-2/standards.md`
- `agent-os/specs/2026-12-08-0849-167-review-round-2/references.md`

## Task 2: R2-1 — read a line of up to three spaces and a tab as an indented block

**Files:**
- `tests/loop-test.mjs`
- `workflows/redline-loop.js`
- `docs/running.md`
- `README.md`

**Step 1, the cases (red first).** In `tests/loop-test.mjs`:

**Change 1.** The `blocks` list of the block rule's cases (it opens at line 2739, `const blocks = [`). Add two entries at its end, after the last entry, `['four spaces right after a thematic break are prose (#144, R3-4)', ...]` (line 2806), and before the `]` that closes the list. Appending keeps every earlier case's id. The comment and the two entries:

```
      // A line of up to three spaces and a tab reaches column four, since GitHub counts a tab to
      // the next multiple of four: after an empty line it opens an indented block, and such lines
      // continue one. Two spaces alone are prose, the neighbour that must not change (#167, R2-1).
      ['a line of up to three spaces and a tab after a blank line opens an indented block, and lines of that form continue it (#167, R2-1)', 'p\n\n \t' + X + '\n  \t' + X + '\n   \t' + X + '\n\n' + X, 'p\n\n \t' + X + '\n  \t' + X + '\n   \t' + X + '\n\n' + E],
      ['two spaces after a blank line are prose (#167, R2-1)', 'p\n\n  ' + X, 'p\n\n  ' + E],
```

**Change 2.** After the `for` loop of summaries that begin with a fence run (its check is at line 2859, `posted block: a summary that begins with ${what} is posted inside the quote, ...`), and before the comment `// The summary in a quote (#152): tests/gh-fixtures/summary-quote.json holds one review a` (line 2861), add this block:

```
    // A summary line of two spaces and a tab after an empty line is an indented block inside the
    // quote: kept as written, its tab written as spaces after `> `, so GitHub shows its code as
    // typed (#167, R2-1).
    {
      const tabbed = await go('posted block: a summary with a line of two spaces and a tab after an empty line', baseArgs, { reviews: [[f('R1-1', 'correctness')], []], summary: ['Notes:\n\n  \t<b>x</b> for @sam'], commitIds: [['R1-1']] })
      const tabbedBody = review(tabbed.calls, 'post r1').body
      check('posted block: a summary line of two spaces and a tab after an empty line is an indented block in the quote, its code as written (#167, R2-1)', tabbedBody.includes('\n\n> Notes:\n>\n>     <b>x</b> for @sam\n\n### Correctness (1)\n\n- **R1-1** '), tabbedBody)
    }
```

In the expected text, `>     <b>` is `>`, one space, then the four spaces `untabbed` writes for the two spaces and the tab.

**The red run.** Run `.claude/redline/checks.sh /Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-12-08-0849-167-review-round-2/redline/snapshot.json`.

- The loop check fails, with these two checks red:
  - `posted block: a line of up to three spaces and a tab after a blank line opens an indented block, and lines of that form continue it (#167, R2-1)`. As the code stands, each of the three lines is escaped as prose, so the body holds `&lt;b>x&lt;/b> @&#8288;param` after each.
  - `posted block: a summary line of two spaces and a tab after an empty line is an indented block in the quote, its code as written (#167, R2-1)`. As the code stands, the line is posted as `>     &lt;b>x&lt;/b> for @&#8288;sam`.
- `posted block: two spaces after a blank line are prose (#167, R2-1)` passes, the neighbour.
- Record the loop summary line as it reads.

**Step 2, the code and the docs.** In `workflows/redline-loop.js`:

**Change 3.** In `postedBlock` (line 1830), this line

```
  const INDENTED = /^(?: {4}|\t)/
```

becomes

```
  const INDENTED = /^(?: {4}| {0,3}\t)/
```

Both uses read the constant: the opening test at line 1866 and the loop at line 1867. Nothing else in the function changes.

**Change 4.** The rule's comment above `postedBlock`. Lines 1787-1789 now read:

```
// - An indented block: the lines of four spaces or a tab that follow an empty line, when no list
//   marker and no footnote label came before them. After one of those GitHub reads such a line as
//   the item's text, and right after a line of prose as more of that prose.
```

They become these five lines:

```
// - An indented block: the lines indented four columns that follow an empty line, by four spaces
//   or by up to three spaces and a tab, since GitHub counts a tab to the next multiple of four as
//   untabbed does (#167, R2-1), when no list marker and no footnote label came before them. After
//   one of those GitHub reads such a line as the item's text, and right after a line of prose as
//   more of that prose.
```

**Change 5.** `docs/running.md`, "How the review is posted", the indented block item (line 269). Change only its first sentence. Now it reads:

```
  - **An indented block** is the lines of four spaces or a tab that follow an empty line, when no list item and no footnote came before them in the text.
```

It becomes:

```
  - **An indented block** is the lines indented four columns that follow an empty line, when no list item and no footnote came before them in the text: four spaces, or up to three spaces and a tab, since GitHub counts a tab to the next multiple of four (CommonMark's tab rule; expected for the spaces before a tab, not rendered; #167, R2-1).
```

The rest of the line, from ` GitHub also starts one directly after a line that leaves no paragraph open` to its end, stays as written.

**Change 6.** `README.md`, "Known limits", the bullet **Free text is posted escaped, and that has costs.**, its sub-bullet that opens `a text of several lines with a fence the scan cannot place` (line 124). That sub-bullet ends with the R3-4 sentence, whose last characters are:

```
not rendered as posted; #144, R3-4);
```

They become (one line, nothing else on the sub-bullet changes):

```
not rendered as posted; #144, R3-4). A line of up to three spaces and a tab directly after an empty line, and each such line that continues an indented block, is posted as written, like a line of four spaces: GitHub is expected to draw it as code, since CommonMark counts a tab to the next multiple of four (not rendered; #167, R2-1), and if GitHub drew it as prose instead, a tag in it would be live and an `@word` in it would notify;
```

`R3-4);` occurs once in `README.md` at `33b8652` (`grep -c "R3-4);" README.md` printed 1), so the anchor is unique. No other line of `README.md` changes.

**The green run.** Run the gate again with the snapshot.

- The loop check reads `N checks passed, 0 failed`, its N three more than the count before the cases were added.
- The gh check is unchanged.
- Record both summary lines as they read.

**Proof greps,** each with the count it prints:

- `grep -cF "const INDENTED = /^(?: {4}| {0,3}\t)/" workflows/redline-loop.js` prints 1;
- `grep -c "lines of four spaces or a tab" workflows/redline-loop.js` prints 0;
- `grep -c "by up to three spaces and a tab, since GitHub counts a tab" workflows/redline-loop.js` prints 1;
- `grep -c "lines of four spaces or a tab" docs/running.md` prints 0;
- `grep -c "four spaces, or up to three spaces and a tab, since GitHub counts a tab" docs/running.md` prints 1;
- `grep -c "is posted as written, like a line of four spaces: GitHub is expected to draw it as code" README.md` prints 1;
- `grep -c "#167, R2-1" README.md` prints 1;
- `grep -c "R3-4);" README.md` prints 0;
- `grep -c "(#167, R2-1)" tests/loop-test.mjs` prints 5.

**Docs.** `workflows/redline-loop.js`:
- `docs/running.md`, "How the review is posted", the indented block item, updated in this task's commit;
- README "Known limits", the bullet "Free text is posted escaped, and that has costs.", its fence sub-bullet: one sentence stating as expected, not rendered, how GitHub draws a line of up to three spaces and a tab, updated in this task's commit (`process/docs-gate.md` line 18: a behaviour recorded as unmeasured is listed under Known limits).

**Commit:** `redline: R2-1 read a line of up to three spaces and a tab as an indented block (#145)`.

## Task 3: Verification Gate

Gate steps 1 to 9: run `.claude/redline/checks.sh /Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-12-08-0849-167-review-round-2/redline/snapshot.json` until it exits 0; its JSON is the evidence.

Steps 10, 11, 12 and 13 stay as written:

- **10. Docs.** One entry, for the one task that changes a file under `workflows/`:
  - Task 2: `workflows/redline-loop.js`:
    - `docs/running.md`, "How the review is posted", the indented block item, updated in Task 2's commit;
    - README "Known limits", the bullet "Free text is posted escaped, and that has costs.", its fence sub-bullet, which gains the sentence on a line of up to three spaces and a tab (expected, not rendered), updated in Task 2's commit.

  No task adds a config key, subcommand, allow rule or exit code.
- **11. Version.** `0.6.1` in `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` and `REDLINE_VERSION`, unchanged. The pull request bumped it, and no template body, allow entry or unattended-section body changes this round.
- **12. Standards retrospective.** The list under "Standards retrospective (proposed)" in `shape.md`, as the standards approver approves it.
  - It is applied after the finding commit, in its own commit: `redline: record the round 2 review lessons in the standards (#145)`.
  - Its file: `agent-os/standards/workflow/agents.md`.
  - The edited line is read back in whole.
  - If the approver approves none, "Standards retrospective: no changes" goes under Decisions in `shape.md` instead, in the step 13 commit.
- **13. Spec folder.** `plan.md` gains an As built section in the last commit: `redline: record the as-built state of review round 2 for PR #167 (#145)`. It records:
  - each task's commit;
  - Task 2's red and green loop counts, read off their summary lines, and which checks were red on the red run;
  - Task 2's proof greps, as they printed;
  - the final gate run's loop and gh counts, read off their summary lines.

  Any deviation is recorded under Decisions in `shape.md`. Its files:
  - `agent-os/specs/2026-12-08-0849-167-review-round-2/plan.md`
  - `agent-os/specs/2026-12-08-0849-167-review-round-2/shape.md`

---

## As built

**Commits.**

- Task 1: `44ec552` `redline: save review round 2 spec for PR #167 (#145)`.
- Task 2: `dc2189e` `redline: R2-1 read a line of up to three spaces and a tab as an indented block (#145)`.
- Task 3 step 12: `d66f585` `redline: record the round 2 review lessons in the standards (#145)`. The approved bullet was added at the end of `agent-os/standards/workflow/agents.md` as drafted, and read back in whole.
- Task 3 step 13: this commit, `redline: record the as-built state of review round 2 for PR #167 (#145)`.

**Task 2, the red run** (the cases added, the code as at `33b8652`): loop `2360 checks passed, 2 failed`. The two red checks were the two the plan named:

- `posted block: a line of up to three spaces and a tab after a blank line opens an indented block, and lines of that form continue it (#167, R2-1)`;
- `posted block: a summary line of two spaces and a tab after an empty line is an indented block in the quote, its code as written (#167, R2-1)`.

The neighbour, `posted block: two spaces after a blank line are prose (#167, R2-1)`, passed. Every other check of the gate exited 0 (its gh summary line was not kept, since a passing check's output is not printed and the next run replaced the kept result).

**Task 2, the green run** (the code and the docs changed): loop `2362 checks passed, 0 failed`, gh `457 passed, 0 failed`. The loop count is four more than round 1's `2358`, where the plan's "Counts" expected three: the summary case's `go` call adds its own check, `the run-record commit is the last call, after the closing step` (`tests/loop-test.mjs`, in `go`). See `shape.md`, Decisions, "As built".

**Task 2, the proof greps,** as they printed after the change:

- `grep -cF "const INDENTED = /^(?: {4}| {0,3}\t)/" workflows/redline-loop.js`: 1
- `grep -c "lines of four spaces or a tab" workflows/redline-loop.js`: 0
- `grep -c "by up to three spaces and a tab, since GitHub counts a tab" workflows/redline-loop.js`: 1
- `grep -c "lines of four spaces or a tab" docs/running.md`: 0
- `grep -c "four spaces, or up to three spaces and a tab, since GitHub counts a tab" docs/running.md`: 1
- `grep -c "is posted as written, like a line of four spaces: GitHub is expected to draw it as code" README.md`: 1
- `grep -c "#167, R2-1" README.md`: 1
- `grep -c "R3-4);" README.md`: 0
- `grep -c "(#167, R2-1)" tests/loop-test.mjs`: 5

**The final gate run** (`.claude/redline/checks.sh` over the snapshot, after the standards commit): every check exit 0, `unexpected_files` and `uncommitted` empty; loop `2362 checks passed, 0 failed`, gh `457 passed, 0 failed`. The version stays `0.6.1`.
