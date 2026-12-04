# PR #163 review round 1: the gate text, the config header and its exit, a prose range, the `&&` line, and four gaps in the template and the guard left to a person

Spec folder: `agent-os/specs/2026-12-04-1603-163-review-round-1/`

Shaped by Redline in unattended mode, for review round 1 of PR #163 (issue #140), from the round's eleven findings (`redline/round-1-review.json`, `redline/round-1-findings.json`).

## Dispositions

- **`fix`**, one task each, in id order:
  - R1-1 (Task 2): the gate text points at the header for what takes the baseline time;
  - R1-8 (Task 7): the `config` header says a file with no `checker` exits 1;
  - R1-9 (Task 8): a prose range is plural whatever joins its numbers;
  - R1-10 (Task 9): the exit that offers `--force` names the kept mode and `--force --checker`;
  - R1-11 (Task 10): the `&&` line's advice is conditional on separate commands.
- **`defer`**, each with a mitigation task and a drafted issue (`shape.md`, Deferred):
  - R1-2 (Task 3), R1-3 (Task 4), R1-4 (Task 5): a Known limits line each, under one new bullet;
  - R1-5 (Task 6): a `tests/guard-cases.tsv` row and a Known limits sentence.
- **`decline`**, no task: R1-6 and R1-7 (`shape.md`, Declined).
- No `ask`.

## Conventions

- **Commits** follow "Git rules for Redline agents" in `README.md`: the `redline:` prefix, one commit per finding, files staged by name, the spec folder in its own first commit, the As built notes in the last.
- Every finding commit opens `redline: <id>` and ends `(#140)`. No commit subject holds a bare `@word`.
- **Line numbers** are at `ac67db0`, the head of the branch. Each task also names its anchor by text, since earlier tasks move later lines.
- **Text in this plan that holds a backtick** is given in a fenced block, so what is quoted is exactly what is meant.
- **New text this plan drafts** (a doc sentence, a test case, a code comment, a stderr line) is written as given, word for word. A header or comment line may be reflowed to its block's column width; its words stay as given.

## What this plan does not touch

- `scripts/checks-template.sh`, `scripts/redline-guard.sh`, `hooks/hooks.json`, `.claude/redline/checks.json`, `.claude/redline/checks.sh`: no role writes them; R1-2 to R1-5 leave their fixes to a person (`shape.md`, Deferred, with the intended lines under Decisions).
- `workflows/`, `templates/`, `agents/`, `tests/loop-test.mjs`, `tests/guard-test.sh`, `tests/gate-test.sh` and their fixtures, `CLAUDE.md`, `docs/guard.md`, `docs/contract.md`, `CHANGELOG.md`.
- The gate's backticked text: Task 2 changes prose only, so nothing is restamped.
- The version. It stays `0.6.0`: the pull request bumped it once, and a review round adds no bump.
- The pull request's own spec folder (`agent-os/specs/2026-12-04-1016-140-setup-batch-checks-template-v4/`) and its description.

## The plugin's own files

Tasks 7 to 10 change `scripts/redline-setup.sh`, and Tasks 9 and 10 `skills/setup/SKILL.md`. Each task carries its Docs entry. No other file under `scripts/`, `workflows/`, `agents/`, `skills/`, `templates/`, `hooks/` or `.claude-plugin/` changes, and no task adds a config key, subcommand, allow rule or exit code.

## Task order matters in some files

Each task's anchors are as the tasks before it leave them.

