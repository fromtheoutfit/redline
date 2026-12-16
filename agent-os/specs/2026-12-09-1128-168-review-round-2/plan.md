# PR #168 review round 2: the record commit's names, and the texts #147 left behind

Spec folder: `agent-os/specs/2026-12-09-1128-168-review-round-2/`

Shaped by Redline in unattended mode, for review round 2 of PR #168 (issue #147), from the round's five findings (`redline/round-2-review.json`, `redline/round-2-findings.json`). Line numbers are at `66ef0fd`, the head of the branch. `shape.md` holds each decision and its evidence.

## Dispositions

- **`fix`**, one task each:
  - R2-1 (Task 2): `commented`'s header, and its quote in `docs/scripts.md`, name its exit for a reply with no pass title;
  - R2-2 (Task 3): `record-status` leaves out a deletion already staged, which no `git add` can name;
  - R2-3 (Task 4): the guard table's comments, and the one other text a sweep found, say the spec check and the record listing are `redline-gh.sh` reads;
  - R2-4 (Task 5): the `checkSpec` docblock, and the two other texts a sweep found, list the spec check's no-answer stop;
  - R2-5 (Task 6): the record commit stages a name that is not plain as one shell word, untrimmed, and leaves out with a warning a name no shell word can carry.
- No `decline`, no `defer`, no `ask`.

## Conventions

- **Commits** follow "Git rules for Redline agents" in `README.md`: the `redline:` prefix, one commit per finding, files staged by name, the spec folder in its own first commit, the As built notes in the last. The pull request's commits reference `#147`, so every commit here ends `(#147)`.
- **Line numbers** are at `66ef0fd`. Each change is also anchored by its text, since an earlier task moves later lines (Task 5 adds lines to two docblocks of `workflows/redline-loop.js` above `commitRecord`, which Task 6 changes; Task 2 adds a line to the header of `scripts/redline-gh.sh` and to `docs/scripts.md` above the lines Task 3 changes; Task 4 adds lines to the guard table above the row Task 6 adds its rows after).
- **Text that holds a backtick** is given in a fenced block, so what is quoted is exactly what is meant.
- **New comment and prose lines** are written as given, never reflowed, since each task's proof greps one line.
- **Rows of `tests/guard-cases.tsv`** separate their fields with one tab each, as every row of the file does; the fenced rows below hold real tabs. A fenced block inside a list item is indented by the two spaces of the item, as Markdown nests it, and those two spaces are not part of the text: each line goes into the file with them taken off. So a guard row starts at the first column, the loop checks keep the two spaces of the block they join in section 7, and the helper and the prompt lines of Task 6, Step 2 start at the first column, as the lines around them in the file do.

## What this plan does not touch

- `scripts/redline-guard.sh`, `hooks/`, `.claude/`, `skills/`, `templates/`, `agents/` and `.claude-plugin/`. Task 6's rows pin the guard as it stands; no guard change is made or needed.
- The rows the R2-3 comments sit above: they stay as they are.
- The gate's backticked text: nothing is restamped.
- The version. It stays `0.6.2`: the pull request bumped it once, and nothing here changes what a setup rerun writes.
- The pull request's own spec folder, round 1's spec folder and the pull request's description.

## Running the plan

- **Snapshot for the gate:** `/Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-12-09-1128-168-review-round-2/redline/snapshot.json`.
- Run every command below from the repository root. Each is a plain pipeline. The harnesses run only through `.claude/redline/checks.sh`.
- **Red before green** for Tasks 3 and 6. Each adds its cases or checks first, runs the gate and sees the ones it names as red fail, then changes the code. A check or row a task names as a neighbour passes on both runs. The red and green counts go in As built.
- **Tasks 2, 4 and 5** change prose, comments, and in Task 4 one scenario's error text with its expected message. None adds a check, so none has a red run. Each task's proof is the greps it gives, and the gate stays green.

---

## Task 1: Save spec documentation

Commit the spec folder as it stands (`plan.md`, `shape.md`, `standards.md`, `references.md`; never anything under `redline/`) on its own: `redline: save review round 2 spec for PR #168 (#147)`.

**Files:**
- `agent-os/specs/2026-12-09-1128-168-review-round-2/plan.md`
- `agent-os/specs/2026-12-09-1128-168-review-round-2/shape.md`
- `agent-os/specs/2026-12-09-1128-168-review-round-2/standards.md`
- `agent-os/specs/2026-12-09-1128-168-review-round-2/references.md`

## Task 2: R2-1 — name `commented`'s exit for a reply with no pass title in its header

**Files:**
- `scripts/redline-gh.sh`
- `docs/scripts.md`

**Change.** The last three lines of the header's `commented` entry, `scripts/redline-gh.sh` lines 111-113, and the same three lines of `docs/scripts.md` (121-123), which quotes the header verbatim:

