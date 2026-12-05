# The setup batch: #140, #153, #154, #150, #66 and #142's template option — Shaping Notes

## Scope

One spec and one pull request for six issues that land in what `/redline:setup` writes or what the gate reads, so a repository reruns setup once:

- **#140**: the gate's git block reads its file lists with `-z`, so a file whose name git quotes is no longer reported as unexpected.
- **#142, the template option only**: setup writes one check per command a gate step lists, so a failure at baseline no longer hides the commands after the first. The warning's and the handoff's wording in #142 stays out, and #142 stays open.
- **#153**: a rerun keeps the `checker` a repository's `redline.json` holds, derives the stall window in either mode, and the `checks.sh` header names no mode.
- **#154**: "Step N stays as written" for a single prose step that carries a description.
- **#150**: an ask rule's reason holding a carriage return is refused in all three places that check it.
- **#66**: the guard refuses `scripts/redline-guard.sh` and `hooks/hooks.json` in a Redline checkout by its manifest, however Redline was loaded.

With them: shellcheck becomes a required check of this repository's own gate; the README's Known limits gains one line each for #139, #123, #121, #119 (its option 3) and #118, which the pull request closes; the checks template moves to v4 and the plugin to 0.6.0.

Out of scope, by the brief: #142's wording, #145, #147, #151, #152, #158, #82, #104, #136, #138, and the four round 6 gaps in Known limits.

## Decisions

### The brief's decisions, as given

1. #140: read the gate's file lists with -z, as the issue proposes.
2. #142: only the template option is in scope. Setup writes one check per command of a joined gate step. The warning and handoff wording in #142 stays out.
3. #153: a rerun keeps a checker the person set, derives the stall window for either mode, and the checks.sh header names the mode in use or none.
4. #154 and #150: as each issue proposes.
5. #66: the guard also treats a repository as self-hosted by its manifest. I make every change to scripts/redline-guard.sh and hooks/hooks.json by hand: give me the exact edit and the rows for tests/guard-cases.tsv, and never write those two files.
6. Shellcheck becomes a required check in this repository's .claude/redline/checks.json, running CI's command. Not in the template, and not "when installed". Count every "nine commands" line and move each.
7. The README's Known limits gains one line each for #139, #123, #121, #119 (its option 3) and #118, and the pull request closes those five. Remove the line #140 makes untrue.
8. The checks template moves to v4, with a minor version bump in all three places. Check the new version against every version main has ever carried.
9. Settle it by class: before planning, shape.md holds a table of every reader of a check's name and of the gate's file lists, and a table of every place the ask rule's reason is checked, each measured by running the code, not traced. A reader the issues do not name is in scope.
10. Measure before choosing the mechanism for #153 and for the #142 option, including what a joined step becomes at the baseline and in judge.
11. Defer means tracked: anything left alone is a draft under "For you to open" in shape.md.
12. A Redline run is live on this machine. Run no test that changes my plugin registry, and update no install.

### Answers to the questions put (@michaelfromtheoutfit, 2026-12-04)

1. **Check names.** Named by the person: setup asks a name for each command the gate step lists; on a rerun the first command keeps the step's existing name. Never a cut at `&&`. A gate command that itself holds `&&` stays one check, and setup prints one line saying so and how to get one check per command (list them separately in the gate step, then rerun): a line, not a stop and not a question. The same in `docs/upgrading.md`.
2. **A baseline recorded under the old single check.** No code change. `checks.json`'s recorded time names no check and is treated as today. A run in flight across the split stops at check on a failure in a newly named check (Table A, A9); `docs/upgrading.md` says to finish or start fresh a stopped run before the rerun that splits a step, and what the stop looks like.
3. **#66's guard change is its own commit**; #150's `rule_fault` line lands with the #150 slice, so its three places change in one commit. I write only the fixtures in `tests/guard-test.sh` and hand over the guard edit and the rows as blocks to paste. Rider: the in-place qualifier is reworded, not dropped. The README's Known limits line, `CLAUDE.md` and point 11 say from which version the manifest protects the two files and what an older cached release does, each sentence checked against the three-mode table above.

