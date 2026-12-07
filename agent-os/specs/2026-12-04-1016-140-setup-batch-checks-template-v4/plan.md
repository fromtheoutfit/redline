# The setup batch: #140, #153, #154, #150, #66 and #142's template option

Status: approved 2026-12-04. Tables measured 2026-12-04 on `main` at `b3b6111` (0.5.4, checks template v3), in the scratchpad and on a scratch copy of the plugin; nothing in the checkout, the plugin registry or any install was touched. Seven questions were put and answered; the answers are below the tables.

## Context

Six issues that all land in what `/redline:setup` writes or what the gate reads, shipped as one spec and one pull request so repositories rerun setup once:

- **#140** the gate's git block reads its file lists without `-z`, so a file whose name git quotes is unexpected on every round.
- **#142 (template option only)** a gate step whose commands setup joined with `&&` is one check: a failure at baseline hides every later command for the whole run.
- **#153** `config` derives `checker` from the baseline alone and overwrites a mode the person set; the `checks.sh` header then names the wrong mode.
- **#154** "Step N stays as written" turns plural when the fill-in carries words after the number.
- **#150** an ask rule's reason holding a lone carriage return passes the one-line check in all three places.
- **#66** the guard protects its own two files only when the checkout loads in place.

Plus: shellcheck becomes a required check of this repository's own gate; five Known limits lines close #139, #123, #121, #119 (option 3) and #118; the checks template moves to v4 and the plugin to 0.6.0.

Decisions 1 to 12 of the brief stand as given and are copied into `shape.md` verbatim.

## Measured before planning

Every row below was run, not traced, unless it says "read". Scripts and output are in the scratchpad (`m140.sh`, `m140b.sh`, `m142.sh`, `m153.sh`, `m154.sh`, `m150.sh`, `m66.sh`, `wf2.mjs`, `wf150.mjs`); the tables are copied into `shape.md`.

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

## Answers

1. **Check names.** Named by the person: setup asks a name for each command the gate step lists; on a rerun the first command keeps the step's existing name. Never a cut at `&&`. A gate command that itself holds `&&` stays one check, and setup prints one line saying so and how to get one check per command (list them separately in the gate step, then rerun): a line, not a stop and not a question. The same in `docs/upgrading.md`.
2. **A baseline recorded under the old single check.** No code change. `checks.json`'s recorded time names no check and is treated as today. A run in flight across the split stops at check on a failure in a newly named check (Table A, A9); `docs/upgrading.md` says to finish or start fresh a stopped run before the rerun that splits a step, and what the stop looks like.
3. **#66's guard change is its own commit**; #150's `rule_fault` line lands with the #150 slice, so its three places change in one commit. I write only the fixtures in `tests/guard-test.sh` and hand over the guard edit and the rows as blocks to paste. Rider: the in-place qualifier is reworded, not dropped. The README's Known limits line, `CLAUDE.md` and point 11 say from which version the manifest protects the two files and what an older cached release does, each sentence checked against the three-mode table above.

4. **Shellcheck is the third command of gate step 1, Syntax.** Step 1 holds three checks: `syntax` (keeps its name), `hooks` and `shellcheck`. Steps stay 1 to 13 and nothing is renumbered. Rider: `CLAUDE.md` and the plan template in `shape-spec.md` lose their count and name the script; the generated `checks.sh` header keeps what the generator writes ("The eleven checks"); the two lines that count steps (`CONTRIBUTING.md`, `tech-stack.md`) stay as they are.
5. **CI.** The macOS gate job installs shellcheck; Tool versions prints its version on both systems; the gate step prints a failed shellcheck check's kept output through today's `::warning` sed; the standalone job is removed. Carried: `main` requires three status checks by name (`gate (macos)`, `gate (ubuntu)`, `shellcheck`), so you remove the `shellcheck` context by hand before the merge, and I never touch branch protection. Every sentence in `CONTRIBUTING.md`, the README and `docs/` that names the three checks or the standalone job is corrected. Before the job is removed, a branch run with a planted warning shows an inline annotation from the gate step on both systems; you push the branch.
6. **Empty reason: declined, not deferred.** #150 lands as it proposes (a carriage return or a newline is refused in all three places; trimming stays each language's own). The two rows that disagree and the split one-line case are declined: each fails closed, each needs a hand-written reason made of invisible characters, and one list written out in three languages is a standing cost larger than the fault. Recorded under Decisions with the rows; nothing pinned, no issue.
7. **#153: the file is the record.** A rerun never changes `checker`; a fresh setup derives it; `config --checker full|git-only` sets it; the stall window is derived on every run in either mode; when the kept mode is not the one the baseline suggests, `config` says so (`kept` in its JSON, one stderr line).

