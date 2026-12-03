# PR #157 review round 2: bump past the 0.5.3 that #155 merged, and complete two lists the docs give

Spec folder: `agent-os/specs/2026-12-03-0856-157-review-round-2/`

Shaped by Redline in unattended mode, for review round 2 of PR #157 (issue #146), from the round's three findings (`redline/round-2-review.json`, `redline/round-2-findings.json`).

## Dispositions

- **`fix`**, one task each, in id order:
  - R2-1 (Task 2): the version moves to `0.5.4` in its three places, with one paragraph in `docs/upgrading.md`;
  - R2-2 (Task 3): the reply posted as a PR comment joins the whole lines in README Known limits and `scripts/bash-conventions.md` line 44;
  - R2-3 (Task 4): `docs/upgrading.md` names what 0.5.2's `pr-comments` shows its agents.
- No `defer`, no `decline`, no `ask`.

## Conventions

- **Commits** follow "Git rules for Redline agents" in `README.md`:
  - the `redline:` prefix;
  - one commit per finding;
  - files staged by name;
  - the spec folder in its own first commit, and the As built notes in the last.
- Every finding commit opens `redline: <id>` and ends `(#146)`. No commit subject holds a bare `@word`.
- **Line numbers** are at `5d5e9bc`, the head of the branch. Each task also names its anchor by text, since earlier tasks move later lines.
- **Text in this plan that holds a backtick** is given in a fenced block, so what is quoted is exactly what is meant.
- **New text this plan drafts** (a doc sentence, a list item) is written as given, word for word.

## What this plan does not touch

- `hooks/hooks.json`, `scripts/redline-guard.sh`, `tests/guard-cases.tsv`.
- Every file under `scripts/`, `templates/`, `agents/` and `skills/`, and `scripts/checks-template.sh`.
- `.claude/commands/`, `.claude/redline/checks.json`, `.claude/redline/checks.sh`, the gate's backticked text.
- Every test harness. No case is added or changed:
  - the version's cases read it off its source (`tests/setup-test.sh` 1203-1211; `tests/loop-test.mjs` 407 and the check at 3197);
  - the loop test's pins on `docs/upgrading.md` (5178) and on the Known limits item (its opening) keep every string they ask for.
- Every `0.5.3` mention but the three version strings: each names the first version that writes the marker, which stays true (`shape.md`, Unattended answer 8).
- The pull request's own spec folder (`agent-os/specs/2026-12-02-1010-146-marker-on-redlines-own-posts/`) and round 1's folder (`agent-os/specs/2026-12-03-0856-157-review-round-1/`). Both are history.
- `CHANGELOG.md` and the pull request's description (`shape.md`, For the person).

## The plugin's own files

Task 2 changes `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` and `workflows/redline-loop.js`, and carries their Docs entries. No other file under `scripts/`, `workflows/`, `agents/`, `skills/`, `templates/`, `hooks/` or `.claude-plugin/` changes. No task adds a config key, subcommand, allow rule or exit code.

## This run after Task 2

This run loads the checkout in place and launched under `0.5.3`. After Task 2's commit the checkout reads `0.5.4`, so the run's next relaunch is refused by `run check` and `run drift` (`docs/running.md`, "Hand-off and relaunch"). The run itself goes on through round 3 without one.

Nothing in this plan acts on that: no task runs `redline-prefs.sh` or relaunches anything. It is recorded in `shape.md` (Unattended answer 7, and For the person) so the person knows before the next stop.

## Task order matters in one file

`docs/upgrading.md`, section "Two Redline versions on one pull request (0.5.3, #146)" (88-103):
- Task 2 adds a paragraph after the section's first paragraph (90), before the paragraph that opens `**0.5.2 on what 0.5.3 posts.**`;
- Task 4 rewords two sentences inside that paragraph (92).

## Running the plan