4. **Shellcheck is the third command of gate step 1, Syntax.** Step 1 holds three checks: `syntax` (keeps its name), `hooks` and `shellcheck`. Steps stay 1 to 13 and nothing is renumbered. Rider: `CLAUDE.md` and the plan template in `shape-spec.md` lose their count and name the script; the generated `checks.sh` header keeps what the generator writes ("The eleven checks"); the two lines that count steps (`CONTRIBUTING.md`, `tech-stack.md`) stay as they are.
5. **CI.** The macOS gate job installs shellcheck; Tool versions prints its version on both systems; the gate step prints a failed shellcheck check's kept output through today's `::warning` sed; the standalone job is removed. Carried: `main` requires three status checks by name (`gate (macos)`, `gate (ubuntu)`, `shellcheck`), so you remove the `shellcheck` context by hand before the merge, and I never touch branch protection. Every sentence in `CONTRIBUTING.md`, the README and `docs/` that names the three checks or the standalone job is corrected. Before the job is removed, a branch run with a planted warning shows an inline annotation from the gate step on both systems; you push the branch.
6. **Empty reason: declined, not deferred.** #150 lands as it proposes (a carriage return or a newline is refused in all three places; trimming stays each language's own). The two rows that disagree and the split one-line case are declined: each fails closed, each needs a hand-written reason made of invisible characters, and one list written out in three languages is a standing cost larger than the fault. Recorded under Decisions with the rows; nothing pinned, no issue.
7. **#153: the file is the record.** A rerun never changes `checker`; a fresh setup derives it; `config --checker full|git-only` sets it; the stall window is derived on every run in either mode; when the kept mode is not the one the baseline suggests, `config` says so (`kept` in its JSON, one stderr line).

### Answer 8, put while building (Task 8, 2026-12-04)

Task 8 turned up a reader of a check's name that Table A did not hold: shellcheck itself. With step 1 split, the generated header listed the check as `#   shellcheck  shellcheck -S warning ...`, and shellcheck reads a comment whose text opens with the word `shellcheck` as one of its own directives. The new check failed on the file that names it: `.claude/redline/checks.sh:22:1: error: Couldn't parse this shellcheck directive [SC1073]`. Run on eight forms of the line under shellcheck 0.11.0: a comment opening `shellcheck`, `shellcheck:` or `shellcheck-all` fails, and so does a trailing `# shellcheck ...` comment on a code line; `- shellcheck`, a backticked name, `1. shellcheck` and a name that does not open with the word pass.

Put as a question with its measurements: a dash before each name in the header, a rename of this repository's check, or each of them. Answered: **the dash before each name in the header.** The generator writes the list as `#   - syntax  ls scripts/*.sh | ...  (gate step 1: Syntax)`, so no name can open a directive, the check stays `shellcheck` as answer 4 has it, and a repository that names a check that way and lints its own `checks.sh` is covered. `read-checks` does not read those lines. Every repository's header moves at its v4 rerun, which `docs/upgrading.md` says.

Decided by: @michaelfromtheoutfit

### Where the built form differs from a decision's words

- **Decision 5** says the guard "treats a repository as self-hosted by its manifest". Built: the manifest test adds the two files to the protected list, and `SELF_HOSTED` itself stays the in-place test. `SELF_HOSTED` is also what lets the roles write the plugin's own directory, and folding the manifest test into it was run: a cached release reviewing a checkout would then let a role write the loaded copy's own files. Put in question 3's text and accepted with answer 3.
- **Decision 6** says to count every "nine commands" line and move each. Answer 4's rider replaces it: the two hand-written lines that count commands lose the count and name the script, the generated header keeps what the generator writes, and the two lines that count steps stay as they are, since the steps are still nine.
- **Decision 3** says "a checker the person set". Nothing in `redline.json` says who wrote the value, so answer 7 defines it: the file is the record, and a rerun never changes `checker`.

### Where the build differs from the plan

Each is recorded with its commit under "As built" in `plan.md`; none changes an answer above.

- Tasks 1 to 3 were built before the first stop and landed as one commit, with the guard edit pasted in the commit after it.
- Task 5's case for a hand-fix path compares the gate's list with the literal name, never through `run check`.
- Task 6 lets a formatter or an Octane check share a gate step with other checks, the formatter first and the Octane check last within the step.
- Task 7 edited the earlier setup cases that pinned a rerun rewriting `checker`.
- Task 8 changed the generator and its cases for answer 8, and recorded the baseline (169 s) that the plan leaves to Task 11, whose run took 164 s.
- Task 9 found no README or `docs/` sentence to correct.
- Task 10's lines and section state what was run and mark what was not: #139's failure is expected, never observed, and #121's line gives no remedy.
- The standards sentences that state what the code does were corrected in the retrospective's commit, not in their tasks' commits as `process/standards-retrospective.md` has it.

### Mechanisms chosen from the measurements (decision 10)

- **#142's option.** The generator's rule that a gate step number is used once is the only refusal between a two-check `checks.json` and a run (Table A, A2); everything after it already takes several checks on one step (A3, A5, A8). So the rule is lifted and nothing else in the chain changes. The split is made in setup's conversation, one check per command the gate lists, and never by a script cutting at `&&`: `cd sub && pwd` as two checks runs `pwd` in the repository root. A command that itself holds `&&` stays one check and `redline-setup.sh checks` says so in one stderr line and under `joined` (answer 1).
- **#153.** `config` keeps `checker` over an existing file and derives only `checkerStallMs`; `--checker` sets the mode; `kept` and one stderr line say when the kept mode is not the one the baseline suggests (answer 7). The header names no mode, and `read-checks` reads the baseline from the new sentence and from the old one, since it found the baseline through the old sentence's mode phrase.
- **#140.** Every list crosses into `jq` once, NUL-separated, and stays JSON: no line-based tool reads a name after that, so no name can be split or quoted. Run under bash 3.2 with jq 1.7.1 and under jq 1.8.2.