### The `-z` mechanism, run on the scratch copy

`tree_state` reads `git status --porcelain=v1 -z` entry by entry in bash (a rename's or a copy's next field is its source and is read and dropped), and every list crosses into `jq` once, through `jq -Rs 'split("\u0000")'`, and stays JSON from there: the allowed test (exact, or prefix for an entry ending in `/`) is one jq program. Under `/bin/bash` 3.2 and jq 1.7.1-apple, and under jq 1.8.2:

- All ten names, committed or untracked: allowed gives exit 0 and an empty list; outside the list each is unexpected and **named as it is** (`"docs/zé.md"`, `"docs/z\nq.md"`, `"docs/a -> b.md"`).
- A file under the plan path `docs/é/` passes. A staged rename lists its destination alone, source `ab c.md` included. `x -> agent-os/specs/y.md` is listed as uncommitted.
- The scratch copy's own `tests/setup-test.sh`: 566 passed, 4 failed. Three are the committed `checks.sh` waiting to be regenerated. The fourth is a reader no issue names: **`read-checks` finds a hand-written allowed list by the template's `printf '%s\n' 'agent-os/specs/' …` line**, which the new block writes as `printf '%s\0'`. `read-checks` must take both. The size budget holds (8,678 bytes passing at 300 and at 600 files).

## Tasks

One slice at a time: I build it, stop, and you commit before the next. Every harness goes red before green; a template line is pinned twice (its case, and the same case against a template copy without the line, through `REDLINE_TEMPLATE`). A non-ASCII name in a harness is written as its escape (`$'docs/z\303\251.md'`), a carriage return in a fixture as a JSON escape. Nothing here installs, updates or lists-then-changes a plugin; `claude plugin validate .` and `claude plugin list --json` only read.

### Task 1: Save spec documentation

