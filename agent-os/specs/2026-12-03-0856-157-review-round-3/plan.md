# PR #157 review round 3: say what the reply's marker does to a link across its first line break, and name the two kinds an opening alone still proves

Spec folder: `agent-os/specs/2026-12-03-0856-157-review-round-3/`

Shaped by Redline in unattended mode, for review round 3 of PR #157 (issue #146), from the round's two findings (`redline/round-3-review.json`, `redline/round-3-findings.json`). This is the final nit round: the plan covers its two nits only.

## Dispositions

- **`fix`**, one task each, in id order:
  - R3-1 (Task 2): README Known limits and `docs/running.md`, "The marker", say what the marker's paragraph break does to a link or emphasis across a reply's first line break, as expected and traced. One loop-test check pins it.
  - R3-2 (Task 3): `docs/running.md`, "What each reader takes", and `docs/upgrading.md`, "Two Redline versions on one pull request (0.5.3, #146)", name the two kinds whose whole lines are an opening alone. One loop-test check pins it.
- No `defer`, no `decline`, no `ask`.

## Conventions

- **Commits** follow "Git rules for Redline agents" in `README.md`:
  - the `redline:` prefix;
  - one commit per finding;
  - files staged by name;
  - the spec folder in its own first commit, and the As built notes in the last.
- Every finding commit opens `redline: <id>` and ends `(#146)`. No commit subject holds a bare `@word`.
- **Line numbers** are at `7523c4c`, the head of the branch. Each task also names its anchor by text, since an earlier task can move later lines.
- **Text in this plan that holds a backtick** is given in a fenced block, so what is quoted is exactly what is meant.
- **New text this plan drafts** (a doc sentence, a test check) is written as given, word for word.

## What this plan does not touch

- `hooks/hooks.json`, `scripts/redline-guard.sh`, `tests/guard-cases.tsv`.
- Every file under `scripts/`, `workflows/`, `templates/`, `agents/`, `skills/` and `.claude-plugin/`. No code changes, so `docs/scripts.md` does not change either.
- `.claude/commands/`, `.claude/redline/checks.json`, `.claude/redline/checks.sh`, the gate's backticked text.
- `tests/gh-test.sh` and every harness but `tests/loop-test.mjs`. In the loop test, every existing check keeps its words. Each task adds one check and edits none:
  - `statements: the README no longer says …` (5173) reads the Known limits item by its opening, which Task 2 keeps;
  - `statements: docs/running.md says a reader tells whose a post is by a marker, …` (5175) asks for its first sentence, which Task 3 keeps;
  - `statements: docs/running.md names the one layout the marker changes` (5176) asks for the sentence Task 2 extends, whose words it keeps;
  - `statements: docs/upgrading.md says what each of 0.5.2 and 0.5.3 makes of the other's posts` (5178) asks for "is not Redline's. Before 0.5.3 such a review counted as a posted round", which Task 3 keeps.
- The version. It stays `0.5.4`, bumped once in this pull request by round 2's R2-1 (`shape.md`, Unattended answer 11).
- The pull request's own spec folder (`agent-os/specs/2026-12-02-1010-146-marker-on-redlines-own-posts/`) and the folders of rounds 1 and 2. All three are history.
- `CHANGELOG.md` and the pull request's description (`shape.md`, For the person).

## The plugin's own files