```
#                                  handoff opens as this run's does. A comment with no marker, a
#                                  teammate's included, is never one. Exit 2 on a gh error, or
#                                  when the file opens as none of them
```

become, in both files,

```
#                                  handoff opens as this run's does. A comment with no marker, a
#                                  teammate's included, is never one. Exit 2 on a gh error, or
#                                  when the file opens as none of them, or as a reply posted as a
#                                  PR comment whose fourth line opens with no pass's title
```

The case that pins this exit, `tests/gh-test.sh` lines 1730-1731, is unchanged.

**Proof:**
- `grep -c -F 'none of them, or as a reply posted as a' scripts/redline-gh.sh docs/scripts.md` prints `1` for each.
- `grep -c -F 'PR comment whose fourth line opens with no pass' scripts/redline-gh.sh docs/scripts.md` prints `2` for the script (the header and the subcommand's own stderr line) and `1` for the docs.

**Commit:** `redline: R2-1 name commented's exit for a reply with no pass title in its header (#147)`.

**Docs:** `scripts/redline-gh.sh` is described by its header, which `docs/scripts.md` quotes; both are updated in this commit. No exit code is added: the header now names one the subcommand already had.

## Task 3: R2-2 — leave a deletion already staged out of `record-status`

**Files:**
- `scripts/redline-gh.sh`
- `docs/scripts.md`
- `tests/gh-test.sh`

**Step 1, the cases (red first).** In the `record-status` block of `tests/gh-test.sh` (1760-1778):

- **The fixture commit.** Line 1763,

  ```bash
  echo one > "$RD/round-1-review.json"; echo two > "$RD/round-1-findings.json"; echo gone > "$RD/old.md"; echo keep > other/kept.txt
  ```

  becomes

  ```bash
  echo one > "$RD/round-1-review.json"; echo two > "$RD/round-1-findings.json"; echo gone > "$RD/old.md"; echo cut > "$RD/cut.md"; echo cached > "$RD/uncached.md"; echo keep > other/kept.txt
  ```

  Both new files are committed by line 1764 and unchanged when `out` is read (1767), so the listing cases at 1768-1773 do not move.
- **The staged changes.** Line 1774,

  ```bash
  hgit mv "$RD/round-1-review.json" "$RD/round-1-review-moved.json"; echo late > "$RD2/handoff.md"
  ```

  becomes

  ```bash
  hgit mv "$RD/round-1-review.json" "$RD/round-1-review-moved.json"; hgit rm -q "$RD/cut.md"; hgit rm -q --cached "$RD/uncached.md"; echo late > "$RD2/handoff.md"
  ```
- **The moved file.** Case 1775,

  ```bash
  is "record-status: a file moved and staged is listed under its old name and its new one, each a whole path" "$(gh record-status "$RD/" | jq -c '[.files[] | select(test("/round-1-review[^/]*$"))] | sort')" "[\"$RD/round-1-review-moved.json\",\"$RD/round-1-review.json\"]"
  ```

  becomes

  ```bash
  is "record-status: a file moved and staged is listed under its new name only: its old name is a deletion already staged, which no git add can name and the commit takes as staged (#168, R2-2)" "$(gh record-status "$RD/" | jq -c '[.files[] | select(test("/round-1-review[^/]*$"))] | sort')" "[\"$RD/round-1-review-moved.json\"]"
  ```
- **A removal, an index removal and the neighbour.** After it, add:

  ```bash
  is "record-status: a file removed with git rm is not listed, one taken out of the index with git rm --cached and still in the tree is listed once, as untracked, and a deletion not yet staged still is (#168, R2-2)" "$(gh record-status "$RD/" | jq -c '[.files[] | split("/") | last | select(. == "cut.md" or . == "uncached.md" or . == "old.md")] | sort')" '["old.md","uncached.md"]'
  ```

- Run the gate: the two cases fail (the first lists the old name too; the second lists `cut.md`, and `uncached.md` twice), every other gh case passes.

**Step 2, the filter.** In `record-status`, line 1506,

```
        jq -Rs -c '([0] | implode) as $nul | {paths: $ARGS.positional, files: (split($nul) | map(select(length > 3) | .[3:]))}' "$scratch/status" --args "$@"
```

becomes

```
        jq -Rs -c '([0] | implode) as $nul | {paths: $ARGS.positional, files: (split($nul) | map(select(length > 3 and .[0:2] != "D ") | .[3:]))}' "$scratch/status" --args "$@"
```

**Step 3, the comment above it.** After the line

```
        # echoed, so an answer that was not filled in is no answer.
```

(line 1501), insert:

```
        # An entry whose letters are "D " is a deletion already staged (a git rm, or a moved
        # file's old name): it is left out, since git add cannot name a path neither the index
        # nor the tree holds, and the record commit takes it as staged (#168, R2-2).
```

**Step 4, the header and its copy.** The header's `record-status` entry, lines 132-134 of `scripts/redline-gh.sh`, and the same three lines of `docs/scripts.md` (142-144):

```
#                                  it is, and nothing is cut out of a line by its shape. A path
#                                  that holds nothing uncommitted, or is not there, gives no
#                                  file. Exit 2 when git fails
```

become, in both files,

```
#                                  it is, and nothing is cut out of a line by its shape. A
#                                  deletion already staged (a git rm, or the old name of a staged
#                                  git mv) is not listed: git add cannot name a path neither the
#                                  index nor the tree holds, and a commit takes it as staged
#                                  (#168, R2-2). A path that holds nothing uncommitted, or is not
#                                  there, gives no file. Exit 2 when git fails
```

Run the gate: the two cases pass, and so does every `record-status` case beside them (the neighbours: the listing of an untracked, a changed and a deleted file, the quoted name, the whole paths, a path with nothing uncommitted, one path that is a file, a folder no commit holds).

**Proof:**
- `grep -c -F 'select(length > 3 and .[0:2] != "D ")' scripts/redline-gh.sh` prints `1`.
- `grep -c -F 'is a deletion already staged (a git rm, or a moved' scripts/redline-gh.sh` prints `1`.
- `grep -c -F 'deletion already staged (a git rm, or the old name of a staged' scripts/redline-gh.sh docs/scripts.md` prints `1` for each.
- `grep -c -F 'listed under its old name and its new one' tests/gh-test.sh` prints `0`.
- `grep -c -F 'a file removed with git rm is not listed' tests/gh-test.sh` prints `1`.

**Commit:** `redline: R2-2 leave a deletion already staged out of record-status, since no git add can name it (#147)`.

**Docs:** `scripts/redline-gh.sh` is described by its header, which `docs/scripts.md` quotes; both are updated in this commit. `docs/running.md`, "The run record": no reader-facing change, since a deletion already staged needs no staging and the record commit takes it with the files it stages.

## Task 4: R2-3 — say the spec check and the record listing are `redline-gh.sh` reads in the guard table's comments

**Files:**
- `tests/guard-cases.tsv`
- `tests/loop-test.mjs`

The sweep that found these three is in `shape.md`, "R2-3 sweep". The rows under the two comments do not change.

**Change 1, the Step 14 comment.** `tests/guard-cases.tsv` lines 538-540,

```
# Step 14: Finish commits the run record. The GitHub agent lists the record's uncommitted files
# with git status, stages them by name (agent-os/specs/ only, its write prefix), commits with the
# redline: prefix and pushes. Read-only git is all it gains for reading: no file tools.
```

become

```
# Step 14: Finish commits the run record. Since #147 the record's uncommitted files are read by
# redline-gh.sh record-status (its rows are with the #147 rows above); the GitHub agent stages
# them by name (agent-os/specs/ only, its write prefix), commits with the redline: prefix and
# pushes. The git status row below pins the role's git-read allowance, which the record commit's
# resume check still runs to see whether an earlier attempt committed (#168, R2-3). Read-only
# git is all it gains for reading: no file tools.
```

**Change 2, the #57 comment.** Lines 542-543,

```
# #57: the spec check runs two git grep lines as the GitHub role, which has git-read and no read group: git grep
# --no-index lists untracked spec files and tests the Decisions heading; plain grep stays refused for the role.
```

become

```
# #57: until #147 the spec check ran two git grep lines as the GitHub role, which has git-read and no read group: git
# grep --no-index listed untracked spec files and tested the Decisions heading. Since #147 it runs redline-gh.sh
# spec-status (its rows are with the #147 rows above) and no prompt runs git grep, so the two rows below pin the role's
# git-read allowance alone; plain grep stays refused for the role (#168, R2-3).
```

Every new line starts with `#`, and none starts with the harness's directive form, so the harness skips them as it skips the old ones.

**Change 3, the failed spec-status scenario.** In `tests/loop-test.mjs`, line 1985, `specError: 'git grep was refused'` becomes `specError: 'redline-gh.sh spec-status was refused'`; and in the check on line 1986, `'checking the round 1 spec folder failed: git grep was refused'` becomes `'checking the round 1 spec folder failed: redline-gh.sh spec-status was refused'`. The check's name and its other conditions do not change.

Run the gate: it stays green, and the guard harness's count does not move.

**Proof:**
- `grep -c -F 'until #147 the spec check ran two git grep lines' tests/guard-cases.tsv` prints `1`.
- `grep -c -F 'Since #147 the record' tests/guard-cases.tsv` prints `1`.
- `grep -c -F 'agent lists the record' tests/guard-cases.tsv` prints `0`.
- `grep -c -F 'the spec check runs two git grep lines' tests/guard-cases.tsv` prints `0`.
- `grep -c -F 'git grep was refused' tests/loop-test.mjs` prints `0`.
- `grep -c -F 'redline-gh.sh spec-status was refused' tests/loop-test.mjs` prints `2`.

**Commit:** `redline: R2-3 say the spec check and the record listing are redline-gh.sh reads in the guard table's comments (#147)`.

**Docs:** no file under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/` changes.

## Task 5: R2-4 — list the spec check's no-answer stop wherever its stops are listed

**Files:**
- `workflows/redline-loop.js`
- `tests/loop-test.mjs`

The sweep that found these three is in `shape.md`, "R2-4 sweep".

**Change 1, the `checkSpec` docblock.** `workflows/redline-loop.js` lines 4462-4469,

```
// The spec check (#57): the shaper's JSON can be valid while the folder behind it is not (PR #54
// round 2: a halted shaper returned every finding as an ask with no shape.md, and the person was
// handed eight placeholder calls). The GitHub agent's read-only spec-status operation lists the
// four files and the Decisions heading, and the script decides. A missing plan.md, shape.md or
// Decisions section is a shape-stage error that names the shaper, so a resume reruns it with the
// sentence resumeLine gives that step (#117); it carries no ownCheck, since a file can be missing
// because a Write was refused, which a person fixes (#116). The check's own failure keeps its own
// label, so a resume reruns the check. A missing standards.md or references.md is a warning.
```

become

```
// The spec check (#57): the shaper's JSON can be valid while the folder behind it is not (PR #54
// round 2: a halted shaper returned every finding as an ask with no shape.md, and the person was
// handed eight placeholder calls). The GitHub agent runs redline-gh.sh spec-status <folder> and
// returns the object it prints (#147), and the workflow decides. A missing plan.md, shape.md or
// Decisions section is a shape-stage error that names the shaper, so a resume reruns it with the
// sentence resumeLine gives that step (#117); it carries no ownCheck, since a file can be missing
// because a Write was refused, which a person fixes (#116). The check's own failure keeps its own
// label, so a resume reruns the check. An answer that does not name the folder asked about, or
// whose facts are not all true or false, stops under that label too, as the workflow's own check
// (checkError, so ownCheck), and a resume reads again with nothing fixed by hand (#147; #168,
// R2-4). A missing standards.md or references.md is a warning.
```

**Change 2, the `vetShape` docblock.** Two blocks of the comment above `async function vetShape(`:

- Lines 4967-4970,

  ```
  // the round's dispositions. The spec check runs before the checks of the result (#120, R1-3): its
  // stop carries no ownCheck, since a file can be missing because a Write was refused, which a
  // person fixes, so an attempt that both left a file out and returned a result a check refuses
  // stops there and the skill says to fix the cause first. Until R1-3 the result checks ran first,
  ```

  become

  ```
  // the round's dispositions. The spec check runs before the checks of the result (#120, R1-3): its
  // stop for a missing file carries no ownCheck, since a file can be missing because a Write was
  // refused, which a person fixes, so an attempt that both left a file out and returned a result a
  // check refuses stops there and the skill says to fix the cause first; its stop for an answer
  // that names nothing asked carries it (#147; #168, R2-4). Until R1-3 the result checks ran first,
  ```
- Lines 4976-4981,

  ```
  // The order costs a relaunch in one case. The spec-status call's own failure keeps that call's
  // label (checkSpec, #57), so its resume replays the shaper's result unchanged, and a result one
  // of the checks below refuses then stops the relaunch again, at the shaper, with nothing to fix
  // by hand. It needs a failed status call and a refused result in one attempt, the checks after
  // the spec check had it before R1-3, and giving the status failure the shaper's label would
  // undo #57's rule that the check's own failure reruns the check, so it is accepted (#120, R3-6).
  ```

  become

  ```
  // The order costs a relaunch in one case. The spec-status call's own failure keeps that call's
  // label (checkSpec, #57), and so does an answer of it that names nothing asked (#147; #168,
  // R2-4), so its resume replays the shaper's result unchanged, and a result one of the checks
  // below refuses then stops the relaunch again, at the shaper, with nothing to fix by hand. It
  // needs a failed or unanswered status call and a refused result in one attempt, the checks after
  // the spec check had it before R1-3, and giving the status failure the shaper's label would
  // undo #57's rule that the check's own failure reruns the check, so it is accepted (#120, R3-6).
  ```

The lines between and after the two blocks stay as they are.

**Change 3, the loop test's section 14 header.** `tests/loop-test.mjs` lines 1942-1947,

```
// 14. The spec check (#57) and the relayed line (#60). After the shaper, the GitHub agent's
//     read-only spec-status operation lists the spec folder's four files and greps shape.md for
//     its Decisions heading; a missing plan.md, shape.md or Decisions section, an ask without a
//     judgment call, or a call for a finding not sorted ask, is a shape-stage error with
//     resumeFrom the shaper's label, and no judgment call reaches the person. The check's own
//     failure names the status label, so a resume reruns the check. RUN_LINE names the two lines
```

become

```
// 14. The spec check (#57) and the relayed line (#60). After the shaper, the GitHub agent runs
//     redline-gh.sh spec-status <folder> and returns the object it prints, whether the folder
//     holds its four files and its Decisions heading (#147); a missing plan.md, shape.md or
//     Decisions section, an ask without a judgment call, or a call for a finding not sorted ask,
//     is a shape-stage error with resumeFrom the shaper's label, and no judgment call reaches the
//     person. The check's own failure names the status label, so a resume reruns the check, and
//     so does an answer that names another folder or holds a fact neither true nor false, as the
//     workflow's own check, with ownCheck (#168, R2-4). RUN_LINE names the two lines
```

The two lines after it (`the harness may relay ...` and `is what the test can pin ...`) stay as they are.

Run the gate: it stays green.

**Proof:**
- `grep -c -F 'spec-status operation lists' workflows/redline-loop.js tests/loop-test.mjs` prints `0` for each.
- `grep -c -F 'An answer that does not name the folder asked about, or' workflows/redline-loop.js` prints `1`.
- `grep -c -F 'its stop for an answer' workflows/redline-loop.js` prints `1`.
- `grep -c -F 'needs a failed or unanswered status call' workflows/redline-loop.js` prints `1`.
- `grep -c -F 'stop carries no ownCheck' workflows/redline-loop.js` prints `0`.
- `grep -c -F 'own check, with ownCheck (#168, R2-4)' tests/loop-test.mjs` prints `1`.

**Commit:** `redline: R2-4 list the spec check's no-answer stop wherever its stops are listed (#147)`.

**Docs:** `workflows/redline-loop.js`: no reader-facing change, comments. `docs/running.md` already names the stop ("Rounds", step 2, and "Run markers and resume").

## Task 6: R2-5 — stage a record name that is not plain as one shell word, and leave out one no word can carry

**Files:**
- `workflows/redline-loop.js`
- `tests/loop-test.mjs`
- `tests/guard-cases.tsv`
- `docs/running.md`

**Step 1, the checks and the rows (red first).**

- **The loop checks.** In section 7 of `tests/loop-test.mjs`, after the check `record: the stray file is a warning` (line 879), add:

  ```js
    // A record file whose name is not plain (#168, R2-5): record-status lists it whole, read with
    // -z, so the add line carries it as one shell word, untrimmed; a name no word can carry past
    // the guard (a $, a backtick, a control character) is left out with a warning, as a file
    // outside the record is.
    run = await go('record: names that are not plain', baseArgs, { ...scenario, recordFiles: [`${folder1}note x.md`, `${folder1}round-1-reply "R1-1" ${String.fromCharCode(0xe9)}.md`, `${folder1}it's.md`, `${folder1}trailing.md `, folder1 + 'a$b.md', `${folder2}handoff.md`] })
    const odd = (pick(run.calls, 'record commit') || { prompt: '' }).prompt
    const oddRecord = run.res.recordCommit || {}
    check('record: a name that is not plain is staged as one shell word, in single quotes, untrimmed, and a plain one as it is (#168, R2-5)', odd.includes(`git -C /r add -- '${folder1}note x.md' '${folder1}round-1-reply "R1-1" ${String.fromCharCode(0xe9)}.md' '${folder1}it'\\''s.md' '${folder1}trailing.md ' ${folder2}handoff.md\n`), odd)
    check('record: a name holding a $ is left out of the add line with a warning, and the rest is committed (#168, R2-5)', !odd.includes('a$b.md') && (run.res.warnings || []).some((w) => w.includes('a$b.md') && w.includes('not staged')) && oddRecord.committed === true && (oddRecord.files || []).length === 5, [run.res.warnings, oddRecord])
    check('record: the commit prompt says to run the add line exactly as given (#168, R2-5)', odd.includes('running the line exactly as given (a name that is not plain is in single quotes'), odd)
  ```

  The accented letter is built with `String.fromCharCode(0xe9)`: the test source holds no non-ASCII character, as the testing standard asks, and no typed escape, which the tool that writes the file would decode into the character itself. In the template literals, `\\''` is the four characters `'\''`, so the expected line holds `'agent-os/.../it'\''s.md'`.
- **The guard rows.** In `tests/guard-cases.tsv`, after the row

  ```
  redline:redline-github	deny	Bash	git -C REPO/ add -- .claude/redline.local.json
  ```

  add:

  ```
  # #168, R2-5: record-status lists a name whole (git status -z), so the record commit's add line carries a name that is
  # not plain in single quotes, one operand under agent-os/specs/; the same name unquoted splits, and a part falls outside
  # the role's write prefix. A $ in a path to stage is refused even quoted, so the workflow leaves such a name out with a
  # warning. The guard is unchanged: these rows pin its decisions.
  redline:redline-github	allow	Bash	git -C REPO/ add -- 'agent-os/specs/2026-10-20-1600-42-review-round-1/redline/round-1-reply "R1-1" x.md' agent-os/specs/2026-10-20-1600-42-review-round-2/redline/handoff.md
  redline:redline-github	deny	Bash	git -C REPO/ add -- agent-os/specs/2026-10-20-1600-42-review-round-1/redline/round-1-reply "R1-1" x.md agent-os/specs/2026-10-20-1600-42-review-round-2/redline/handoff.md	outside this role's write prefixes
  redline:redline-github	deny	Bash	git -C REPO/ add -- 'agent-os/specs/2026-10-20-1600-42-review-round-1/redline/a$b.md'
  ```

  The rows hold no backslash, since the harness passes each command through `printf '%b'`.
- Run the gate: the three loop checks fail (the add line is unquoted and trimmed, and `a$b.md` is staged with no warning), and the three guard rows pass, since they pin the guard as it stands. They are pins whose outcome already holds, in a file no role may write, so they cannot be red before the build and no mutation of the clause they turn on can be run: the testing standard (line 36) asks the spec to say so, and this is where it does. If the `allow` row comes out refused, stop and report the task as blocked: the quoted line would need a guard change, which a person makes.

**Step 2, one helper and the add line.** In `workflows/redline-loop.js`:

- Directly above `function recordCommitPrompt(files, message) {` (line 3285), add:

  ```js
  // A path as the one shell word it is, in a line an agent runs as given (#168, R2-5): a name of
  // plain characters as it is, any other in single quotes, a single quote in it written '\''.
  // record-status reads git status -z, so a name holding a space or a quote reaches the record
  // commit whole, where an unquoted line would split it.
  const shellWord = (path) => (/^[A-Za-z0-9_@%+=:,.\/-]+$/.test(path) ? path : `'${path.replace(/'/g, "'\\''")}'`)

  ```
- In `recordCommitPrompt`, lines 3295-3297,

  ```
  Step 1. Stage them by name, in one command, these paths and no others:

  git -C ${repoRoot} add -- ${files.join(' ')}
  ```

  become

  ```
  Step 1. Stage them by name, in one command, these paths and no others, running the line exactly as given (a name that is not plain is in single quotes, so the shell reads it as one path):

  git -C ${repoRoot} add -- ${files.map(shellWord).join(' ')}
  ```

**Step 3, what `commitRecord` stages.** Lines 6490-6496,

```js
  const listed = unique(status.files.map((path) => path.trim()).filter((path) => path !== ''))
  const inRecord = (path) => path === start || folders.some((folder) => path.startsWith(folder))
  const outside = listed.filter((path) => !inRecord(path))
  if (outside.length) {
    warnings.push(`record: git status listed ${outside.join(', ')}, outside the run record; not staged`)
  }
  const files = listed.filter(inRecord)
