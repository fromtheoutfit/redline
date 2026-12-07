# Standards for PR #163 Review Round 2

Shaped by Redline in unattended mode. The following standards apply to this work. Each is copied as it reads at `76f70c4`, before this round's tasks and retrospective. For a long line, the part the round applies is kept and the rest marked `[...]`.

---

## scripts/bash-conventions (applied lines)

Line 10 (Task 3 changes the `redline-setup.sh` header and its quote):

- The header comment is the documentation, in this order: what the script is, usage, environment variables, the output contract, the exit codes. `docs/scripts.md` quotes it verbatim and `docs/contract.md` carries the output contract, so a header change updates `docs/scripts.md` in the same commit (#14). [...]

Line 21 (R2-3's sweep reads it as holding):

- A rerun over a file the script wrote earlier changes only the values the script derives from its inputs (`config` updates `checkerStallMs` in place, keeping the file's formatting) and keeps every other value as the person's, the ones the person chose at setup included (`reviewer`), listing each that differs from the template under `differs` without changing it; `--force` is the full reset to the template (#12, R1-5). A value the script derives at a fresh setup and the person may then change is the person's from then on: nothing in the file says who wrote it, so the file is the record. A rerun keeps it, a flag sets it (`config --checker`), and when the kept value is not the one the inputs would give, the script says so in its JSON (`kept`) and in a stderr line, never by rewriting it: until #153 a rerun derived `checker` again and replaced a mode set by hand, in either direction. An exit that sends the person to the full reset names what the reset would replace that a rerun keeps, and the flag that keeps it: `config` exited 1 on a file it could not update in place and offered `--force` alone, which writes the baseline's mode, until `kept` and the line named `--force --checker <mode>` there too (#163, R1-10)

Line 28 (Tasks 2 and 3 edit Python inside single-quoted strings):

- Python a script carries in a bash single-quoted string (`PY_CHECKS='…'`) holds no apostrophe, a comment's included: an apostrophe ends the bash string, and what follows is read as shell. A pattern writes the character as `\x27` in a raw string, and a comment is reworded ("the order of the gate", never the possessive)

Line 64 (R2-2; retrospective item 2):

- A generator never cuts a command a person wrote at `&&`: the later part may need the shell state the earlier part set (`cd sub && pwd` as separate checks runs `pwd` in the repository root). A gate step becomes a check for each command the gate lists, each named by the person, and a command that itself holds `&&` stays whole. Where that leaves a real case as it was, the script says so in a stderr line and a field of its JSON (`joined`), a line and never a stop or a question, and the upgrade notes say how to get the other form (#142). The line's advice is conditional, since the script cannot tell a command whose later part needs what the earlier part set from commands joined by hand: it says to list the parts on their own only if they are separate commands (#163, R1-11)

Line 65 (R2-1; retrospective item 1):

- A phrase that tells one item from a list asks whether a second item follows the first, never which separators it knows: #154's test knew a comma, a hyphen, `and` and `to`, and wrote "Step 8–9 stays as written" for an en dash, and the same for `through`, `or`, `&` and a second step after a description, until it asked for a whole number after the first (#163, R1-9)

---

## testing/tests (applied lines)

Line 11 (Task 2's loop keeps the en dash as its bytes):

- An invisible or non-ASCII character a test or a fixture needs is written as its escape (`\u2060` in JavaScript and JSON source), never as the character itself. A bash harness compares it through `jq -a`, since bash 3.2 has no `$'\u…'`. [...]

Line 30 (a case per form, each turning on one clause; Tasks 2 and 3):

- A change that touches a tested surface adds a case in the same commit: a guard row, a loop check, a prefs case, a gate case or a setup case, and a row beside it for the neighbouring decision that must not change; a rule a spec states as a list of accepted and refused forms gets a case per form, each turning on one clause of the code and seen red under a mutation of that clause: [...]

Line 31 (Task 3's cases find their line by the check's name):

- A case compares the clause it is about: one that proves a part of a line (which installs are labelled) and compares the whole line pins every other clause too, and a later fix to one of those has to edit it. Round 3's case for R3-6 pinned the warning's tail, the sentence R4-3 corrected, and was the one round case the next round edited (#137)

Line 36 (red before green; the two neighbours seen red under M2 and M3; counts read off the run):

- A bug fix lands red before green: the case that reproduces it is added first and seen to fail, then the fix. [...] a pin whose outcome already held before the change cannot be red before the build: it is written with the others, the spec says so, and it is seen red under a mutation of the clause it turns on (#99, a real 'Mitigate' answer, which the old inference already filed); and a red count a spec records is the harness's own summary line, read off the run: one that was not read is measured again from the commits, the task's committed test against the tree before it, and the record says so (the follow-up of #127)

Line 40 (Task 3's fixture is a `jq` copy in the temp directory):

- The tests write only under the temp directory and `~/.cache/redline/`, never into the checkout; a fixture copy is changed with `sed ... > <copy>` (or `awk`) in the temp directory, never `sed -i`, whose argument differs between BSD and GNU sed (#12, R1-9); [...]

---

## process/docs-gate (applied lines)

Line 5 (each task's Docs entry):

- Gate step 10 in `.claude/commands/agent-os/shape-spec.md`: for each file added or altered under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/`, and for each new config key, subcommand, allow rule or exit code, the plan names the README section, or the `docs/` file and section (and template, if any), and either the commit that updated it or "no reader-facing change" with the reason

Line 16 (Task 3 names `docs/scripts.md`):

- A change to `docs/` is reader-facing by nature and needs no Docs entry of its own. `docs/scripts.md` quotes every script's header verbatim, so a change under `scripts/` that touches a header names `docs/scripts.md` in its entry and updates it in the same commit (#14)

Line 23 (R2-3's sweep; retrospective item 3 adds a line after it):

- A list a reader meets in more than one place (the whole lines that tell a post with no marker: README Known limits, `docs/running.md` and `scripts/bash-conventions.md`) is checked item by item against the code that decides it whenever any copy is written, not only when the code changes: [...]

---

## process/release (applied line)

Line 5 (the version stays):

- Every PR bumps `version` in `.claude-plugin/plugin.json`, and the marketplace entry in `.claude-plugin/marketplace.json` and `REDLINE_VERSION` at the top of `workflows/redline-loop.js` carry the same string: minor when the change alters what a setup rerun writes (`scripts/checks-template.sh` below its header, a file under `templates/`, an allow entry, the unattended section's body), with the template markers it touches bumped in the same PR; major for a contract change a rerun cannot carry; patch otherwise. [...]

---

## process/standards-retrospective (applied lines)

Line 7 (proposed in `shape.md`, approved, applied in one commit):

- In a Redline run the shaper proposes the edits under `## Standards retrospective (proposed)` in `shape.md`, the standards approver approves the list, and the implementer applies it in one commit

Line 10 (each appended clause read back whole):

- A clause appended to a standards line is read back in the whole line: it closes what it opens and replaces the citation it supersedes. [...]

Line 11 (a standards sentence that states what the code does changes in the code's commit; none here is contradicted, so every edit is the retrospective's):

- A standards sentence that states what the code does (the replay standard's resume clause) changes in the commit of the code it describes, as a doc does, so the standard is never behind the code between two commits of one spec; what the spec taught lands in the retrospective's own commit, as above (#117, decision 6); [...]

---

## prompts/attribution

- No `Co-Authored-By`, no "Generated with", no model or vendor name in a commit message, PR body, review, reply, issue, spec file or standard. The guard refuses a commit message that carries one (`ATTRIBUTION` in `scripts/redline-guard.sh`), after stripping path spellings such as `.claude/` and `CLAUDE.md`
- `Redline round N` review titles, the `redline:` commit prefix, the `Redline handoff` comment and `decided by: redline` are a tool's name and are allowed everywhere