No file under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/` changes. No task adds a config key, subcommand, allow rule or exit code. So gate step 10 has no Docs entry: the README and `docs/` are reader-facing by nature (`process/docs-gate.md` line 16).

## Two tasks share two files

- **`docs/running.md`:** Task 2 extends the last sentence of the paragraph that opens `GitHub shows nothing for the line` (301), under "The marker". Task 3 extends the paragraph that opens `A reader tells whose a post is by a marker` (292), under "What each reader takes". They are different paragraphs.
- **`tests/loop-test.mjs`:** Task 2 inserts its check after line 5176 and Task 3 after line 5175. Each is anchored by the text of the check it follows, so either order holds.

## Running the plan

- **Snapshot for the gate:** `/Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-12-03-0856-157-review-round-3/redline/snapshot.json`.
- Run every command below from the repository root. Each is a plain pipeline. The harnesses run only through `.claude/redline/checks.sh`.
- **Red before green** (`testing/tests.md` line 36). Each task adds its check first and sees it fail on a gate run, then edits the docs and sees it pass.
  - The red run is `.claude/redline/checks.sh /Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-12-03-0856-157-review-round-3/redline/snapshot.json`. It prints the failing check's name.
  - The count recorded is the loop harness's own summary line (`N checks passed, M failed`), read off the run.
  - A task's green run may be the next task's red run when the task is committed first and the next task's check is added before the run. As built says so.
- **Existing checks.** No existing check is expected to go red. One that does, outside a red run, is a fault in the task.
- **shellcheck** is not run: no `.sh` file changes (`scripts/bash-conventions.md` line 47).

---

## Task 1: Save spec documentation

Commit the spec folder as it stands (`plan.md`, `shape.md`, `standards.md`, `references.md`; never anything under `redline/`) on its own: `redline: save review round 3 spec for PR #157 (#146)`.

**Files:** `agent-os/specs/2026-12-03-0856-157-review-round-3/plan.md`, `agent-os/specs/2026-12-03-0856-157-review-round-3/shape.md`, `agent-os/specs/2026-12-03-0856-157-review-round-3/standards.md`, `agent-os/specs/2026-12-03-0856-157-review-round-3/references.md`

## Task 2: R3-1 — say what the marker's paragraph break does to a link or emphasis across a reply's first line break

**Files:** `tests/loop-test.mjs`, `README.md`, `docs/running.md`

### 1. The check, first

**`tests/loop-test.mjs`**: directly after the line that opens `  check('statements: docs/running.md names the one layout the marker changes'` (5176), insert these four lines, indented as the checks around them are:

```
  // A link or emphasis across a reply's first line break (#157, R3-1): the marker between the two
  // lines makes them two paragraphs, so a construct that opens on the first and closes on a later
  // one no longer pairs. Traced from CommonMark, not rendered, so both documents say expected.
  check('statements: the README and docs/running.md say a link or emphasis across a reply\'s first line break is expected to show its marks as typed (#157, R3-1)', [readme, postedDoc].every((doc) => doc.includes('that opens on that first line and closes on a later one is expected to show its marks as typed')), 'README.md, Known limits; docs/running.md, The marker')
```

`readme` and `postedDoc` are the constants at 5148-5149, in scope here as for the checks around it.

**The red run:** the gate command under Running the plan. The loop check fails, naming `statements: the README and docs/running.md say a link or emphasis across a reply's first line break is expected to show its marks as typed (#157, R3-1)`, and no other check. As built records the loop's summary line.

### 2. The change