- **Snapshot for the gate:** `/Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-12-03-0856-157-review-round-2/redline/snapshot.json`.
- Run every command below from the repository root. Each is a plain pipeline. The harnesses run only through `.claude/redline/checks.sh`.
- **No red run.** No task changes code a case can reproduce:
  - Task 2 changes a value, which the setup test holds equal in three places and semver. The rule it breaks, a version `main` already carried, is the retrospective's item 1, a standard.
  - Tasks 3 and 4 change lists in the docs and a standard.

  Each task's proof is a search and the gate run after it (`testing/tests.md` line 36 asks red first of a bug fix with a case; there is none to write here).
- **shellcheck** is not run: no `.sh` file changes (`scripts/bash-conventions.md` line 47).

---

## Task 1: Save spec documentation

Commit the spec folder as it stands (`plan.md`, `shape.md`, `standards.md`, `references.md`; never anything under `redline/`) on its own: `redline: save review round 2 spec for PR #157 (#146)`.

**Files:** `agent-os/specs/2026-12-03-0856-157-review-round-2/plan.md`, `agent-os/specs/2026-12-03-0856-157-review-round-2/shape.md`, `agent-os/specs/2026-12-03-0856-157-review-round-2/standards.md`, `agent-os/specs/2026-12-03-0856-157-review-round-2/references.md`

## Task 2: R2-1 — bump the version to 0.5.4, past the 0.5.3 #155 merged and #156 reverted

**Files:** `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json`, `workflows/redline-loop.js`, `docs/upgrading.md`

### 1. The change

- **`.claude-plugin/plugin.json`** line 4:

  ```
    "version": "0.5.4",
  ```

- **`.claude-plugin/marketplace.json`** line 11, the plugin entry:

  ```
        "version": "0.5.4",
  ```

- **`workflows/redline-loop.js`** line 24:

  ```
  const REDLINE_VERSION = '0.5.4'
  ```

  Nothing else in the file changes. The comment above it (20-23) names no version.

- **`docs/upgrading.md`**, section "Two Redline versions on one pull request (0.5.3, #146)": a new paragraph after the section's first paragraph (the one that opens ``From 0.5.3 `redline-gh.sh` writes one hidden line``, line 90) and before the paragraph that opens `**0.5.2 on what 0.5.3 posts.**`, with an empty line on each side:

  ```
  **0.5.3 and 0.5.4.** 0.5.3 was on `main` for about an hour on 2026-12-03, from #155's merge to #156's revert, and was never tagged. 0.5.4 (#157) writes the same marker, and where this section says how 0.5.3 reads a post, it is 0.5.4 that reads it so: its readers carry the fixes #157's review made to 0.5.3's. An install that updated to 0.5.3 in that hour moves to 0.5.4 at its next update ("Updating the plugin" above).
  ```

  The section's heading and its other paragraphs are unchanged.

### 2. The proof

- `jq -r .version .claude-plugin/plugin.json` prints `0.5.4`.
- `jq -r '.plugins[0].version' .claude-plugin/marketplace.json` prints `0.5.4`.
- `grep -n "^const REDLINE_VERSION" workflows/redline-loop.js` prints `24:const REDLINE_VERSION = '0.5.4'`.
- `git grep -n -F "0.5.4" -- .claude-plugin workflows docs README.md scripts tests agent-os/standards` prints those three lines and the new paragraph's line, and nothing else.
- The gate run after the commit: in the setup test, "plugin.json carries a semver version" and "the workflow's REDLINE_VERSION is the same version (#135)" pass. In the loop test, "launch: the workflow carries one REDLINE_VERSION, a semver version" passes, with every scenario launched under the version read off the constant.

### 3. Docs

- **`.claude-plugin/plugin.json`** and **`.claude-plugin/marketplace.json`**: `docs/upgrading.md`, "Two Redline versions on one pull request (0.5.3, #146)", the paragraph "0.5.3 and 0.5.4", updated in this commit.
- **`workflows/redline-loop.js`**: no reader-facing change. Only `REDLINE_VERSION` moves, which the workflow reads at startup and never in a prompt. The version a reader meets is the manifest's, whose entry is above.

