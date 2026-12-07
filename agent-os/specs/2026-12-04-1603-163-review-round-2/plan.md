# PR #163 review round 2: a number inside one prose step, the `&&` line for the formatter and the Octane suite, and the rerun's `checker` in the skill, the docs and the comments

Spec folder: `agent-os/specs/2026-12-04-1603-163-review-round-2/`

Shaped by Redline in unattended mode, for review round 2 of PR #163 (issue #140), from the round's three findings (`redline/round-2-review.json`, `redline/round-2-findings.json`). This is the final nit round; the plan covers the nits only. Reshaped once after the plan approver's adjustment 1 (Task 4; `shape.md`, "Adjustment 1").

## Dispositions

- **`fix`**, one task each, in id order:
  - R2-1 (Task 2): a number inside one prose step's words is no second step;
  - R2-2 (Task 3): the `&&` line says only what holds for the formatter, the Octane suite and a recorded step;
  - R2-3 (Task 4): every sentence and comment that says what a rerun does to `checker` names a value that is neither mode, which gets the baseline's.
- No `defer`, no `decline`, no `ask`.

## Conventions

- **Commits** follow "Git rules for Redline agents" in `README.md`: the `redline:` prefix, one commit per finding, files staged by name, the spec folder in its own first commit, the As built notes in the last.
- Every finding commit opens `redline: <id>` and ends `(#140)`. No commit subject holds a bare `@word`.
- **Line numbers** are at `76f70c4`, the head of the branch. Each task also names its anchor by text, since earlier tasks move later lines.
- **Text in this plan that holds a backtick** is given in a fenced block, so what is quoted is exactly what is meant.
- **New text this plan drafts** (a doc sentence, a test case, a code comment, a stderr line) is written as given, word for word. A header or comment line may be reflowed to its block's column width; its words stay as given. Task 4's comment lines are the exception: they are written line for line as given, never reflowed, since its proof counts lines.

## What this plan does not touch

- `scripts/checks-template.sh`, `scripts/redline-guard.sh`, `hooks/hooks.json`, `.claude/redline/checks.json`, `.claude/redline/checks.sh`: no finding reaches them, and no role writes them.
- `workflows/`, `templates/`, `agents/`, `tests/loop-test.mjs`, `tests/guard-test.sh`, `tests/guard-cases.tsv`, `tests/gate-test.sh` and their fixtures, `README.md`, `CLAUDE.md`, `docs/guard.md`, `CHANGELOG.md`.
- The gate's backticked text: nothing is restamped.
- The version. It stays `0.6.0`: the pull request bumped it once, and a review round adds no bump.
- The pull request's own spec folder (`agent-os/specs/2026-12-04-1016-140-setup-batch-checks-template-v4/`), round 1's spec folder, and the pull request's description.

## The plugin's own files

Tasks 2, 3 and 4 change `scripts/redline-setup.sh`, and Task 4 `skills/setup/SKILL.md`. Each task carries its Docs entry. No other file under `scripts/`, `workflows/`, `agents/`, `skills/`, `templates/`, `hooks/` or `.claude-plugin/` changes, and no task adds a config key, subcommand, allow rule or exit code.

## Task order matters in some files

Each task's anchors are as the tasks before it leave them.

- `scripts/redline-setup.sh`: Task 2, `prose_phrase` and its comment (464-472); Task 3, the `checks` header (109-113) and the `joined` comment and loop (1094-1100); Task 4, `cmd_config`'s opening comment on the checker's mode (852-854), a few lines lower after Tasks 2 and 3: find it by its text.
- `tests/setup-test.sh`: Task 4, the comments of the #153 block (228-229) and the `--checker` block (243-244), above every line Tasks 2 and 3 add, so they stay at 228 and 243; Task 2, the #154 block (the plural loop at 447 and the R1-9 neighbour ending at 455); Task 3, after the Laravel `joined` case (882).
- `docs/scripts.md`: Task 3, the `checks` header, quoted (578-582).
- `docs/upgrading.md`: Task 3, "The checks template, v4 (0.6.0)", the paragraph at 128 (one sentence added inside it, no new line); Task 4, "The checker's mode is kept (#153)", the paragraph at 132.
- `skills/setup/SKILL.md` (109), `docs/setup.md` (85), `docs/contract.md` (123, 130): Task 4 alone.

## Running the plan

- **Snapshot for the gate:** `/Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-12-04-1603-163-review-round-2/redline/snapshot.json`.
- Run every command below from the repository root. Each is a plain pipeline. The harnesses run only through `.claude/redline/checks.sh`.

