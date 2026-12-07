# Standards for PR #163 Review Round 1

Shaped by Redline in unattended mode. The following standards apply to this work. Each is copied as it reads at `ac67db0`, before this round's tasks and retrospective. For a long line, the part the round applies is kept and the rest marked `[...]`.

---

## scripts/guard (applied lines)

Line 9 (R1-2 to R1-5 are deferred with a mitigation; the mitigations' form):

- When the repository is the plugin (its checkout loaded in place, Redline reviewing itself), the plugin's source is repository content under the roles' usual prefixes, except `scripts/redline-guard.sh` and `hooks/hooks.json`: the guard that vets the run is changed by a person, never by a Redline role (#4). Since 0.6.0 those files are refused in any checkout whose own `.claude-plugin/plugin.json` names `redline`, whichever copy of Redline the session loaded (#66). The manifest test adds them to the protected files and does nothing else: `SELF_HOSTED` stays the in-place test alone, since it is also what lets the roles write the plugin's own directory, and folding the manifest test into it was run and let a role write the loaded copy's own files. A cached release older than 0.6.0 treats the checkout as an ordinary repository, and there only point 11 of the unattended section keeps them out of a plan; the plan approver has no check that names them (#65, R1-3, R2-1). A finding there is deferred, mitigated by a pinned `tests/guard-cases.tsv` row or a Known limits line, and a person makes the change after the run (#5, R1-1). [...] A finding whose fix touches `scripts/checks-template.sh` below its header, or changes the text `redline-setup.sh checks` writes into this repository's `checks.sh` (its header, the template version line, the check block), is deferred the same way: the setup test's last cases regenerate `checks.sh` from `checks.json` and compare it with the committed file, and no role may regenerate it, so such a fix leaves the gate red. The round records the intended lines in its Deferred entry, mitigated by a Known limits line, and a person makes the change, regenerates `checks.sh` and restamps after the run (#7, R1-14; #12, R1-1). A finding there with no failure to mitigate (a simplification, a cost, a comment) is declined instead, with the template as where it belongs (#94, R6-3, R6-6, R7-2). [...]

Line 13 (Task 6's row):

- Every change to the guard adds or changes a row in `tests/guard-cases.tsv` in the same commit, with the `agent_type` Claude Code sends, beside a row for the neighbouring decision that must not change (`allow Write REPO/scripts/redline-guard.sh` in an ordinary repository, next to the self-hosted `deny`)

Line 16 (R1-6's decline):

- A guard denial is a sentence a person can act on: which file or command, which rule, and for the self-hosted files, who changes them

---

## scripts/bash-conventions (applied lines)

Line 10 (Tasks 7, 9 and 10 change the `redline-setup.sh` header and its quote):

- The header comment is the documentation, in this order: what the script is, usage, environment variables, the output contract, the exit codes. `docs/scripts.md` quotes it verbatim and `docs/contract.md` carries the output contract, so a header change updates `docs/scripts.md` in the same commit (#14). [...]

Line 21 (R1-10; retrospective item 4):

- A rerun over a file the script wrote earlier changes only the values the script derives from its inputs (`config` updates `checkerStallMs` in place, keeping the file's formatting) and keeps every other value as the person's, the ones the person chose at setup included (`reviewer`), listing each that differs from the template under `differs` without changing it; `--force` is the full reset to the template (#12, R1-5). A value the script derives at a fresh setup and the person may then change is the person's from then on: nothing in the file says who wrote it, so the file is the record. A rerun keeps it, a flag sets it (`config --checker`), and when the kept value is not the one the inputs would give, the script says so in its JSON (`kept`) and in a stderr line, never by rewriting it: until #153 a rerun derived `checker` again and replaced a mode set by hand, in either direction

Line 28 (Tasks 8 and 10 edit Python inside single-quoted strings):

- Python a script carries in a bash single-quoted string (`PY_CHECKS='…'`) holds no apostrophe, a comment's included: an apostrophe ends the bash string, and what follows is read as shell. A pattern writes the character as `\x27` in a raw string, and a comment is reworded ("the order of the gate", never the possessive)

Line 31 (R1-3, R1-4; retrospective item 2):

- A list of paths read from git (`diff --name-only`, `ls-files`) is read with `-z` and a NUL-delimited read (`while IFS= read -r -d '' p`): without it git C-quotes a name holding a byte above 0x7f, a double quote, a backslash or a control character, and `core.quotePath=false` lifts only the first, [...]; `git status` is read as `--porcelain=v1 -z`, an entry its two status letters, a space and the path, with a rename's or a copy's source following as a field of its own, since without `-z` it also quotes a name holding a space and a `sed` on ` -> ` cuts a name that holds it; and the rule is applied to every read of a script at once, found by searching it for git's list commands and proven by running each with a real file of each kind of name: R3-4 applied it to `run drift` alone, and the next round found `run check`'s two reads (#137, R4-1)

Line 53 (the deferred drafts for R1-2, R1-3 and R1-4):

- A change to `scripts/checks-template.sh` below its header bumps its `# redline-template:` version line, which is how a set-up repository is told to rerun setup (`redline-setup.sh version` exits 1, the launch precheck warns); a fix left at the old version reaches only fresh setups (#50)

Line 64 (R1-11; retrospective item 5):

- A generator never cuts a command a person wrote at `&&`: the later part may need the shell state the earlier part set (`cd sub && pwd` as separate checks runs `pwd` in the repository root). A gate step becomes a check for each command the gate lists, each named by the person, and a command that itself holds `&&` stays whole. Where that leaves a real case as it was, the script says so in a stderr line and a field of its JSON (`joined`), a line and never a stop or a question, and the upgrade notes say how to get the other form (#142)

---

## testing/tests (applied lines)

Line 11 (Task 8's en dash):

- An invisible or non-ASCII character a test or a fixture needs is written as its escape (`\u2060` in JavaScript and JSON source), never as the character itself. A bash harness compares it through `jq -a`, since bash 3.2 has no `$'\u…'`. A tool call that is given `\u2060` writes the character, which no reader of the file can see, so check a new file with `grep` for the bytes before trusting a red run (#87, the gh harness's first red run).

Line 30 (every fix adds a case and a neighbour):

- A change that touches a tested surface adds a case in the same commit: a guard row, a loop check, a prefs case, a gate case or a setup case, and a row beside it for the neighbouring decision that must not change; a rule a spec states as a list of accepted and refused forms gets a case per form, each turning on one clause of the code and seen red under a mutation of that clause [...]; and a change that widens such a parse pins the form it still refuses beside the one it now accepts [...]

Line 36 (red before green; the pins that hold before):

- A bug fix lands red before green: the case that reproduces it is added first and seen to fail, then the fix. For the guard, the new rows alone go through `tests/guard-test.sh <file>` for the red run, which takes seconds, and the whole table for the green one (#54); a pin whose outcome already held before the change cannot be red before the build: it is written with the others, the spec says so, and it is seen red under a mutation of the clause it turns on (#99, a real 'Mitigate' answer, which the old inference already filed); and a red count a spec records is the harness's own summary line, read off the run: one that was not read is measured again from the commits, the task's committed test against the tree before it, and the record says so (the follow-up of #127)

Line 37 (the mutation run, made in place):

- [...] and a Redline round, whose roles may run no interpreter, makes the mutation in place instead: the line changed, the gate run, the line put back before the commit with `git diff` on the file printing nothing, so the mutation is the first edit the round makes to that file (PR #114 round 1, Task 7; #120, R2-1, R3-3); [...]

Line 43 (R1-1; retrospective item 1):

- The gate records its baseline time in `.claude/redline/checks.sh`'s header; a test that doubles it says why in its own header

---

## process/docs-gate (applied lines)

Line 5 (each task's Docs entry):

- Gate step 10 in `.claude/commands/agent-os/shape-spec.md`: for each file added or altered under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/`, and for each new config key, subcommand, allow rule or exit code, the plan names the README section, or the `docs/` file and section (and template, if any), and either the commit that updated it or "no reader-facing change" with the reason

Line 16 (Tasks 7, 9 and 10):

- A change to `docs/` is reader-facing by nature and needs no Docs entry of its own. `docs/scripts.md` quotes every script's header verbatim, so a change under `scripts/` that touches a header names `docs/scripts.md` in its entry and updates it in the same commit (#14)

Line 19 (R1-5's Known limits sentence is read for each way Redline loads):

- A sentence that tells the person what happens next is checked for each way a run reaches it: a fresh launch and a relaunch, an installed release and a checkout loaded in place, and an install older than the build that added the check. Where it does not hold, the sentence states the limit or points to the one place that does, and a class of such sentences is settled by a table of every one, each cell a run, before any is reworded: #137's launch warning said a run that switches installs stops at its next relaunch, which the docs' own section on older installs contradicted (R4-3)

---

## process/release (applied line)

Line 5 (the version stays at 0.6.0):

- Every PR bumps `version` in `.claude-plugin/plugin.json`, and the marketplace entry in `.claude-plugin/marketplace.json` and `REDLINE_VERSION` at the top of `workflows/redline-loop.js` carry the same string: minor when the change alters what a setup rerun writes (`scripts/checks-template.sh` below its header, a file under `templates/`, an allow entry, the unattended section's body), with the template markers it touches bumped in the same PR; major for a contract change a rerun cannot carry; patch otherwise. The gate's Version step says so, and the Redline reviewer reports a missing bump as a nit (`agents/redline-reviewer.md`, the Version bullet), except in a PR whose spec keeps the version on purpose, as #16 keeps `0.1.0` (#65, R1-1)

---

## process/standards-retrospective (applied lines)

Line 7:

- In a Redline run the shaper proposes the edits under `## Standards retrospective (proposed)` in `shape.md`, the standards approver approves the list, and the implementer applies it in one commit

Line 10:

- A clause appended to a standards line is read back in the whole line: it closes what it opens and replaces the citation it supersedes. Two round fixes of #112 appended to `testing/tests.md` and left an unclosed parenthesis and a doubled citation for the next round to find (#112, R4-2, R4-3)

Line 11:

- A standards sentence that states what the code does (the replay standard's resume clause) changes in the commit of the code it describes, as a doc does, so the standard is never behind the code between two commits of one spec; what the spec taught lands in the retrospective's own commit, as above (#117, decision 6); [...]

---

## prompts/attribution

- `Redline round N` review titles, the `redline:` commit prefix, the `Redline handoff` comment and `decided by: redline` are a tool's name and are allowed everywhere
- No `Co-Authored-By`, no "Generated with", no model or vendor name in a commit message, PR body, review, reply, issue, spec file or standard. The guard refuses a commit message that carries one (`ATTRIBUTION` in `scripts/redline-guard.sh`), after stripping path spellings such as `.claude/` and `CLAUDE.md`
- A repository's CLAUDE.md gets the paragraph from `templates/claude-md-git-sentence.md`, so a model reading its no-attribution rule does not take Redline's label for attribution
- This repository's own commits, issues and specs follow the same rule; the plugin manifest names its author, who is a person
- An agent prompt never says which model is running; a role is named by what it does (reviewer, shaper, checker)
