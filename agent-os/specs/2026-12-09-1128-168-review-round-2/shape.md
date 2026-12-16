# PR #168 review round 2: the record commit's names, and the texts #147 left behind — Shaping Notes

Shaped by Redline in unattended mode, for review round 2 of PR #168 (issue #147), from the round's five findings (`redline/round-2-review.json`, `redline/round-2-findings.json`). Line numbers are at `66ef0fd`, the head of the branch.

This is the second attempt at this step: the first returned nothing. The four files are written from scratch. Of the first attempt, only three guard hook inputs under `/tmp/redlinerepro/` (`shaper-r2-hook-*.json`) were left; this attempt read them (see R2-5) and kept nothing else from it.

## Scope

The round's five findings, nothing more:

- **R2-1** (nit, confirmed): the header of `commented` leaves out its exit 2 for a reply posted as a PR comment whose fourth line opens with no pass title, and `docs/scripts.md` quotes the same sentence.
- **R2-2** (correctness, low, confirmed): `record-status` lists a record file whose deletion is already staged, and the record commit's `git add` then fails on it.
- **R2-3** (nit, confirmed, outside the pull request's hunks of its file): the guard table's comments still say the GitHub agent runs `git status` for the record listing and two `git grep` lines for the spec check.
- **R2-4** (nit, confirmed, the same class as R1-7): the `checkSpec` docblock lists the spec check's stops without the no-answer stop #147 added.
- **R2-5** (correctness, low, confirmed): a record file whose name holds a space or a quote now reaches an unquoted `git add` line and stops Finish.

What is built: five fixes, Tasks 2 to 6. Nothing is declined, nothing is deferred and nothing is put to the person: no finding meets one of the five cases, and none is on a file of Redline's own (the guard and the hook are not touched; Task 6's guard-table rows pin the guard as it stands).

## Unattended answers

1. **Visuals.** None. The findings concern a script, the workflow, the guard table, the harnesses and the docs. Decided by: redline
2. **Product context.** `agent-os/product/` holds `mission.md`, `roadmap.md` and `tech-stack.md`. `mission.md`, "Honest about its reach" (line 17), asks that what a run does not do is named: R2-5 leaves out a name no shell word can carry, and the run names it in a warning and the docs say so (Task 6). Nothing else in the findings bears on the product notes. Decided by: redline
3. **References.** The code each finding names, its callers and tests, the guard's `git add` rule and `writable()`, the pull request's own spec and round 1's. Each is listed in `references.md`. Decided by: redline
4. **Standards.** `scripts/bash-conventions.md`, `scripts/guard.md`, `testing/tests.md`, `workflow/agents.md`, `process/docs-gate.md`, `process/standards-retrospective.md`, `process/release.md` and `prompts/attribution.md`, as `standards.md` copies them. Decided by: redline
5. **What does the record commit do with a record file whose name is not plain? (R2-5)** It stages it, as it stages every other one. `docs/running.md`, "The run record" (line 229): "a run that finishes makes one more, the run-record commit, which stages by name every file under the `redline/` folders that no commit holds yet". The add line that joins the names with spaces disagrees with that sentence for a name holding a space or a quote, and that disagreement is the fix. A name no shell word can carry past the guard (a `$` or a backtick, which `writable()` refuses in any path to stage, guard line 531; a control character, which ends the line) is named in a warning and left out, as `commitRecord` already does for a file outside the record (line 6494) and as Finish did for every name `git status --porcelain` quoted before #147. So the options do not differ in what the product does: the docs state it. Decided by: redline
6. **Which of R2-2's two remedies? (R2-2)** The first, leaving a deletion already staged out of `record-status`. The second, `git add -A -- <the asked folders>`, needs `-A`, which the guard refuses for every role (`scripts/redline-guard.sh` line 1294, the refused list of `git add`; `tests/guard-cases.tsv` line 552 pins `git -C REPO/ add -A` refused to the GitHub role), and the agent file says "never `-A`, `.`, a directory or a glob" (`agents/redline-github.md` line 33). The guard is a person's file, so the second is no option for this run, and the first is the clear pick. Decided by: redline
7. **Do R2-3's rows change? (R2-3)** No. The finding's own fix leaves them, and `CLAUDE.md` asks for a row with each guard change, not for a comment edit. One correction to the finding: the `git status` row under the Step 14 comment (line 541) still pins an allowance a prompt uses. The resume line's clause for the record commit (`workflows/redline-loop.js` lines 849-851) has the agent run `git -C <root> status --porcelain --untracked-files=all -- <the paths Step 1 names>` to see whether an earlier attempt committed. The reworded comment says so. The two `git grep` rows pin an allowance no prompt uses since #147 (no `git grep` in `workflows/`, searched). Decided by: redline
8. **R2-4's instance or class.** Answered by its link to R1-7: a class, closed by a sweep. Decided by: redline
9. **The version.** `0.6.2` stays. `process/release.md` line 5 has every PR bump it once, and this pull request did; nothing here changes a template, an allow entry or the unattended section's body. Decided by: redline

