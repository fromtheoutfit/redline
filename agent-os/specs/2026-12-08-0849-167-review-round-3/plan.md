# PR #167 review round 3: where a summary sits, a tab in a summary's fence, a dead branch, a reason after a list

Spec folder: `agent-os/specs/2026-12-08-0849-167-review-round-3/`

Shaped by Redline in unattended mode, for review round 3 of PR #167 (issues #145, #151, #152), from the round's five findings (`redline/round-3-review.json`, `redline/round-3-findings.json`).

## Dispositions

- **`fix`**, three tasks:
  - R3-1 (Task 2): the `prior-findings` header, the `body_lines` comment, `docs/scripts.md` and `docs/running.md` say a one-line summary that opens `### ` (0.5.2 to 0.6.0) is the first heading itself. Cause `sweep` (`shape.md`, "R3-1 sweep").
  - R3-3 (Task 3): `postedBlock`'s comment and `docs/running.md` say a tab inside a summary's fenced block is written as spaces too, and a loop case pins it. Cause `sweep` (`shape.md`, "R3-3 sweep").
  - R3-4 (Task 4): drop `postedBlock`'s unreachable first-line branch. Cause `one-place`.
- **`defer`**, one with a mitigation task:
  - R3-5 (Task 5): README Known limits names a reason that joins a restatement's list; the drafted issue is in `shape.md`, "Deferred".
- **`decline`**, no task:
  - R3-2: this repository has no standard for an agent-written PR description, so the round writes no `pr-body.md` (`shape.md`, "Declined", with the stale statements listed for the author).
- No `ask`.

## Conventions

- **Commits** follow "Git rules for Redline agents" in `README.md`. That means:
  - the `redline:` prefix;
  - one commit per finding, files staged by name;
  - the spec folder in its own first commit, and the As built notes in the last.
  - Each finding commit opens `redline: R3-<k>` and ends `(#145)`. No commit subject holds a bare `@word`.
- **Line numbers** are at `521e91c`, the head of the branch. Each change also names its anchor by text, since an earlier task can move a later task's lines.
- **Text in this plan that holds a backtick** is given in a fenced block, so what is quoted is exactly what is meant. In blocks of JavaScript `\t` and `\n` are the two characters as they stand in the source, never a typed tab or line break.
- **New comment and docs lines** are written line for line as given, never reflowed, since the proofs grep one line.

## What this plan does not touch

- `agents/`, `skills/`, `templates/`, `hooks/`, `.claude-plugin/`, `.claude/`, every file under `scripts/` but `scripts/redline-gh.sh`, and every file under `docs/` but `docs/running.md` and `docs/scripts.md`.
- `tests/gh-test.sh` and the fixtures under `tests/gh-fixtures/`: no reader's code changes and no posted body changes.
- The gate's backticked text: nothing is restamped.
- The version. It stays `0.6.1`: the pull request bumped it once, and a review round adds no bump.
- The pull request's own spec folder (`agent-os/specs/2026-12-07-2034-145-151-152-rendering-batch/`), the round 1 and round 2 spec folders, and the pull request's description. No `pr-body.md` is written (R3-2).

## The plugin's own files

- Task 2 changes comment lines of `scripts/redline-gh.sh` (the header and the `body_lines` comment), the header's copy in `docs/scripts.md`, one sentence of `docs/running.md`, and two checks in `tests/loop-test.mjs`.
- Task 3 changes a comment paragraph of `workflows/redline-loop.js`, one sentence of `docs/running.md`, and adds two checks to `tests/loop-test.mjs`.
- Task 4 changes three lines of code in `workflows/redline-loop.js`, with no change to any posted body.
- Task 5 adds one sub-bullet to README "Known limits" and one check to `tests/loop-test.mjs`.

No task adds a config key, subcommand, allow rule or exit code.

## Running the plan

