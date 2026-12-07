# The gate reads a rename as both its paths (#164, R1-4 and R1-3) — Shaping Notes

## Scope

A by-hand follow-up on pull request #163's branch, after its Redline run finished at `a86ad05`. That run deferred two findings, since their fix is in `scripts/checks-template.sh` below its header, which no Redline role may change:

- **R1-4** (issue #164): the gate's changed-files list is read with git's rename detection, and `--name-only` names a rename by its destination alone, so a commit that moves a file from outside the allowed list onto an allowed path takes it from its old path with no entry under `unexpected_files`.
- **R1-3**, its staged twin: `tree_state` reads a staged rename's source and drops it, and `uncommitted` leaves out `agent-os/specs/`, so a staged move from elsewhere into `agent-os/specs/` lists nothing.

This spec builds both before the merge, so the fix ships in checks template v4, and settles the cause by class: every git read in the template and every reader that compares a path with the gate's lists was run with a committed rename, a staged rename, a copy and a move into `agent-os/specs/`. Where a reader #164 does not name has the same cause, it is in scope.

Out of scope: the template's version line and the plugin's version (both kept, decision 4), the guard, and the Finish step's record-status read (declined, below).

## Decisions

### The brief's decisions, as given

1. The gate's changed-files list reads a rename as its source and its destination, as #164 proposes.
2. The uncommitted list shows a staged rename's source. Measure before choosing the mechanism: `git status` with `--no-renames`, so there is no source field to read at all, against reading the source field. Prefer the rule with fewer conditions.
3. Settle it by class: this file holds a table of every git read in `scripts/checks-template.sh`, and every reader that compares a path with the gate's lists (the workflow, `redline-prefs.sh run check`), each run with a committed rename, a staged rename, a copy, and a move into `agent-os/specs/`. Measured by running the code, not traced. A reader #164 does not name is in scope.
4. The template stays v4 and the version stays 0.6.0: no repository has received v4. Anything outside this branch that holds a v4 `checks.sh` is put to @michaelfromtheoutfit.
5. This checkout's `checks.sh` is regenerated through setup and restamped, never hand-edited. No guard change; if one is needed, stop and ask.
6. Earlier rounds' cases stay unedited. The one exception is the setup case that pins a staged rename by its destination alone, named here and in the commit.
7. The two Known limits lines added for R1-3 and R1-4 are removed. R1-2's stays. The pull request closes #164.
8. In its own commit: the two review-round `standards.md` files under `agent-os/specs/*-163-review-round-*/` hold a real U+2060 where the standard has the typed escape. The escape goes back as the standard reads, named as a second exception to decision 6.
9. A reply for the R1-4 and R1-3 threads is drafted in this folder's `redline/`, in Redline's form. Nothing is posted.
10. Defer means tracked: anything left alone is a draft under "For you to open".
11. Before each commit boundary the whole gate runs and the `shellcheck` check's output is shown.

@michaelfromtheoutfit makes every commit.

### Answers to the questions put (@michaelfromtheoutfit, 2026-12-07)

1. **`redline-prefs.sh`: all three reads.** `run check`'s hand list, its untracked list and `run drift`'s agent list read paths with rename detection, and #164 names none of them. Each takes `--no-renames`, and `status_paths` loses its source read, the same rule as the template. The two #137 cases in `tests/prefs-test.sh` that pin a staged rename by its destination are rewritten and named as a third exception to decision 6.
2. **`diff_lines`: one rule.** #164 says `diff_lines` "only counts and needs nothing". Measured, the count turns on the repository's `diff.renames`. `git diff --numstat` takes `--no-renames` too, so every `git diff` and `git status` the gate reads carries the flag, with no exception to explain.
3. **The plan approver: a sentence.** With the gate fixed, a plan that moves a file and names only its new path fails its round at check. Point 5 of `agents/redline-plan-approver.md` gains a sentence saying a move has two paths and both go in `planPaths`; a loop-test check pins its key phrase; `docs/contract.md` says the same. No workflow prompt changes and the unattended section is untouched, so its marker stays v7.
4. **Finish's record-status read: declined.** See "Declined, with the reason".

### Mechanism chosen from the measurements (decision 2)

`--no-renames` on `git status`, with the source read removed. Two variants of the template were generated and run on the eighteen shapes below, under `diff.renames` unset, `copies` and `false`:

- **A**: `git status --porcelain=v1 -z --untracked-files=all --no-renames`, and the line that reads a rename's or a copy's source removed.
- **B**: `git status` as it is, and an `R` entry's source printed as `deleted <source>`.

Both carried `--no-renames` on `git diff -z --name-only`. The exit code and the three lists were the same in every shape under every setting. A has no condition. B keeps two: `*R*|*C*` to read the source field, `*R*` to print it. A is the rule with fewer conditions.

Asked with `--no-renames`, `git status --porcelain=v1 -z` printed no source field in any of the eleven raw shapes under the three settings, the `C` entry that `status.renames=copies` prints for a staged copy beside an edit of its source included ("Raw git", below). The flag dates from git 2.18. No fallback is written for an older git.

### Exceptions to decision 6

Each is named in its commit.

1. **`tests/setup-test.sh`, the staged-rename case and its twin.** "names: a staged rename is listed by its destination alone, whatever its source is called" expects `["docs/moved.md"]`; it now expects both paths. The case on the lines after it runs the same repository against a template copy made by removing the source-read line; that line no longer exists, so the twin's mutation is rewritten to take `--no-renames` off `git status`. The two are one pair and change together.
2. **The two review-round `standards.md` files** (decision 8): `agent-os/specs/2026-12-04-1603-163-review-round-1/standards.md` line 55 and `agent-os/specs/2026-12-04-1603-163-review-round-2/standards.md` line 35.
3. **`tests/prefs-test.sh`, two cases from #137 (R4-1)** (answer 1): "check: a staged rename to a name git quotes, into the run's folder, passes by its destination" and "check: a staged rename out to a path outside the run's folders is refused by its destination, as before". The first is now refused and names the old path; the second is refused and names both paths.

### Declined, with the reason (answer 4)

Finish's record-status prompt in `workflows/redline-loop.js` has the GitHub agent run `git status --porcelain --untracked-files=all -- <the run's redline/ folders>` and return the text after the two status letters of each line. It compares nothing with the gate's lists, so it is outside decision 3's table, and it has the same cause. Measured with that command:

| Shape | Printed |
|---|---|
| staged move of `docs/keep.md` into the record folder | `A  agent-os/specs/x/redline/keep.md` |
| staged rename inside the record folder | `R  agent-os/specs/x/redline/a.md -> agent-os/specs/x/redline/b.md` |
| staged move out of the record folder | `D  agent-os/specs/x/redline/a.md` |

On the second line the agent would return `a.md -> b.md` as one path, and the record commit would be handed a path that does not exist. Declined: it needs someone to stage a rename of the run's own record files by hand before Finish, no Redline role renames them, and it fails closed at Finish with nothing on GitHub lost. No change, nothing pinned, no draft.

### Version kept on purpose (decision 4)

The template's version line stays `v4` and the plugin stays 0.6.0, though the change is below the template's header. #164's "Bump the template's version line" is not done. No repository has received v4, measured on 2026-12-07:

- of every branch, remote branch and tag of this repository, only this branch (local and `origin`) holds a `scripts/checks-template.sh` or a `.claude/redline/checks.sh` marked v4;
- the nine other `checks.sh` files on this machine (Chalkboard and its worktrees, Losers League and its worktrees, two more) are v1 to v3 or carry no marker;
- every cached release (0.2.0 to 0.5.4) and the marketplace copy hold a v3 template or older; the newest tag is `redline--v0.5.4`.

Nothing outside this branch holds a v4 `checks.sh`, so nothing was put to @michaelfromtheoutfit.

## How the tables were measured

By running the code in throwaway repositories under the session's scratch directory, never by reading it. The template's rows ran the `checks.sh` that `scripts/redline-setup.sh checks` generates from the template as committed ("now") and from a copy carrying this spec's change ("after"), `--git-only`, or in full for the formatter rows. `run check` and `run drift` ran through the setup of `tests/prefs-test.sh` (its repository, marker and records), against `scripts/redline-prefs.sh` as committed and a copy with the three flags. The workflow's `judge()` ran in a copy of `tests/loop-test.mjs` with one scenario added. Raw git ran `git status` and `git diff` directly. git 2.54.0 on macOS.

The source file in the template's shapes has eight lines; `run check`'s files have one.

## What was measured

### Table A: every git read in `scripts/checks-template.sh`

"Now" is the template as committed, "after" this spec's change, both under git's default (`diff.renames` unset). A shape's number points at its row in the next table.

| Read | Feeds | Committed rename | Staged rename | Copy | Move into `agent-os/specs/` | Outcome |
|---|---|---|---|---|---|---|
| `git diff -z --name-only "$start_sha"` | `changed_files`, and through the allowed list `unexpected_files` | now the new path, after both (1) | now the new path, after both (7) | the copy alone, now and after (15, 18) | committed: now `unexpected_files` `[]` and exit 0, after the old path and exit 1 (4); staged the same (8) | fixed (R1-4) |
| `git status --porcelain=v1 -z` in `tree_state`, for `uncommitted` | `uncommitted` | `[]`, now and after (1) | now the new path, after both (7) | the copy alone (18); `[]` for a copy into `agent-os/specs/` (16) | staged: now `[]` and exit 0, after the old path and exit 1 (8); committed `[]` (4) | fixed (R1-3) |
| the same read in `tree_state`, before and after the formatter | `formatter_touched_outside_pr` and its count | a formatter that runs `git mv docs/keep.md docs/moved.md`: now the new path, after both | the same read: a formatter's move is staged | not run: the read is the row above | a formatter that moves the file into `agent-os/specs/`: now `[]`, count 0, exit 0; after the old path, count 1, exit 1 | fixed |
| `git diff --numstat "$start_sha"` | `diff_lines` | now 0, after 16 (1) | now 0, after 16 (7) | 8, now and after (15); with `diff.renames=copies` and the source edited, now 1, after 9 (17) | now 0, after 16 (4, 8) | fixed (answer 2) |
| `git ls-files -z --others --exclude-standard` (in `changed_files`, and again for the untracked line count) | `changed_files`, `diff_lines` | no rename is read here: a move made without `git add` is a deletion and an untracked file, and both are listed now (13) | | | | holds |
| `git log` (two reads), `git rev-parse` (three), `git cat-file -e` (two), `git hash-object` (two), `git symbolic-ref` | commits, refs, the kept result's key, a file's hash | read no list of paths; ran in every shape with no difference | | | | holds |

With `diff.renames=false` "now" already equals "after" in every row: the gap is git's default, not the template's wording. After the change the three settings print the same exit code, lists and `diff_lines` in every shape.

### The eighteen shapes, `--git-only`, default `diff.renames`

`lines` is `diff_lines`. `changed` is read from the kept result; the rest from stdout.

| Shape | Now | After |
|---|---|---|
| 1. committed rename outside the list, nothing allowed | exit 1, changed `["docs/moved.md"]`, unexpected `["docs/moved.md"]`, uncommitted `[]`, lines 0 | exit 1, changed `["docs/keep.md","docs/moved.md"]`, unexpected `["docs/keep.md","docs/moved.md"]`, uncommitted `[]`, lines 16 |
| 2. committed rename, the plan names the destination alone | exit 0, changed `["docs/moved.md"]`, unexpected `[]`, uncommitted `[]`, lines 0 | exit 1, changed `["docs/keep.md","docs/moved.md"]`, unexpected `["docs/keep.md"]`, uncommitted `[]`, lines 16 |
| 3. committed rename, the plan names both | exit 0, changed `["docs/moved.md"]`, unexpected `[]`, uncommitted `[]`, lines 0 | exit 0, changed `["docs/keep.md","docs/moved.md"]`, unexpected `[]`, uncommitted `[]`, lines 16 |
| 4. committed move into agent-os/specs/ | exit 0, changed `["agent-os/specs/x/keep.md"]`, unexpected `[]`, uncommitted `[]`, lines 0 | exit 1, changed `["agent-os/specs/x/keep.md","docs/keep.md"]`, unexpected `["docs/keep.md"]`, uncommitted `[]`, lines 16 |
| 5. committed move of an allowed file into agent-os/specs/ | exit 0, changed `["agent-os/specs/x/keep.md"]`, unexpected `[]`, uncommitted `[]`, lines 0 | exit 0, changed `["agent-os/specs/x/keep.md","docs/keep.md"]`, unexpected `[]`, uncommitted `[]`, lines 16 |
| 6. committed move under a plan prefix | exit 0, changed `["lib/keep.md"]`, unexpected `[]`, uncommitted `[]`, lines 0 | exit 1, changed `["docs/keep.md","lib/keep.md"]`, unexpected `["docs/keep.md"]`, uncommitted `[]`, lines 16 |
| 7. staged rename outside the list, both allowed | exit 1, changed `["docs/moved.md"]`, unexpected `[]`, uncommitted `["docs/moved.md"]`, lines 0 | exit 1, changed `["docs/keep.md","docs/moved.md"]`, unexpected `[]`, uncommitted `["docs/keep.md","docs/moved.md"]`, lines 16 |
| 8. staged move into agent-os/specs/ | exit 0, changed `["agent-os/specs/x/keep.md"]`, unexpected `[]`, uncommitted `[]`, lines 0 | exit 1, changed `["agent-os/specs/x/keep.md","docs/keep.md"]`, unexpected `["docs/keep.md"]`, uncommitted `["docs/keep.md"]`, lines 16 |
| 9. staged move of an allowed file into agent-os/specs/ | exit 0, changed `["agent-os/specs/x/keep.md"]`, unexpected `[]`, uncommitted `[]`, lines 0 | exit 1, changed `["agent-os/specs/x/keep.md","docs/keep.md"]`, unexpected `[]`, uncommitted `["docs/keep.md"]`, lines 16 |
| 10. staged move out of agent-os/specs/ | exit 1, changed `["docs/n.md"]`, unexpected `[]`, uncommitted `["docs/n.md"]`, lines 6 | the same |
| 11. staged rename, then edited in the working tree | exit 1, changed `["docs/moved.md"]`, unexpected `[]`, uncommitted `["docs/moved.md"]`, lines 1 | exit 1, changed `["docs/keep.md","docs/moved.md"]`, unexpected `[]`, uncommitted `["docs/keep.md","docs/moved.md"]`, lines 17 |
| 12. unstaged move into agent-os/specs/ with add -N | exit 0, changed `["agent-os/specs/x/keep.md"]`, unexpected `[]`, uncommitted `[]`, lines 0 | exit 1, changed `["agent-os/specs/x/keep.md","docs/keep.md"]`, unexpected `["docs/keep.md"]`, uncommitted `["docs/keep.md"]`, lines 16 |
| 13. unstaged move into agent-os/specs/ (mv, no add) | exit 1, changed `["agent-os/specs/x/keep.md","docs/keep.md"]`, unexpected `["docs/keep.md"]`, uncommitted `["docs/keep.md"]`, lines 16 | the same |
| 14. committed copy into agent-os/specs/ | exit 0, changed `["agent-os/specs/x/keep.md"]`, unexpected `[]`, uncommitted `[]`, lines 8 | the same |
| 15. committed copy outside the list | exit 1, changed `["docs/copy.md"]`, unexpected `["docs/copy.md"]`, uncommitted `[]`, lines 8 | the same |
| 16. staged copy into agent-os/specs/ | exit 0, changed `["agent-os/specs/x/keep.md"]`, unexpected `[]`, uncommitted `[]`, lines 8 | the same |
| 17. staged copy into agent-os/specs/, source edited and staged | exit 1, changed `["agent-os/specs/x/keep.md","docs/keep.md"]`, unexpected `["docs/keep.md"]`, uncommitted `["docs/keep.md"]`, lines 9 | the same |
| 18. staged copy outside the list | exit 1, changed `["docs/copy.md"]`, unexpected `["docs/copy.md"]`, uncommitted `["docs/copy.md"]`, lines 8 | the same |

Under `diff.renames=copies`, "now" differs from the default in shape 17 alone (`lines` 1, since the copy is paired with its edited source). Under `diff.renames=false`, "now" is "after" in every shape.

### Table B: every reader that compares a path with the gate's lists

| Reader | Now | After | Outcome |
|---|---|---|---|
| `run check`'s hand list (`git diff -z --name-only <marker head> HEAD`). The workflow excuses an `unexpected_files` entry by exact string against it (`judge()`) and adds it to `plan_paths` at the resume point | a hand rename inside `.claude/` lists the new name alone. A hand move of `app/x.php` into `.claude/` is `ok: true` | both names; the move is refused `head-moved`, naming `app/x.php` | fixed |
| `judge()` on that list, with the gate listing both names of a hand rename | with the hand list as it is now, the resume stops: `checks.sh still fails after one repair pass in round 1: files outside the approved plan changed: .claude/redline/checks.json`. Today, with the gate listing the new name alone, it finishes | with both names in the hand list the run is `done`, and both are in the next snapshot's `plan_paths` | holds once `run check` is fixed; fixing the gate alone would have broken it |
| `run check`'s untracked list (`git status --porcelain=v1 -z`), compared with the run's own folders | a staged move of `app/x.php` into the run's spec folder is `ok: true` | refused `untracked`: `commit or remove app/x.php, or start fresh` | fixed |
| `run drift`'s agent list (`git diff -z --name-only <start> -- agents/`) | a renamed agent file is listed by its new name alone | both names | fixed |
| `run check` and `run drift` on a copy; `run drift` on a move across the `agents/` pathspec | the copy alone; the side inside `agents/` | the same | holds |
| the plan approver's `planPaths`, which become `plan_paths` | a plan that names only a move's new path exits 0 (shape 2) | exits 1 with the old path under `unexpected_files`; a plan that names both exits 0 (shape 3) | closed by the approver's sentence (answer 3) |
| `judge()` on `uncommitted` (any entry fails), `underPaths()` on a finding's file against the round's `planPaths` | compare no list a rename changes the reading of | | holds |

### `run check` and `run drift`, each shape

`hand` is `.hand.paths`; `FOLDER` is the run's spec folder, `agent-os/specs/2026-11-01-0900-7-review-round-1`.

| Shape | Now | After |
|---|---|---|
| hand commit renames `.claude/redline/checks.json` to `gate.json` | `ok: true`, hand `[".claude/redline/gate.json"]` | `ok: true`, hand both names |
| hand commit moves `app/x.php` into `.claude/` | `ok: true`, hand `[".claude/x.php"]` | refused `head-moved`: `1 commit since the run stopped touch app/x.php outside .claude/; ...`, hand both |
| hand commit moves a `.claude/` file out to `notes/` | refused `head-moved`, naming `notes/checks.json` | the same line; hand both |
| hand commit copies `app/x.php` into `.claude/` | `ok: true`, hand `[".claude/x.php"]` | the same |
| hand commit moves `app/x.php` into the run's spec folder | refused `head-moved`, naming the new path | refused, naming both |
| staged move of `app/x.php` into the run's spec folder | `ok: true`, untracked the new path | refused `untracked`: `commit or remove app/x.php, or start fresh` |
| staged rename of `app/x.php` to `notes/moved.php` | refused: `commit or remove notes/moved.php, or start fresh` | refused: `commit or remove app/x.php, notes/moved.php, or start fresh` |
| staged copy of `app/x.php` into the run's spec folder | `ok: true`, untracked the copy | the same |
| staged rename inside the run's spec folder | `ok: true`, untracked the new name | `ok: true`, untracked both names |
| staged move out of the run's spec folder to `app/` | refused: `commit or remove app/a.md, or start fresh` | the same line; untracked both |
| drift: committed rename of an agent file inside `agents/` | `["agents/redline-shaper2.md"]` | both names |
| drift: staged rename of an agent file inside `agents/` | `["agents/redline-shaper2.md"]` | both names |
| drift: committed move of an agent file out of `agents/` | `["agents/redline-shaper.md"]` | the same |
| drift: committed move of a file into `agents/` | `["agents/x.md"]` | the same |
| drift: committed copy of an agent file inside `agents/` | `["agents/redline-shaper2.md"]` | the same |

### Raw git

`git status --porcelain=v1 -z --untracked-files=all` and `git diff -z --name-only <start>`, each with and without `--no-renames`, on eleven shapes (a committed rename, a staged rename, a staged rename then edited, a move made with `mv` alone, the same with `git add -N` of the new path, a committed copy, a staged copy, a staged copy with its source edited and staged, a committed and a staged move into `agent-os/specs/`, a committed rename whose new file is 60% alike), under `diff.renames` and `status.renames` unset, `copies` and `false`.

- Without the flag a staged rename is one entry and a source field: `R  docs/moved.md`, then `docs/keep.md`. With it, two entries: `D  docs/keep.md` and `A  docs/moved.md`.
- A rename made with `mv` and `git add -N` of the new path is ` R` in the second letter without the flag, and ` D` and ` A` with it.
- Under `copies`, a staged copy beside an edit of its source is `C  docs/copy.md`, then `docs/keep.md`, then `M  docs/keep.md` without the flag; with it, `A  docs/copy.md` and `M  docs/keep.md`.
- With the flag no shape under any setting printed a source field.
- `git diff --numstat` prints a move as `0	0	docs/{keep.md => moved.md}` with rename detection and as two lines, `0	8` and `8	0`, without.

## Behaviour that changes on purpose

- A commit that moves a file from outside the allowed list onto an allowed path fails the git block on the old path. A round whose plan moves a file passes only when the plan names both paths.
- A staged, uncommitted move into `agent-os/specs/` fails the git block on the old path, under `uncommitted` and under `unexpected_files`.
- `diff_lines` counts a move as its removed lines plus its added lines on every repository. With `diff.renames` unset it was 0 for an unchanged move.
- `formatter_touched_count` counts both paths of a file the formatter moved.
- `run check` refuses a hand commit that moves a file from outside `.claude/` into it, and a staged move from outside the run's folders into them. Its `hand.paths` and `untracked` hold both paths of a rename.
- `run drift` lists a renamed agent file under both names.
- A repository that already sets `diff.renames` to `false` sees no change in the gate's lists.

## For you

In the order they come:

1. Each commit, at its boundary; the push.
2. The pull request's description: add `Closes #164` to its closing line, and this paragraph:

   > **Follow-up by hand (#164).** The gate reads a rename as both its paths: every `git diff` and `git status` in `scripts/checks-template.sh` runs with `--no-renames`, so a file moved onto an allowed path is checked at its old path (R1-4), a staged move lists its old path under `uncommitted` (R1-3), and `diff_lines` no longer turns on `diff.renames`. `redline-prefs.sh run check` and `run drift` read the same way, and the plan approver names both paths of a move. The template stays v4 and the version 0.6.0, since no repository has received v4.

3. The two replies drafted in `redline/`, if you want them posted, and the two threads.

## For you to open

Nothing so far. Anything the build leaves alone is drafted here.

## Context

- **Visuals:** None.
- **References:** see `references.md`.
- **Product alignment:** N/A.

## Standards Applied

- testing/tests — every changed surface gains a case and a neighbour in the same commit, red before green; a case that pins a new proof is seen red under a mutation of the clause it turns on; an invisible character is written as its escape.
- scripts/bash-conventions — a list of paths is read from git with `-z`; a list that decides which paths a change touched reads a rename as both its paths. Its last sentences say the gate's two lists do not yet: the retrospective brings them up to date.
- process/docs-gate — each touched plugin file names its README or `docs/` section.
- process/release — the version is kept on purpose, recorded above.
- process/standards-retrospective — gate step 12, in its own commit.
- workflow/agents — the plan approver's file gains a sentence; one role a file, no model named.
- prompts/attribution — the reply drafts carry Redline's label and no model or vendor name.