## Decisions

### R2-1: name `commented`'s exit for a reply with no pass title in its header — fix

- **Verified.** The header's `commented` entry (`scripts/redline-gh.sh` lines 99-113) ends "Exit 2 on a gh error, or when the file opens as none of them". The subcommand has a third exit 2 (lines 1040-1043): a file that opens as a reply posted as a PR comment whose fourth line opens with no pass's title is read as `untitled`, and the script prints its own line and exits 2. `tests/gh-test.sh` lines 1730-1731 pin it. `docs/scripts.md` lines 121-123 quote the same sentence.
- **Fix.** Task 2: the exit sentence names the third case, in the header and in its quote.
- **Instance or class: `instance`.** `where`: `scripts/redline-gh.sh`. The four other read subcommands #147 added each name every exit their code has, read against each block's `exit` lines: `posted-review` (exit 1 at 991 and 2 at 974-988; its header says both), `replied` (exit 2 at 1009 for no title and 1011 for gh; its header says both), `spec-status` (none past usage; "Exit 0 whatever it finds") and `record-status` (exit 2 at 1505; "Exit 2 when git fails"). So the omission is one sentence of one header, and its quote is the same sentence.
- **Proportionality.** A nit; three header lines in two files.

Decided by: redline

### R2-2: leave a deletion already staged out of `record-status` — fix

- **Verified.** `record-status` (`scripts/redline-gh.sh` lines 1495-1507) runs `git status --porcelain=v1 -z --untracked-files=all --no-renames` and keeps every entry's path whatever its letters (`map(select(length > 3) | .[3:])`, line 1506). Under `--no-renames` a staged `git mv` is `D  old` and `A  new`, and a staged `git rm` is `D  path`. `commitRecord` (`workflows/redline-loop.js` lines 6490-6496) keeps every listed path under a round's `redline/` folder, and `recordCommitPrompt` (line 3297) stages them in one `git add -- <paths>`, which git refuses with `fatal: pathspec '<path>' did not match any files` for a path neither the index nor the tree holds. The run then stops at Finish, and a resume reads the same list and stops again. `tests/gh-test.sh` line 1775 pins the old name of a staged move as listed. The reviewer reproduced the refusal.
- **Not a regression.** The base prompt had the agent cut `old -> new` out of a porcelain rename line, which failed at `git add` as well. But `record-status` and its case are this pull request's.
- **Which entries.** Read against git's porcelain v1 letters: an entry whose letters are `D ` is the one form whose path neither the index nor the tree holds. ` D`, `AD` and `MD` are deletions not yet staged, whose path the index holds, so `git add` stages the removal (case 1769 pins ` D old.md` listed). A `git rm --cached` of a file still in the tree gives `D  path` and `?? path`; leaving out the first keeps the path listed once, as untracked. Task 3 pins all three.
- **Fix.** Task 3: the filter leaves out an entry whose letters are `D `; the comment, the header and its quote say why; case 1775 expects the new name only, and one more case pins a `git rm`, a `git rm --cached` and the neighbouring deletion not yet staged.
- **Instance or class: `one-place`.** `where`: `scripts/redline-gh.sh`. The filter in `record-status` is the one place the record's files are chosen, and `commitRecord`, its one caller, stages what it lists, so leaving a staged deletion out there closes it for every folder asked about and for the start snapshot.
- **What is left.** When every change under the folders is a staged deletion, no file is listed, no record commit is made and the deletion stays staged for the person who staged it. The run ends done. Before, it stopped at every resume until the person committed by hand.
- **Proportionality.** Likely: very low. It needs a person to stage a move or a delete of a file under a round's `redline/` folder during a stop, which the resume check allows. Impact: Finish stops, and every resume stops again until the person commits the deletion by hand. Cost: one jq condition, three comment lines, the header and its quote, one changed case and one new case, all in files the pull request changed. In proportion.