Commit: `redline: R2-1 bump to 0.5.4, past the 0.5.3 that #155 merged and #156 reverted, so an install that took it moves (#146)`.

## Task 3: R2-2 — name the reply posted as a PR comment among the whole lines

**Files:** `README.md`, `agent-os/standards/scripts/bash-conventions.md`

### 1. The change

- **`README.md`**, Known limits, the item that opens `**A post with no marker that holds Redline's whole lines**` (137). Its parenthesis

  ```
  (a review's first line with its own inline comment, its own marker or its scope sentence; a reply's opening with its `· decided by: ` owner; a summary's opening; an issue's last line with its Why and Proposed fix items)
  ```

  becomes

  ```
  (a review's first line with its own inline comment, its own marker or its scope sentence; a reply's opening with its `· decided by: ` owner; the finding's marker and header that open a reply posted as a PR comment; a summary's opening; an issue's last line with its Why and Proposed fix items)
  ```

  The rest of the item is unchanged.

- **`agent-os/standards/scripts/bash-conventions.md`** line 44, a sentence that states what the code does (`process/standards-retrospective.md` line 11). Its words

  ```
  a reply's opening with its owner; a summary's opening;
  ```

  become

  ```
  a reply's opening with its owner; the finding's marker and header that open a reply posted as a PR comment; a summary's opening;
  ```

  Read the line back whole (`process/standards-retrospective.md` line 10): the parenthesis it sits in still closes after `Why and Proposed fix items`.

### 2. The proof

- `git grep -n -F "a summary's opening" -- README.md docs agent-os/standards` prints two lines, `README.md:137` and `agent-os/standards/scripts/bash-conventions.md:44`. Each holds `that open a reply posted as a PR comment; a summary's opening`.
- `docs/running.md`, "A post with no marker" (303-308), already lists the form (line 306) and is not changed.
- The gate run after the commit: the loop test's check `statements: the README no longer says a teammate's text that opens with Redline's own words is read as Redline's, and names what the marker does not prove` passes. It reads the item by its opening, which is unchanged.

### 3. Docs

No file under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/` changes, so there is no Docs entry. The README is reader-facing by nature (`process/docs-gate.md` line 16).

Commit: `redline: R2-2 name the reply posted as a PR comment among the whole lines that tell a post with no marker, in Known limits and the bash standard (#146)`.

## Task 4: R2-3 — say what 0.5.2's `pr-comments` shows its agents of a 0.5.3 post

**Files:** `docs/upgrading.md`

### 1. The change

**`docs/upgrading.md`**, section "Two Redline versions on one pull request (0.5.3, #146)", the paragraph that opens `**0.5.2 on what 0.5.3 posts.**` (92). Its two sentences

```
One thing differs: the text of a reply in a thread is handed on with the marker as its second line, in `prior-findings`' `reply` and in `review-comments`. A 0.5.2 run shows that line to its reviewer, and where it quotes the reply on an Earlier rounds line of its handoff, the line is posted inside the list item, where GitHub shows nothing (rendered).
```

become

```
Two things differ, both in the text 0.5.2 hands its agents. The text of a reply in a thread is handed on with the marker as its second line, in `prior-findings`' `reply` and in `review-comments`: a 0.5.2 run shows that line to its reviewer, and where it quotes the reply on an Earlier rounds line of its handoff, the line is posted inside the list item, where GitHub shows nothing (rendered). And 0.5.2's `pr-comments` is gh's own text, which prints each body as it was posted, so the agents that read it (the reviewer, the shaper and the GitHub agent) see the marker on the second line of each Redline review, handoff, cap-hit comment and summary, and on the third of each reply posted as a PR comment.
```

The paragraph's other sentences are unchanged: its first ("... print for a 0.5.3 post what they print for 0.5.2's own."), "The marker sits on a line none of them reads ..." and its last ("0.5.2 writes no marker ...").