### Declined, with the reason (answer 6)

The three places that check a reason disagree on what an empty reason is, because each trims with its own language's whitespace (Table C):

| Reason | Workflow | Guard | `config --ask-rules` |
|---|---|---|---|
| only U+FEFF | refused | accepted | accepted |
| only U+0085 | accepted | refused | refused |
| a newline followed by U+FEFF | trimmed away, accepted | kept, refused | not run |

Declined, not deferred: each fails closed, each needs a hand-written reason made of invisible characters, and one list written out in three languages is a standing cost larger than the fault. Nothing is pinned for these rows and no issue is drafted. #150 lands as it proposes, and trimming stays each language's own.

Decided by: @michaelfromtheoutfit

### Standards retrospective (gate step 12)

Done from the list, not from memory: every decision and answer above, every difference under "As built" in `plan.md`, and every check that went red and was fixed by learning something about the tooling (shellcheck reading the generated header as a directive; an apostrophe in Python carried in a bash single-quoted string; `read-checks` finding the baseline and the allowed list through lines this spec rewrote). Fifteen edits were drafted, put as one question with each named, and answered "Apply all fifteen". They land in the retrospective's own commit.

Lines the code now contradicted:

- `scripts/bash-conventions.md`, the rerun rule: `config` derives only `checkerStallMs` again; a value derived at a fresh setup that the person may change is kept, set by a flag, and reported when it is not the one the inputs would give (#153).
- `scripts/bash-conventions.md`, the shellcheck line: shellcheck is a check of this repository's gate, in `checks.json` and never in the template; the instruction to run CI's command before a push is gone.
- `scripts/bash-conventions.md`, the pipefail line: the shellcheck job is gone, and a step that only prints through a pipe says in a comment where its status comes from.
- `scripts/guard.md`: the guard and the hook are refused by the manifest since 0.6.0, `SELF_HOSTED` stays the in-place test, and an older cached release treats the checkout as ordinary (#66).
- `testing/tests.md`, the CI line: shellcheck is in the gate and no job runs beside it; a job is folded in only after a branch run with a planted failure, and a status check required by name is removed by a person before the merge.

Lines added:

- `scripts/bash-conventions.md`: a carriage return is refused wherever a newline is, with the decline of answer 6 cited (#150); a list of names goes to `jq` NUL-separated and stays JSON (#140); `read-checks` reads a line the generator rewrites in its older form beside the new; a comment never opens with the word `shellcheck` unless it is a directive; Python carried in a bash single-quoted string holds no apostrophe; a generator never cuts a command at `&&` (#142).
- `scripts/guard.md`: how a spec shaped by hand hands over a guard edit and its rows.
- `testing/tests.md`: the `# @cwd MANIFEST` fixtures and their neighbours (#66).
- `process/docs-gate.md`: a hand-written sentence names the script that runs the gate's commands, never how many there are.
- `process/release.md`: a new version is checked free against every value `main` has carried and every branch holds.

Already in a standard, so no edit: a template line pinned by its case and by a copy without the line, escapes for a non-ASCII name and a carriage return, a stand-in checkout outside the temp directory and the sweep (`testing/tests.md`); git's lists read with `-z` and the template's version line (`scripts/bash-conventions.md`); a sentence run for each way a session loads Redline and the upgrade section for a form an older release does not read (`process/docs-gate.md`); the minor bump (`process/release.md`). No pattern was used that the standards lacked and the plan had not put first: the NUL hand-over to `jq` is the mechanism the approved plan names.

One rule was not followed and is recorded as a difference: the first five edits correct sentences that state what the code does, which `process/standards-retrospective.md` has change in the commit of that code.

Decided by: @michaelfromtheoutfit

### No question arose from the out-of-scope issues

Each was read against the tables for a reader this spec changes:

- #142's wording shares `judge` and the baseline warning (Table A, A7 to A13). This spec changes no workflow reader of a check's name, so nothing is shared.
- #138 names the README's Known limits bullet on resuming from the run's own session, another bullet than the ones this spec edits, and `run check`'s session line, which is untouched.
- #147 needs guard rows of its own; the guard is edited here in two other functions.
- #145, #151, #152, #158, #82, #104 and #136 read posted text, drafts or stops; none reads a check's name, the gate's file lists or a rule's reason.
- The four round 6 gaps are in the template, in the kept result's code, which no table row reads.

## How the tables were measured

- **The scripts**: each row ran the real `scripts/redline-setup.sh`, a `checks.sh` it generated from `scripts/checks-template.sh`, or `scripts/redline-guard.sh`, in throwaway repositories under the session's scratchpad, with `TMPDIR` pointed there so no kept result of another run was touched.
- **The workflow**: `workflows/redline-loop.js` under the loop test's own mock (`tests/loop-test.mjs`, its harness lines copied and the scenarios replaced), the checker's result scripted per call.
- **Prototypes**: where a row says "prototype" or "planned", the change was made on a copy of the plugin taken with `git archive HEAD`, never in the checkout.
- **Other releases**: the installed 0.5.4 in the plugin cache was run as it is, read only, for the third load mode of #66's sentence.
- **Losers League**: its gate text, `checks.json` and `checks.sh` were copied to the scratchpad; nothing was written in that repository.
- Nothing installed, updated or changed a plugin, a marketplace or the registry. `gh` was used to read issues, one CI run's log and the runner images' lists.
- A row that says "read" was read from the source and not run; each says why.

## What was measured

### Versions

- `plugin.json`, the marketplace entry and `REDLINE_VERSION` on every commit reachable from `main` and on every branch: 0.1.0 to 0.5.4, nineteen values, no 0.6.x. Tags stop at `redline--v0.5.4`. **0.6.0 is free.**
- `# redline-template: checks-template.sh` on `main`: v1, v2, v3. **v4 is free.**
- CI (run 47206742294): ubuntu-26.04 has bash 5.3.9, jq 1.8.1, shellcheck 0.11.0; macos-26-arm64 runs bash 3.2.57 and jq 1.7.1-apple, and its image lists no shellcheck. Local: bash 3.2.57, jq 1.8.2 (`/usr/bin/jq` 1.7.1-apple), shellcheck 0.11.0.

### Table A: every reader of a check's name

| # | Reader | Where | Run with | Result |
|---|---|---|---|---|
| A1 | name rule, names unique | `PY_CHECKS` in `redline-setup.sh` | existing cases | holds |
| A2 | one check per gate step number | `PY_CHECKS` (`nums`) | two checks on gate step 3 | **refuses**: exit 2, `gate step 3 is used by more than one check`. The only refusal in the chain |
| A3 | header list, check block | `PY_CHECKS` | the same input, rule lifted in a scratch copy | holds: two header lines `(gate step 3: Tests)`, two `run_check` lines, each under its own `# 3. Tests.` comment |
| A4 | stream files named by check | `run_check`, `emit_checks` in the template | a hand-written `run_check tests/unit` | exits 1 with no JSON. Not reachable through setup (A1 refuses the name); unchanged |
| A5 | `read-checks` | `PY_READ` | the lifted file | holds: reads both checks with step 3 and regenerates the file byte for byte |
| A6 | the run's baseline | `failingNames`, the baseline warning | joined `tests` failing at baseline | one name, exit 1; the second command never ran (`m142.sh` 1) |
| A7 | `judge` | `workflows/redline-loop.js` | W1 joined: baseline `tests`, round `tests` | passes, `preExisting: ["tests"]`: a new failure in either command is not seen |
| A8 | `judge` | same | W2 split: baseline `tests-1`, round `tests-1` + `tests-2` | `failing checks: tests-2`, repair, stop: the new failure is seen |
| A9 | `judge` | same | W3: baseline recorded as `tests`, round fails `tests-1` | `failing checks: tests-1`: read as new, repair, stop at check |
| A10 | implement prompt | `implementPrompt` | W1 | `Checks that already failed before this run started (baseline): tests.` |
| A11 | repair prompt | `failingExcerpt` | W2 | `--- tests-2 (exit 1): …` |
| A12 | warnings, round record | `warnings`, `record.check.preExisting` | W1 | names only |
| A13 | handoff comment | Finish | W1 | holds neither the word baseline nor the check's name (this is #142's wording, out of scope) |
| A14 | CI summary table | `.github/workflows/gate.yml` | read | prints any name |
| A15 | `--verdict` | template | existing cases | any name |
| A16 | the instruction that joins | `skills/setup/SKILL.md` step 3.3, `docs/setup.md` | read | "a step with several commands is one `run_check` with them joined by ` && `" |

Found while building, a reader the table did not hold: shellcheck reads the generated header's list of checks when a repository lints its own `checks.sh`, and a line that opens with the name `shellcheck` is a directive it cannot parse (answer 8, under Decisions).

Also measured: a step whose later command needs the earlier one's shell state cannot be split by a script. `cd sub && pwd` joined runs in `sub`; as two checks the second runs in the repository root (`m142.sh` 5). So the split is one check per command **the gate lists**, never a cut at `&&`.

### Table B: every reader of the gate's file lists

Ten names (plain, space, `é`, `"`, `\`, tab, newline, ` -> `, leading `-`, two characters then a space), each committed and untracked, each allowed and not.

| # | Reader | Where | Result |
|---|---|---|---|
| B1 | `changed` | `git diff --name-only`, `git ls-files --others` | **exposed**: `é`, `"`, `\`, tab and newline are listed in git's quoted form and are unexpected though the snapshot allows them. The other five hold |
| B2 | `allowed` from the snapshot | `jq -r '.files[]'` lines | **exposed**: a name holding a newline becomes two entries |
| B3 | prefix entries | `is_allowed` | **exposed**: a file under the plan path `docs/é/` is unexpected |
| B4 | `uncommitted` | `tree_state` | **exposed**: a newline name is cut to its first line; `a -> b.md` is listed as `b.md`; a staged rename whose source is `ab c.md` adds the entry `c.md`; an uncommitted `x -> agent-os/specs/y.md` is cut to a spec path and dropped from the list |
| B5 | `formatter_touched` | `comm` over two `tree_state` reads | as B4 |
| B6 | untracked line count | `ls-files -z` | holds (already `-z`) |
| B7 | the JSON lists | `lines_json` | **exposed**: one string per line, so a newline name is two strings |
| B8 | `judge`, hand paths | `excused` in the workflow | W4: a hand fix to `.claude/zé.json` is excused when the gate lists the name as it is, and fails the round when the gate lists git's quoted form. Fixed by B1, no workflow change |
| B9 | stop and repair text | `judge` reasons | prints what the gate lists |
| B10 | `run check` | `redline-prefs.sh` | holds (`-z` since #137, R4-1) |
| B11 | the snapshot's `files` | `redline-gh.sh files` | read: a JSON array from GitHub's API, names as they are |
| B12 | record-status prompt | `git status --porcelain` over the run's own record paths, copied by an agent | read: not the gate's list; the paths are the workflow's own ASCII names |
| B13 | CI clean-tree step | `gate.yml` | any output fails; holds |

Not closable here: a name that is not valid UTF-8 cannot be an entry of the snapshot (JSON is UTF-8), so it can be allowed only by a prefix. Goes under "For you to open" if you want it tracked.

### Table C: every place an ask rule's reason is checked

Twenty-one reasons through the three code places (`m150.sh`).

| Reason | Workflow (`args.askRules`) | Guard (`rule_fault`) | `config --ask-rules` |
|---|---|---|---|
| plain | accepted | accepted | accepted |
| **lone CR inside, leading CR** | **accepted** | **accepted** | **accepted** |
| trailing CR, trailing LF, trailing CRLF | accepted (trimmed) | accepted | accepted |
| LF inside, CRLF inside | refused | refused | refused |
| U+2028, U+2029, U+0085, VT, FF inside | accepted | accepted | accepted |
| only CR, only space, only NBSP, only U+2028, empty | refused | refused | refused |
| **only U+FEFF** | refused | **accepted** | **accepted** |
| **only U+0085** | **accepted** | refused | refused |
| only U+200B | accepted | accepted | accepted |

Two more places, neither runnable as a check: the launch skill's precheck step 10 (a model reading "one non-empty line", backed by the workflow's own check at startup), and `config` on an existing file with no `--ask-rules`, which keeps the file's list unread (run: a CR reason passes through, `changed: false`).

Found beside #150: the three places disagree on what an empty reason is (the last two bold rows), because each trims with its own language's idea of whitespace.

### #153: what each mode rests on, and what `config` does today

- Baseline: always the full commands, run once by the checker, whatever the mode (`workflows/redline-loop.js`, the `--baseline` call).
- `full`: every round the checker runs the commands and the git block, and `judge` compares each check with the baseline.
- `git-only`: every round the checker runs the git block alone (`checks: []`). The commands are run only by the implementer, whose own report (`checks` in its result) the workflow never reads. So a round's commands rest on the implementer's word and on CI.
- `config` on an existing file, sixteen cases: it rewrites `checker` both ways. A `full` at 401 s becomes `git-only`; a `git-only` at 120 s becomes `full`. The stall window is the same formula in either mode (401 s gives 900000).
- The header says `so \`checker: git-only\` is the right mode` from the baseline alone. `read-checks` finds the baseline **through that phrase**: with the phrase removed it reads `baseline: null`. A reader #153 does not name.

### #154

`prose_phrase` is plural for anything but bare digits: `4, the standards retrospective,` writes "Steps 4, the standards retrospective, stay as written", and a `--force` over a hand-corrected sentence rewrites it plural (`m154.sh`). Seven fill-ins run.

### #66

Scratch copy of the plugin, guard patched two ways (`m66.sh`):

- **Planned edit** (the manifest test adds the two files to the protected list; `SELF_HOSTED` stays the in-place test): in a repository whose manifest names `redline`, with the plugin root elsewhere, `Edit scripts/redline-guard.sh`, `Write hooks/hooks.json`, the case-folded spelling and `rm -rf scripts` go from allow to deny. Unchanged: every other file there, a manifest naming another plugin, one that is not JSON, one that is a list, no manifest, and both in-place rows.
- **Folding the test into `SELF_HOSTED`** would also let a role write the loaded copy's own directory (`Edit <plugin>/scripts/redline-gh.sh` goes from deny to allow). Not taken.

### Shellcheck

CI's command, `shellcheck -S warning -f gcc scripts/*.sh tests/*.sh .claude/redline/checks.sh`, exits 0 here in 4 s under 0.11.0, the version CI's ubuntu image has. The macOS image has none, so the macOS gate job needs an install step once the gate requires it.

### The annotation proof (answer 5), run before the standalone job was removed

A branch off this pull request's, `proof/shellcheck-annotation`, held one planted file, `scripts/proof-planted-warning.sh`, whose line 6 assigns a variable nothing reads (SC2034). @michaelfromtheoutfit pushed it and opened draft pull request #162 against this branch; run 47384833144 is its `gate` workflow, with the standalone job still in the file. Read from the run's check runs and logs, 2026-12-04:

| Job | Gate table in the job | Annotation on the job |
|---|---|---|
| `gate (ubuntu)` | `shellcheck` fail (exit 1), every other check pass | `warning scripts/proof-planted-warning.sh:6 planted_and_unused appears unused. Verify use (or export if used externally). [SC2034]`, printed by the step "Gate, as the checker runs it" on the line after the table |
| `gate (macos)` | the same | the same annotation, on the same line, from the same step |
| `shellcheck` (the standalone job) | none | the same annotation |

- So the gate step alone gives the inline annotation on both systems, and the standalone job adds none of its own.
- The macOS job's install step poured shellcheck 0.11.0 from Homebrew; the Ubuntu image carries 0.11.0.
- The run is also the first of template v4 on both systems: every check but the planted one passed under bash 3.2 with jq 1.7.1 (macOS) and under bash 5 with jq 1.8.1 (Ubuntu).
- All three jobs ended red, as planned: each `gate` job on the failed check, the standalone job on the finding.

The pull request was closed unmerged and its branch deleted; the planted file was never on this branch. The job was removed from `.github/workflows/gate.yml` after this, in Task 9's commit.

### A gate command that itself holds `&&` (answer 1's rider), on a copy of Losers League's gate

Losers League's gate step 1 lists one command, `composer test && composer browsertest`; `extract` gives `commands: ["composer test && composer browsertest"]`; `checks.json` has one step `tests`.

| | Before the gate step is rewritten | After (step 1 lists `composer test`, then `composer browsertest`) |
|---|---|---|
| `redline-gate.sh check` | `match` | `gate changed` |
| `extract`, step 1 | one command | two commands |
| today's generator | writes one `run_check tests`, zero stderr lines | refuses the two-check `checks.json`: `gate step 1 is used by more than one check` |
| prototype generator | `changed: false` (byte-identical `checks.sh`), `joined: ["tests"]`, one stderr line: `redline-setup: check tests (gate step 1) runs one command that holds &&, so it stays one check: a part after one that fails does not run, and a failure at baseline covers every part. For one check per command, list each command on its own in gate step 1 and rerun /redline:setup` | `checks: ["tests","browser","phpstan","type-check"]`, `joined: []`, zero stderr lines, two `run_check` lines under gate step 1, header "The four checks"; the restamp gives `match` |

### #66's sentence in three load modes (answer 3's rider)

The claim "the guard refuses `scripts/redline-guard.sh` and `hooks/hooks.json` to every role", run for the eight roles and both files, the repository a Redline checkout each time (`m66b.sh`):

| Mode | Result |
|---|---|
| Loaded in place, today's guard and the planned one | all eight roles refused on both files by the guard's own rule ("a person changes it, never a Redline role") |
| This release from the cache (the planned guard at another path, reviewing the checkout) | the same: all eight refused by that rule |
| An older release from the cache (the installed 0.5.4, reviewing the checkout) | **the implementer is allowed both files**; the other seven are refused only by their ordinary write limits, as for any source file |

In all three the neighbour is unchanged: the implementer may edit `scripts/redline-gh.sh`.

### The `-z` mechanism, run on the scratch copy

`tree_state` reads `git status --porcelain=v1 -z` entry by entry in bash (a rename's or a copy's next field is its source and is read and dropped), and every list crosses into `jq` once, through `jq -Rs 'split("\u0000")'`, and stays JSON from there: the allowed test (exact, or prefix for an entry ending in `/`) is one jq program. Under `/bin/bash` 3.2 and jq 1.7.1-apple, and under jq 1.8.2:

- All ten names, committed or untracked: allowed gives exit 0 and an empty list; outside the list each is unexpected and **named as it is** (`"docs/zé.md"`, `"docs/z\nq.md"`, `"docs/a -> b.md"`).
- A file under the plan path `docs/é/` passes. A staged rename lists its destination alone, source `ab c.md` included. `x -> agent-os/specs/y.md` is listed as uncommitted.
- The scratch copy's own `tests/setup-test.sh`: 566 passed, 4 failed. Three are the committed `checks.sh` waiting to be regenerated. The fourth is a reader no issue names: **`read-checks` finds a hand-written allowed list by the template's `printf '%s\n' 'agent-os/specs/' …` line**, which the new block writes as `printf '%s\0'`. `read-checks` must take both. The size budget holds (8,678 bytes passing at 300 and at 600 files).

## Behaviour that changes on purpose

- A file whose name git would quote is matched against the allowed list as it is named, and `unexpected_files`, `uncommitted` and the kept lists print every name as it is. A reader that compared against git's quoted form would stop matching; none exists (Table B).
- `unexpected_files` and `uncommitted` are sorted by code point, where they were sorted by the locale's `sort`.
- `run_check` exits 2 on a name outside `[A-Za-z0-9_-]`, where a name holding a slash ended the script with no JSON.
- `redline-setup.sh checks` accepts several checks on one gate step number, where it exited 2.
- A rerun of `config` no longer changes `checker`. A repository that relied on the rerun to move it to `git-only` as its gate grew is told by the `kept` line and moves it with `--checker`.
- The `checks.sh` header's baseline sentence names no mode.
- A reason holding a carriage return is refused: a `redline.json` that holds one stops a launch and has every write by a Redline role refused, each naming the rule, until the reason is corrected.
- In a Redline checkout the guard refuses its two files to every role under a cached release of 0.6.0 or later, where only point 11 of the unattended section kept them out of a plan.
- "Step 4, the standards retrospective, stays as written" is written singular.

## For you

1. Paste the #66 guard edit and its rows (Task 3), then the #150 line and its rows (Task 4); commit each slice.
2. Push the proof branch (Task 9).
3. Open the pull request. It closes #140, #153, #154, #150, #66, #139, #123, #121, #119 and #118. #142 stays open.
4. **Before the merge, once the last push is green on `gate (ubuntu)` and `gate (macos)`: remove `shellcheck` from `main`'s required status checks.** Until then the pull request cannot merge, since that context never reports once the standalone job is gone. Nothing in the build touches branch protection.
5. After the merge: the changelog entry and the tag; a rerun of `/redline:setup` in each repository; in Losers League, rewrite gate step 1 to list the two commands if you want two checks.

## For you to open

No open issue covers any of these (searched 2026-12-04: "UTF-8", "non-UTF", "quotePath", "ask rules rerun", "askRules config", "output contract header", "See README.md").

### 1. Allow a changed file whose name is not valid UTF-8

**What was found.** The gate allows a changed file by an entry of the snapshot's `files` or `plan_paths`, and the snapshot is JSON, which is UTF-8. A file whose name holds bytes that are not valid UTF-8 (a Latin-1 name committed from an older system) therefore cannot be listed by name. Since template v4 the gate's lists are read with `-z` and each name crosses into `jq`, which is expected to write each invalid byte as U+FFFD: such a file would match only a prefix entry whose own text is valid (`docs/`), and would otherwise be reported as unexpected, named with the replacement character. Before v4 git printed the name quoted and it matched nothing either. This was not run: the filesystem the spec was built on refuses such a name ("Illegal byte sequence"), so it needs a Linux machine. What GitHub's files endpoint returns for such a name was not read either.

- **Where:** the git block of `scripts/checks-template.sh`; `files` in `scripts/redline-gh.sh`.

**Why it is not fixed in the setup batch.** The batch reads names as they are, and this name cannot be written in the file that lists what is allowed. A fix needs a decision on how the snapshot carries bytes that JSON cannot.

**Proposed fix.** Measure first, on Linux: what `redline-gh.sh files` prints for a pull request that changes such a file, and what the gate then reports. If the two agree on one spelling, nothing is needed but a case. If not, either compare both sides after the same replacement, or have the snapshot carry such a name in an escaped form the gate decodes. Pin it with a checks case that runs where the filesystem allows the name and is skipped with a line elsewhere.

Drafted in the setup batch spec (`agent-os/specs/2026-12-04-1016-140-setup-batch-checks-template-v4/shape.md`, "For you to open").

### 2. Have a setup rerun read the ask rules a repository already has

**What was found.** `redline-setup.sh config` checks an ask rules list only when one is passed with `--ask-rules`. Over an existing `.claude/redline.json` with no flag it keeps the file's `askRules` unread. Measured: a file whose rule's reason holds a lone carriage return goes through with `changed: false`, so step 7 of a rerun reports nothing drifted. Since 0.6.0 the guard refuses every write by a Redline role under such a list and the launch refuses the run, each naming the rule, so the fault is met at the next launch and not at the rerun whose job is to bring the contract up to date. The same holds for any rule edited by hand into a form the three checks refuse: a newline in a reason, a repeated id, a pattern holding `!`.

- **Where:** `cmd_config` in `scripts/redline-setup.sh`; step 7 of `skills/setup/SKILL.md`.

**Why it is not fixed in the setup batch.** It predates the batch (#49), and it changes what `config` prints and exits with on a rerun, which the skill reads; #150 names only the test itself.

**Proposed fix.** Run `ask_rules_fault` on the file's own list when no `--ask-rules` is given, and report the fault: a key in the JSON and one stderr line naming the rule. Decide whether that exits 1, as a compared file that differs does, or stays 0 with the line. Step 7 shows it and asks for the corrected list. Pin it with a setup case on a file holding a carriage return in a reason and its neighbour, the same file with a well-formed list.

Drafted in the setup batch spec (`agent-os/specs/2026-12-04-1016-140-setup-batch-checks-template-v4/shape.md`, "For you to open").

### 3. Point the checks.sh header at docs/contract.md for the output contract

**What was found.** The header `redline-setup.sh checks` writes ends its exit-code paragraph with "See README.md for the output contract" in this repository and "See the Redline plugin's README for the output contract" elsewhere. The contract moved to `docs/contract.md` in #14, which opens by saying it is the contract that sentence means. `read-checks` reads `selfHosted` from the words "See README.md for". The docs-gate standard records the sentence as kept until the next `checks-template.sh` bump; the v4 bump left it.

- **Where:** `PY_CHECKS` and `PY_READ` in `scripts/redline-setup.sh`; `agent-os/standards/process/docs-gate.md`.

**Why it is not fixed in the setup batch.** It was not in the batch's brief, and the sentence is one `read-checks` keys a value on, so it needs both forms read and its own cases.

**Proposed fix.** Write `docs/contract.md` in the sentence, in both spellings of the path; have `read-checks` read `selfHosted` from the old sentence and the new; add the setup cases; reword the standard's line. It changes what a rerun writes, so it rides a template bump.

Drafted in the setup batch spec (`agent-os/specs/2026-12-04-1016-140-setup-batch-checks-template-v4/shape.md`, "For you to open").

## For you to add

### To #142

The setup batch shipped the template option, from checks template v4 (0.6.0). Setup writes one check per command a gate step lists, each with its own name, so a command that fails at baseline is excused alone and a new failure in another command of the same step fails the round: measured in the loop harness with a baseline failing `tests-1` and a round failing `tests-1` and `tests-2`, which stops on `failing checks: tests-2`. Two things it does not do. A gate command that itself holds `&&` stays one check, as Losers League's `composer test && composer browsertest` does until the gate step lists the two on their own; `redline-setup.sh checks` says so in one line on every regenerate. And what this issue proposes "at least" is untouched: the baseline warning still names only the check, the implementer is told only its name, and the handoff comment holds neither the word baseline nor the check's name (Table A, rows A10 to A13, in `agent-os/specs/2026-12-04-1016-140-setup-batch-checks-template-v4/shape.md`). The second wider option, a stop before round 1, was not taken up.

## Context

- **Visuals:** None.
- **References:** see `references.md`: the #137 round 4 by-hand spec (#140's source and `run check`'s `-z` reads), #68 (template v3 and its budget), #18 (the header and `read-checks`), #49 (the ask rules' three validators), #88 (#150's source), #65 round 1 (#66's source), #135 and #137 (load modes), #105 (class tables); Losers League's gate and config, read only.
- **Product alignment:** `agent-os/product/tech-stack.md` says each repository's gate is its own `checks.sh` generated from `checks.json` and the template, and, when this spec was shaped, that CI runs the gate "with shellcheck required beside it"; Task 9 corrected the second. Its "the nine steps" counts steps and stays.

## Standards Applied

- testing/tests — every changed surface gains a case and a neighbour, red before green; a template line is pinned twice; a non-ASCII character is written as its escape and a carriage return as a JSON escape; a stand-in checkout goes outside the temp directory; a prompt-unchanged claim is proven by a sweep.
- scripts/bash-conventions — bash 3.2 and BSD tools; a list of paths from git is read with `-z`; two scripts that compare a path by exact string read it the same way; `jq` writes every JSON value; a template change below the header bumps its version line; a reader that bootstraps a hand-written file accepts the older spelling.
- scripts/guard — a person changes the guard; every change has a row and a neighbour in the same commit; fixtures the harness prepares on every run.
- process/docs-gate — one entry per touched file; a sentence about what happens next is run for each load mode; an upgrade section for what an older release makes of the new form.
- process/release — a minor bump with the template marker, the three version places equal, checked against every version `main` has carried.
- process/standards-retrospective — proposed at the gate, asked, in its own commit.
- workflow/replay — the workflow's one changed line is outside every prompt; a stopped run across the version change is refused as #135 built it.
- prompts/attribution — no model or vendor name in anything written here.
- process/internal-notes — nothing from the private design record is copied in.