Decided by: redline

### R2-3: say the spec check and the record listing are `redline-gh.sh` reads in the guard table's comments — fix, by a sweep

- **Verified.** The Step 14 comment (`tests/guard-cases.tsv` lines 538-540) says "The GitHub agent lists the record's uncommitted files with git status", and the #57 comment (lines 542-543) says "the spec check runs two git grep lines as the GitHub role". Since #147 `recordStatusPrompt` (`workflows/redline-loop.js` lines 3258-3268) runs `redline-gh.sh record-status` and `specStatusPrompt` (lines 3273-3283) runs `redline-gh.sh spec-status`.
- **Corrected.** The `git status` row still pins an allowance a prompt uses (Unattended answer 7).
- **Fix.** Task 4: the two comments are reworded, and the one other text the sweep found exposed, the failed spec-status scenario's error in the loop test, says what the status command is now.
- **Instance or class: `sweep`.** `where`: `tests/guard-cases.tsv`. #147 moved the two reads into the script and left texts that describe them as the agent's own git commands; R1-7's sweep found one such in `docs/running.md`. See "R2-3 sweep" below.
- **Proportionality.** A nit; comments, and one scenario's error text with its expected message.

Decided by: redline

#### R2-3 sweep: every text that describes the spec check or the record listing as the agent's own git commands