- **`README.md`**, Known limits, the item that opens `  - **A reply whose free text runs on to a second line**` (141). The whole line

  ```
    - **A reply whose free text runs on to a second line** shows a paragraph break under its first line, since the marker sits between the two.
  ```

  becomes

  ```
    - **A reply whose free text runs on to a second line** shows a paragraph break under its first line, since the marker sits between the two. A link, bold, italics or strikethrough that opens on that first line and closes on a later one is expected to show its marks as typed (`[`, `](`, `**`, `_`, `~~`), since GitHub pairs them only inside one paragraph; one that opens and closes below the first line is not affected (traced from CommonMark; not rendered; #157, R3-1).
  ```

- **`docs/running.md`**, "How the review is posted", the entry "The marker (#146)": the paragraph that opens `  GitHub shows nothing for the line` (301). Its last sentence

  ```
  One layout changes: a reply whose free text runs on to a second line shows a paragraph break under its first line, since the marker sits between the two.
  ```

  becomes

  ```
  One layout changes: a reply whose free text runs on to a second line shows a paragraph break under its first line, since the marker sits between the two. So a link, bold, italics or strikethrough that opens on that first line and closes on a later one is expected to show its marks as typed, since GitHub pairs them only inside one paragraph (traced from CommonMark; not rendered; #157, R3-1).
  ```

  The paragraph's other sentences are unchanged.

### 3. The proof

- `git grep -n -F "that opens on that first line and closes on a later one is expected to show its marks as typed" -- README.md docs` prints two lines, `README.md:141` and `docs/running.md:301`.
- `git grep -n -F "One layout changes: a reply whose free text runs on to a second line shows a paragraph break under its first line" -- docs/running.md` prints one line, `docs/running.md:301`.
- `git grep -n -F "A reply whose free text runs on to a second line" -- README.md` prints one line, `README.md:141`.
- **The green run**, after the commit:
  - the new check passes;
  - `statements: the README no longer says …` (5173), which reads the item's opening, and `statements: docs/running.md names the one layout the marker changes` (5176) pass.

### 4. Docs

No file under the Docs step's directories changes, so there is no Docs entry. The README and `docs/` are reader-facing by nature (`process/docs-gate.md` line 16).

Commit: `redline: R3-1 say a link or emphasis across a reply's first line break is expected to show its marks as typed, in Known limits and docs/running.md (#146)`.

## Task 3: R3-2 — name the two kinds whose whole lines are an opening alone

**Files:** `tests/loop-test.mjs`, `docs/running.md`, `docs/upgrading.md`

### 1. The check, first

**`tests/loop-test.mjs`**: directly after the line that opens `  check('statements: docs/running.md says a reader tells whose a post is by a marker'` (5175), insert these four lines, indented as the checks around them are:

```
  // The two kinds whose whole lines are an opening alone (#157, R3-2): a summary's opening, and a
  // reply posted as a PR comment's marker and header. A teammate's comment that copies one still
  // reads as Redline's, so the sentences that say an opening proves nothing name the exception.
  check('statements: docs/running.md and docs/upgrading.md name the two kinds whose whole lines are an opening alone (#157, R3-2)', [postedDoc, read('docs', 'upgrading.md')].every((doc) => doc.includes('the two kinds whose whole lines are an opening alone')), 'docs/running.md, What each reader takes; docs/upgrading.md, Two Redline versions on one pull request (0.5.3, #146)')
```

`read` is the helper at 5117 and `postedDoc` the constant at 5149, in scope here as for the checks around it.

**The red run:** the gate command under Running the plan. The loop check fails, naming `statements: docs/running.md and docs/upgrading.md name the two kinds whose whole lines are an opening alone (#157, R3-2)`, and no other check. With Task 2 committed, this run is also Task 2's green run (Running the plan).

### 2. The change

- **`docs/running.md`**, "How the review is posted", the entry "What each reader takes (#88)": the paragraph that opens `  A reader tells whose a post is by a marker` (292). After its last sentence, which ends `and a human review pass keeps it, with the comments before it in its thread.`, add on the same line, after one space:

  ```
  The exception is the two kinds whose whole lines are an opening alone, since a post with no marker is told by those lines (see "A post with no marker" below), so a teammate's text that copies one is read as Redline's: a comment that opens with a summary's opening, `Redline human review N · review by @<login>: `, gives `last-human-review` that pass, and one that opens with a finding's marker and header, as a reply posted as a PR comment does, is that finding's reply to `prior-findings`, gives `last-human-review` the pass on its fourth line and, when its header names a review, answers that review's body for a human review pass.
  ```

  The paragraph's first two sentences are unchanged.

- **`docs/upgrading.md`**, section "Two Redline versions on one pull request (0.5.3, #146)", the first item under "What reads differently is meant to:": the item that opens `- A review, comment, reply or issue that only opens or ends with Redline's words is not Redline's.` (98). After its last sentence, which ends `and such an issue was taken for the filed one.`, add on the same line, after one space:

  ```
  The exception is the two kinds whose whole lines are an opening alone: a comment that opens with a summary's opening, `Redline human review N · review by @<login>: `, or with a finding's marker and header, as a reply posted as a PR comment does, is read as Redline's, as it was before 0.5.3.
  ```

  The item's first two sentences are unchanged.

### 3. The proof

- `git grep -n -F "the two kinds whose whole lines are an opening alone" -- docs README.md` prints two lines, `docs/running.md:292` and `docs/upgrading.md:98`.
- `git grep -n -F "A reader tells whose a post is by a marker, never by who posted it or by how it opens (#146)" -- docs/running.md` prints one line, `docs/running.md:292`.
- `git grep -n -F "is not Redline's. Before 0.5.3 such a review counted as a posted round" -- docs/upgrading.md` prints one line, `docs/upgrading.md:98`.
- **The green run**, after the commit:
  - the new check passes;
  - `statements: docs/running.md says a reader tells whose a post is by a marker, …` (5175) and `statements: docs/upgrading.md says what each of 0.5.2 and 0.5.3 makes of the other's posts` (5178) pass.

### 4. Docs

No file under the Docs step's directories changes, so there is no Docs entry (`process/docs-gate.md` line 16).

Commit: `redline: R3-2 name the two kinds whose whole lines are an opening alone, a summary's and a reply posted as a PR comment's, in docs/running.md and docs/upgrading.md (#146)`.

## Task 4: Verification Gate

Gate steps 1 to 9: run `.claude/redline/checks.sh /Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-12-03-0856-157-review-round-3/redline/snapshot.json` until it exits 0; its JSON is the evidence.

No `.sh` file changes, so CI's shellcheck is not run (`scripts/bash-conventions.md` line 47).

Steps 10, 11, 12 and 13 stay as written:

- **10. Docs.** No task touches a file under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/`, and none adds a config key, subcommand, allow rule or exit code. So there is no entry.
- **11. Version.** `0.5.4` in `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` and `REDLINE_VERSION`, unchanged since round 2's R2-1. This pull request bumped it once, a patch.
- **12. Standards retrospective.** The list under "Standards retrospective (proposed)" in `shape.md`, as the standards approver approves it.
  - It is applied after the finding commits, in its own commit: `redline: record the round 3 review lessons in the standards (#146)`.
  - Its file: `agent-os/standards/process/docs-gate.md`.
  - Each edited line is read back whole: its parentheses close and its backticks pair (`process/standards-retrospective.md` line 10). The file's headings are unchanged (line 12).
- **13. Spec folder.** `plan.md` gains an As built section in the last commit: `redline: record the as-built state of review round 3 for PR #157 (#146)`. It records:
  - each task's commit;
  - each red run's and green run's loop summary line, and the failing check's name;
  - each proof's output;
  - any existing check that went red, and why.

  Any deviation is recorded under Decisions in `shape.md`. Its files: `agent-os/specs/2026-12-03-0856-157-review-round-3/plan.md`, `agent-os/specs/2026-12-03-0856-157-review-round-3/shape.md`.

---

## As built

Built by Redline's implementer on the head branch, from `7523c4c`, as planned. Every doc sentence and test check is the plan's, word for word. One deviation in the record, not in the build: the last green run's loop summary line was not kept by the gate (Deviations below, and `shape.md`, Decisions). Every gate run below is `.claude/redline/checks.sh` with this folder's `redline/snapshot.json`.

### Commits

| Task | Commit | Subject |
|---|---|---|
| 1 | `5c2fdef` | `redline: save review round 3 spec for PR #157 (#146)` |
| 2 (R3-1) | `00b23bd` | `redline: R3-1 say a link or emphasis across a reply's first line break is expected to show its marks as typed, in Known limits and docs/running.md (#146)` |
| 3 (R3-2) | `a5141b0` | `redline: R3-2 name the two kinds whose whole lines are an opening alone, a summary's and a reply posted as a PR comment's, in docs/running.md and docs/upgrading.md (#146)` |
| 4, step 12 | `13cfb49` | `redline: record the round 3 review lessons in the standards (#146)` |
| 4, step 13 | this commit | `redline: record the as-built state of review round 3 for PR #157 (#146)` |

### Red and green

| Run | Head | Tree | Loop summary line | Failing check | Result |
|---|---|---|---|---|---|
| 1 | `5c2fdef` | Task 2's check added, docs not yet edited | `2289 checks passed, 1 failed` | `statements: the README and docs/running.md say a link or emphasis across a reply's first line break is expected to show its marks as typed (#157, R3-1)` | Task 2 red; `loop` the only failing check |
| 2 | `00b23bd` | Task 2 committed, Task 3's check added, docs not yet edited | `2290 checks passed, 1 failed` | `statements: docs/running.md and docs/upgrading.md name the two kinds whose whole lines are an opening alone (#157, R3-2)` | Task 2 green, Task 3 red; `loop` the only failing check |
| 3 | `13cfb49` | Tasks 2 and 3 and step 12 committed | not kept (see Deviations) | none | `checks.sh: done: PASS` |

- In runs 1 and 2, `git.uncommitted` held `tests/loop-test.mjs` alone (the check added before its docs) and `git.unexpected_files` was empty. Every other check exited 0.
- In run 3, each of `syntax`, `validate`, `guard`, `loop`, `prefs`, `gate`, `setup`, `gh` and `background` exited 0, `ok` was `true`, `git.unexpected_files` and `git.uncommitted` were empty, and `git.formatter_touched_count` was 0.
- Run 2's line counts Task 2's check among the passing: 2289 passed in run 1 with it failing, 2290 in run 2 with it passing and Task 3's check failing.
- No existing check went red at any point, and no check needed a fix. The pins at the plan's 5173, 5175, 5176 and 5178 kept their words and passed.
- The new checks sit at `tests/loop-test.mjs` 5176-5179 (R3-2, after the check that opens `statements: docs/running.md says a reader tells whose a post is by a marker`) and 5181-5184 (R3-1, after `statements: docs/running.md names the one layout the marker changes`).

### Proofs

- **Task 2.**
  - `git grep -n -F "that opens on that first line and closes on a later one is expected to show its marks as typed" -- README.md docs` printed two lines, `README.md:141` and `docs/running.md:301`.
  - `git grep -n -F "One layout changes: a reply whose free text runs on to a second line shows a paragraph break under its first line" -- docs/running.md` printed one line, `docs/running.md:301`.
  - `git grep -n -F "A reply whose free text runs on to a second line" -- README.md` printed one line, `README.md:141`.
- **Task 3.**
  - `git grep -n -F "the two kinds whose whole lines are an opening alone" -- docs README.md` printed two lines, `docs/running.md:292` and `docs/upgrading.md:98`.
  - `git grep -n -F "A reader tells whose a post is by a marker, never by who posted it or by how it opens (#146)" -- docs/running.md` printed one line, `docs/running.md:292`.
  - `git grep -n -F "is not Redline's. Before 0.5.3 such a review counted as a posted round" -- docs/upgrading.md` printed one line, `docs/upgrading.md:98`.
- **Step 12.** The two approved edits, as approved:
  - `process/docs-gate.md` line 17 ends `until #157, R3-1`, with the clause after `until #144, R3-1, R3-3 and R3-4`;
  - `process/docs-gate.md` line 23 ends `until #157, R3-2`, with the clause after `until #157, R2-2`.

  Each edited line was read back whole: its parentheses close (one pair on line 17, three on line 23) and its backticks pair (4 on line 17, 16 on line 23). `git diff main` on the file shows no heading line. No edit carries a finding's fix (each finding's change is in its own task), so the commit names no finding.

### Deviations

- **The last green run's loop summary line was not kept.** Step 13 asks for each green run's loop summary line. The gate's JSON keeps no output for a check that exits 0, and the plan runs the harnesses only through `checks.sh`, so run 3's line was not read. Its `loop` check exited 0, and no check was added after run 2, whose line counts 2291 checks; run 3 is recorded by its summary, as round 2's As built records its passing runs.
