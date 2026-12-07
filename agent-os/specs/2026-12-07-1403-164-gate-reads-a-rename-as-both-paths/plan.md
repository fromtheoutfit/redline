# The gate reads a rename as both its paths (#164, R1-4 and R1-3)

A by-hand follow-up on pull request #163's branch, after its Redline run finished at `a86ad05`.

## Context

The run deferred R1-4 (issue #164: the gate's changed-files list names a rename by its destination alone, so a file moved onto an allowed path leaves its old path unchecked) and its staged twin R1-3 (`uncommitted` drops a staged rename's source). Both need a change to `scripts/checks-template.sh` below its header, which no Redline role may make. This spec makes it by hand before the merge, so the fix ships in checks template v4, and settles the cause by class. `shape.md` holds the decisions, the answers and every measured row.

## Measured before planning

The full tables are in `shape.md` ("What was measured"). In short, under git's default:

| Read or reader | Now | After |
|---|---|---|
| the template's `git diff -z --name-only` | a rename is its new path; a move into `agent-os/specs/` exits 0 | both paths; the move exits 1 on the old path |
| the template's `git status` in `tree_state` | a staged rename is its new path; a staged move into `agent-os/specs/` lists nothing | both paths; the old path is listed |
| the template's `git diff --numstat` | a move counts 0 lines | removed plus added, whatever `diff.renames` holds |
| `run check`'s hand list | a hand rename inside `.claude/` lists the new name; a move from `app/` into `.claude/` is accepted | both names; the move is refused |
| `run check`'s untracked list | a staged move into the run's folder passes | refused, naming the old path |
| `run drift`'s agent list | a renamed agent file is its new name | both names |
| the plan approver's `planPaths` | a plan naming only a move's new path passes | fails on the old path |

Two template variants gave the same lists in every shape under three `diff.renames` settings; the one with `--no-renames` on `git status` and no source read has no condition and is the one built.

## Tasks

Each task is one commit of @michaelfromtheoutfit's. Cases go in first and are seen red, then the change. Before each boundary the whole gate runs (`.claude/redline/checks.sh --baseline`) and the `shellcheck` check's entry is shown from the kept result.

### Task 1: Save spec documentation

`plan.md`, `shape.md`, `standards.md`, `references.md` in this folder.

### Task 2: `run check` and `run drift` read a rename as both its paths

First, so no commit holds a gate that lists a name `run check` does not.

- `scripts/redline-prefs.sh`:
  - the hand list: `git -C "$root" diff -z --name-only --no-renames "$mhead" "$head"`;
  - the untracked list: `git -C "$root" status --porcelain=v1 -z --untracked-files=all --no-renames | status_paths`, and `status_paths` no longer reads a source field;
  - drift's agent list: `git -C "$root" diff -z --name-only --no-renames "$start" -- agents/`;
  - the header's `run check` paragraph and the comments above `nul_paths` and `status_paths` say a rename is its old path and its new path.
- `tests/prefs-test.sh`:
  - rewritten (exception 3 to decision 6): a staged move into the run's folder is refused and names `app/x.php`; a staged rename to `notes/` is refused and names both paths;
  - new: a hand rename inside `.claude/` is accepted and lists both names; a hand move of `app/x.php` into `.claude/` is refused; a staged rename inside the run's folder passes with both names; drift lists both names of a renamed agent file;
  - neighbours: a hand copy into `.claude/` is accepted with the copy alone; a move out of `agents/` lists the old name, as before.
- **Docs:** `docs/scripts.md`, "redline-prefs.sh", the mirrored header.

### Task 3: the gate reads a rename as both its paths (closes #164)

- `scripts/checks-template.sh`, below the header; the version line stays `v4`:
  - `git diff -z --name-only --no-renames "$start_sha"`;
  - `git status --porcelain=v1 -z --untracked-files=all --no-renames` in `tree_state`, and the source-read line removed;
  - `git diff --numstat --no-renames "$start_sha"`;
  - the comments above `tree_state` and the changed-files block state the rule.
- `tests/setup-test.sh`, a new block "checks: the git block reads a rename as its two paths (#164)" on the `nrepo`, `nsnap`, `brun` and `ngit` helpers:
  - a committed move from outside the list into `agent-os/specs/` puts the old path under `unexpected_files` and exits 1; the same repository against a template copy with the flag taken off `git diff --name-only` exits 0; a neighbour that moves an allowed file passes;
  - a plan that names the new path alone fails on the old one, and a plan that names both passes;
  - a staged move into `agent-os/specs/` puts the old path under `uncommitted`; its twin against a copy with the flag taken off `git status` does not name it;
  - a staged copy into `agent-os/specs/` lists nothing;
  - `diff_lines` for a committed move, its twin with the flag taken off `--numstat`, and a neighbour edit that counts as before;
  - a repository with `diff.renames=false` prints the same lists;
  - a hand rename under `.claude/` lists both names, beside the existing hand-fix case;
  - the edited pair (exception 1 to decision 6): the staged rename is listed by both paths, and its twin takes `--no-renames` off `git status`.
- `.claude/redline/checks.sh`: `scripts/redline-setup.sh checks .claude/redline/checks.json .claude/redline/checks.sh`, then `scripts/redline-gate.sh stamp .claude/commands/agent-os/shape-spec.md .claude/redline/checks.sh`. The gate's backticked text is unchanged, so the stamp is expected to stay as it is. Never edited by hand. No guard change is planned; if one is needed, stop and ask.
- **Docs:**
  - `README.md`, Known limits: the R1-3 and R1-4 lines go; R1-2's stays, and the bullet's lead-in is reworded for the one gap left;
  - `docs/contract.md`, "Output contract": the sentence on a rename, and the `changed_count`, `uncommitted` and `diff_lines` bullets;
  - `docs/upgrading.md`, "The checks template, v4 (0.6.0)": one bullet under "What the rerun writes";
  - `.claude/redline/checks.sh` is generated: no reader-facing change of its own.

### Task 4: the plan approver names both paths of a move

- `agents/redline-plan-approver.md`, point 5 (File scope): a task that moves or renames a file names its old path and its new path, both go in `planPaths`, and a task that names only the new one is bounced, since the checker lists both as changed.
- `tests/loop-test.mjs`: reads the agent file and pins the sentence's key phrase.
- **Docs:** `docs/contract.md`, "Snapshot", the `plan_paths` bullet.

### Task 5: the typed escape in the two round `standards.md` files (decision 8)

`agent-os/specs/2026-12-04-1603-163-review-round-1/standards.md` line 55 and `agent-os/specs/2026-12-04-1603-163-review-round-2/standards.md` line 35 each hold one real U+2060 where `agent-os/standards/testing/tests.md` has the typed escape. A perl pass puts the escape back; checked by a count of zero raw characters in both files and a comparison of each line with the standard's. Exception 2 to decision 6. No reader-facing change.

### Task 6: reply drafts and the Verification Gate

- `redline/reply-R1-4.md` and `redline/reply-R1-3.md` in this folder, in Redline's form for a fixed finding, carrying Task 3's commit. Nothing is posted.
- Gate steps 1 to 9: `.claude/redline/checks.sh --baseline`, green.
- Step 10, Docs: the entries above, each with its commit.
- Step 11, Version: kept at 0.6.0 and template v4 on purpose (`shape.md`, "Version kept on purpose").
- Step 12, Standards retrospective: put to @michaelfromtheoutfit before any edit, applied in its own commit. Known item: the last sentences of the paths bullet in `agent-os/standards/scripts/bash-conventions.md`.
- Step 13: "As built" below, and any deviation under Decisions in `shape.md`.

## As built

Built on 2026-12-07, one slice a commit, the gate run before each boundary.

| Task | Commit | What it holds |
|---|---|---|
| 1 | `0b6aa8c` | this folder's four files |
| 2 | `42b5d18` | `scripts/redline-prefs.sh`, `tests/prefs-test.sh`, `docs/scripts.md`, `docs/running.md` |
| 3 | `b7eb084` | `scripts/checks-template.sh`, `.claude/redline/checks.sh`, `tests/setup-test.sh`, `README.md`, `docs/contract.md`, `docs/upgrading.md` |
| 4 | `e0d1073` | `agents/redline-plan-approver.md`, `tests/loop-test.mjs`, `docs/contract.md`, `docs/upgrading.md` |
| 5 | `f098c99` | the two `standards.md` files of the #163 review rounds |
| 6 | the commits after it | the standards retrospective, then `redline/reply-R1-4.md`, `redline/reply-R1-3.md` and this record |

**Red before green.**

- `tests/prefs-test.sh`: 246 cases before. With the cases in and the script as it was, 247 passed and 7 failed (the two rewritten cases, the staged rename inside the run's folder, the two hand cases and the two drift cases); the three neighbours passed. As built, 254 passed, 0 failed.
- `tests/setup-test.sh`: 668 cases before. With the cases in and the template as it was, 674 passed and 9 failed (the rewritten pair, the committed move, the plan that names the new path alone, the staged move and its twin, `diff_lines`, the formatter's move, the hand rename). As built, 683 passed, 0 failed. Three new cases held before the change and could not go red: the twins that take the flag off `git diff --name-only` and off `--numstat`, which run the template as it was until the flag exists, and the `diff.renames=false` cases, where git already lists both paths. A twin whose `sed` no longer matches runs the real template and fails, so each stays tied to its clause.
- `node tests/loop-test.mjs`: 2294 checks before. With the check in and the agent file as it was, 2294 passed and 1 failed. As built, 2295 checks passed, 0 failed.

**The gate.** `.claude/redline/checks.sh --baseline` was green before each of the boundaries above, eleven checks each time, and the `shellcheck` check exited 0 with empty output each time (`shellcheck -S warning -f gcc scripts/*.sh tests/*.sh .claude/redline/checks.sh`).

**`checks.sh`.** Regenerated with `scripts/redline-setup.sh checks .claude/redline/checks.json .claude/redline/checks.sh` (`changed: true`, `stampKept: true`, `templateVersion: v4`), then `scripts/redline-gate.sh stamp .claude/commands/agent-os/shape-spec.md .claude/redline/checks.sh`, which printed the stamp it already carried. Never edited by hand. No guard change was needed.

**The tables, rerun as built.** The eighteen shapes under the three settings were run again with the template at `a86ad05` as "now" and the template as built as "after": all 54 rows equal the rows recorded in `shape.md`. `run check` and `run drift` as built print the recorded "after" row in each of the fifteen shapes.

**Docs (gate step 10).**

| File | Section | Commit |
|---|---|---|
| `scripts/redline-prefs.sh` | `docs/scripts.md`, "redline-prefs.sh" (the mirrored header); `docs/running.md`, "Run markers and resume" | `42b5d18` |
| `scripts/checks-template.sh` | `docs/contract.md`, "Output contract" (`changed_count`, the sentence on names, `uncommitted`, `diff_lines`); `docs/upgrading.md`, "The checks template, v4 (0.6.0)"; `README.md`, Known limits (two lines removed) | `b7eb084` |
| `.claude/redline/checks.sh` | generated from the template: no reader-facing change of its own | `b7eb084` |
| `agents/redline-plan-approver.md` | `docs/contract.md`, "Snapshot", the `plan_paths` bullet; `docs/upgrading.md`, the same v4 bullet | `e0d1073` |

No config key, subcommand, allow rule or exit code was added.

**Version (gate step 11).** Kept at 0.6.0 and template v4 on purpose: `shape.md`, "Version kept on purpose".

**Standards retrospective (gate step 12).** Five edits, put to @michaelfromtheoutfit and answered "Apply all five": `scripts/bash-conventions.md` (the paths bullet and the exact-string bullet), `testing/tests.md` (the agent-file bullet and the template-twin bullet) and `process/release.md` (a new bullet), in their own commit. The drafts and what was already covered are in `shape.md`.

**Where the build differs from the plan.** Listed in `shape.md`, "Where the build differs from the plan".