- **How it was measured.** By search, since each member is a text, run two ways: `grep -rn -e 'git grep' -e 'git status'` over `README.md`, `docs/`, `agents/`, `skills/`, `templates/`, `CONTRIBUTING.md`, `agent-os/standards/`, `workflows/redline-loop.js`, `tests/guard-cases.tsv` and `tests/loop-test.mjs`; then each file read with its lines joined (`tr '\n' ' '`, the guard table's comment lines alone) and searched for `git (grep|status)` across a wrap, as `process/docs-gate.md` asks of a sweep. Each hit was read against the prompts as they stand.
- **Result.** Three members exposed, all closed by Task 4; the rest hold. None is left exposed.

| Member | Where | Found |
|---|---|---|
| The Step 14 comment | `tests/guard-cases.tsv` 538-540 | fixed (Task 4): "lists the record's uncommitted files with git status" |
| The #57 comment | `tests/guard-cases.tsv` 542-543 | fixed (Task 4): "the spec check runs two git grep lines" |
| The failed spec-status scenario's error | `tests/loop-test.mjs` 1985-1986 | fixed (Task 4): the status command's error is `git grep was refused` |
| The rows under the two comments | `tests/guard-cases.tsv` 541, 544-546 | holds: each pins a decision the guard makes, and the `git status` row an allowance the record commit's resume clause runs |
| Finish's warning on a file outside the record | `workflows/redline-loop.js` 6494 | holds: `record-status` reads `git status`, so git status did list it |
| Section 7's header and its no-commit check | `tests/loop-test.mjs` 831, 859 | holds: the same |
| `record-status`'s header and its quote | `scripts/redline-gh.sh` 129, `docs/scripts.md` 139 | holds: the script's own read |
| The `record-status` and `spec-status` bullets | `agents/redline-github.md` 31-32 | holds: "you run no `git status`", "never `ls`, `grep` or `git grep`" |
| What a release before 0.6.2 reads | `docs/upgrading.md` 166 | holds: it describes the older release |
| `docs/running.md` | — | holds: no `git grep` or `git status` left since R1-7 |
| The guard's own rules for git | `tests/guard-cases.tsv` 389 (#54 R2-7), 466 (#54 R2-8) | holds: they describe how the guard reads git, not a prompt |

### R2-4: list the spec check's no-answer stop wherever its stops are listed — fix, by a sweep

- **Verified.** The docblock above `checkSpec` (`workflows/redline-loop.js` lines 4462-4469) says the agent's spec-status operation "lists the four files and the Decisions heading", then lists the check's outcomes: a missing file or Decisions section names the shaper and "carries no ownCheck", the check's own failure keeps its own label, a missing `standards.md` or `references.md` is a warning. The stop at lines 4484-4488 (an answer that names another folder, or a fact neither true nor false) is a `checkError` under the read's label, with `ownCheck`, and the docblock does not name it.
- **Fix.** Task 5: the docblock says the agent runs `redline-gh.sh spec-status` and returns the object it prints, and names the third outcome; the two other texts the sweep found exposed are corrected in the same commit.
- **Instance or class: `sweep`.** `where`: `workflows/redline-loop.js`. The verifier links it to R1-7, so it is a class. R1-7's sweep searched line by line for its lists' words (`ownCheck` beside `group`, `sites`, `the hold` or `spec check`); this docblock holds "The spec check (#57)" and "carries no ownCheck" five lines apart, so a line search missed it. This sweep reads each file with its lines joined. See "R2-4 sweep" below.
- **Proportionality.** A nit; comments only. The docs already name the stop (`docs/running.md` lines 38 and 225).

Decided by: redline

#### R2-4 sweep: every text that lists the spec check's or the record read's stops

- **How it was measured.** By search. `workflows/redline-loop.js` and `tests/loop-test.mjs` were read with their lines joined and their comment markers taken out (`tr '\n' ' '` and `sed`), and searched for `spec-status operation`, `lists the four files`, `lists the spec folder's four files`, `stop carries no ownCheck` and `own failure keeps its own label` or `that call's label`. Every comment that names `spec check`, `spec status`, `spec-status`, `record-status`, `record read` or `record files` was listed with `grep -n` and read. `README.md`, `docs/`, `agents/`, `skills/redline/SKILL.md`, `skills/redline-revise/SKILL.md` and `agent-os/standards/` were searched for the same words. R1-7's nine members were measured again. Each hit was read against the loop test's `OWN_CHECKS` table and `checkSpec` as it stands.
- **Result.** Three members exposed, all closed by Task 5; the rest hold. None is left exposed.

| Member | Where | Found |
|---|---|---|
| The `checkSpec` docblock | `workflows/redline-loop.js` 4462-4469 | fixed (Task 5): "lists the four files", and no no-answer stop |
| The `vetShape` docblock | `workflows/redline-loop.js` 4967-4970, 4976-4981 | fixed (Task 5): the spec check's "stop carries no ownCheck", and only "the spec-status call's own failure" keeps the call's label |
| Section 14's header | `tests/loop-test.mjs` 1942-1947 | fixed (Task 5): "lists the spec folder's four files and greps shape.md", and the check's own failure as the only stop under the status label |
| The `checkError` docblock | `workflows/redline-loop.js` 767-773 | holds: names both reads (R1-7) |
| The resume line's comment on a read run again | `workflows/redline-loop.js` 839-842 | holds: names both reads |
| The resume line's comment on a reshape's stops | `workflows/redline-loop.js` 806-810 | holds: the stops it names rerun the reshape; the no-answer stop reruns the read |
| The two schemas' comments | `workflows/redline-loop.js` 1022-1024, 1052-1055 | holds: each says an answer names what was asked |
| The `commitRecord` docblock | `workflows/redline-loop.js` 6466-6469 | holds: lists no stops; the comment in the function names the no-answer stop |
| The comment above `OWN_CHECKS` | `tests/loop-test.mjs` 455-459 | holds: names both reads (R1-7) |
| The resume section's comment | `tests/loop-test.mjs` 1799-1806 | holds: names the spec status answer |
| The spec mock's comment | `tests/loop-test.mjs` 109-115 | holds: names `specUnfilled` and `specFolder` |
| The missing-file scenarios' comments | `tests/loop-test.mjs` 1991-1994, 2031-2032, 4594-4596 | holds: each describes the missing-file stop its scenario reaches |
| Rounds, step 2 | `docs/running.md` 38 | holds: names the no-answer stop |
| The handoff comment, the record read | `docs/running.md` 178 | holds: the same |
| Run markers and resume | `docs/running.md` 225 | holds: names both reads and the stop at the read's label |
| The `spec-status` and `record-status` bullets | `agents/redline-github.md` 31-32 | holds: each names the no-answer read |
| The resume report | `skills/redline/SKILL.md` 52, 277 | holds: reads `ownCheck`, keeps no list |
| The field's table rule | `agent-os/standards/testing/tests.md` 16 | holds: "the table is the list of sites" |
| The result checks rule | `agent-os/standards/workflow/agents.md` 38 | holds: names `spec-status` and the object it prints; lists no stops |

### R2-5: stage a record name that is not plain as one shell word, and leave out one no word can carry — fix

- **Verified.** Before #147 the record listing was `git status --porcelain` without `-z`, which prints a name holding a space, a double quote, a backslash, a control character or a byte above 0x7f in double quotes (`scripts/bash-conventions.md` line 31 says so of `git status`). The agent copied such a line as printed, `inRecord` (line 6491) failed on the leading quote, and Finish warned ("outside the run record; not staged") and committed the rest. Now `record-status` reads with `-z` and lists the name whole; `tests/gh-test.sh` line 1770 pins that for `round-1-reply "R1-1" é.md`. The name passes `inRecord`, and `recordCommitPrompt` (line 3297) puts it into `git -C <root> add -- ${files.join(' ')}` with no quoting.
- **What the guard does with it.** Read from the guard's code, since the guard and its harness are off the shaper's allowlist and could not be run here: it reads a command with POSIX `shlex` (`scripts/redline-guard.sh` line 660), so an unquoted `.../round-1-reply "R1-1" x.md` is three operands, and `writable()` (lines 519-569) refuses `R1-1`, which is outside the GitHub role's write prefixes (`TMP agent-os/specs/`, line 126). The reviewer reproduced that refusal with `tests/guard-test.sh`. A single-quoted name is one operand, holds no pattern character, `$` or backtick, and sits under `agent-os/specs/`, so `writable()` allows it. A `$` or a backtick in a path to stage is refused whatever the quoting (line 531). Task 6 pins all three decisions with rows, so the gate measures what was read here. The first attempt of this step left the same three cases as hook inputs (`/tmp/redlinerepro/shaper-r2-hook-*.json`), unrun.
- **The trim.** `commitRecord` trims each name (line 6490). The trim predates #147, but a name ending in a space was quoted by porcelain then; read whole, it is now staged under a name that does not exist.
- **Fix.** Task 6: `shellWord` writes a plain name as it is and any other in single quotes, a single quote in it as `'\''`; the add line maps every name through it; the Step 1 sentence says to run the line exactly as given; `commitRecord` drops only empty entries, never trims; a name holding a `$`, a backtick or a control character is named in a warning and left out. Loop checks pin the line and the warning; guard rows pin the three decisions the fix relies on; `docs/running.md` says it.
- **Instance or class: `one-place`.** `where`: `workflows/redline-loop.js`. The record commit's add line is the one prompt line a name read from the working tree reaches (the three `.join(' ')` lines in the prompts, searched: `resolve-threads` joins comment ids, `record-status` joins the paths the workflow composes, and the add line joins what `record-status` lists), and the trim and the selection are in `commitRecord` in the same file. Every kind of name is closed there: a plain one stays as it is, which keeps the existing checks; a space, a double quote, a non-ASCII character or a pattern character goes in single quotes; a single quote is written `'\''`; a name ending in a space is no longer trimmed; a `$`, a backtick or a control character is left out with a warning, since no shell word carries it past the guard.
- **Not a product decision.** Unattended answer 5.
- **Proportionality.** Likely: very low. It needs a file a person put under a round's `redline/` folder with such a name; the run's own record files have plain names, and `docs/running.md` (line 225) says a person's note belongs outside the repository. Impact: Finish stops, and every resume stops again until the file is renamed, where before #147 it was warned about and left out, so this is a regression for a name holding a space or a quote. Cost: one helper, one prompt line, two changed lines and one warning in `commitRecord`, three loop checks, three guard rows and one docs sentence, in files the pull request changed. In proportion.

Decided by: redline

### As built: the loop harness's red count is read from its FAIL lines

The gate keeps the tail of a failed harness's output, and the loop harness prints its summary line before its FAIL lines, so Task 6's red run kept the three FAIL lines and not the summary. The plan runs the harnesses only through `checks.sh`, so the count is recorded as the three FAIL lines the gate kept, and each green count as its exit, since the gate keeps no output of a passing harness. The build itself follows the plan as written (`plan.md`, As built).

Decided by: redline

## Declined

None.

## Deferred

None.

## Standards retrospective (proposed)

What the round taught, item by item (gate step 12):

- **R2-1**: already in `scripts/bash-conventions.md` line 10 ("The header comment is the documentation, in this order: what the script is, usage, environment variables, the output contract, the exit codes"). No edit.
- **R2-2**: missing. A list read from `git status` for a later `git add` kept an entry no `git add` can name. Edit 1.
- **R2-3**: already in `process/docs-gate.md`, the sweep line ("searches the code's and the tests' comments as well as the docs"): the guard table's comments are a test's comments. No edit.
- **R2-4**: already in `process/docs-gate.md`, the same line ("each file read with its lines joined so a wrapped sentence is matched whole"): R1-7's sweep searched line by line, and the `checkSpec` docblock holds its words five lines apart. No edit.
- **R2-5**: missing. A name read whole reached a shell line an agent runs, unquoted. Edit 2.
- **No pattern was invented** that is not in the standards: `shellWord` gives the agent a command the guard accepts, as `scripts/guard.md` line 15 asks ("An agent's prompt tells it the shape of a command the guard accepts"); edit 2 records the rule it follows.

The edits, as drafted:

1. **`agent-os/standards/scripts/bash-conventions.md`, line 31** (the line that opens "A list of paths read from git"). Append to the end of the line:

   > ; and a list read from `git status` for a later `git add` by name leaves out an entry whose letters are `D ` (a deletion already staged: a `git rm`, or a moved file's old name under `--no-renames`), since `git add` refuses a path neither the index nor the tree holds and the commit takes the staged deletion: `record-status` listed one, and its own case pinned the old name of a staged move as listed, until #168, R2-2

2. **`agent-os/standards/scripts/guard.md`, line 15** (the line that opens "An agent's prompt tells it the shape of a command the guard accepts"). Append to the end of the line:

   > ; and a path the workflow writes into such a command from a list read whole (`-z`) is one shell word there, a plain name as it is and any other in single quotes (`shellWord`), and a name no word can carry past the guard (a `$`, a backtick, a control character) is left out with a warning: `record-status` read the record's names with `-z` and the record commit's add line joined them with spaces, so a name holding a space, which `git status --porcelain` had quoted and Finish had skipped, stopped Finish until #168, R2-5

Each edit is read back in its whole line when applied, as `process/standards-retrospective.md` asks.

## Context

- **Visuals:** None.
- **References:** see `references.md`.
- **Product alignment:** `agent-os/product/mission.md`, "Honest about its reach": a record file R2-5 leaves out is named in a warning and in `docs/running.md`. No conflict.
- **The pull request's description** says, under "How it was checked", that #147's sweep found the record-commit prompts identical in every run. That is a statement about #147's build; Task 6 changes the prompt's Step 1 in this round, which this round's As built records.

## Standards Applied

- `scripts/bash-conventions`: a list of paths read from git with `-z` (R2-2, R2-5); the header documents the exit codes and `docs/scripts.md` quotes it (R2-1, R2-2).
- `scripts/guard`: a prompt gives the agent a command the guard accepts (R2-5); a row pins each decision a change relies on, beside its neighbour (R2-5); the guard itself is a person's file and is not touched.
- `testing/tests`: a read subcommand's change gains a case, red before green (R2-2); a loop check for prompt text and for what the script returned (R2-5); a check reads an absent prompt as `''` (R2-5); a non-ASCII character in a test is written as its escape (R2-5).
- `workflow/agents`: a class an earlier round fixed is fixed as the class (R2-4); a fact read by a script (R2-2, R2-5).
- `process/docs-gate`: a Docs entry per touched plugin file; a sweep reads each file with its lines joined and searches the tests' comments (R2-3, R2-4).
- `process/standards-retrospective`: the proposed list; no standards sentence states what `record-status` lists or how the add line is built (searched), so none moves with a task.
- `process/release`: the version stays `0.6.2`.
- `prompts/attribution`: no model or vendor name in the spec, the code or the docs.