### 2. The proof

- `git grep -n "One thing differs" -- docs README.md` prints nothing.
- `git grep -n -F "is gh's own text, which prints each body as it was posted" -- docs/upgrading.md` prints one line.
- The gate run after the commit: the loop test's check `statements: docs/upgrading.md says what each of 0.5.2 and 0.5.3 makes of the other's posts` passes. Two of its five strings are in this paragraph, "print for a 0.5.3 post what they print for 0.5.2's own" and "handed on with the marker as its second line", and both are kept.

### 3. Docs

No file under the Docs step's directories changes, so there is no Docs entry. `docs/` is reader-facing by nature (`process/docs-gate.md` line 16).

Commit: `redline: R2-3 say that 0.5.2's pr-comments shows its agents the marker 0.5.3 writes on a review, a comment and a reply posted as a PR comment (#146)`.

## Task 5: Verification Gate

Gate steps 1 to 9: run `.claude/redline/checks.sh /Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-12-03-0856-157-review-round-2/redline/snapshot.json` until it exits 0; its JSON is the evidence.

No `.sh` file changes, so CI's shellcheck is not run (`scripts/bash-conventions.md` line 47).

Steps 10, 11, 12 and 13 stay as written:

- **10. Docs.**
  - Task 2:
    - `.claude-plugin/plugin.json` and `.claude-plugin/marketplace.json`: `docs/upgrading.md`, "Two Redline versions on one pull request (0.5.3, #146)", updated in Task 2's commit;
    - `workflows/redline-loop.js`: "no reader-facing change", with its reason.
  - Tasks 3 and 4 touch no file under the step's directories.

  No task adds a config key, subcommand, allow rule or exit code.
- **11. Version.** `0.5.4` in `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` and `REDLINE_VERSION` (Task 2). It is a patch: no template, allow entry or unattended-section body changes.
- **12. Standards retrospective.** The list under "Standards retrospective (proposed)" in `shape.md`, as the standards approver approves it.
  - It is applied after the finding commits, in its own commit: `redline: record the round 2 review lessons in the standards (#146)`.
  - Its files: `agent-os/standards/process/release.md`, `agent-os/standards/process/docs-gate.md`.
  - Each edited line is read back whole, and the new last line of `docs-gate.md` is a list item like the others. The file's headings are unchanged (`process/standards-retrospective.md` line 12).
- **13. Spec folder.** `plan.md` gains an As built section in the last commit: `redline: record the as-built state of review round 2 for PR #157 (#146)`. It records:
  - each task's commit;
  - each proof's output, and the gate's summary lines after each task;
  - any existing check that went red, and why.

  Any deviation is recorded under Decisions in `shape.md`. Its files: `agent-os/specs/2026-12-03-0856-157-review-round-2/plan.md`, `agent-os/specs/2026-12-03-0856-157-review-round-2/shape.md`.

---

## As built

Built by Redline's implementer on the head branch, from `5d5e9bc`, as planned: no deviation, so `shape.md` is unchanged. Every gate run below is `.claude/redline/checks.sh` with this folder's `redline/snapshot.json`.

### Commits

| Task | Commit | Subject |
|---|---|---|
| 1 | `c36e40c` | `redline: save review round 2 spec for PR #157 (#146)` |
| 2 (R2-1) | `e17e5e0` | `redline: R2-1 bump to 0.5.4, past the 0.5.3 that #155 merged and #156 reverted, so an install that took it moves (#146)` |
| 3 (R2-2) | `ee93b33` | `redline: R2-2 name the reply posted as a PR comment among the whole lines that tell a post with no marker, in Known limits and the bash standard (#146)` |
| 4 (R2-3) | `504e714` | `redline: R2-3 say that 0.5.2's pr-comments shows its agents the marker 0.5.3 writes on a review, a comment and a reply posted as a PR comment (#146)` |
| 5, step 12 | `f41736c` | `redline: record the round 2 review lessons in the standards (#146)` |
| 5, step 13 | this commit | `redline: record the as-built state of review round 2 for PR #157 (#146)` |