- **Snapshot for the gate:** `/Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-12-08-0849-167-review-round-3/redline/snapshot.json`.
- Run every command below from the repository root. Each is a plain pipeline. The harnesses run only through `.claude/redline/checks.sh`.
- **Red before green.** Tasks 2, 3 and 5 add their checks first, run the gate, and see the checks each names as red fail; then they change the code or the docs and run the gate again. Task 3's pin held before the change, so it is written with the others and passes on the red run, as the task says (`testing/tests.md` line 36). Task 4 changes no behaviour: its loop count is the same before and after.
- **Counts.** Round 2's As built read `tests/loop-test.mjs` at `2362 checks passed, 0 failed` and `tests/gh-test.sh` at `457 passed, 0 failed`. Expected: Task 2 adds one loop check, Task 3 three (its two checks and the `go` scenario's own run-record check), Task 4 none, Task 5 one; no gh case. The counts recorded are the ones read off each run's summary line, never these.

---

## Task 1: Save spec documentation

Commit the spec folder as it stands (`plan.md`, `shape.md`, `standards.md`, `references.md`; never anything under `redline/`) on its own: `redline: save review round 3 spec for PR #167 (#145)`.

**Files:**
- `agent-os/specs/2026-12-08-0849-167-review-round-3/plan.md`
- `agent-os/specs/2026-12-08-0849-167-review-round-3/shape.md`
- `agent-os/specs/2026-12-08-0849-167-review-round-3/standards.md`
- `agent-os/specs/2026-12-08-0849-167-review-round-3/references.md`

## Task 2: R3-1 — say a one-line summary that opens a heading is that heading

**Files:**
- `tests/loop-test.mjs`
- `scripts/redline-gh.sh`
- `docs/scripts.md`
- `docs/running.md`

**Step 1, the checks (red first).** In `tests/loop-test.mjs`:

**Change 1.** The check at line 5313, which opens `check('statements: the docs say what is read of a title or a summary posted before 0.5.2 that holds a line break'`. In it, replace only this part

```
postedDoc.includes('A summary posted from 0.5.2 on sits before the first heading and holds none')
```

with

```
postedDoc.includes('A summary posted from 0.5.2 on is never read as a finding line')
```

The check's name and the rest of the line stay as written.

**Change 2.** Directly after the check at line 5346, which opens `check('statements: the script\'s header and docs/scripts.md say a summary from 0.6.1 is a blockquote, every line after "> " (#152)'`, add these lines:

```
  // A one-line summary posted by 0.5.2 to 0.6.0 that opens a heading is itself the body's first
  // heading line, so the lists are read from the line after it (#167, R3-1): the header, its copy
  // and docs/running.md say so, and none says any longer that every such summary sits before it.
  check('statements: the script\'s header, docs/scripts.md and docs/running.md say a one-line summary that opens a heading is that heading (#167, R3-1)', [read('scripts', 'redline-gh.sh'), read('docs', 'scripts.md')].every((doc) => doc.includes('when it opens "### ", that heading') && !doc.includes('which sits before it, is never one')) && !read('scripts', 'redline-gh.sh').includes('sits before the first heading and holds none') && postedDoc.includes('when it opens `### `, that heading itself') && !postedDoc.includes('sits before the first heading and holds none'), 'scripts/redline-gh.sh, the header and body_lines; docs/scripts.md; docs/running.md, What each reader takes')
```

**The red run.** Run `.claude/redline/checks.sh /Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-12-08-0849-167-review-round-3/redline/snapshot.json`.

- The loop check fails, with these two checks red:
  - `statements: the docs say what is read of a title or a summary posted before 0.5.2 that holds a line break`, since `docs/running.md` does not yet hold the new words;
  - `statements: the script's header, docs/scripts.md and docs/running.md say a one-line summary that opens a heading is that heading (#167, R3-1)`.
- `statements: the script's header and docs/scripts.md say a summary from 0.6.1 is a blockquote, every line after "> " (#152)` passes, the neighbour that must stay green after the rewording.
- Record the loop summary line as it reads.

**Step 2, the comments and the docs.**