`agent-os/specs/2026-12-04-1016-140-setup-batch-checks-template-v4/`: `plan.md` (this plan), `shape.md` (the brief's twelve decisions verbatim, answers 1 to 7, Tables A, B, C and the four measured tables above, "For you", "For you to open", "For you to add"), `standards.md`, `references.md`. No visuals.

### Task 2: #154, one prose step with words after its number

- `scripts/redline-setup.sh`, `prose_phrase`: singular unless what follows the first number starts a list (a comma or space then a number, `and <n>`, `to <n>`, `-<n>`). So `4`, `4, the standards retrospective,` and `4 and the spec folder check` are singular; `8 and 9`, `10, 11, 12 and 13`, `8-9`, `8 to 9` are plural.
- `tests/setup-test.sh`: the issue's sentence beside a bare number and a range; a `--force` over the hand-corrected sentence keeps it singular.
- Docs: `docs/setup.md` "10. The unattended section, then the stamp" and `skills/setup/SKILL.md` step 10 (`--prose-steps` takes words after one number); `docs/scripts.md` if the header's line moves.

### Task 3: #66, the guard's two files by the manifest (your hand edit, its own commit)

- I write `tests/guard-test.sh`: three fixture repositories under `~/.cache/redline/`, rebuilt each run (never under a temp directory, where every role may write): `# @cwd MANIFEST` (`.claude-plugin/plugin.json` names `redline`, with `scripts/redline-guard.sh`, `scripts/redline-gh.sh`, `hooks/hooks.json`), `# @cwd MANIFESTOTHER` (names another plugin), `# @cwd MANIFESTBAD` (not JSON).
- Red first: the rows below go through `tests/guard-test.sh <rows file>` against today's guard and the four deny rows mismatch. Then you paste the edit and the rows; the rows file, then the whole table, go green.

The edit, in `scripts/redline-guard.sh` (replacing the three lines from `SELF_HOSTED_FILES =` to the `PROTECTED_FILES` append; `SELF_HOSTED` above them is untouched):

```python
SELF_HOSTED_FILES = ["scripts/redline-guard.sh", "hooks/hooks.json"]


def names_redline(repo):
    """True when the repository's own manifest names this plugin: a Redline checkout, whichever
    copy of Redline the session loaded (#66). A manifest that is missing, unreadable or not a
    JSON object is not one, so those repositories keep the decision they had."""
    try:
        with open(os.path.join(repo, ".claude-plugin", "plugin.json")) as fh:
            manifest = json.load(fh)
    except Exception:
        return False
    return isinstance(manifest, dict) and manifest.get("name") == "redline"


# The guard and the hook are refused in a Redline checkout however Redline was loaded. SELF_HOSTED
# stays the in-place test alone: it is what lets the roles write the plugin's own directory, and a
# cached release reviewing a checkout must go on refusing its own.
if SELF_HOSTED or names_redline(REPO):
    PROTECTED_FILES = PROTECTED_FILES + SELF_HOSTED_FILES
```

Plus the header comment's paragraph on the two directories (and its copy in `docs/guard.md`, which I write to match). The deny reason still reads "the guard that vets this run"; in a cached-release run it is the checkout's copy. Reword it when you paste if you want; the rows pin only the words below.

The rows, for `tests/guard-cases.tsv` (tab-separated, before the closing `# @cwd REPO` block):

```
# #66: a Redline checkout reviewed by a copy of Redline loaded from elsewhere (a cached release). Its
# own manifest names redline, so the guard and the hook are refused there too, and the loaded copy stays refused.
# @cwd MANIFEST
redline:redline-implementer	deny	Edit	scripts/redline-guard.sh	a person changes it
redline:redline-implementer	deny	Write	hooks/hooks.json	a person changes it
redline:redline-implementer	deny	Edit	Scripts/Redline-Guard.sh	a person changes it
redline:redline-implementer	deny	Bash	rm -rf scripts	holds the guard
redline:redline-implementer	allow	Edit	scripts/redline-gh.sh
redline:redline-implementer	deny	Edit	PLUGIN/scripts/redline-gh.sh	inside the Redline plugin
# The neighbours that must not change: a manifest that names another plugin, and one that is not JSON.
# @cwd MANIFESTOTHER
redline:redline-implementer	allow	Edit	scripts/redline-guard.sh
redline:redline-implementer	allow	Write	hooks/hooks.json
# @cwd MANIFESTBAD
redline:redline-implementer	allow	Edit	scripts/redline-guard.sh
# @cwd REPO
```

- Docs in this commit, reworded and not dropped, each sentence read against the three-mode table: README Known limits ("A run on this repository runs the PR's own code only when the plugin loads in place"), `CLAUDE.md` ("This repository"), point 11 of this repository's unattended section, `docs/guard.md` (the self-hosted rules and "Loaded from a cached release instead"). Each says: from 0.6.0 the guard refuses the two files to every role in a Redline checkout, loaded in place or from the cache; a cached release older than 0.6.0 treats the checkout as an ordinary repository, where the implementer may write both, so point 11 still keeps them out of a plan.
- `hooks/hooks.json`: no change.

### Task 4: #150, a carriage return in a reason (one commit, three places)

- `workflows/redline-loop.js`: `rule.reason.trim().includes('\n')` becomes `/[\r\n]/.test(rule.reason.trim())`. Loop checks: a lone carriage return is refused with the same message; a reason ending in a carriage return and a newline still launches. No prompt changes: proven by the sweep of every scenario under the script before and as built (`testing/tests.md`), the version constant held equal.
- `scripts/redline-setup.sh`, `ask_rules_fault`: `test("\n")` becomes `test("[\r\n]")`. Two `setup-test.sh` cases, the fixture a JSON escape.
- `tests/guard-test.sh`: fixtures `# @cwd ASKRULESCR` (a reason holding a lone carriage return) and `# @cwd ASKRULESCREND` (one ending in a carriage return and a newline).
- Your edit, one line of `rule_fault`:

```python
    if not isinstance(reason, str) or not reason.strip() or "\n" in reason.strip() or "\r" in reason.strip():
```

```
# #150: a reason holding a lone carriage return is malformed, as one holding a newline is.
# @cwd ASKRULESCR
redline:redline-implementer	deny	Write	app/x.php	reason must be one non-empty line
# The neighbour: a reason that only ends in a carriage return and a newline is trimmed and is one line.
# @cwd ASKRULESCREND
redline:redline-implementer	allow	Write	app/x.php
# @cwd REPO
```

- Docs: `docs/contract.md` "Ask rules", the launch skill's precheck step 10, `docs/scripts.md`'s quoted header: "one line" says no carriage return and no newline inside it.

### Task 5: checks template v4, part one: #140 and the version

- `scripts/checks-template.sh` below its header: the git block as prototyped (`nul_json`, `tree_state`, `touched_between`, the jq allowed test); `lines_json` goes. `run_check` refuses, exit 2, a name outside `[A-Za-z0-9_-]`, the set `read-checks` reads (Table A, A4: a hand-written name with a slash ends the script with no JSON today). The version line becomes `v4`.
- `scripts/redline-setup.sh`: the formatter block the generator writes calls `touched_between`; `read-checks` takes the allowed-list line in both forms, `'%s\n'` and `'%s\0'`.
- Version, all three places: `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json`, `REDLINE_VERSION`: **0.6.0**.
- `.claude/redline/checks.sh` regenerated (stamp kept; the gate text has not moved yet).
- `tests/setup-test.sh`: the issue's case (the one file `docs/zé.md` passes the git block) and its neighbour (such a name outside the list is unexpected and named as it is); a newline name; ` -> `; a rename whose source is `ab c.md`; a prefix `docs/é/`; the formatter list; a hand-fix path as `run check` prints it equals the gate's; the name refusal. The comment on `TV` gains v4.
- Docs: README Known limits loses "The gate does not match a file whose name git quotes"; `docs/contract.md` "Output contract" (names are JSON strings, as they are) and "Template version" (v4); `docs/scripts.md`.

### Task 6: template v4, part two: one check per command (#142's option)

- `scripts/redline-setup.sh checks`: a gate step number may be used by several checks, kept in file order. For each check whose command holds `&&` it prints the one stderr line measured above and lists the name under `joined` in its JSON. `checks.sh` itself is unchanged by the line.
- `skills/setup/SKILL.md`: step 3.3 (one check per command the gate step lists, each named; never a cut at `&&`; a gate command that holds `&&` stays one check, and the skill repeats the script's line: not a stop, not a question) and step 5's rerun (a step `checks.json` joined from commands the gate lists separately is offered as one check per command; the first keeps the step's name; allow entries follow).
- `tests/setup-test.sh`: two checks on one step generate, run (the second runs when the first fails) and round-trip through `read-checks`; the line and `joined` for a command holding `&&`, none without.
- Docs: `docs/setup.md` "3. Find the gate" and "5. `checks.json`, then `checks.sh`"; `docs/contract.md` "`checks.json` → `checks.sh`"; `docs/scripts.md`.

### Task 7: template v4, part three: #153

- `scripts/redline-setup.sh config`: over an existing file `checker` is kept; `--checker full|git-only` sets it (and picks it on a fresh file, else derived); `checkerStallMs` derived each run; `kept: {checker: {have, derived}}` and one stderr line when they differ. The header's own text follows.
- `checks`: the header reads `# Baseline on <date>: <n> seconds[, <note>]. The checker's mode is `checker` in .claude/redline.json.` and names no mode. `read-checks` reads the baseline from this form and from the old `, so `checker: …` is the right mode.` form.
- `skills/setup/SKILL.md` step 7: the rerun shows `kept`, says what each mode's round rests on, and passes `--checker` only when the person asks.
- `tests/setup-test.sh`: the sixteen measured cases as kept or derived; `--checker`; both header forms read back.
- Docs: `docs/contract.md` "`redline.json`" (the `checker` row and what each mode rests on, as measured) and "Baseline"; `docs/setup.md` "7. `redline.json`"; `docs/scripts.md`. `.claude/redline/checks.sh` regenerated.

### Task 8: shellcheck in this repository's gate

- `.claude/commands/agent-os/shape-spec.md`: gate step 1 lists `shellcheck -S warning -f gcc scripts/*.sh tests/*.sh .claude/redline/checks.sh`; the plan template's "Run the nine commands…" and `CLAUDE.md`'s "(… runs its nine commands)" name the script and no count.
- `.claude/redline/checks.json`: step 1 as three entries (`syntax`, `hooks`, `shellcheck`); regenerate; restamp with `scripts/redline-gate.sh stamp`. `.claude/settings.json` gains `Bash(shellcheck:*)`.
- `.github/workflows/gate.yml`: `brew install shellcheck` on macOS, its version under Tool versions, and the gate step printing a failed `shellcheck` check's kept stdout through the existing sed. The standalone job stays until Task 9.
- The baseline in `checks.json` is recorded again from Task 11's green run.

### Task 9: the annotation proof, then the job goes

- A branch off the pull request's with one planted warning; **you push it**. I read the run: an annotation from the gate step on `gate (ubuntu)` and on `gate (macos)`, recorded in `shape.md` with the run's id. The branch is yours to delete.
- Then `gate.yml` loses the `shellcheck` job, and `CONTRIBUTING.md` ("shellcheck runs beside the gate on Ubuntu and is required"), `agent-os/product/tech-stack.md` ("with shellcheck required beside it") and any README or `docs/` sentence found by search say what is true.

### Task 10: Known limits, and the upgrade notes

- README Known limits, one line each: #139 (a relaunch has no fallback when the workflow's name is not found), #123 (nothing checks that a round's spec folder still records each decided finding), #121 (a revise-only pass shapes in a folder an earlier run resolved), #119 option 3 (the paths rules reach a decided finding's task through the plan approver and the guard), #118 (a task that lists a paths rule's root or a directory above it is not left to the person). The loop test's key-phrase pins of Known limits are read first.
- `docs/upgrading.md`, a new section "The checks template, v4": what a rerun writes; the `&&` line and how to get one check per command; finish or start fresh a stopped run before the rerun that splits a step, and what the stop looks like (A9); `checker` is kept from now on; a reason holding a carriage return is refused from 0.6.0; the guard's two files under a release older than 0.6.0.

### Task 11: Verification Gate

`.claude/redline/checks.sh --baseline` until green; `scripts/redline-gate.sh check .`; `scripts/redline-setup.sh version .`; CI's shellcheck command. Docs entries confirmed per file. The standards retrospective is proposed and asked before any edit, in its own commit: likely lines are the rerun rule for `config` and the "advisory shellcheck job" line in `scripts/bash-conventions.md`, the CI line in `testing/tests.md`, the in-place line in `scripts/guard.md`. No number word goes into a standards draft.

## For you

1. Paste the #66 guard edit and rows (Task 3), then the #150 line and rows (Task 4); commit each slice.
2. Push the proof branch (Task 9).
3. Open the pull request: it closes #140, #153, #154, #150, #66, #139, #123, #121, #119 and #118. #142 stays open.
4. **Before the merge, once the last push is green on `gate (ubuntu)` and `gate (macos)`: remove `shellcheck` from `main`'s required status checks.** Until then the pull request cannot merge, since that context never reports.
5. After the merge: the changelog entry and the tag; rerun `/redline:setup` in each repository; in Losers League, rewrite gate step 1 to list the two commands if you want two checks.

**For you to open** (drafted in `shape.md` after a search of the open issues): a file name that is not valid UTF-8 can be allowed only by a prefix; a setup rerun never reads the ask rules a repository already has, so a list the guard will refuse reads as "nothing drifted"; the header's "See README.md for the output contract" sentence, which the docs-gate standard holds until a template bump and this one leaves.

**For you to add**: a comment on #142 saying what the template option shipped and what is left (the baseline warning's and the handoff's wording; A13).

## Verification

- Per slice: `tests/setup-test.sh`, `node tests/loop-test.mjs`, `tests/guard-test.sh`, each red then green on the new cases.
- The whole: `.claude/redline/checks.sh --baseline` prints `ok: true` with eleven checks; `scripts/redline-gate.sh check .` matches; `scripts/redline-setup.sh version .` exits 0; the tree is clean after the gate.
- End to end on copies outside the temp directory: Losers League's gate and `checks.json` before and after its step is rewritten (the measured table, on the built script), and a generated `checks.sh` in a throwaway repository whose pull request changes `docs/zé.md`.

## As built

Each task's commit, and where it differs from the plan above. The commits are @michaelfromtheoutfit's; the guard edits and the rows of `tests/guard-cases.tsv` were applied by hand from a patch file and a rows file.

### Tasks 1 and 2, and Task 3's fixtures and docs: `9b80ef9`

- Built as planned: the spec folder; `prose_phrase` (#154) with its cases; the `MANIFEST`, `MANIFESTOTHER` and `MANIFESTBAD` fixtures in `tests/guard-test.sh`; #66's sentences in the README, `CLAUDE.md`, point 11 and `docs/guard.md`.
- **Differs:** the plan stops after each slice. Tasks 1 to 3 were built before the first stop and landed as one commit, before the guard edit was pasted, so for that commit the docs said what the guard did not do yet. The guard edit followed in the next commit.

### Task 3, the guard edit: `6154d2c`

- The edit and the rows as the plan gives them, applied with `git apply` and appended from a rows file. Red first: the rows file against the guard as it stood mismatched on its deny rows. Proven before the hand-over on a stand-in copy of the checkout under `~/.cache/redline/`, where the whole table ran with the patch and the rows: 610 passed.

### Task 4, #150: `7cf2c57`

- Built as planned, the three places in one commit, with the `ASKRULESCR` and `ASKRULESCREND` fixtures. The guard table: 612 passed.
- The sweep (`testing/tests.md`): every loop scenario under the script before the change and as built, each script in its own process, 892 scenarios and 14,731 calls. 891 scenarios are identical; the one that differs is this task's own lone-carriage-return scenario, which launched before and is refused now.

### Task 5, #140 and the version: `ba01133`

- Built as planned: the git block as prototyped, the name rule in `run_check`, `read-checks` taking the allowed-list line in either form, template v4, 0.6.0 in the three places, the README bullet removed.
- **Differs:** the case for a hand-fix path pins the gate's side against the literal name, where the plan has it call `run check` and compare. The setup harness builds no run for `run check` to read; that script's own `-z` reads are pinned in `tests/prefs-test.sh` since #137 (R4-1), each name printed as it is.
- The template lines are pinned twice, against copies of the template without the `-z` read, without the rename's source read and without the name rule.

### Task 6, #142's option: `21c9ccd`

- Built as planned: the step-number rule lifted, the `joined` line and field, the skill's step 3.3 and step 5.
- **Differs:** a formatter or an Octane check may share a gate step with other checks too. Within a step the generator puts the formatter first and the Octane check last, and the other checks keep the order `checks.json` gives them.

### Task 7, #153: `f96d84a`

- Built as planned: `checker` kept, `--checker`, `kept` and the stderr line, the header's baseline sentence, `read-checks` reading either form, the sixteen measured cases.
- **Differs:** five earlier cases of `tests/setup-test.sh` pinned the behaviour #153 removes (a rerun rewriting `checker`) and were edited to the kept value.

### Task 8, shellcheck in this repository's gate: `a4e18d4`

- Built as planned: gate step 1 lists the command, `checks.json` holds `syntax`, `hooks` and `shellcheck` on step 1, `checks.sh` regenerated and restamped, `Bash(shellcheck:*)` in `.claude/settings.json`, the two hand-written counts taken out, the macOS install step, the version line and the annotation pipe in `gate.yml`.
- **Differs, by answer 8 in `shape.md`:** the generator now writes a dash before each check's name in the header's list, so `scripts/redline-setup.sh` and three cases of `tests/setup-test.sh` changed in this task, which the plan did not list. The new check failed on its first run, on the file that names it: shellcheck reads a comment that opens with the word `shellcheck` as a directive (SC1073).
- **Differs:** the baseline in `checks.json` was recorded here, 169 s with its note, where the plan records it from Task 11's run. Task 11's run took 164 s, so the record stays.

### Task 9, the proof and the job: `cf76a77`

- The proof ran before the removal (run 47384833144, draft pull request #162, closed unmerged): the annotation from the gate step on `gate (ubuntu)` and on `gate (macos)`. Recorded in `shape.md`.
- **Differs:** the search found no README or `docs/` sentence that names the three checks or the standalone job, so `CONTRIBUTING.md` and `agent-os/product/tech-stack.md` are the only prose changed. One comment line was added to the gate step, saying its status is the gate's own.

### Task 10, Known limits and the upgrade notes: `247a68d`

- The five lines and the section "The checks template, v4 (0.6.0)".
- **Differs:** #139's line states the failure as expected, never observed, as the issue does. #121's line gives no remedy, since none was run. #118's line names the forms the loop test pins. The upgrade section also says what a release older than 0.6.0 prints against a v4 file (the cached 0.5.4's `redline-setup.sh version .`, run on this checkout, read only), the name rule for a hand-written check, that a mode an earlier rerun rewrote is not restored, and that a rerun does not read the ask rules a file already holds.

### Task 11, the Verification Gate

Run on `247a68d`, 2026-12-04:

- `.claude/redline/checks.sh --baseline`: `ok: true`, exit 0, eleven checks, 164 s. The harnesses: guard 612 rows, loop 2294 checks, setup 645 cases.
- `scripts/redline-gate.sh check .`: `match`, steps 1-9. `scripts/redline-setup.sh version .`: exit 0, checks template v4, unattended section v7, 0.6.0, loaded in place. CI's shellcheck command: exit 0. The tree was clean after the gate.
- **Step 10, Docs.**
  - `scripts/redline-setup.sh`: its header in `docs/scripts.md` in each commit that moved it; `--prose-steps` in `docs/setup.md` step 10 (`9b80ef9`); the reason rule in `docs/contract.md`, "Ask rules" (`7cf2c57`); one check per command, the `joined` line and field in `docs/setup.md` steps 3 and 5 and `docs/contract.md` (`21c9ccd`); `config --checker`, `kept` and the baseline sentence in `docs/setup.md` step 7 and `docs/contract.md`, "`redline.json`" and "Baseline" (`f96d84a`); the header's dash in `docs/upgrading.md` (`247a68d`), since no other doc shows the list.
  - `scripts/checks-template.sh`: `docs/contract.md`, "Output contract", the exit codes and "Template version", and the README bullet removed (`ba01133`); `docs/upgrading.md` (`247a68d`).
  - `scripts/redline-guard.sh`: `docs/guard.md`, the README's Known limits, `CLAUDE.md` and point 11 (`9b80ef9`) for #66; `docs/contract.md`, "Ask rules" (`7cf2c57`) for #150. `hooks/hooks.json` did not change.
  - `skills/setup/SKILL.md` and `skills/redline/SKILL.md`: `docs/setup.md` carries the same steps (`9b80ef9`, `21c9ccd`, `f96d84a`); the precheck's reason rule is in `docs/contract.md` (`7cf2c57`).
  - `workflows/redline-loop.js`: the reason test, as above; `REDLINE_VERSION`, with the manifest and the marketplace entry, is the version (`ba01133`), and the changelog entry is written at tag time.
  - `Bash(shellcheck:*)` in this repository's `.claude/settings.json`: no reader-facing change, since it is this repository's own setting and the template's allow list did not move.
- **Step 11, Version.** 0.6.0 in the three places, a minor bump for the template; checked free against every version `main` has carried.
- **Step 12, Standards retrospective.** Fifteen edits drafted, asked and approved, applied in their own commit; the list is under Decisions in `shape.md`.
- **Differs from a standard:** `process/standards-retrospective.md` has a standards sentence that states what the code does change in the commit of that code. Four such sentences were left behind their tasks' commits and are corrected in the retrospective's commit instead: the rerun rule's `config` clause and the shellcheck lines in `scripts/bash-conventions.md`, the cached-release sentence in `scripts/guard.md`, and the CI line in `testing/tests.md`.