### Proofs

- **Task 2.**
  - `jq -r .version .claude-plugin/plugin.json` printed `0.5.4`; `jq -r '.plugins[0].version' .claude-plugin/marketplace.json` printed `0.5.4`.
  - `grep -n "^const REDLINE_VERSION" workflows/redline-loop.js` printed `24:const REDLINE_VERSION = '0.5.4'`.
  - `git grep -n -F "0.5.4" -- .claude-plugin workflows docs README.md scripts tests agent-os/standards` printed four lines: `.claude-plugin/marketplace.json:11`, `.claude-plugin/plugin.json:4`, `docs/upgrading.md:92` (the new paragraph) and `workflows/redline-loop.js:24`.
  - The new paragraph sits at line 92, between the section's first paragraph (90) and `**0.5.2 on what 0.5.3 posts.**`, now 94. "Updating the plugin", which it points to, is the heading at line 5.
- **Task 3.**
  - `git grep -n -F "a summary's opening" -- README.md docs agent-os/standards` printed `README.md:137` and `agent-os/standards/scripts/bash-conventions.md:44`, and each holds `that open a reply posted as a PR comment; a summary's opening` once.
  - Line 44 read back whole: its parenthesis still closes after `Why and Proposed fix items`, then the sentence's full stop. The README's closes there too, before `, so a text that copies`.
- **Task 4.**
  - `git grep -n "One thing differs" -- docs README.md` printed nothing.
  - `git grep -n -F "is gh's own text, which prints each body as it was posted" -- docs/upgrading.md` printed one line, `docs/upgrading.md:94`.
  - The loop test's two pinned strings in this paragraph, "print for a 0.5.3 post what they print for 0.5.2's own" and "handed on with the marker as its second line", are each found once in `docs/upgrading.md`.
- **Step 12.** The three approved edits, as approved:
  - `process/release.md` line 9 ends `until #157, R2-1`, with the clause after `(#83, R2-1)`;
  - `process/docs-gate.md` line 22 ends `until #157, R2-3`, with the clause after `until #144, R4-1`;
  - `process/docs-gate.md` line 23 is the new last list item, ending `until #157, R2-2`.

  Each edited line was read back whole: its parentheses close, and its backticks pair (14 on release line 9, 10 on docs-gate line 22, 10 on line 23). `git diff origin/main` on the two files shows no heading line, and each file keeps its one heading (`# Release`, `# Docs gate`). No edit carries a finding's fix (each finding's change is in its own task, and R2-2's standards sentence moved with the README in Task 3), so the commit names no finding.

### Gate runs

A passing check keeps no output in the gate's JSON, so each run is read off its summary: the nine checks and their exits, `checks.sh: done: PASS`, and the `git` block. In every run below, each of `syntax`, `validate`, `guard`, `loop`, `prefs`, `gate`, `setup`, `gh` and `background` exited 0, `ok` was `true`, and `git.unexpected_files` and `git.uncommitted` were empty. The `setup` and `loop` checks exiting 0 is every case of each passing, the version cases Task 2 names among them.

| Run | Head | After | Summary |
|---|---|---|---|
| 1 | `e17e5e0` | Task 2 | `checks.sh: done: PASS` |
| 2 | `ee93b33` | Task 3 | `checks.sh: done: PASS` |
| 3 | `504e714` | Task 4 | `checks.sh: done: PASS` |
| 4 | `f41736c` | step 12 | `checks.sh: done: PASS`, `git.formatter_touched_count` 0 |

No existing check went red at any point, and no check needed a fix.

### This run after Task 2

As the plan says ("This run after Task 2"), the checkout has read `0.5.4` since `e17e5e0`, while this run launched under `0.5.3`. Nothing here relaunched or ran `redline-prefs.sh`; the run's next relaunch is refused, as `shape.md` says under For the person.