```

become

```js
  // Each name is taken as record-status prints it, read with -z, so it is never trimmed: an empty
  // entry is dropped, and a name that ends in a space is that name (#168, R2-5).
  const listed = unique(status.files.filter((path) => path.trim() !== ''))
  const inRecord = (path) => path === start || folders.some((folder) => path.startsWith(folder))
  const outside = listed.filter((path) => !inRecord(path))
  if (outside.length) {
    warnings.push(`record: git status listed ${outside.join(', ')}, outside the run record; not staged`)
  }
  // The record commit stages by name in one line the agent runs as given, each name one shell
  // word (shellWord). A name holding a $, a backtick or a control character cannot be one there:
  // the guard refuses a $ or a backtick in a path to stage, and a line break ends the line. Such
  // a name is left out with a warning, as a file outside the record is (#168, R2-5).
  const uncarried = listed.filter((path) => inRecord(path) && /[$`\x00-\x1f\x7f]/.test(path))
  if (uncarried.length) {
    warnings.push(`record: ${uncarried.map((path) => JSON.stringify(path)).join(', ')} holds a $, a backtick or a control character, which the record commit's one add line cannot carry; not staged`)
  }
  const files = listed.filter((path) => inRecord(path) && !uncarried.includes(path))
```

The `commitRecord` docblock and everything after these lines stay as they are.

**Step 4, the docs.** In `docs/running.md`, "The run record" (line 229), after the sentence that ends with `commits them as` and the backticked commit message `redline: record the run's replies, reviews and handoff for PR #<pr> (#<issue>)` and its full stop, insert:

```
 A name that is not plain is staged in single quotes, as one path, and one holding a `$`, a backtick or a control character, which that one line cannot carry, is named in a warning and left out, as a file outside the record is (#168, R2-5).
```

Run the gate: the three loop checks pass, the three guard rows still pass, and so do the neighbours, on both runs: `record: stages the listed files by name` (plain names, still unquoted), `record: stages only the record, never a file outside it` and `record: the stray file is a warning`.

**Proof:**
- `grep -c -F 'const shellWord = (path)' workflows/redline-loop.js` prints `1`.
- `grep -c -F 'files.map(shellWord)' workflows/redline-loop.js` prints `1`.
- `grep -c -F 'running the line exactly as given' workflows/redline-loop.js` prints `1`.
- `grep -c -F 'status.files.map((path) => path.trim())' workflows/redline-loop.js` prints `0`.
- `grep -c -F 'one add line cannot carry' workflows/redline-loop.js` prints `1`.
- `grep -c -F 'names that are not plain' tests/loop-test.mjs` prints `1`.
- `grep -c -F '#168, R2-5: record-status lists a name whole' tests/guard-cases.tsv` prints `1`.
- `grep -c -F 'which that one line cannot carry' docs/running.md` prints `1`.

**Commit:** `redline: R2-5 stage a record name that is not plain as one shell word, and leave out one no word can carry (#147)`.

**Docs:** `workflows/redline-loop.js`: `docs/running.md`, "The run record", updated in this commit. No config key, subcommand, allow rule or exit code changes; the guard rows pin decisions the guard already makes.

## Task 7: Verification Gate

Gate steps 1 to 9: run `.claude/redline/checks.sh /Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-12-09-1128-168-review-round-2/redline/snapshot.json` until it exits 0; its JSON is the evidence.

Steps 10, 11, 12 and 13 stay as written:

- **10. Docs.** One entry per task that changes a file under `scripts/` or `workflows/`:
  - Task 2: `scripts/redline-gh.sh`: its header and `docs/scripts.md`, which quotes it, updated in Task 2's commit.
  - Task 3: `scripts/redline-gh.sh`: its header and `docs/scripts.md`, updated in Task 3's commit; `docs/running.md`, "The run record": no reader-facing change, as Task 3 says.
  - Task 5: `workflows/redline-loop.js`: no reader-facing change, comments; `docs/running.md` already names the stop.
  - Task 6: `workflows/redline-loop.js`: `docs/running.md`, "The run record", updated in Task 6's commit.
  - Task 4 changes `tests/` only.

  No task adds a config key, subcommand, allow rule or exit code.
- **11. Version.** `0.6.2` in `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` and `REDLINE_VERSION`, unchanged. The pull request bumped it, and no template body, allow entry or unattended-section body changes this round.
- **12. Standards retrospective.** The list under "Standards retrospective (proposed)" in `shape.md`, as the standards approver approves it.
  - It is applied after the finding commits, in its own commit: `redline: record the round 2 review lessons in the standards (#147)`.
  - Its files, as far as the list is approved: `agent-os/standards/scripts/bash-conventions.md`, `agent-os/standards/scripts/guard.md`.
  - Each edited line is read back in whole.
- **13. Spec folder.** `plan.md` gains an As built section in the last commit: `redline: record the as-built state of review round 2 for PR #168 (#147)`. It records:
  - each task's commit;
  - each task's proof greps, as they printed;
  - for Tasks 3 and 6, the red and green counts of each harness they moved, which checks and rows were red and which were the neighbours;
  - the final gate run's guard, loop and gh counts, as far as the gate's JSON keeps them.

  Any deviation is recorded under Decisions in `shape.md`. Its files:
  - `agent-os/specs/2026-12-09-1128-168-review-round-2/plan.md`
  - `agent-os/specs/2026-12-09-1128-168-review-round-2/shape.md`

---

## As built

Built on `66ef0fd`, in the commits below. Every change is the plan's text; no task needed a file the plan did not name, and nothing was blocked. The one deviation is in the evidence, not the build (see "Deviation" below, and `shape.md`, Decisions).

### Commits

| Task | Finding | Commit | Message |
|---|---|---|---|
| 1 | — | `c462497` | `redline: save review round 2 spec for PR #168 (#147)` |
| 2 | R2-1 | `eadba8f` | `redline: R2-1 name commented's exit for a reply with no pass title in its header (#147)` |
| 3 | R2-2 | `a595b39` | `redline: R2-2 leave a deletion already staged out of record-status, since no git add can name it (#147)` |
| 4 | R2-3 | `0d9fe88` | `redline: R2-3 say the spec check and the record listing are redline-gh.sh reads in the guard table's comments (#147)` |
| 5 | R2-4 | `42028f1` | `redline: R2-4 list the spec check's no-answer stop wherever its stops are listed (#147)` |
| 6 | R2-5 | `088712b` | `redline: R2-5 stage a record name that is not plain as one shell word, and leave out one no word can carry (#147)` |
| 7, step 12 | — | `1b58bf8` | `redline: record the round 2 review lessons in the standards (#147)` |
| 7, step 13 | — | this commit | `redline: record the as-built state of review round 2 for PR #168 (#147)` |

The standards commit carries both approved edits as drafted (`scripts/bash-conventions.md` line 31, `scripts/guard.md` line 15), each read back in its whole line. Both are lessons; neither finishes a finding, so its message names none.

### Proof greps, as they printed

- **Task 2:** `none of them, or as a reply posted as a`: `scripts/redline-gh.sh:1`, `docs/scripts.md:1`. `PR comment whose fourth line opens with no pass`: `scripts/redline-gh.sh:2`, `docs/scripts.md:1`.
- **Task 3:** `select(length > 3 and .[0:2] != "D ")`: `1`. `is a deletion already staged (a git rm, or a moved`: `1`. `deletion already staged (a git rm, or the old name of a staged`: `scripts/redline-gh.sh:1`, `docs/scripts.md:1`. `listed under its old name and its new one`: `0`. `a file removed with git rm is not listed`: `1`.
- **Task 4:** `until #147 the spec check ran two git grep lines`: `1`. `Since #147 the record`: `1`. `agent lists the record`: `0`. `the spec check runs two git grep lines`: `0`. `git grep was refused` (loop test): `0`. `redline-gh.sh spec-status was refused`: `2`.
- **Task 5:** `spec-status operation lists`: `workflows/redline-loop.js:0`, `tests/loop-test.mjs:0`. `An answer that does not name the folder asked about, or`: `1`. `its stop for an answer`: `1`. `needs a failed or unanswered status call`: `1`. `stop carries no ownCheck`: `0`. `own check, with ownCheck (#168, R2-4)`: `1`.
- **Task 6:** `const shellWord = (path)`: `1`. `files.map(shellWord)`: `1`. `running the line exactly as given`: `1`. `status.files.map((path) => path.trim())`: `0`. `one add line cannot carry`: `1`. `names that are not plain`: `1`. `#168, R2-5: record-status lists a name whole`: `1`. `which that one line cannot carry`: `1`. The lines Task 6 added to `tests/loop-test.mjs` hold no byte above 0x7f (`git diff -U0` searched), and the regex and the helper hold `\x00-\x1f\x7f` and `'\\''` as typed text.

### Red and green

- **Task 3, gh harness.** Red: `527 passed, 2 failed`, the harness's own summary line. The two red cases were the changed case (it listed `round-1-review.json`, the old name, beside the new one) and the new one (it listed `["cut.md","old.md","uncached.md","uncached.md"]`). Every other `record-status` case passed (the neighbours: the listing of an untracked, a changed and a deleted file, the quoted name, the whole paths, a path with nothing uncommitted, one path that is a file, a folder no commit holds). Green: gh exit 0; the gate keeps no output of a passing harness, so the count is the red run's total, 529, with none failed.
- **Task 6, loop harness.** Red: exit 1, with the three new checks failing: the add line was unquoted and trimmed, `a$b.md` was staged with no warning, and Step 1 lacked the new sentence. The summary line is not in what the gate kept (see "Deviation"). The neighbours, `record: stages the listed files by name`, `record: stages only the record, never a file outside it` and `record: the stray file is a warning`, are not among the failures on either run. Green: loop exit 0.
- **Task 6, guard harness.** The three rows passed on the red run and on the green one (guard exit 0 on both), as the plan says pins whose outcome already holds must; the `allow` row came out allowed, so no guard change was needed and nothing was blocked.
- **Tasks 4 and 5** ran the gate green after their changes (Task 4 before its commit; Task 5's comments under Task 6's red run, where every harness but the loop's three new checks passed).

### The final gate run

After the standards commit: `ok: true`, exit 0. `syntax`, `hooks`, `shellcheck`, `validate`, `guard`, `loop`, `prefs`, `gate`, `setup`, `gh` and `background` each exit 0. `git.unexpected_files` and `git.uncommitted` are empty. The gate's JSON keeps no count for a passing harness, so the guard, loop and gh counts it can give are their exits.

### Deviation

- The plan asks for the red and green counts of each harness Tasks 3 and 6 moved, a red count being the harness's own summary line. The gate keeps the tail of a failed harness's output: the gh harness's summary line was in it, but the loop harness prints its summary before its FAIL lines, and Task 6's three long FAIL lines (each with a whole prompt) pushed it out. Plan's "Running the plan" says the harnesses run only through `checks.sh`, so the loop harness was not run on its own to read the line. The red loop count is read from the FAIL lines the gate kept (three, the first cut at its start), and the green counts are the exits. Recorded under Decisions in `shape.md`.

### Version

`0.6.2` in `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` and `REDLINE_VERSION`, unchanged.