- `README.md`, Known limits: Task 3 adds a bullet after the one that opens `**\`checks.sh\`'s kept result has gaps a person is to close (#94, round 6).**` (153-157); Tasks 4 and 5 add an item under it; Task 6 adds a sentence to the bullet that opens `**A run on this repository runs the PR's own code only when the plugin loads in place.**` (152).
- `scripts/redline-setup.sh`: Task 7, the `config` header (80-81); Task 8, `prose_phrase` (459-464); Task 9, the `config` header (after Task 7's sentence) and the exit-1 branch (900-904); Task 10, the `checks` header (104-108) and the `joined` comment and line (1079-1083).
- `docs/scripts.md`: Tasks 7, 9 and 10, the same header lines, quoted (549-551, 574-577).
- `tests/setup-test.sh`: Task 7 and Task 9 after the C4 cases (264-266); Task 8 the #154 block (418-434); Task 10 the `joined` case (854).
- `skills/setup/SKILL.md`: Task 10, step 3.3 (37); Task 9, step 7 (109).
- `docs/setup.md`: Task 10, step 3 (51); Task 9, step 7 (85).

## Running the plan

- **Snapshot for the gate:** `/Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-12-04-1603-163-review-round-1/redline/snapshot.json`.
- Run every command below from the repository root. Each is a plain pipeline. The harnesses run only through `.claude/redline/checks.sh`.

**Red before green.** Each task that adds cases adds them first and sees them fail on a gate run, then makes the change and sees them pass.
- The red run is `.claude/redline/checks.sh /Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-12-04-1603-163-review-round-1/redline/snapshot.json`, which prints the failing case names. The count recorded is the harness's own summary line, read off the run.
- A task's green run may be the next task's red run, with the task committed before it, since one file cannot be staged by halves. As built says so.
- A case that holds before its change cannot be red first (`testing/tests.md` line 36). Four are written here: Task 7's pin, Task 8's singular neighbour, and Task 9's two neighbours for a file with no `checker`. Three of them are seen red under a mutation (below); Task 9's `kept` neighbour turns on the same branch as its line neighbour.
- Task 6's row holds before and after, and no role may mutate the guard, so it is seen only green (`shape.md`, Unattended answers, 13).

**Mutations.** After Task 10's commit, three mutations in one gate run, made in place in `scripts/redline-setup.sh` with the Edit tool and put back after the run (`testing/tests.md` line 37):
- **M1** (Task 8's neighbour): in `prose_phrase`, the pattern `r"\b\d+\b"` becomes `r"\d"`. It must turn red `a digit inside a word after the step number is no second number: singular (#163, R1-9)`.
- **M2** (Task 9's neighbour): in the exit-1 branch, the condition `[[ "$kept" != '{}' ]]` becomes `true`. It must turn red `a file with no checker: the line names --force alone (#163, R1-10)`.
- **M3** (Task 7's pin): in the keep test, `[[ "$have_checker" == full || "$have_checker" == git-only ]]` becomes `[[ -n "$have_checker" ]]`. It must turn red `a file whose checker holds neither mode gets the baseline's, in place (#163, R1-8)`.
- They touch different lines and different cases, so they share one run. After putting all three back, `git diff --stat scripts/redline-setup.sh` prints nothing. As built lists each mutation, the case it was meant to turn red, and that run's failing names.

**Existing checks.** One existing expectation changes: Task 10's `joined` case at 854, which pins the line byte for byte. Any other existing check that goes red outside a mutation run is a fault in the task.

**Counts.** At `ac67db0` the setup harness reads 645 passed and the guard table 612 (the pull request's description). Expected after the round: setup 658 (Task 7 adds 1, Task 8 adds 6, Task 9 adds 6), guard 613 (Task 6 adds 1). The counts recorded are the ones read off the runs.

---

## Task 1: Save spec documentation

Commit the spec folder as it stands (`plan.md`, `shape.md`, `standards.md`, `references.md`; never anything under `redline/`) on its own: `redline: save review round 1 spec for PR #163 (#140)`.

**Files:** `agent-os/specs/2026-12-04-1603-163-review-round-1/plan.md`, `agent-os/specs/2026-12-04-1603-163-review-round-1/shape.md`, `agent-os/specs/2026-12-04-1603-163-review-round-1/standards.md`, `agent-os/specs/2026-12-04-1603-163-review-round-1/references.md`

## Task 2: R1-1 — the gate text points at the header for what takes the baseline time

**Files:** `.claude/commands/agent-os/shape-spec.md`

### The change

In the Verification Gate, the continuation line under step 9 (272), the last sentence

```
The script's header records the baseline time, almost all of it the guard table.
```

becomes

```
The script's header records the baseline time and what takes most of it.
```

Nothing else on the line changes; its backticked item, `.claude/redline/checks.sh --baseline`, stays, so the stamp does not move (`scripts/redline-gate.sh` lines 26-28) and nothing is restamped.

### Proof

- `grep -c "almost all of it the guard table" .claude/commands/agent-os/shape-spec.md` prints `0`.
- `grep -c "records the baseline time and what takes most of it" .claude/commands/agent-os/shape-spec.md` prints `1`.
- The next gate run's `gate` check (its last case compares this checkout's stamp) exits 0.

The three fixtures that hold the old sentence (`tests/setup-fixtures/shape-spec-bare.md`, `tests/gate-fixtures/plugin-shape.md`, `tests/gate-fixtures/two-gates-shape.md`) are frozen gate shapes and stay as they are.

### Docs

No entry: the file is outside the directories gate step 10 lists, and the change is the reader's text itself.

Commit: `redline: R1-1 point the gate text at the header for what takes the baseline time (#140)`.

## Task 3: R1-2 — name the shared check name gap under Known limits

The finding is `defer`; this task is its mitigation (`shape.md`, Deferred, R1-2).

**Files:** `README.md`

### The change

In `README.md`, Known limits, after the bullet that opens

```
- **`checks.sh`'s kept result has gaps a person is to close (#94, round 6).**
```

and its four items (153-157), and before the bullet that opens `- **The person's last typed line reaches every agent.**` (158), add:

```
- **`checks.sh`'s check names and git block have gaps a person is to close (#163, round 1).** Each needs a change to `scripts/checks-template.sh` below its header, which a Redline run may not make (see "A run on this repository runs the PR's own code only when the plugin loads in place" above), so a person makes it, regenerates `checks.sh` and restamps after the run; until then:
  - two checks of a hand-written `checks.sh` that share a name, or whose names differ only in case on a case-insensitive volume, share the files their output is kept in, so a failing check can be shown with the other's output; and since the workflow reads which checks failed at baseline by name, a new failure in either is excused when the other failed at baseline. A `checks.sh` setup writes never holds such a pair: the generator refuses a repeated name and any capital letter (R1-2).
```

### Proof

`grep -c "(R1-2)" README.md` prints `1`.

### Docs

The change is the README's Known limits itself; no plugin file changes.

Commit: `redline: R1-2 name the shared check name gap under Known limits, a person's template change (#140)`.

## Task 4: R1-3 — name the staged rename gap in `uncommitted` under Known limits

The finding is `defer`; this task is its mitigation (`shape.md`, Deferred, R1-3).

**Files:** `README.md`

### The change

Under the bullet Task 3 added, after its R1-2 item, add the item:

```
  - `uncommitted` names a staged rename by its destination alone and leaves out every path under `agent-os/specs/`, so a move from elsewhere into `agent-os/specs/` that is staged and not committed lists nothing, and the round's checks pass on a tree the push does not carry (R1-3).
```

### Proof

`grep -c "(R1-3)" README.md` prints `1`.

### Docs

The change is the README's Known limits itself; no plugin file changes.

Commit: `redline: R1-3 name the staged rename gap in uncommitted under Known limits, a person's template change (#140)`.

## Task 5: R1-4 — name the rename detection gap in the changed-files list under Known limits

The finding is `defer`; this task is its mitigation (`shape.md`, Deferred, R1-4).

**Files:** `README.md`

### The change

Under the same bullet, after the R1-3 item, add the item:

```
  - the list of changed files is read with git's rename detection, which is on unless `diff.renames` is `false`, and names a rename by its destination alone, so a commit that moves a file from outside the allowed list onto an allowed path (under `agent-os/specs/` or `agent-os/standards/`, under a plan path ending in `/`, or onto an allowed name) takes it from its old path with no entry under `unexpected_files` (R1-4).
```

### Proof

`grep -c "(R1-4)" README.md` prints `1`.

### Docs

The change is the README's Known limits itself; no plugin file changes.

Commit: `redline: R1-4 name the rename detection gap in the changed-files list under Known limits, a person's template change (#140)`.

## Task 6: R1-5 — pin the implementer's write of the manifest, and say how far the manifest test reaches

The finding is `defer`; this task is its mitigation (`shape.md`, Deferred, R1-5).

**Files:** `tests/guard-cases.tsv`, `README.md`

### The change

**`tests/guard-cases.tsv`**, inside the `# @cwd MANIFEST` block: after the row

```
redline:redline-implementer	deny	Edit	PLUGIN/scripts/redline-gh.sh	inside the Redline plugin
```

(741) and before the comment `# The neighbours that must not change: a manifest that names another plugin, and one that is not JSON.` (742), add these three lines, the row tab-separated as the others are:

```
# #163, R1-5: the manifest is ordinary content in a Redline checkout, so the implementer may rewrite it, and once
# it names another plugin the guard and the hook are allowed (the MANIFESTOTHER rows below). Pinned until a person
# makes the test read a copy the run cannot change.
redline:redline-implementer	allow	Write	.claude-plugin/plugin.json
```

The row stays under `# @cwd MANIFEST`: no `# @cwd` line moves.

**`README.md`**, Known limits, the bullet that opens `**A run on this repository runs the PR's own code only when the plugin loads in place.**` (152): after the sentence that ends

```
the rest of the checkout is ordinary repository content there, and the cached release's own directory stays refused.
```

add:

```
That test reads the checkout's own manifest on every call, and the manifest is ordinary content: the implementer may write it, and once it names another plugin, or is gone, the implementer is allowed the two files in its later calls; one command that does both is still refused, since the manifest is read before the command runs (#163, R1-5).
```

### Proof

- `grep -c "#163, R1-5" tests/guard-cases.tsv` prints `1`; `grep -c "#163, R1-5" README.md` prints `1`.
- The next gate run's `guard` check reads `613 passed, 0 mismatched`, the new row among them. The row holds before and after; no role may mutate the guard, so it is not seen red.

### Docs

`tests/` is outside the directories gate step 10 lists; the README edit is the reader's record.

Commit: `redline: R1-5 pin the implementer's write of the manifest and say how far the manifest test reaches (#140)`.

## Task 7: R1-8 — the `config` header says a file with no `checker` exits 1

**Files:** `scripts/redline-setup.sh`, `docs/scripts.md`, `tests/setup-test.sh`

### 1. The pin

**`tests/setup-test.sh`**, after the case `a derived key that cannot be updated in place: untouched` (266):

```bash
# #163, R1-8: a checker that holds neither mode gets the baseline's, in place; a file with no checker
# exits 1 (C4, above), since the update in place never adds a key.
C10="$WORK/c10"; mkdir -p "$C10/.claude"; sed 's/"checker": "full"/"checker": "sometimes"/' "$WORK/c1-5.json" > "$C10/.claude/redline.json"
expect_json "a file whose checker holds neither mode gets the baseline's, in place (#163, R1-8)" '[(.updated.checker | "\(.have)->\(.want)"), (.written | tostring)] | join("|")' "sometimes->full|true" config --reviewer marcamos --baseline-seconds 29 "$C10"
```

This case holds before the change (the header was wrong, the code right) and is pinned by M3.

### 2. The change

**`scripts/redline-setup.sh`**, the `config` header (80-81). The words

```
A file whose checker is neither mode, or absent,
#       gets the baseline's. Exits 1 when checker or checkerStallMs cannot be updated in place.
```

become

```
A file whose checker holds neither mode gets the
#       baseline's. Exits 1 when checker or checkerStallMs cannot be updated in place, a file with
#       no checker included, since the update in place never adds a key.
```

The line `#       --force rewrites the whole file from the template, the checker included.` stays after them.

**`docs/scripts.md`**: the same header lines (549-550), quoted verbatim.

### 3. Docs

- **`scripts/redline-setup.sh`**: `docs/scripts.md`, the `redline-setup.sh` header, quoted, updated in this commit. A search of `README.md`, `docs/`, `skills/` and `agent-os/standards/` for `or absent` then finds nothing.

Commit: `redline: R1-8 say in the config header that a redline.json with no checker exits 1 (#140)`.

## Task 8: R1-9 — a prose range is plural whatever joins its numbers

**Files:** `scripts/redline-setup.sh`, `tests/setup-test.sh`

### 1. Red

**`tests/setup-test.sh`**, the #154 block:

- The loop (430)

  ```bash
  for several in "8 to 9" "8-9" "8, 9 and 10"; do
  ```

  becomes the two lines

  ```bash
  EN=$'\342\200\223'  # an en dash, written as its UTF-8 bytes (#163, R1-9)
  for several in "8 to 9" "8-9" "8, 9 and 10" "8${EN}9" "8 through 9" "8 or 9" "8 & 9" "4, the standards retrospective, and 5"; do
  ```

  The loop's body stays as it is.

- After the loop's `done` (434), the singular neighbour:

  ```bash
  # #163, R1-9: a whole number anywhere after the first makes a list, whatever joins the two; a digit
  # inside a word is no second number.
  cp "$FIX/shape-spec-bare.md" "$U6"
  "$SETUP" unattended "$U6" --gate-steps 1-3 --prose-steps "4, the v2 check" --retro-step 4 --no-pr-body >/dev/null 2>&1
  check "a digit inside a word after the step number is no second number: singular (#163, R1-9)" grep -q 'Step 4, the v2 check stays as written' "$U6"
  ```

These are six cases: five in the loop and the neighbour. The neighbour holds before the change and is pinned by M1.

**Expected red:** the five new loop cases, `8–9`, `8 through 9`, `8 or 9`, `8 & 9` and `4, the standards retrospective, and 5`, each written `Step ... stays as written`.

### 2. The change

**`scripts/redline-setup.sh`**, inside `PY_UNATTENDED` (a bash single-quoted string: no apostrophe anywhere, `scripts/bash-conventions.md` line 28). The comment and function (459-464)

```python
# prose_phrase(p): the sentence for the prose steps. One step is singular, with or without words after
# its number ("4", "4, the standards retrospective,"); a second number after the first, behind a
# comma, "and", "to" or a hyphen, makes a list or a range, which is plural (#154).
def prose_phrase(p):
    one = re.match(r"\d+", p) and not re.match(r"\d+\s*(?:,|-|and\b|to\b)\s*\d", p)
    return "Step %s stays as written" % p if one else "Steps %s stay as written" % p
```

become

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

### 3. Docs

- **`scripts/redline-setup.sh`**: `docs/setup.md`, "10. The unattended section, then the stamp", and `skills/setup/SKILL.md`, step 10. No reader-facing change: both say one step, with or without words after its number, is written "Step ... stays as written", and give `8 and 9` as the plural example; the fix makes a range written any other way read as more than one step, as they imply. The header does not describe the rule and does not change.

Commit: `redline: R1-9 write a prose range as plural whatever joins its numbers (#140)`.

## Task 9: R1-10 — the exit that offers `--force` names the kept mode and `--force --checker`

**Files:** `scripts/redline-setup.sh`, `docs/scripts.md`, `docs/setup.md`, `skills/setup/SKILL.md`, `tests/setup-test.sh`

### 1. Red

**`tests/setup-test.sh`**, after Task 7's case:

```bash
# #163, R1-10: a file the update in place cannot patch (compact JSON written by hand) exits 1 and offers
# --force. When it holds the mode the baseline would not give, kept names it there too and the line names
# --force --checker with that mode, since --force alone writes the baseline's.
C11="$WORK/c11"; mkdir -p "$C11/.claude"; jq -c . "$WORK/c1-5.json" > "$C11/.claude/redline.json"; cp "$C11/.claude/redline.json" "$WORK/c11-before.json"
expect_json "a file that cannot be updated in place, holding the mode the baseline would not give: kept names it (#163, R1-10)" '.kept.checker | "\(.have)->\(.derived)"' "full->git-only" config --reviewer marcamos --baseline-seconds 1048 "$C11"
expect_stderr "a file that cannot be updated in place, holding the mode the baseline would not give: the line names --force --checker with the mode (#163, R1-10)" "pass --force --checker full to rewrite it from the template keeping checker full" config --reviewer marcamos --baseline-seconds 1048 "$C11"
same "a file that cannot be updated in place: untouched (#163, R1-10)" "$C11/.claude/redline.json" "$WORK/c11-before.json"
"$SETUP" config --reviewer marcamos --baseline-seconds 1048 "$C11" --force --checker full >/dev/null 2>&1
[[ "$(jq -r '[.checker, (.checkerStallMs|tostring)] | join("/")' "$C11/.claude/redline.json")" == "full/1800000" ]] && ok "the --force --checker the line names rewrites the file keeping its mode, with the baseline's stall window (#163, R1-10)" || bad "the --force --checker the line names rewrites the file keeping its mode, with the baseline's stall window (#163, R1-10)" "$(jq -c '[.checker, .checkerStallMs]' "$C11/.claude/redline.json")"
expect_json "a file with no checker cannot be updated in place either, and keeps no mode apart (#163, R1-10)" '.kept | length' "0" config --reviewer marcamos --baseline-seconds 29 "$C4"
[[ "$("$SETUP" config --reviewer marcamos --baseline-seconds 29 "$C4" 2>&1 >/dev/null | grep -c -e '--checker')" == "0" ]] && ok "a file with no checker: the line names --force alone (#163, R1-10)" || bad "a file with no checker: the line names --force alone (#163, R1-10)" "$("$SETUP" config --reviewer marcamos --baseline-seconds 29 "$C4" 2>&1 >/dev/null)"
```

These are six cases. `$WORK/c1-5.json` holds `checker` `full`, `checkerStallMs` 300000 and `maxRounds` 5; at 1048 s the baseline gives `git-only` and 1800000, and the compact layout matches neither in-place `sed`, so `config` exits 1. C4 is the file with no `checker` (264), untouched by every case before.

**Expected red:** the first two: `kept` reads `null->null`, and the line names `--force` alone. The other four hold before the change; the last is pinned by M2.

### 2. The change

**`scripts/redline-setup.sh`**, the exit-1 branch of `cmd_config` (900-904). The lines

```bash
                rm -f "$tmp"
                jq -n --argjson config "$config" --arg file "$file" --argjson differs "$differs" \
                    '{config: $config, file: $file, existed: true, changed: false, written: false, updated: {}, kept: {}, differs: $differs}'
                echo "redline-setup: $file: checker or checkerStallMs cannot be updated in place; pass --force to rewrite it from the template" >&2
                exit 1
```

become

```bash
                rm -f "$tmp"
                jq -n --argjson config "$config" --arg file "$file" --argjson differs "$differs" --argjson kept "$kept" \
                    '{config: $config, file: $file, existed: true, changed: false, written: false, updated: {}, kept: $kept, differs: $differs}'
                # The way out is --force, the full reset, which writes the baseline's mode. When the file
                # holds the other mode, the line names --checker with it, so the rewrite keeps the mode
                # the file is the record of (#153; #163, R1-10).
                if [[ "$kept" != '{}' ]]; then
                    echo "redline-setup: $file: checker or checkerStallMs cannot be updated in place; pass --force --checker $checker to rewrite it from the template keeping checker $checker, the mode this file holds (--force alone writes $derived, the baseline's)" >&2
                else
                    echo "redline-setup: $file: checker or checkerStallMs cannot be updated in place; pass --force to rewrite it from the template" >&2
                fi
                exit 1
```

**`scripts/redline-setup.sh`**, the `config` header, after Task 7's sentence that ends `since the update in place never adds a key.`, add:

```
On that exit kept is reported as above, and when it holds checker the stderr line names
#       --force --checker <the kept mode>, which rewrites the file and keeps the mode; --force alone
#       writes the baseline's.
```

The line `#       --force rewrites the whole file from the template, the checker included.` stays after it.

**`docs/scripts.md`**: the same header lines, quoted verbatim.

**`skills/setup/SKILL.md`**, step 7 (109): the sentence

```
On exit 1, a derived key could not be updated in place: show the stderr line and `differs`, and offer `--force`.
```

becomes

```
On exit 1, a derived key could not be updated in place: show the stderr line and `differs`, and offer `--force`. When `kept` holds `checker`, offer `--force --checker <kept.checker.have>`, as the line says: the rewrite then keeps the mode the file holds, where `--force` alone would write the baseline's (#153).
```

**`docs/setup.md`**, "7. `redline.json`" (85): after the sentence that ends

```
and lists both under `kept`.
```

add:

```
A file the rerun cannot update in place (one whose layout the update does not match, or with no `checker`) exits 1 and names `--force`, the full reset; when the file holds the mode the baseline would not give, the line names `--force --checker <that mode>` and `kept` lists the mode, so the rewrite keeps it.
```

### 3. Docs

- **`scripts/redline-setup.sh`**: `docs/scripts.md`, the `redline-setup.sh` header, quoted, and `docs/setup.md`, "7. `redline.json`", both updated in this commit. No new key, exit code or subcommand: `kept` and exit 1 exist.
- **`skills/setup/SKILL.md`**: `docs/setup.md`, "7. `redline.json`", updated in this commit.

Commit: `redline: R1-10 name the kept checker and --force --checker on the exit that offers --force (#140)`.

## Task 10: R1-11 — the `&&` line's advice is conditional on separate commands

**Files:** `scripts/redline-setup.sh`, `docs/scripts.md`, `docs/setup.md`, `docs/upgrading.md`, `skills/setup/SKILL.md`, `tests/setup-test.sh`

### 1. Red

**`tests/setup-test.sh`**, the `joined` case (854): the string compared with `$JERR`,

```
redline-setup: check tests (gate step 1) runs one command that holds &&, so it stays one check: a part after one that fails does not run, and a failure at baseline covers every part. For one check per command, list each command on its own in gate step 1 and rerun /redline:setup
```

becomes

```
redline-setup: check tests (gate step 1) runs one command that holds &&, so it stays one check: a part after one that fails does not run, and a failure at baseline covers every part. If its parts are separate commands, not one whose later part needs what the earlier part set (cd frontend && npm test), list each on its own in gate step 1 and rerun /redline:setup for one check per command
```

The case's name stays.

**Expected red:** that case, with the old line as `got`. The case `joined: the line is printed on every regenerate, with the file unchanged` compares two runs of the script and stays green.

### 2. The change

**`scripts/redline-setup.sh`**, inside `PY_CHECKS` (no apostrophe anywhere):

- The comment (1079-1080)

  ```
  # A command that holds && is one check, never cut here: its later part may need the shell state
  # the earlier part set (cd sub && npm test). One line says so and how to get one check per command.
  ```

  becomes

  ```
  # A command that holds && is one check, never cut here: its later part may need the shell state
  # the earlier part set (cd sub && npm test). One line says so and, since the script cannot tell that
  # case from separate commands joined by hand, how to get one check per command if the parts are
  # separate (#163, R1-11).
  ```

- The `print` (1083): its string becomes

  ```
  "redline-setup: check %s (gate step %d) runs one command that holds &&, so it stays one check: a part after one that fails does not run, and a failure at baseline covers every part. If its parts are separate commands, not one whose later part needs what the earlier part set (cd frontend && npm test), list each on its own in gate step %d and rerun /redline:setup for one check per command"
  ```

  with the same `% (i["name"], i["step"], i["step"])` and `file=sys.stderr`.

- The `checks` header (104-108): the words

  ```
  it prints one stderr line saying the command stays one check and how to get one check
  #       per command (list each on its own in the gate step, rerun setup), and lists the name under
  #       joined;
  ```

  become

  ```
  it prints one stderr line saying the command stays one check and, if its parts are
  #       separate commands, how to get one check per command (list each on its own in the gate
  #       step, rerun setup), and lists the name under joined;
  ```

**`docs/scripts.md`**: the same header lines (574-577), quoted verbatim.

**`docs/upgrading.md`**, "The checks template, v4 (0.6.0)":

- The quoted line (125) becomes the new line for `tests` and gate step 1, as in the case above.
- The paragraph after it (128), its first sentence

  ```
  To get one check per command, do what the line says: in the Verification Gate of `.claude/commands/agent-os/shape-spec.md`, write each command as its own backticked item of that step, then rerun `/redline:setup`.
  ```

  becomes

  ```
  When the parts are separate commands, do what the line says: in the Verification Gate of `.claude/commands/agent-os/shape-spec.md`, write each command as its own backticked item of that step, then rerun `/redline:setup`. A command whose later part needs what the earlier part set (`cd frontend && npm test`) stays as it is, and the line is printed for it on every regenerate all the same.
  ```

  The paragraph's later sentences stay.

**`docs/setup.md`**, "3. Find the gate" (51): the sentence

```
To get one check per command, list each command on its own in the gate step and run setup again.
```

becomes

```
When its parts are separate commands, list each on its own in the gate step and run setup again for one check per command; a command whose later part needs what the earlier part set stays as it is, and the line is printed for it all the same.
```

**`skills/setup/SKILL.md`**, step 3.3 (37): the words

```
the person gets one check per command by listing each command on its own in the gate step and running setup again.
```

become

```
when its parts are separate commands, the person gets one check per command by listing each on its own in the gate step and running setup again; a command whose later part needs what the earlier part set stays one check, and the line is printed for it on every regenerate all the same.
```

A search of `README.md`, `docs/`, `skills/`, `scripts/` and `agent-os/standards/` for `For one check per command` and for `list each command on its own` then finds nothing.

### 3. Docs

- **`scripts/redline-setup.sh`**: `docs/scripts.md`, the `redline-setup.sh` header, quoted; `docs/setup.md`, "3. Find the gate"; `docs/upgrading.md`, "The checks template, v4 (0.6.0)"; all updated in this commit.
- **`skills/setup/SKILL.md`**: `docs/setup.md`, "3. Find the gate", updated in this commit.

Commit: `redline: R1-11 make the && line's advice conditional on separate commands (#140)`.

## Task 11: Verification Gate

Gate steps 1 to 9: run `.claude/redline/checks.sh /Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-12-04-1603-163-review-round-1/redline/snapshot.json` until it exits 0; its JSON is the evidence. Step 1 runs shellcheck on `scripts/*.sh` and `tests/*.sh` with it.

The mutation run (M1, M2, M3, under Running the plan) is made after Task 10's commit and before the final gate run.

Steps 10, 11, 12 and 13 stay as written:

- **10. Docs.** One entry per task that changes a file under `scripts/` or `skills/`, in Tasks 7 to 10:
  - Task 7: `docs/scripts.md`, the `redline-setup.sh` header;
  - Task 8: `docs/setup.md`, "10. The unattended section, then the stamp", and the skill's step 10, with "no reader-facing change" and its reason;
  - Task 9: `docs/scripts.md`, the `redline-setup.sh` header, and `docs/setup.md`, "7. `redline.json`";
  - Task 10: `docs/scripts.md`, the `redline-setup.sh` header, `docs/setup.md`, "3. Find the gate", and `docs/upgrading.md`, "The checks template, v4 (0.6.0)".

  Tasks 2 to 6 touch no file under the listed directories; Tasks 3 to 6 edit the README's Known limits. No task adds a config key, subcommand, allow rule or exit code. The mutations are put back, and As built records the `git diff --stat scripts/redline-setup.sh` that printed nothing.
- **11. Version.** `0.6.0` in `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` and `REDLINE_VERSION`, unchanged: the pull request bumped it, and no template body, allow entry or unattended-section body changes this round.
- **12. Standards retrospective.** The list under "Standards retrospective (proposed)" in `shape.md`, as the standards approver approves it.
  - It is applied after the finding commits, in its own commit: `redline: record the round 1 review lessons in the standards (#140)`.
  - Its files: `agent-os/standards/testing/tests.md`, `agent-os/standards/scripts/bash-conventions.md`, `agent-os/standards/scripts/guard.md`.
  - Each edited line is read back in whole.
- **13. Spec folder.** `plan.md` gains an As built section in the last commit: `redline: record the as-built state of review round 1 for PR #163 (#140)`. It records:
  - each task's commit;
  - its red and green counts, read off the gate's summary lines;
  - the mutation run, with the case each mutation turned red, and the `git diff --stat scripts/redline-setup.sh` after it;
  - the existing case Task 10 changed, and any other existing check that followed a task, and why.

  Any deviation is recorded under Decisions in `shape.md`. Its files: `agent-os/specs/2026-12-04-1603-163-review-round-1/plan.md`, `agent-os/specs/2026-12-04-1603-163-review-round-1/shape.md`.

## As built

Built on 2026-12-04 on `ac67db0`, every task as written. Every count below is the harness's own summary line, read off the gate's kept result (named under `kept` in its JSON).

### Commits

| Task | Finding | Commit |
|---|---|---|
| 1 | spec folder | `2b20c84` redline: save review round 1 spec for PR #163 (#140) |
| 2 | R1-1 | `9ca9e8a` redline: R1-1 point the gate text at the header for what takes the baseline time (#140) |
| 3 | R1-2 (defer) | `e46f472` redline: R1-2 name the shared check name gap under Known limits, a person's template change (#140) |
| 4 | R1-3 (defer) | `30f6a44` redline: R1-3 name the staged rename gap in uncommitted under Known limits, a person's template change (#140) |
| 5 | R1-4 (defer) | `b5939b5` redline: R1-4 name the rename detection gap in the changed-files list under Known limits, a person's template change (#140) |
| 6 | R1-5 (defer) | `4e21c17` redline: R1-5 pin the implementer's write of the manifest and say how far the manifest test reaches (#140) |
| 7 | R1-8 | `570dafa` redline: R1-8 say in the config header that a redline.json with no checker exits 1 (#140) |
| 8 | R1-9 | `47d8691` redline: R1-9 write a prose range as plural whatever joins its numbers (#140) |
| 9 | R1-10 | `21d4da9` redline: R1-10 name the kept checker and --force --checker on the exit that offers --force (#140) |
| 10 | R1-11 | `2a442ca` redline: R1-11 make the && line's advice conditional on separate commands (#140) |
| 12 | retrospective | `ba0a74c` redline: record the round 1 review lessons in the standards (#140), the six approved edits, each line read back whole |
| 13 | spec folder | this commit |

### Gate runs

1. **Tasks 1 to 7 committed, Task 8's cases added (Task 8's red run).** `setup` 647 passed, 5 failed: 652 cases, the 645 at `ac67db0` plus Task 7's pin and Task 8's six. The five are the five new loop forms; the other new cases (Task 7's pin and Task 8's singular neighbour) hold before their change, as planned. `guard` 613 passed, 0 mismatched, Task 6's row among them (`Write .claude-plugin/plugin.json`, allow). `gate` exited 0, so Task 2 moved no stamp. Every other check exited 0.
2. **Task 8 committed, Task 9's cases added (Task 8 green, Task 9 red).** `setup` 656 passed, 2 failed: the two Task 9 cases planned red (`kept` names the mode; the line names `--force --checker`).
3. **Task 9 committed, Task 10's case changed (Task 9 green, Task 10 red).** `setup` 657 passed, 1 failed: the `joined` case, now at line 875.
4. **Task 10 committed, M1, M2 and M3 in place (the mutation run).** `setup` 655 passed, 3 failed. After the three lines were put back, `git diff --stat scripts/redline-setup.sh` printed nothing.
5. **The standards commit made.** `ok: true`; `setup` 658 passed, 0 failed; `guard` 613 passed, 0 mismatched; `gate` 117 passed, 0 failed; every check exited 0; `git.unexpected_files` and `git.uncommitted` empty.

The counts are the plan's: setup 645 to 658, guard 612 to 613.

### The mutation run

| Mutation | Meant to turn red |
|---|---|
| M1, `r"\b\d+\b"` to `r"\d"` in `prose_phrase` | `a digit inside a word after the step number is no second number: singular (#163, R1-9)` |
| M2, `[[ "$kept" != '{}' ]]` to `true` in the exit-1 branch | `a file with no checker: the line names --force alone (#163, R1-10)` |
| M3, the keep test to `[[ -n "$have_checker" ]]` | `a file whose checker holds neither mode gets the baseline's, in place (#163, R1-8)` |

Three failed, and each mutation reaches one case of the harness alone: M1 only the one prose fill-in with a digit inside a word after its first number (every other one has no digit there, or is plural either way); M2 only C4, the one file that reaches the exit-1 branch with nothing kept, and only the case that reads its line; M3 only C10, the one file whose `checker` holds neither mode. So each turned its own case red.

### Existing checks

- Task 10 changed one existing expectation, the `joined` case (`joined: a command holding && gets one stderr line, naming the check and its gate step`), to the new line, as planned. `joined: the line is printed on every regenerate, with the file unchanged` compares two runs and stayed green.
- No other existing check changed or went red outside the mutation run.

### Deviations

- **The red runs' failing names were not read.** The kept result holds each check's last 200 lines, and the setup harness prints its `FAIL` lines well before them, so no run showed the names; the implementer may not run `redline-setup.sh unattended` or the harness outside the gate (the guard refused the first). Each red count matches the plan's expected count exactly, and which cases failed is read from which cases each change can reach (above, and `shape.md`, Decisions, "As built: the red runs' failing names").
- **Header lines reflowed.** Task 9's sentence and Task 10's words were reflowed to the `redline-setup.sh` header's width, as the Conventions allow; Task 10's reflow moved `Deterministic; ... target's directory.` onto two new lines, its words unchanged. `docs/scripts.md` quotes the same lines.