**Red before green.** Each task that adds cases adds them first and sees them fail on a gate run, then makes the change and sees them pass.
- The red run is `.claude/redline/checks.sh /Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-12-04-1603-163-review-round-2/redline/snapshot.json`. The count recorded is the setup harness's own summary line, read off the run.
- A task's green run may be the next task's red run, with the task committed before it, since one file cannot be staged by halves. As built says so.
- A case that holds before its change cannot be red first (`testing/tests.md` line 36). Two are written here: Task 2's plural neighbour and Task 3's `joined` list. Each is seen red under a mutation (below).
- Task 4 adds no case: C10 (`tests/setup-test.sh` 269-270) already pins the behaviour its sentences describe, and its proof is the greps in the task.

**Mutations.** After Task 4's commit, three mutations in one gate run, made in place in `scripts/redline-setup.sh` with the Edit tool and put back after the run:
- **M1** (R2-1, the description clause): in `prose_phrase`, `(re.match(NEXT_STEP, rest) or re.match(r"\s*,[^,]*," + NEXT_STEP, rest))` becomes `re.match(NEXT_STEP, rest)`. It must turn red the existing loop case `a range or a list of prose steps reads plural: 4, the standards retrospective, and 5`.
- **M2** (R2-1, the parentheses): in `prose_phrase`, `rest = re.sub(r"\([^)]*\)", "", p[m.end():]) if m else ""` becomes `rest = p[m.end():] if m else ""`. It must turn red Task 2's neighbour `a range or a list of prose steps reads plural: 8 (the tests) and 9` and Task 2's case for `4 (#154)`.
- **M3** (R2-2, every kind under `joined`): the line `joined = [i for i in items if "&&" in (i["cmd"] if i["cmd"] is not None else i["source"])]` becomes `joined = [i for i in items if i["kind"] in ("command", "base-diff") and "&&" in (i["cmd"] if i["cmd"] is not None else i["source"])]`. It must turn red Task 3's `joined` list case, its formatter case and its Octane case.
- They touch different lines and their cases do not overlap, so they share one run: six cases fail, and no other. After putting all three back, `git diff --stat scripts/redline-setup.sh` prints nothing. As built lists each mutation, the cases it was meant to turn red, and that run's count.

**Existing checks.** No existing expectation changes. Task 2 adds one form to an existing loop; Task 3's line for an unrecorded step is byte for byte as the case at 875 pins it; Task 4 edits two comments in `tests/setup-test.sh` and no case. Any existing check that goes red outside the mutation run is a fault in the task.