**Change 3.** `scripts/redline-gh.sh`, the header's `prior-findings` entry. Lines 82-86 now read:

```
#                                  after the body's first heading line ("### ...", so a summary
#                                  posted from 0.5.2 on, which sits before it, is never one: it
#                                  is one line until 0.6.1 and from 0.6.1 a blockquote, every line
#                                  of it after "> ", #152; one posted before 0.5.2 can hold such
#                                  a line, #144, R2-2) and above
```

They become these six lines:

```
#                                  after the body's first heading line ("### ...", so a summary
#                                  posted from 0.5.2 on is never one: until 0.6.1 it is one line,
#                                  before that heading or, when it opens "### ", that heading
#                                  itself, the lists then read from the line after it, #167, R3-1,
#                                  and from 0.6.1 a blockquote, every line of it after "> ", #152;
#                                  one posted before 0.5.2 can hold such a line, #144, R2-2) and above
```

Line 87, `#                                  the first "### Not placed inline" line after that, and only with`, follows unchanged.

**Change 4.** `scripts/redline-gh.sh`, the comment above `def body_lines:`. Lines 869-873 now read:

```
            # that one, where place puts each moved comment behind its marker. A summary posted
            # from 0.5.2 on sits before the first heading and holds none: it is one line until
            # 0.6.1, and from 0.6.1 a blockquote whose every line begins with ">" (#152). So no
            # line of it is listed, whatever it reads; one posted before 0.5.2 can hold a heading
            # line, and its lines after that one are listed (#144, R2-2).
```

They become these six lines:

```
            # that one, where place puts each moved comment behind its marker. A summary posted
            # from 0.5.2 on has no line listed, whatever it reads: until 0.6.1 it is one line,
            # before the first heading or, when it opens "### ", that heading itself, so the
            # lists are read from the line after it (#167, R3-1), and from 0.6.1 a blockquote
            # whose every line begins with ">" (#152). One posted before 0.5.2 can hold a heading
            # line, and its lines after that one are listed (#144, R2-2).
```

The comment sits inside the single-quoted jq program, so it holds no single quote; none of these lines does.

**Change 5.** `docs/scripts.md` quotes the header verbatim (`process/docs-gate.md` line 16). Its lines 92-96 are the same five lines as Change 3's, and become the same six lines.

**Change 6.** `docs/running.md`, "What each reader takes", the `prior-findings` item (line 287). Replace this sentence and the start of the next:

```
A summary posted from 0.5.2 on sits before the first heading and holds none (one line until 0.6.1; from 0.6.1 a blockquote, every line of it after `> `), so it is never read as a finding line; in one posted before 0.5.2 that holds a line opening `### `, the lines after that one are read as the lists are (#144, R2-2).
```

with:

```
A summary posted from 0.5.2 on is never read as a finding line: until 0.6.1 it is one line, before the first heading or, when it opens `### `, that heading itself, so the lists are read from the line after it (#167, R3-1), and from 0.6.1 a blockquote, every line of it after `> `. In one posted before 0.5.2 that holds a line opening `### `, the lines after that one are read as the lists are (#144, R2-2).
```

The rest of the line, from ` A reply's text is read from its first line` to its end, stays as written.

**The green run.** Run the gate again with the snapshot. The loop check reads `N checks passed, 0 failed`, its N one more than round 2's count; the gh check is unchanged. Record both summary lines as they read.

**Proof greps,** each with the count it prints:

- `grep -cF 'when it opens "### ", that heading' scripts/redline-gh.sh` prints 2;
- `grep -cF 'when it opens "### ", that heading' docs/scripts.md` prints 1;
- this one, given in a block since it holds backticks, prints 1:

  ```
  grep -cF 'when it opens `### `, that heading itself' docs/running.md
  ```

- `grep -c "sits before the first heading and holds none" scripts/redline-gh.sh docs/running.md` prints 0 for each;
- `grep -c "which sits before it, is never one" scripts/redline-gh.sh docs/scripts.md` prints 0 for each;
- `grep -cF 'from 0.6.1 a blockquote, every line' scripts/redline-gh.sh docs/scripts.md` prints 1 for each;
- `grep -c "#167, R3-1" scripts/redline-gh.sh docs/scripts.md docs/running.md tests/loop-test.mjs` prints 2, 1, 1 and 2.

**Docs.** `scripts/redline-gh.sh`:
- `docs/scripts.md`, the `redline-gh.sh` header, quoted verbatim, updated in this task's commit;
- `docs/running.md`, "How the review is posted", "What each reader takes", the `prior-findings` item, updated in this task's commit.

**Commit:** `redline: R3-1 say a one-line summary that opens a heading is that heading in the prior-findings header and docs (#145)`.

## Task 3: R3-3 — say that a tab inside a summary's fenced block is written as spaces too

**Files:**
- `tests/loop-test.mjs`
- `workflows/redline-loop.js`
- `docs/running.md`

**Step 1, the checks.** In `tests/loop-test.mjs`:

**Change 1, the pin.** Directly before the line `    // The summary in a quote (#152): tests/gh-fixtures/summary-quote.json holds one review a` (line 2874), after the block of round 2's R2-1 summary case that closes at line 2873, add:

```
    // A tab inside a fenced block of a summary is written as spaces after `> `, like the tab that
    // indents any other line of it: the quote is laid over the rule's whole result, which does not
    // mark its fenced lines (the #145 spec; #167, R3-3).
    {
      const fenced = await go('posted block: a summary with a tab inside a fenced block', baseArgs, { reviews: [[f('R1-1', 'correctness')], []], summary: ['Run:\n\n```make\nall:\n\techo hi\n```'], commitIds: [['R1-1']] })
      const fencedBody = review(fenced.calls, 'post r1').body
      check('posted block: a tab inside a fenced block of a summary is written as spaces in the quote, as the docs say (#167, R3-3)', fencedBody.includes('\n\n> Run:\n>\n> ```make\n> all:\n>     echo hi\n> ```\n\n### Correctness (1)\n\n- **R1-1** '), fencedBody)
    }
```

In the expected text, `>     echo hi` is `>`, one space, then the four spaces `untabbed` writes for the tab.

**Change 2, the statement check.** Directly after the check that opens `check('statements: docs/running.md puts the review\'s summary under the block rule inside a blockquote, by the writer\'s rule (#152)'` (line 5344), add:

```
  check('statements: docs/running.md says a tab inside a summary\'s fenced block is written as spaces too, which the indented-block reason does not reach (#167, R3-3)', postedDoc.includes('and so are those of a line inside a fenced block, which that reason does not reach'), 'docs/running.md, The summary\'s quote')
```

**The red run.** Run `.claude/redline/checks.sh /Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-12-08-0849-167-review-round-3/redline/snapshot.json`.

- The loop check fails, with one check red: `statements: docs/running.md says a tab inside a summary's fenced block is written as spaces too, which the indented-block reason does not reach (#167, R3-3)`.
- `posted block: a tab inside a fenced block of a summary is written as spaces in the quote, as the docs say (#167, R3-3)` passes: it pins today's behaviour, which this task keeps, so it cannot be red first.
- Record the loop summary line as it reads.

**Step 2, the comment and the docs.**

**Change 3.** `workflows/redline-loop.js`, the `quote` paragraph of the comment above `postedBlock`. Lines 1820-1828 now read:

```
// `quote` is for the review's summary (#152): every line of what the rule returns follows `> `,
// an empty line is `>`, and the tabs of a line's indent are written as spaces, since after `> ` a
// tab no longer makes an indented block (rendered). So the summary keeps its lines, and no line
// of it can start a line a reader in redline-gh.sh takes, whatever it holds: each begins with
// `>`. That is the writer's rule and nothing is scanned for it. GitHub ends every block inside a
// quote where the quote ends, so a fence or a list in a summary takes none of the lines the
// workflow writes under it. A text the scan escapes whole is a quote already and is returned as
// it is, one quote and not two. Under `quote` a text of one line goes behind `> ` like any
// other.
```

They become these eleven lines:

```
// `quote` is for the review's summary (#152): every line of what the rule returns follows `> `,
// an empty line is `>`, and the tabs of a line's indent are written as spaces, since after `> ` a
// tab no longer makes an indented block (rendered). Those of a line inside a fenced block are
// too, which that reason does not reach: the quote is laid over the rule's whole result, which
// does not mark its fenced lines (the #145 spec; #167, R3-3). So the summary keeps its lines, and
// no line of it can start a line a reader in redline-gh.sh takes, whatever it holds: each begins
// with `>`. That is the writer's rule and nothing is scanned for it. GitHub ends every block
// inside a quote where the quote ends, so a fence or a list in a summary takes none of the lines
// the workflow writes under it. A text the scan escapes whole is a quote already and is returned
// as it is, one quote and not two. Under `quote` a text of one line goes behind `> ` like any
// other.
```

The line after it, `function postedBlock(text, { inline = false, item = false, quote = false } = {}) {`, is unchanged. No code changes in this task.

**Change 4.** `docs/running.md`, "How the review is posted", the paragraph "The summary's quote (#152)" (line 277). Replace this sentence:

```
The tabs of a line's indent are written as spaces, since after `> ` a tab no longer makes an indented block.
```

with:

```
The tabs of a line's indent are written as spaces, since after `> ` a tab no longer makes an indented block, and so are those of a line inside a fenced block, which that reason does not reach: the quote is laid over the rule's whole result, which does not mark its fenced lines (the #145 spec; #167, R3-3).
```

Nothing else on the line changes.

**The green run.** Run the gate again with the snapshot. The loop check reads `N checks passed, 0 failed`, its N three more than Task 2's green count; the gh check is unchanged. Record both summary lines as they read.

**Proof greps,** each with the count it prints:

- `grep -c "which that reason does not reach" workflows/redline-loop.js docs/running.md` prints 1 for each;
- `grep -c "#167, R3-3" workflows/redline-loop.js docs/running.md tests/loop-test.mjs` prints 1, 1 and 3.

**Docs.** `workflows/redline-loop.js`:
- `docs/running.md`, "How the review is posted", "The summary's quote (#152)", updated in this task's commit;
- README "Known limits", the sub-bullet "inside code, a carriage return is posted as a newline, and in a list item … or in a summary's quote a tab that indents a line is posted as spaces", which already covers a fenced line: unchanged.

**Commit:** `redline: R3-3 say a tab inside a summary's fenced block is written as spaces too (#145)`.

## Task 4: R3-4 — drop postedBlock's unreachable first-line branch

**Files:**
- `workflows/redline-loop.js`

The anchors below are given by text, since Task 3 moved these lines down by two.

**Change 1.** In `postedBlock`, delete this line (line 1839 at `521e91c`):

```
  const own = after
```

**Change 2.** The line after it (line 1840 at `521e91c`):

```
  const laid = (rows, apart) => (apart ? '\n\n' : '') + (item ? rows.map((row, i) => (emptyLine(row) ? '' : i === 0 && !apart ? row : `  ${untabbed(row)}`)).join('\n') : rows.join('\n'))
```

becomes:

```
  const laid = (rows, apart) => (apart ? '\n\n' : '') + (item ? rows.map((row) => (emptyLine(row) ? '' : `  ${untabbed(row)}`)).join('\n') : rows.join('\n'))
```

**Change 3.** The function's last line before its closing brace (line 1885 at `521e91c`):

```
  return inQuote(laid(out, own))
```

becomes:

```
  return inQuote(laid(out, after))
```

`quoted` (`laid([...], after)`) is unchanged. Nothing else changes.

**The run.** Run `.claude/redline/checks.sh /Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-12-08-0849-167-review-round-3/redline/snapshot.json`. Every check exits 0, and the loop count is the same as Task 3's green count: the refactor changes no posted body, and the item cases already pin the layout. Record the loop summary line.

**Proof greps,** each with the count it prints:

- `grep -c "const own = after" workflows/redline-loop.js` prints 0;
- `grep -cF 'i === 0 && !apart' workflows/redline-loop.js` prints 0;
- `grep -cF 'return inQuote(laid(out, after))' workflows/redline-loop.js` prints 1.

**Docs.** `workflows/redline-loop.js`: no reader-facing change. The task removes a branch no call reaches; every posted body is the same byte for byte, which the unchanged loop count shows.

**Commit:** `redline: R3-4 drop postedBlock's unreachable first-line branch (#145)`.

## Task 5: R3-5 (deferred) — name a reason that joins a restatement's list in Known limits

**Files:**
- `tests/loop-test.mjs`
- `README.md`

**Step 1, the check (red first).** In `tests/loop-test.mjs`, directly after the check that opens `check('statements: the README states the renders that were not measured as expected, never as fact'` (line 5301), add:

```
  // A reason right after a restatement that ends in a list (#167, R3-5): postedSentence sets the
  // two free texts apart by an empty line only, so a reason that opens with the list's marker is
  // expected to join the list; traced, not rendered, and deferred, so Known limits says so.
  check('statements: the README says a reason right after a restatement that ends in a list is expected to join that list (#167, R3-5)', readme.split('\n').some((line) => line.startsWith('  - **A reason right after a restatement that ends in a list.**') && line.includes('is expected to take in a reason that opens with the same list marker as one more item of that list')), 'README.md, Known limits')
```

**The red run.** Run the gate with the snapshot. The loop check fails, with that one check red; every other check passes. Record the loop summary line.

**Step 2, the README.** In `README.md`, "Known limits", the list under "What the rule does not reach:", insert this sub-bullet as a line of its own directly before the line that begins `  - **Not measured:**` (line 140):

```
  - **A reason right after a restatement that ends in a list.** Where Redline posts a decision's restatement and then the reason given for dropping its drafted issue (a reply or a handoff line for a finding left to the person, and a human review pass's line for a decided one), only an empty line sets the reason apart when the restatement has several lines. So a restatement that ends in a list is expected to take in a reason that opens with the same list marker as one more item of that list, on a handoff line as an item of its nested list; every word still shows, and a reason that opens any other way ends the list (traced from CommonMark, not rendered; #167, R3-5).
```

No other line of `README.md` changes.

**The green run.** Run the gate again with the snapshot. The loop check reads `N checks passed, 0 failed`, its N one more than Task 4's count; the gh check is unchanged. Record both summary lines.

**Proof greps,** each with the count it prints:

- `grep -c "A reason right after a restatement that ends in a list" README.md` prints 1;
- `grep -c "#167, R3-5" README.md tests/loop-test.mjs` prints 1 and 2.

**Docs.** No file under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/` changes; the README line is the mitigation itself.

**Commit:** `redline: R3-5 name a reason that joins a restatement's list in Known limits (#145)`.

## Task 6: Verification Gate

Gate steps 1 to 9: run `.claude/redline/checks.sh /Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-12-08-0849-167-review-round-3/redline/snapshot.json` until it exits 0; its JSON is the evidence.

Steps 10, 11, 12 and 13 stay as written:

- **10. Docs.** One entry per task that changes a file under `scripts/` or `workflows/`:
  - Task 2: `scripts/redline-gh.sh`: `docs/scripts.md`, the `redline-gh.sh` header, and `docs/running.md`, "What each reader takes", both updated in Task 2's commit.
  - Task 3: `workflows/redline-loop.js`: `docs/running.md`, "How the review is posted", "The summary's quote (#152)", updated in Task 3's commit; README "Known limits" already states it, unchanged.
  - Task 4: `workflows/redline-loop.js`: no reader-facing change, since no posted body changes.

  No task adds a config key, subcommand, allow rule or exit code.
- **11. Version.** `0.6.1` in `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` and `REDLINE_VERSION`, unchanged. The pull request bumped it, and no template body, allow entry or unattended-section body changes this round.
- **12. Standards retrospective.** The list under "Standards retrospective (proposed)" in `shape.md`, as the standards approver approves it.
  - It is applied after the finding commits, in its own commit: `redline: record the round 3 review lessons in the standards (#145)`.
  - Its file: `agent-os/standards/workflow/agents.md`.
  - The edited line is read back in whole.
  - If the approver approves none, "Standards retrospective: no changes" goes under Decisions in `shape.md` instead, in the step 13 commit.
- **13. Spec folder.** `plan.md` gains an As built section in the last commit: `redline: record the as-built state of review round 3 for PR #167 (#145)`. It records:
  - each task's commit;
  - each task's red and green loop counts, read off their summary lines, and which checks were red on each red run;
  - each task's proof greps, as they printed;
  - the final gate run's loop and gh counts, read off their summary lines.

  Any deviation is recorded under Decisions in `shape.md`. Its files:
  - `agent-os/specs/2026-12-08-0849-167-review-round-3/plan.md`
  - `agent-os/specs/2026-12-08-0849-167-review-round-3/shape.md`

---

## As built

Built by the implementer as planned, with no deviation, so `shape.md` is unchanged. Counts are read off each run's summary line, the green ones from the gate's kept result, since its stdout carries a passing check's exit only.

- **Task 1:** `30eb59d`, the spec folder (`plan.md`, `shape.md`, `standards.md`, `references.md`).
- **Task 2 (R3-1):** `fedcc15`.
  - Red: loop `2361 checks passed, 2 failed`. Red checks: `statements: the docs say what is read of a title or a summary posted before 0.5.2 that holds a line break` and `statements: the script's header, docs/scripts.md and docs/running.md say a one-line summary that opens a heading is that heading (#167, R3-1)`. The neighbour (`... say a summary from 0.6.1 is a blockquote, every line after "> " (#152)`) passed.
  - Green: loop `2363 checks passed, 0 failed`, gh `457 passed, 0 failed`.
  - Proof greps: 2; 1; 1; 0 and 0; 0 and 0; 1 and 1; 2, 1, 1 and 2, each as the plan expects.
- **Task 3 (R3-3):** `b62e776`.
  - Red: loop `2365 checks passed, 1 failed`. Red check: `statements: docs/running.md says a tab inside a summary's fenced block is written as spaces too, which the indented-block reason does not reach (#167, R3-3)`. The pin, `posted block: a tab inside a fenced block of a summary is written as spaces in the quote, as the docs say (#167, R3-3)`, passed, as the plan says it must.
  - Green: loop `2366 checks passed, 0 failed`, gh `457 passed, 0 failed`.
  - Proof greps: 1 and 1; 1, 1 and 3.
- **Task 4 (R3-4):** `d4c40d9`.
  - Run: loop `2366 checks passed, 0 failed` (unchanged from Task 3's green), gh `457 passed, 0 failed`; every check exited 0.
  - Proof greps: 0; 0; 1.
- **Task 5 (R3-5, deferred):** `06f47bc`.
  - Red: loop `2366 checks passed, 1 failed`. Red check: `statements: the README says a reason right after a restatement that ends in a list is expected to join that list (#167, R3-5)`.
  - Green: loop `2367 checks passed, 0 failed`, gh `457 passed, 0 failed`.
  - Proof greps: 1; 1 and 2.
- **Standards retrospective:** `435f4f0`, `redline: record the round 3 review lessons in the standards (#145)`. The one approved bullet is added at the end of `agent-os/standards/workflow/agents.md`, read back whole. It is a lesson only and carries no finding's fix, so the message names none.
- **Final gate** (at `435f4f0`): `ok: true`, no check failed, no unexpected or uncommitted file; loop `2367 checks passed, 0 failed`, gh `457 passed, 0 failed`.
- Version `0.6.1`, unchanged.