**Counts.** At `76f70c4` the setup harness reads 658 passed (round 1's As built, run 5). Expected after the round: setup 668 (Task 2 adds 6, Task 3 adds 4, Task 4 adds none). The guard table, 613, does not move. The counts recorded are the ones read off the runs.
- Red run 1 (Task 1 committed, Task 2's cases added): 664 cases, 659 passed, 5 failed: Task 2's five singular forms.
- Red run 2 (Task 2 committed, Task 3's cases added): 668 cases, 665 passed, 3 failed: Task 3's three line cases. Task 2's six cases pass on it, which is Task 2's green run.
- The mutation run (Task 4 committed, M1 to M3 in place): 662 passed, 6 failed.
- The final run: 668 passed, 0 failed.

---

## Task 1: Save spec documentation

Commit the spec folder as it stands (`plan.md`, `shape.md`, `standards.md`, `references.md`; never anything under `redline/`) on its own: `redline: save review round 2 spec for PR #163 (#140)`.

**Files:** `agent-os/specs/2026-12-04-1603-163-review-round-2/plan.md`, `agent-os/specs/2026-12-04-1603-163-review-round-2/shape.md`, `agent-os/specs/2026-12-04-1603-163-review-round-2/standards.md`, `agent-os/specs/2026-12-04-1603-163-review-round-2/references.md`

## Task 2: R2-1 — a number inside one prose step's words is no second step

**Files:** `scripts/redline-setup.sh`, `tests/setup-test.sh`

### 1. Red

**`tests/setup-test.sh`**, the #154 block:

- The plural loop (447)

  ```bash
  for several in "8 to 9" "8-9" "8, 9 and 10" "8${EN}9" "8 through 9" "8 or 9" "8 & 9" "4, the standards retrospective, and 5"; do
  ```

  becomes

  ```bash
  for several in "8 to 9" "8-9" "8, 9 and 10" "8${EN}9" "8 through 9" "8 or 9" "8 & 9" "4, the standards retrospective, and 5" "8 (the tests) and 9"; do
  ```

  The loop's body stays as it is.

- After the R1-9 neighbour, the line that ends `grep -q 'Step 4, the v2 check stays as written' "$U6"` (455), add:

  ```bash
  # #163, R2-1: a number inside the words of one step is no second step, after a comma, after a word or in
  # parentheses; a second step is a number that comes next, after the first or after its description.
  for one in "4, the standards retrospective (#154)," "4, the step 3 review," "4, step 3," "4 and the step 3 review" "4 (#154)"; do
      cp "$FIX/shape-spec-bare.md" "$U6"
      "$SETUP" unattended "$U6" --gate-steps 1-3 --prose-steps "$one" --retro-step 4 --no-pr-body >/dev/null 2>&1
      check "a number inside the words of one prose step is no second step, singular: $one (#163, R2-1)" grep -q "Step $one stays as written" "$U6"
  done
  ```

These are six cases: the plural neighbour and five singular forms. The neighbour holds before the change and is pinned by M2.

**Expected red:** the five singular forms, each written `Steps ... stay as written` (659 passed, 5 failed).

### 2. The change

**`scripts/redline-setup.sh`**, inside `PY_UNATTENDED` (a bash single-quoted string: no apostrophe anywhere, `scripts/bash-conventions.md` line 28). The comment and function (464-472)

```python
# prose_phrase(p): the sentence for the prose steps. One step is singular, with or without words after
# its number ("4", "4, the standards retrospective,"); a whole number anywhere after the first makes a
# list or a range, which is plural, whatever joins the two ("8 and 9", "8-9", an en dash, "8 through
# 9", "4, the standards retrospective, and 5"). A digit inside a word ("v2") is no second number
# (#154; #163, R1-9).
def prose_phrase(p):
    m = re.match(r"\d+", p)
    one = m and not re.search(r"\b\d+\b", p[m.end():])
    return "Step %s stays as written" % p if one else "Steps %s stay as written" % p
```

become

```python
# prose_phrase(p): the sentence for the prose steps. One step is singular, with or without words after
# its number ("4", "4, the standards retrospective,", "4 and the spec folder check"). It is plural when
# a second number comes next: after the first number, or after a description a comma opens and the
# next comma closes, with only marks or one word between, whatever they are ("8 and 9", "8-9", an en
# dash, "8 through 9", "8, 9 and 10", "4, the standards retrospective, and 5"). Words in parentheses
# are set aside first. So a number inside the words of one step ("4, the step 3 review,", "4 and the
# step 3 review", "4 (#154)") or inside a word ("v2") is no second step (#154; #163, R1-9, R2-1).
NEXT_STEP = r"(?:\W*|\s+[^\W\d_]+\W+)\d+\b"
def prose_phrase(p):
    m = re.match(r"\d+", p)
    rest = re.sub(r"\([^)]*\)", "", p[m.end():]) if m else ""
    one = m and not (re.match(NEXT_STEP, rest) or re.match(r"\s*,[^,]*," + NEXT_STEP, rest))
    return "Step %s stays as written" % p if one else "Steps %s stay as written" % p
```

`NEXT_STEP` reads a second number that comes next: after marks alone (`8-9`, `8, 9`, an en dash, `8 & 9`), or after white space, one word and marks (`8 and 9`, `8 through 9`); `[^\W\d_]` is a letter. The second `re.match` reads it after a description a comma opens and the next comma closes (`4, the standards retrospective, and 5`). Every value the harness passes today keeps its form (`shape.md`, R2-1's table).

**Expected green:** Task 2's six cases pass on the next gate run (red run 2).

### 3. Docs

- **`scripts/redline-setup.sh`**: `docs/setup.md`, "10. The unattended section, then the stamp", and `skills/setup/SKILL.md`, step 10. No reader-facing change: both say one step, with or without words after its number, is written "Step ... stays as written", and give `8 and 9` as the plural example; the fix makes one step whose words hold a number read as they say. The header does not describe the rule and does not change.

Commit: `redline: R2-1 read a number inside one prose step's words as no second step (#140)`.

## Task 3: R2-2 — the `&&` line says only what holds for the formatter, the Octane suite and a recorded step

**Files:** `scripts/redline-setup.sh`, `docs/scripts.md`, `docs/upgrading.md`, `tests/setup-test.sh`

### 1. Red

**`tests/setup-test.sh`**, after the case that opens `expect_json "joined: the Laravel fixture's two commands that hold && are listed, in the gate's order"` (882), add:

```bash
# #163, R2-2: the line says only what holds for the check it names. The formatter and the Octane suite are
# one command each in checks.json, so their line offers no split; a recorded check never fails the run,
# and the run's baseline does not run the Octane suite, so neither is said to hide a failure at baseline.
# Each case finds its line by the check's name, so it reads its own line whatever the others print.
jq '.formatter = {step: 1, name: "fix", cmd: "true && true", title: "Tests"} | .octane = {step: 2, cmd: "true && true"} | .steps[2] = {step: 2, name: "lint", recorded: 1, cmd: "true && true", title: "Lint"}' "$WORK/split.json" > "$WORK/joined-kinds.json"
KERR="$("$SETUP" checks "$WORK/joined-kinds.json" "$WORK/joined-kinds.sh" 2>&1 >/dev/null)"
KFMT="redline-setup: check fix (gate step 1) runs one command that holds &&, so it stays one check: a part after one that fails does not run. checks.json holds one formatter command, so its parts cannot be checks of their own"
[[ "$(grep -F 'check fix (gate step 1)' <<<"$KERR")" == "$KFMT" ]] && ok "joined: the formatter's line offers no split and says nothing of the baseline (#163, R2-2)" || bad "joined: the formatter's line offers no split and says nothing of the baseline (#163, R2-2)" "$KERR"
KOCT="redline-setup: check octane (gate step 2) runs one command that holds &&, so it stays one check: a part after one that fails does not run. checks.json holds one Octane command, so its parts cannot be checks of their own"
[[ "$(grep -F 'check octane (gate step 2)' <<<"$KERR")" == "$KOCT" ]] && ok "joined: the Octane suite's line offers no split and says nothing of the baseline (#163, R2-2)" || bad "joined: the Octane suite's line offers no split and says nothing of the baseline (#163, R2-2)" "$KERR"
KREC="redline-setup: check lint (gate step 2) runs one command that holds &&, so it stays one check: a part after one that fails does not run. If its parts are separate commands, not one whose later part needs what the earlier part set (cd frontend && npm test), list each on its own in gate step 2 and rerun /redline:setup for one check per command"
[[ "$(grep -F 'check lint (gate step 2)' <<<"$KERR")" == "$KREC" ]] && ok "joined: a recorded step's line keeps the split advice and says nothing of the baseline (#163, R2-2)" || bad "joined: a recorded step's line keeps the split advice and says nothing of the baseline (#163, R2-2)" "$KERR"
expect_json "joined: the formatter, a recorded step and the Octane suite are each listed under joined, in the gate's order (#163, R2-2)" '.joined | join(",")' "fix,lint,octane" checks "$WORK/joined-kinds.json" "$WORK/joined-kinds.sh"
```

`$WORK/split.json` is the file the `split` cases wrote (its `lint` step at index 2); the gate's order puts the formatter first in step 1 and the Octane suite last in step 2. These are four cases. The last holds before the change and is pinned by M3.

**Expected red:** the three line cases, each getting the old line with its baseline clause and its split advice (665 passed, 3 failed).

### 2. The change

**`scripts/redline-setup.sh`**, inside `PY_CHECKS` (no apostrophe anywhere). The comment and loop (1094-1100)

```python
# A command that holds && is one check, never cut here: its later part may need the shell state
# the earlier part set (cd sub && npm test). One line says so and, since the script cannot tell that
# case from separate commands joined by hand, how to get one check per command if the parts are
# separate (#163, R1-11).
joined = [i for i in items if "&&" in (i["cmd"] if i["cmd"] is not None else i["source"])]
for i in joined:
    print("redline-setup: check %s (gate step %d) runs one command that holds &&, so it stays one check: a part after one that fails does not run, and a failure at baseline covers every part. If its parts are separate commands, not one whose later part needs what the earlier part set (cd frontend && npm test), list each on its own in gate step %d and rerun /redline:setup for one check per command" % (i["name"], i["step"], i["step"]), file=sys.stderr)
```

become

```python
# A command that holds && is one check, never cut here: its later part may need the shell state
# the earlier part set (cd sub && npm test). One line says so, and only what holds for the check it
# names (#163, R1-11, R2-2). A failure at the baseline of a run hides the later parts only of a check
# that can fail there: never a recorded one, and never the Octane suite, which that baseline does not
# run. Since the script cannot tell a command that needs its earlier part from separate commands
# joined by hand, the line says how to get one check per command if the parts are separate, for a
# step only: checks.json holds one formatter and one Octane suite. The line is built in says, since
# line is the single-line test above.
joined = [i for i in items if "&&" in (i["cmd"] if i["cmd"] is not None else i["source"])]
for i in joined:
    step_kind = i["kind"] in ("command", "base-diff")
    says = "redline-setup: check %s (gate step %d) runs one command that holds &&, so it stays one check: a part after one that fails does not run" % (i["name"], i["step"])
    if step_kind and not i["recorded"]:
        says += ", and a failure at baseline covers every part"
    if step_kind:
        says += ". If its parts are separate commands, not one whose later part needs what the earlier part set (cd frontend && npm test), list each on its own in gate step %d and rerun /redline:setup for one check per command" % i["step"]
    else:
        says += ". checks.json holds one %s command, so its parts cannot be checks of their own" % ("formatter" if i["kind"] == "formatter" else "Octane")
    print(says, file=sys.stderr)
```

A step with `recorded` 0 gets the line it gets today, byte for byte (the case at 875).

**`scripts/redline-setup.sh`**, the `checks` header (109-113): the words

```
it prints one stderr line saying the command stays one check and, if its parts are
#       separate commands, how to get one check per command (list each on its own in the gate
#       step, rerun setup), and lists the name under joined; the line changes nothing in
#       checks.sh.
```

become

```
it prints one stderr line saying the command stays one check and, for a step whose parts
#       are separate commands, how to get one check per command (list each on its own in the gate
#       step, rerun setup); the formatter and the Octane suite are one command each, so their line
#       says their parts cannot be checks of their own. It lists the name under joined; the line
#       changes nothing in checks.sh.
```

The sentence that follows, `Deterministic; nothing is written when the bytes are unchanged.`, stays, reflowed after it.

**`docs/scripts.md`**: the same header lines (578-582), quoted verbatim.

**`docs/upgrading.md`**, "The checks template, v4 (0.6.0)": the paragraph at 128 ends

```
The rerun sees that the gate changed, shows the step, asks how it reads in `checks.json` (the first command keeps the step's name), regenerates and restamps.
```

Add after it, in the same paragraph:

```
The formatter and the Octane suite are one command each in `checks.json`, so a `&&` in theirs gets a line that says the command stays one check and that its parts cannot be checks of their own, and offers no split.
```

**Expected green:** 668 passed, 0 failed, on the next gate run.

### 3. Docs

- **`scripts/redline-setup.sh`**: `docs/scripts.md`, the `redline-setup.sh` header, quoted, and `docs/upgrading.md`, "The checks template, v4 (0.6.0)", both updated in this commit. No new key, exit code or subcommand: `joined` and the line exist. `docs/setup.md`, "3. Find the gate", and `skills/setup/SKILL.md`, steps 3.3 and 5: no reader-facing change, since each speaks of a step's command or quotes only the line's opening, which every kind keeps.

Commit: `redline: R2-2 say in the && line only what holds for the formatter, the Octane suite and a recorded step (#140)`.

## Task 4: R2-3 — every sentence and comment that says what a rerun does to `checker` names a value that is neither mode

**Files:** `skills/setup/SKILL.md`, `docs/setup.md`, `docs/contract.md`, `docs/upgrading.md`, `scripts/redline-setup.sh`, `tests/setup-test.sh`

### 1. The change

C10 (`tests/setup-test.sh` 269-270) already pins the behaviour: a rerun over a file whose `checker` holds neither mode writes the baseline's mode and lists it under `updated`. No code runs differently and no case changes; the edits below are one clause in each member the sweep marks fixed (`shape.md`, "Sweep for R2-3"). Each is written as given.

**`skills/setup/SKILL.md`**, step 7 (109): the words

```
On a rerun it updates only `checkerStallMs` and, when `--ask-rules` gives a different list, `askRules`, and keeps every other value,
```

become

```
On a rerun it updates only `checkerStallMs`, `checker` when the file holds neither `full` nor `git-only` (it gets the baseline's mode, listed under `updated`), and, when `--ask-rules` gives a different list, `askRules`, and keeps every other value,
```

The rest of the sentence (`the reviewer and the checker's mode included, as the person's (#153: ...)`) stays.

**`docs/setup.md`**, "7. `redline.json`" (85): the words

```
On a rerun it updates only the stall window (and the rules when a different list is given) and keeps every other value as yours,
```

become

```
On a rerun it updates only the stall window (and the rules when a different list is given, and `checker` when it holds neither `full` nor `git-only`: it gets the baseline's mode, listed under `updated`) and keeps every other value as yours,
```

The next sentence (`The checker's mode is yours from the first setup on (#153): a rerun keeps the mode the file holds, ...`) stays: the clause above names the case for it, in the same paragraph.

**`docs/contract.md`**, "`redline.json`":

- The opening sentence (123): the words

  ```
  (only `checkerStallMs` is re-derived; see [setup.md](setup.md), step 7)
  ```

  become

  ```
  (only `checkerStallMs` is re-derived, and `checker` when it holds neither `full` nor `git-only`; see [setup.md](setup.md), step 7)
  ```

- The `checker` row (130): the words

  ```
  a rerun keeps the mode it finds and says so when the baseline alone would give the other,
  ```

  become

  ```
  a rerun keeps the mode it finds (a value that is neither mode gets the baseline's) and says so when the baseline alone would give the other,
  ```

**`docs/upgrading.md`**, "The checker's mode is kept (#153)" (132): the words

```
a rerun keeps the mode it finds, derives `checkerStallMs` again in either mode,
```

become

```
a rerun keeps the mode it finds (a value that is neither mode gets the baseline's, as it did before 0.6.0), derives `checkerStallMs` again in either mode,
```

**`scripts/redline-setup.sh`**, `cmd_config`, the comment that opens the checker's mode (852-854 at `76f70c4`; a few lines lower after Tasks 2 and 3). It is bash, not Python in a single-quoted string, and its new words hold no apostrophe all the same. The lines

```
    # The checker's mode (#153). The baseline alone gives one: git-only over five minutes, else full.
    # That is what a fresh file gets. An existing file is the record of the mode: a rerun keeps
    # what it holds, whoever wrote it, and --checker is the one way to change it.
```

become, line for line

```
    # The checker's mode (#153). The baseline alone gives one: git-only over five minutes, else full.
    # That is what a fresh file gets. An existing file is the record of the mode: a rerun keeps
    # what it holds, whoever wrote it, and --checker is the one way to change a mode it holds. A
    # value that is neither mode records none and gets the mode the baseline gives (#163, R2-3).
```

**`tests/setup-test.sh`**, two comments, no case:

- The #153 block's comment (228-229)

  ```
  # #153: the file is the record of the checker's mode. A rerun keeps the mode it finds, derives the stall
  # window from the baseline in either mode, and says so when the baseline alone would give the other.
  ```

  becomes, line for line

  ```
  # #153: the file is the record of the checker's mode. A rerun keeps the mode it finds, derives the stall
  # window from the baseline in either mode, and says so when the baseline alone would give the other. A
  # checker that holds neither mode is no mode to keep: it gets the baseline's (C10, below; #163, R2-3).
  ```

- The `--checker` block's comment (243-244)

  ```
  # --checker sets the mode: on an existing file it is the one way a rerun changes it, on a fresh one it
  # replaces the derived mode. The stall window is the baseline's in either mode.
  ```

  becomes, line for line

  ```
  # --checker sets the mode: on an existing file that holds a mode it is the one way a rerun changes it (a
  # checker that holds neither mode gets the baseline's, C10 below; #163, R2-3), and on a fresh one it
  # replaces the derived mode. The stall window is the baseline's in either mode.
  ```

### 2. Proof

- `grep -c -e 'holds neither' -e 'neither mode' skills/setup/SKILL.md docs/setup.md docs/contract.md docs/upgrading.md scripts/redline-setup.sh tests/setup-test.sh` prints, in whatever order the files come, `skills/setup/SKILL.md:1`, `docs/setup.md:1`, `docs/contract.md:2`, `docs/upgrading.md:1`, `scripts/redline-setup.sh:2` and `tests/setup-test.sh:4`; at `76f70c4` it prints `0`, `0`, `0`, `0`, `1` (the header, 80-81) and `2` (C10's comment and case, 267 and 270).
- `grep -n -e 'one way' scripts/redline-setup.sh tests/setup-test.sh` prints two lines, `cmd_config`'s comment and the `--checker` block's comment, and each now limits it to a mode the file holds (`the one way to change a mode it holds`, `on an existing file that holds a mode it is the one way`); at `76f70c4` it prints 854 and 243 without that limit.
- `grep -n -e 'updates only' -e 're-derived' README.md docs/setup.md docs/contract.md skills/setup/SKILL.md` prints three lines, `docs/setup.md:85`, `docs/contract.md:123` and `skills/setup/SKILL.md:109`, as at `76f70c4`, and each now names a `checker` that holds neither `full` nor `git-only`.
- `grep -n -e 'mode it finds' docs/contract.md docs/upgrading.md` prints `docs/contract.md:130` and `docs/upgrading.md:132`, and each line now holds `neither mode`.
- The setup harness stays at 668 passed, 0 failed.

### 3. Docs

- **`skills/setup/SKILL.md`**: `docs/setup.md`, "7. `redline.json`", `docs/contract.md`, "`redline.json`", and `docs/upgrading.md`, "The checker's mode is kept (#153)", all updated in this commit.
- **`scripts/redline-setup.sh`**: no reader-facing change: a comment inside `cmd_config`, not the header. The header already names the case (80-81), and `docs/scripts.md` quotes the header, which does not change.

Commit: `redline: R2-3 say in the skill, the docs and the comments that a rerun writes the baseline's mode over a checker that holds neither mode (#140)`.

## Task 5: Verification Gate

Gate steps 1 to 9: run `.claude/redline/checks.sh /Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-12-04-1603-163-review-round-2/redline/snapshot.json` until it exits 0; its JSON is the evidence. Step 1 runs shellcheck on `scripts/*.sh` and `tests/*.sh` with it.

The mutation run (M1, M2, M3, under Running the plan) is made after Task 4's commit and before the final gate run.

Steps 10, 11, 12 and 13 stay as written:

- **10. Docs.** One entry per task that changes a file under `scripts/` or `skills/`:
  - Task 2: `scripts/redline-setup.sh`: `docs/setup.md`, "10. The unattended section, then the stamp", and the skill's step 10, with "no reader-facing change" and its reason;
  - Task 3: `scripts/redline-setup.sh`: `docs/scripts.md`, the `redline-setup.sh` header, and `docs/upgrading.md`, "The checks template, v4 (0.6.0)";
  - Task 4: `skills/setup/SKILL.md`: `docs/setup.md`, "7. `redline.json`", `docs/contract.md`, "`redline.json`", and `docs/upgrading.md`, "The checker's mode is kept (#153)"; `scripts/redline-setup.sh`: "no reader-facing change: a comment, not the header".

  No task adds a config key, subcommand, allow rule or exit code. The mutations are put back, and As built records the `git diff --stat scripts/redline-setup.sh` that printed nothing.
- **11. Version.** `0.6.0` in `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` and `REDLINE_VERSION`, unchanged: the pull request bumped it, and no template body, allow entry or unattended-section body changes this round.
- **12. Standards retrospective.** The list under "Standards retrospective (proposed)" in `shape.md`, as the standards approver approves it.
  - It is applied after the finding commits, in its own commit: `redline: record the round 2 review lessons in the standards (#140)`.
  - Its files: `agent-os/standards/scripts/bash-conventions.md`, `agent-os/standards/process/docs-gate.md`.
  - Each edited line is read back in whole.
- **13. Spec folder.** `plan.md` gains an As built section in the last commit: `redline: record the as-built state of review round 2 for PR #163 (#140)`. It records:
  - each task's commit;
  - its red and green counts, read off the gate's summary lines;
  - Task 4's proof greps, as they printed;
  - the mutation run, with the cases each mutation was meant to turn red, and the `git diff --stat scripts/redline-setup.sh` after it;
  - any existing check that followed a task, and why.

  Any deviation is recorded under Decisions in `shape.md`. Its files: `agent-os/specs/2026-12-04-1603-163-review-round-2/plan.md`, `agent-os/specs/2026-12-04-1603-163-review-round-2/shape.md`.

---

## As built

Built on 2026-12-04 and 2026-12-05 on `76f70c4`, every task as written. Every count below is the harness's own summary line, read off the gate's result.

### Commits

| Task | Finding | Commit |
|---|---|---|
| 1 | spec folder | `59a983b` redline: save review round 2 spec for PR #163 (#140) |
| 2 | R2-1 | `3873566` redline: R2-1 read a number inside one prose step's words as no second step (#140) |
| 3 | R2-2 | `bb5e95e` redline: R2-2 say in the && line only what holds for the formatter, the Octane suite and a recorded step (#140) |
| 4 | R2-3 | `70c7283` redline: R2-3 say in the skill, the docs and the comments that a rerun writes the baseline's mode over a checker that holds neither mode (#140) |
| 5 (step 12) | retrospective | `07e1a95` redline: record the round 2 review lessons in the standards (#140), the three approved edits, each line read back whole |
| 5 (step 13) | spec folder | this commit |

The retrospective's message names no finding: `shape.md` plans every part of each fix in its task's commit, and the three edits are lessons.

### Gate runs

1. **Task 1 committed, Task 2's cases added (Task 2's red run).** `setup` 659 passed, 5 failed: 664 cases, the 658 at `76f70c4` plus Task 2's six. The five are the five singular forms; the plural neighbour (`8 (the tests) and 9`) holds before the change, as planned. Every other check exited 0; `git.uncommitted` named `tests/setup-test.sh`, the cases not yet committed.
2. **Task 2 committed, Task 3's cases added (Task 2 green, Task 3 red).** `setup` 665 passed, 3 failed: 668 cases; the three are Task 3's line cases, and the `joined` list case holds before the change, as planned. Task 2's six pass. Every other check exited 0.
3. **Task 4 committed, M1, M2 and M3 in place (the mutation run).** `setup` 662 passed, 6 failed. After the three lines were put back, `git diff --stat scripts/redline-setup.sh` printed nothing.
4. **The standards commit made (the final run).** `ok: true`; `setup` 668 passed, 0 failed; `guard` 613 passed, 0 mismatched; `gate` 117 passed, 0 failed; `prefs` 246 passed, `gh` 441 passed, `background` 39 passed, each 0 failed; every check exited 0; `git.unexpected_files` and `git.uncommitted` empty.

The counts are the plan's: setup 658 to 668, guard 613 unmoved.

### Task 4's proof

- `grep -c -e 'holds neither' -e 'neither mode' ...` printed `skills/setup/SKILL.md:1`, `docs/setup.md:1`, `docs/contract.md:2`, `docs/upgrading.md:1`, `scripts/redline-setup.sh:2`, `tests/setup-test.sh:4`.
- `grep -n -e 'one way' scripts/redline-setup.sh tests/setup-test.sh` printed two lines, `scripts/redline-setup.sh:859` (`the one way to change a mode it holds`) and `tests/setup-test.sh:244` (`on an existing file that holds a mode it is the one way`).
- `grep -n -e 'updates only' -e 're-derived' README.md docs/setup.md docs/contract.md skills/setup/SKILL.md` printed `docs/setup.md:85`, `docs/contract.md:123` and `skills/setup/SKILL.md:109`, each of which the first grep counts as naming a `checker` that holds neither mode.
- `grep -n -e 'mode it finds' docs/contract.md docs/upgrading.md` printed `docs/contract.md:130` and `docs/upgrading.md:132`, and each line holds `neither mode`.

### The mutation run

| Mutation | Meant to turn red |
|---|---|
| M1, the description clause dropped from `one` in `prose_phrase` | `a range or a list of prose steps reads plural: 4, the standards retrospective, and 5` |
| M2, `rest` without the parentheses set aside | `a range or a list of prose steps reads plural: 8 (the tests) and 9`; `a number inside the words of one prose step is no second step, singular: 4 (#154) (#163, R2-1)` |
| M3, `joined` built from `command` and `base-diff` items only | `joined: the formatter's line offers no split and says nothing of the baseline (#163, R2-2)`; `joined: the Octane suite's line offers no split and says nothing of the baseline (#163, R2-2)`; `joined: the formatter, a recorded step and the Octane suite are each listed under joined, in the gate's order (#163, R2-2)` |

Six failed, the plan's count. M1 reaches only a value with a description a comma opens and closes before a second number, and of the harness's values only `4, the standards retrospective, and 5` reads plural through that clause alone. M2 reaches only a value with words in parentheses: `8 (the tests) and 9` reads singular without them set aside, `4 (#154)` reads `154` as a second number, and `4, the standards retrospective (#154),` stays singular, since no number comes next after its first, with M1 in place or not. M3 reaches only the formatter and the Octane suite: their two lines are not printed, the list reads `lint` alone, and the recorded step's line is unchanged. With M1 and M2 together, no other value changes its number.

### Existing checks

- No existing expectation changed. The unrecorded step's line case (`joined: a command holding && gets one stderr line, naming the check and its gate step`) stayed green, byte for byte, as planned.
- No existing check went red outside the mutation run.

### Deviations

- **The gate ran through the background helper.** The gate outlasted the Bash tool's ten-minute foreground cap on every run (the setup harness alone ran for over half an hour). Run 1 was started with the prompt's command, moved to the background by the tool, and read off its output and its kept result; runs 2 to 4 ran the same `checks.sh` with the same snapshot through `scripts/redline-background.sh start` and `wait`, the plugin's own form for a gate that long.
- **The red runs' failing names were not read.** The kept result holds a failing check's last lines, and the setup harness prints its `FAIL` lines well before them, so no run showed the names. Each red count matches the plan's expected count exactly, and which cases failed is read from which cases each change can reach (above, and `shape.md`, Decisions, "As built").
- **The `docs-gate.md` line's place.** `shape.md`'s proposal put the new line after line 23; the approved edit puts it after line 24, the file's last line, and it was applied there, as approved.
- **Line numbers.** The #154 block's plural loop was at line 446, not 447; every edit was found by its text, as the Conventions say.
