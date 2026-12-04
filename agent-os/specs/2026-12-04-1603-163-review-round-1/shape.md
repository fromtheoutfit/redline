# PR #163 review round 1: the gate text, the config header and its exit, a prose range, the `&&` line, and four gaps in the template and the guard left to a person — Shaping Notes

Shaped by Redline in unattended mode, for review round 1 of PR #163 (issue #140; the pull request also closes #153, #154, #150 and #66), from the round's eleven findings (`redline/round-1-review.json`, `redline/round-1-findings.json`). Line numbers are at `ac67db0`, the head of the branch.

## Scope

The round's eleven findings, nothing more.

- **R1-1** (nit): the Verification Gate's continuation line (`.claude/commands/agent-os/shape-spec.md` 272) says the baseline is "almost all of it the guard table"; the header it points to now says the guard table and the setup test are most of it.
- **R1-2** (correctness, low): `run_check`'s new name rule (`scripts/checks-template.sh` 196) still lets two checks of a hand-written `checks.sh` share one output file.
- **R1-3** (correctness, low): `tree_state` (288) drops a staged rename's source, so `uncommitted` hides the deletion of a file moved into `agent-os/specs/`.
- **R1-4** (correctness, medium): `git diff -z --name-only` (401) runs with git's rename detection, so a commit that moves a file onto an allowed path hides the source's deletion from `unexpected_files`.
- **R1-5** (correctness, medium): the #66 protection (`scripts/redline-guard.sh` 264) reads the working tree's manifest, which the implementer may rewrite.
- **R1-6** (nit): under a cached release the refusal calls the checkout's copy "the guard that vets this run".
- **R1-7** (correctness, low): the three reason checks still disagree on a carriage return followed by U+FEFF or U+0085.
- **R1-8** (nit): the `config` header says a file with no `checker` gets the baseline's mode; it exits 1.
- **R1-9** (nit): `prose_phrase` writes an en-dash range, `through`, `or`, `&` and a later step after a description as singular.
- **R1-10** (correctness, low): the exit that offers `--force` reports `kept: {}` and does not say that `--force` alone resets the kept checker.
- **R1-11** (nit): the `&&` line tells the person to split commands that may have to stay joined.

Five are fixed (R1-1, R1-8, R1-9, R1-10, R1-11), four deferred with a mitigation each (R1-2, R1-3, R1-4, R1-5), two declined (R1-6, R1-7). No finding is put to the person.

## Unattended answers

Every question Steps 1 to 5 would put to a person, answered from the findings and the code, with the evidence opened for each.

1. **What is being built?** Five fixes inside the pull request's own files, and four mitigations (three Known limits lines, and one guard-cases row with a Known limits sentence) for findings whose fix a person makes after the run. Evidence: the findings JSON in the invoking prompt and `redline/round-1-findings.json`. No finding carries `sameClassAs`, `knownAs`, `carriedFrom` or an ask rule, and the invoking prompt lists no repository ask rule (`.claude/redline.json` holds no `askRules`).
2. **Visuals?** None.
3. **Reference implementations?** The code each finding names, its callers and its tests (`references.md`).
   - The reviewer's reproductions for this round are `/tmp/redlinerepro/reviewer-r1-guard-cases.tsv` (16:17 today), `/tmp/redlinerepro/reviewer-r1-trim.jq` (16:19) and the two trees under `/tmp/redlinerepro/renames/` (16:24). I ran the jq program (jq 1.8.2): `"x\r"` + U+FEFF cleans to itself and holds a carriage return; `"x\r"` + U+0085 cleans to `"x"`. I ran `git diff --no-index -z --name-only` on the two trees: the destination alone; with `--no-renames`, the destination and the deleted side.
   - `/tmp/redlinerepro/reviewer-r1-ReproTest.php` is dated 2026-12-03 19:56, another run's file, unrelated.
   - I wrote no scratch test. This repository has no Pest, and the shaper may not run the harnesses: the guard refuses `tests/guard-test.sh` ("'tests/guard-test.sh' is not on the shaper's allowlist"), and `scripts/redline-setup.sh` and `python3` are outside the shaper's groups. So every behaviour below is read from the code and the cases that pin it, and the plan's red runs are its measurements.
4. **Product context?** `agent-os/product/mission.md` line 15: the shaper "fixes what a careful author would fix without asking, defers what is worth doing outside this pull request, declines what is not worth doing with a reason a teammate can read". Line 17, "Honest about its reach": each deferral ships a Known limits line, so the README does not claim more than the code does.
5. **Standards?** These apply (`standards.md`): `scripts/guard` (lines 9, 13, 16), `scripts/bash-conventions` (lines 10, 21, 28, 31, 53, 64), `testing/tests` (lines 11, 30, 36, 37, 43), `process/docs-gate` (lines 5, 16, 19), `process/release` (line 5), `process/standards-retrospective` (lines 7, 10, 11), `prompts/attribution`.
6. **R1-2, R1-3, R1-4 and R1-5: may a run fix them?** No. Point 11 of this repository's unattended section (`.claude/commands/agent-os/shape-spec.md` line 92): "a finding whose fix is in either file is `defer`, never `fix` ... Its mitigation ... changes only a file the run may write: a `tests/guard-cases.tsv` row pinning today's decision under a comment naming the finding, or, when no row can show it, a line under Known limits in `README.md`", and "So is a finding whose fix touches `scripts/checks-template.sh` below its header ... It is `defer`, mitigated by a line under Known limits in `README.md` naming the finding; its entry under `## Deferred` records the intended lines". `agent-os/standards/scripts/guard.md` line 9 says the same. All four fixes are below the template's header or in the guard.
7. **R1-10: what does `--force` do to the checker?** The code's docblock answers it: `scripts/redline-setup.sh` line 82, "--force rewrites the whole file from the template, the checker included", and `skills/setup/SKILL.md` line 109, "`--force` rewrites the whole file from the template and drops every hand-set value ... use it only when the person asks for that reset". So the finding's reading (b), `--force` keeping a valid mode, would undo a documented choice and is not taken. The pull request's spec settles the rest, answer 7 (its `shape.md` line 44): "**#153: the file is the record.** A rerun never changes `checker`; a fresh setup derives it; `config --checker full|git-only` sets it". The skill's rerun reaches `--force` on its own, from exit 1 ("On exit 1, a derived key could not be updated in place: show the stderr line and `differs`, and offer `--force`"), and that exit reports `kept: {}` whatever the file holds (line 902), so the rerun the skill drives changes the mode with nothing said. That disagreement with answer 7 is the finding to fix (R1-10, below), not a question.
8. **R1-7: did the pull request's spec decide the point?** Yes, by the person. Answer 6 (its `shape.md` line 43): "**Empty reason: declined, not deferred.** ... trimming stays each language's own. The two rows that disagree and the split one-line case are declined: each fails closed, each needs a hand-written reason made of invisible characters, and one list written out in three languages is a standing cost larger than the fault." Its table (lines 83-87) lists "a newline followed by U+FEFF": workflow "trimmed away, accepted", guard "kept, refused". A carriage return followed by U+FEFF is that row's twin, with the same cause and the same three reasons.
9. **R1-6: did the pull request's spec decide the wording?** It put it to the person and left it to them. Its `plan.md` line 204, in the guard edit handed over to paste: "The deny reason still reads \"the guard that vets this run\"; in a cached-release run it is the checkout's copy. Reword it when you paste if you want; the rows pin only the words below." The edit landed as written (`6154d2c`; `scripts/redline-guard.sh` 464, 468, 511).
10. **R1-1: does rewording line 272 need a restamp?** No. `scripts/redline-gate.sh` lines 26-28: "The hash covers every backticked span and every fenced block in the section ... Prose outside backticks never changes it." The sentence that changes holds no backtick; the line's one backticked item stays.
11. **R1-9: is the singular a regression?** Yes, for some forms. On `main` (`git show b3b6111:scripts/redline-setup.sh`, line 444) `prose_phrase` was plural for anything but bare digits (`re.fullmatch(r"\d+", p)`), so "8–9", "8 through 9", "8 or 9", "8 & 9" and "4, the standards retrospective, and 5" were plural, as they should be; as built they are singular.
12. **Has any of this been raised before?** `redline-gh.sh issues-search` for `rename`, `manifest`, `plugin.json`, `check name`, `force checker`, `prose steps`, `uncommitted` and `guard table baseline` finds no open issue covering a finding. #154 (prose steps) and #66 (the manifest) are issues this pull request closes, R1-9's and R1-5's sources. `redline-gh.sh pr-comments 163` holds this round's review alone. This is round 1, so no earlier round folder of #163 exists, and the pull request's own spec (`agent-os/specs/2026-12-04-1016-140-setup-batch-checks-template-v4/`) dispositions R1-6 and R1-7 (answers 9 and 8 here) and none of the other nine.
13. **What may no role here do?** No role writes `scripts/redline-guard.sh`, `hooks/hooks.json`, `.claude/redline/checks.json` or `.claude/redline/checks.sh`, or regenerates `checks.sh` (point 11). The implementer runs the harnesses only through `.claude/redline/checks.sh` (the #157 round 1 build, its deviation 1). So a guard-cases row that pins today's decision cannot be seen red: no role may mutate the guard.
14. **Version?** It stays `0.6.0` (`.claude-plugin/plugin.json` line 4, `REDLINE_VERSION` in `workflows/redline-loop.js` line 24): the pull request bumped it once. No template body, allow entry or unattended-section body changes this round. R1-9 changes how a fill-in phrase reads, as the pull request's own #154 change did under the same bump.

Decided by: redline

## Decisions

### R1-1: the gate text points at the header without saying what takes the time (fix)

**Confirmed by reading.** `.claude/commands/agent-os/shape-spec.md` 272: "The script's header records the baseline time, almost all of it the guard table." The header it points to, `.claude/redline/checks.sh` 32: "Baseline on 2026-12-04: 169 seconds, the guard table and the setup test are most of it, about 50 s each, then the GitHub wrapper test at about 30 s; shellcheck takes about 4 s." The note comes from `.claude/redline/checks.json` 12.

**Proportionality.** A nit: the sentence a contributor reads misstates where the gate's time goes. Cost: one clause of prose, no restamp (answer 10).

**Instance or class: one-place.** The cause is the gate text restating the header's note, a second copy that drifts whenever a check grows. It drifted once before: #7, R1-3 replaced "About 20 seconds on 2026-10-21, almost all of it the guard table" with this pointer and kept the clause. Rewording it to name the header as the place for both the time and its breakdown closes the cause for every later baseline. A search of the repository for `guard table` and `baseline time` found no other restatement: `docs/guard.md` 174 is a dated measurement ("took 78 seconds on 2026-10-26"), `CONTRIBUTING.md` 15 names the steps and no time, and the three fixtures that carry the old sentence (`tests/setup-fixtures/shape-spec-bare.md`, `tests/gate-fixtures/plugin-shape.md`, `tests/gate-fixtures/two-gates-shape.md`) are frozen gate shapes whose prose no case reads.

**The change.** The sentence becomes "The script's header records the baseline time and what takes most of it."

Decided by: redline

### R1-2: two checks of a hand-written `checks.sh` that share a name (defer, Known limits line now)

**Confirmed by reading.** `run_check` keeps each check's streams in `$work/<name>.out.raw` and `.err.raw`, then `.out` and `.err` (`scripts/checks-template.sh` 199-204); `emit_checks` reads `$work/<name>.out` only after every check has run (222-263, called at 475). The name rule (196) admits `tests` twice, and `Tests` beside `tests`, which name one file on the case-insensitive volume macOS gives `${TMPDIR:-/tmp}`. A reader the finding does not name widens it: the workflow reads which checks failed at baseline by name (`workflows/redline-loop.js` 3276-3278, `preExisting = failing.filter((name) => baselineFailing.includes(name))`), so with two checks of one name a new failure in either is excused when the other failed at baseline, the masking #142 removed for joined steps. Only a hand-written `checks.sh` can hold such a pair: the generator refuses a repeated name (`scripts/redline-setup.sh` 1066-1069) and any capital (`[a-z][a-z0-9-]*`). The template's header names a hand copy as the fallback (lines 6-10), so the path is a documented one. The sharing predates the pull request: v3 ran any name unchecked.

**Proportionality.** Likelihood low: a hand copy with a `run_check` line duplicated and left with its name, or a case twin. Impact: a failing check shown with another's output, and a new failure excused for the run. Cost of the fix: a few template lines below the header, setup cases, a regeneration of `checks.sh` and a restamp, which no role may make (answer 6). Worth doing, not in this run: `defer`, with the Known limits line point 11 asks for.

**Mitigation (Task 3).** A new Known limits bullet for this round's template gaps, with R1-2's item.

**Intended lines** (point 11), in `run_check` after the name rule:

```bash
    jq -s -e --arg n "$name" 'any(.[]; (.name | ascii_downcase) == ($n | ascii_downcase))' "$checks_ran" >/dev/null \
        && { echo "checks.sh: check name '$name' is already used in this run, in some case; each check needs a name of its own" >&2; exit 2; }  # one name a check
```

Decided by: redline

### R1-3: `uncommitted` names a staged rename by its destination alone (defer, Known limits line now)

**Confirmed by reading.** `tree_state` (`scripts/checks-template.sh` 283-293) reads `git status --porcelain=v1 -z` and, for an `R` or `C` entry, reads the next field, the source, and drops it (288). The `uncommitted` list (426) then drops every path under `agent-os/specs/`. A staged, uncommitted `git mv docs/keep.md agent-os/specs/x/keep.md` therefore lists nothing, and R1-4's rename detection keeps the source out of `unexpected_files` too, so the git block exits 0 on a tree the push does not carry. `tests/setup-test.sh` 790 pins "a staged rename is listed by its destination alone, whatever its source is called". v3 dropped the source as well, for any name whose third character is not a space (Table B, row B4, of the pull request's spec).

**Proportionality.** Likelihood low: an agent has to stage a move from elsewhere into `agent-os/specs/` and leave it uncommitted. Impact: a deletion outside the spec folders that the round's checks ran without and the push leaves behind. Cost: one more `printf` in `tree_state`, a changed setup case and a new one, a regeneration and a restamp, which no role may make. Worth doing, in the same change as R1-4: `defer`.

**Mitigation (Task 4).** An item under R1-2's bullet.

**Intended lines** (point 11), in `tree_state`, replacing line 288:

```bash
            case "${entry:0:2}" in
                *R*) IFS= read -r -d '' entry || true; [[ -e "$entry" ]] || printf 'deleted %s\0' "$entry" ;;  # a rename's source left its path
                *C*) IFS= read -r -d '' entry || true ;;  # a copy's source is unchanged
            esac
```

Decided by: redline

### R1-4: the changed-files list names a rename by its destination alone (defer, Known limits line now)

**Confirmed by measurement.** On the reviewer's two trees, `git diff --no-index -z --name-only /tmp/redlinerepro/renames/a /tmp/redlinerepro/renames/b` printed `/tmp/redlinerepro/renames/b/agent-os/specs/x/keep.md` alone; with `--no-renames` it printed that and the deleted side. The gate's line (`scripts/checks-template.sh` 401, `git diff -z --name-only "$start_sha"`) has git's default rename detection, which `diff.renames` would turn off, and this repository does not set it. So a commit that moves a file from outside the allowed list onto an allowed path (under `agent-os/specs/` or `agent-os/standards/`, under a plan path ending in `/`, or onto an allowed name) takes it from its old path with no entry under `unexpected_files`. The pull request touched the line only to add `-z`; v3's line behaved the same.

**Proportionality.** Likelihood: low for an honest round, but the list is the one check that holds the implementer to the plan, and a move into the spec folder is all it takes. Impact: an off-plan deletion passes the gate. Cost: one flag and setup cases below the header, a regeneration and a restamp, which no role may make. Worth doing, not in this run: `defer`.

**Mitigation (Task 5).** An item under R1-2's bullet.

**Intended line** (point 11), replacing line 401:

```bash
        git diff -z --name-only --no-renames "$start_sha"
```

Decided by: redline

### R1-5: the manifest test reads a file the implementer may rewrite (defer, guard row and Known limits sentence now)

**Confirmed by reading.** `names_redline` (`scripts/redline-guard.sh` 249-258) opens the working tree's `.claude-plugin/plugin.json` on every call, and line 264 adds the guard and the hook to `PROTECTED_FILES` only while it names `redline`. The manifest is protected by nothing: `PROTECTED_DIRS` and `PROTECTED_FILES` (237-239) hold no `.claude-plugin/` entry, the implementer writes `TMP REPO` (the table, line 124), and `tests/guard-cases.tsv` 579 pins its Edit of `.claude-plugin/plugin.json` as allowed. So the implementer can write another name into the manifest, or remove it, and in its next call edit either file, which the `# @cwd MANIFESTOTHER` rows (744-745) pin as allowed. One command doing both is refused, since the guard reads the manifest once, before the command runs. Loaded in place, `SELF_HOSTED` protects both files whatever the manifest says. Before 0.6.0 a cached release refused neither file, so nothing is lost; but the sentence the pull request writes (README Known limits, `CLAUDE.md`, point 11, `docs/guard.md`), that from 0.6.0 the guard refuses the two files to every role, holds only while no role rewrites the manifest. I could not run the reviewer's rows (answer 3); the decision is read off `writable()` and the table.

**Proportionality.** Likelihood low: a role has to rewrite the manifest's name off-plan, and every pull request bumps the manifest's version, so the checker's allowed list does not flag the file. Impact: the guard's own protection lifted by the run it vets, under a cached release. Cost: a guard change with a fixture and rows, which a person makes (answer 6). `defer`. It is not a call for the person: the deferral is point 11's, and which of the two full fixes to make is the person's when they make the change, so the drafted issue lays both out and recommends one.

**Mitigation (Task 6).** A `tests/guard-cases.tsv` row under `# @cwd MANIFEST`, pinning today's decision that the implementer may write the manifest, under a comment naming R1-5; and one sentence in the README's Known limits bullet that states the protection, so it says how far the protection reaches. The row holds before the change and cannot be seen red under a mutation, since no role may edit the guard (answer 13).

**Intended change** (point 11): `names_redline` also reads the default branch's manifest, `git show origin/HEAD:.claude-plugin/plugin.json` (then `origin/main`), and the guard and the hook are protected when either copy names `redline`.

Decided by: redline

### R1-6: the refusal's wording under a cached release (decline)

**Confirmed by reading.** Lines 464 and 468 (and 511) build "'<path>' is the guard that vets this run (<pattern>); a person changes it, never a Redline role" for either self-hosted file, whether the protection came from `SELF_HOSTED` or from the manifest.

**Declined.** Answer 9: the pull request's spec handed this wording to the person who pasted the guard edit and left the rewording to them, and the edit was pasted as written. The part of the refusal a role acts on, that a person changes the file and no Redline role does, holds in every load mode, and `agent-os/standards/scripts/guard.md` line 16 asks a denial to say which file, which rule and who changes it, which this one does.

Decided by: redline

### R1-7: a carriage return followed by U+FEFF or U+0085 (decline)

**Confirmed by measurement and reading.** The reviewer's jq program, run here: setup's `clean` keeps `"x\r"` + U+FEFF whole and finds a carriage return, and cleans `"x\r"` + U+0085 to `"x"`. The guard's `reason.strip()` (`scripts/redline-guard.sh` 349) keeps U+FEFF and strips U+0085; the workflow's `trim()` (`workflows/redline-loop.js` 192) strips U+FEFF and keeps U+0085.

**Declined.** Answer 8: the pull request's spec declined this cause by the person's answer 6, and the carriage-return rows are the twin of its "a newline followed by U+FEFF" row, with the same cause and its three reasons: each place fails closed (a run whose launch passes has every write refused by the guard, naming the rule; one the launch refuses never starts), each needs a hand-written reason made of invisible characters, and one whitespace list kept in three languages costs more than the fault.

Decided by: redline

### R1-8: the `config` header on a file with no `checker` (fix)

**Confirmed by reading.** With no `checker` key, `have_checker` is empty, so `checker` is the derived mode (`scripts/redline-setup.sh` 846-855); the in-place `sed` (896-897) cannot add a key, so the comparison (898-899) fails and `config` exits 1 with "cannot be updated in place; pass --force". `tests/setup-test.sh` 264-266 (C4) pins exit 1 and the file untouched. A `checker` that holds another string is replaced in place by the derived mode, which no case pins. The header (80-81) says "A file whose checker is neither mode, or absent, gets the baseline's"; `docs/scripts.md` 549-550 quotes it verbatim.

**Proportionality.** A nit: the header promises a write the code refuses. Cost: one sentence in the header and its copy, and one case pinning the half that holds.

**Instance or class: one-place.** The header is the one statement of what happens to a file with no `checker`; `docs/scripts.md` quotes it and follows it in the same commit (`process/docs-gate.md` line 16). A search for `or absent` and `neither mode` across `README.md`, `docs/`, `skills/`, `scripts/` and `agent-os/standards/` finds only those two.

**The change.** "A file whose checker holds neither mode gets the baseline's. Exits 1 when checker or checkerStallMs cannot be updated in place, a file with no checker included, since the update in place never adds a key." A setup case pins the first half (a `checker` of `sometimes` becomes `full` in place at 29 s); C4 already pins the second. The new case holds before the change and is seen red under mutation M3 (`plan.md`).

Decided by: redline

### R1-9: a prose range is plural whatever joins its two numbers (fix)

**Confirmed by reading.** `prose_phrase` (`scripts/redline-setup.sh` 462-464) is singular unless the first number is followed by a comma, a hyphen, `and` or `to` and then a digit:

| `--prose-steps` | `main` | As built | Planned |
|---|---|---|---|
| `4` | Step | Step | Step |
| `4, the standards retrospective,` | Steps (#154) | Step | Step |
| `4 and the spec folder check` | Steps | Step | Step |
| `8 and 9`, `8-9`, `8 to 9`, `8, 9 and 10` | Steps | Steps | Steps |
| `8–9` (en dash), `8 through 9`, `8 or 9`, `8 & 9` | Steps | **Step** | Steps |
| `4, the standards retrospective, and 5` | Steps | **Step** | Steps |
| `4, the v2 check` | Steps | Step | Step |

**Proportionality.** A nit with a regression in it: for an en-dash range the pull request turns a correct sentence into a wrong one (answer 11). Cost: one line of Python and its comment, and setup cases.

**Instance or class: one-place.** `prose_phrase` is the one place the sentence's number is chosen; `apply` and the fresh insert both call it, and `read_fillins` reads either form back (`\bSteps? (.+?) stays? as written`). The cause is a list of separators where the question is whether a second number follows, so the fix asks that: plural when a whole number (`\b\d+\b`) follows the first, whatever joins them, and a digit inside a word (`v2`) is not one. That closes every separator, the four named and any other, at once.

**The change.** In the plan (Task 8). The Python sits in a bash single-quoted string (`PY_UNATTENDED`), so the comment holds no apostrophe (`scripts/bash-conventions.md` line 28). The en dash in a case is written as its UTF-8 bytes in `$'…'`, as the setup test writes `é` (`testing/tests.md` line 11). The singular neighbour holds before the change and is seen red under mutation M1.

Decided by: redline

### R1-10: the exit that offers `--force` names the mode the file keeps (fix)

**Confirmed by reading.** In `cmd_config` (`scripts/redline-setup.sh` 846-855) the keep test runs only without `--force`; under `--force` the file gets the derived mode. When the in-place update fails, the exit-1 JSON hard-codes `kept: {}` (902), and its `differs` is computed against a config that already holds the kept mode (885), so neither names the checker; the line says only "pass --force to rewrite it from the template" (903). The skill offers `--force` on that exit (`skills/setup/SKILL.md` 109). So a file in a layout the update does not match (compact JSON, a hand-reformatted file), holding the mode the baseline would not give, is offered `--force` and has its mode replaced, with nothing said until the `--force` call's own `differs`. Both `kept: {}` lines are the pull request's own (`git diff b3b6111 ac67db0 -- scripts/redline-setup.sh`).

**Answered from the evidence (answer 7).** `--force` alone stays the documented full reset; what changes is that the exit which sends the skill to it says what it would replace and names `--force --checker <mode>`, which rewrites the file and keeps the mode (`--checker` already overrides the derived mode under `--force`: `checker="${chosen:-$derived}"`, 849), so the skill's rerun keeps the file as the record, as answer 7 has it.

**Proportionality.** Likelihood low: a hand-formatted `redline.json` and a baseline that moved, or a mode set against the baseline. Impact: the case #153 was filed for, a `full` silently becoming `git-only`, so rounds rest on the implementer's own run. Cost: the computed `kept` in one JSON line, one more branch of one stderr line, the header sentence and its copy, a sentence in the skill and one in `docs/setup.md`, and six setup cases, all in files the pull request changed. In proportion.

**Instance or class: one-place.** The cause is the exit-1 branch of `cmd_config` dropping the `kept` the lines above it computed: it is the one path where `config` itself sends a rerun to `--force`. The other outputs that carry `kept` hold: with no root there is no file to keep from (875); under `--force` nothing is kept and `differs` names the checker's old and new value; a normal rerun reports the computed value (934-937).

**Pins.** Two red first (`kept` names the mode; the line names `--force --checker`), and four that hold before: the file untouched, `--force --checker full` keeping `full`, and C4 (no `checker`) keeping nothing apart and naming `--force` alone. The last is seen red under mutation M2.

Decided by: redline

### R1-11: the `&&` line's advice is conditional (fix)

**Confirmed by reading.** `joined` (`scripts/redline-setup.sh` 1081) holds every check whose command contains `&&`, and the line (1083) ends "For one check per command, list each command on its own in gate step N and rerun /redline:setup". For `cd frontend && npm test`, which the skill (line 37) and the pull request say must stay one check, that advice makes `npm test` run in the repository root; and the line fires for `&&` inside a quoted argument too. The pull request's own rule is that a script never cuts a command at `&&` because it cannot tell the cases apart (its answer 1; `scripts/bash-conventions.md` line 64), so the advice has to be conditional where the code is.

**Proportionality.** A nit: advice that, followed for the case the skill names, breaks the check. Cost: one line's words, its comment, and the copies of the advice.

**Instance or class: sweep.** The cause is the advice kept in several places. Each copy was measured by a search of the repository for its words (`For one check per command`, `list each command on its own`, `on its own in gate step`, `one check per command`, `holds &&`):

#### Sweep for R1-11: every copy of the `&&` advice

| Member | Where | Measured | Found |
|---|---|---|---|
| the stderr line | `scripts/redline-setup.sh` 1083, and its comment 1079-1080 | prescribes the split | fixed |
| the `checks` entry of the header | `scripts/redline-setup.sh` 104-108 | "how to get one check per command (list each on its own in the gate step, rerun setup)" | fixed |
| the header's copy | `docs/scripts.md` 574-577 | verbatim | fixed |
| the v4 upgrade section | `docs/upgrading.md` 125 (the line, quoted) and 128 ("To get one check per command, do what the line says") | prescribes the split | fixed |
| step 3 of setup | `docs/setup.md` 51 ("To get one check per command, list each command on its own") | prescribes the split | fixed |
| step 3.3 of the skill | `skills/setup/SKILL.md` 37 ("the person gets one check per command by listing each command on its own") | prescribes the split | fixed |
| step 5 of the skill | `skills/setup/SKILL.md` 63 | quotes the line's opening and says to say it as it is | holds |
| the skill's rerun | `skills/setup/SKILL.md` 73 | "say each `joined` line it prints as it is" | holds |
| the standard | `agent-os/standards/scripts/bash-conventions.md` 64 | "the upgrade notes say how to get the other form" | holds (the retrospective proposes a clause) |

`tests/setup-test.sh` 854 pins the line byte for byte and follows it; the pull request's spec folder is history and is not changed.

**The change.** The line ends "If its parts are separate commands, not one whose later part needs what the earlier part set (cd frontend && npm test), list each on its own in gate step N and rerun /redline:setup for one check per command"; each copy says the same in its own words (`plan.md`, Task 10).

Decided by: redline

### Standards retrospective

Proposed, not applied: the list is under "Standards retrospective (proposed)" below. The standards approver approves it and the implementer applies it in its own commit.

Decided by: redline

### As built: the red runs' failing names

The plan asks As built to list each red run's failing names. The gate keeps each check's last 200 lines, and the setup harness prints its `FAIL` lines before them, so no run showed a name, and the implementer may run the harness only through the gate. The record keeps the counts, each equal to the plan's expected count, and names the failing cases from what each change can reach (`plan.md`, As built). No test or code changed for it.

Decided by: redline

## Declined

- **R1-6.** The pull request's spec handed this wording to the person who pasted the guard edit and left the rewording to them (its plan.md, Task 3: "Reword it when you paste if you want"), the edit was pasted as written, and the part of the refusal a role acts on, that a person changes the file, holds in every load mode.
- **R1-7.** The pull request's spec declined this cause by the person's answer 6 (each check trims with its own language's whitespace, each fails closed, each needs a hand-written reason made of invisible characters, and one list kept in three languages costs more than the fault), and a carriage return before U+FEFF or U+0085 is the twin of its "a newline followed by U+FEFF" row, with the same three reasons.

## Deferred

Each draft stands on its own; Redline adds the file and line, the pull request and the finding id when it files it.

### R1-2: Refuse a second check with the same name, case folded, in checks.sh's run_check

- **Mitigation:** a Known limits item in `README.md` (Task 3).
- **What was found.** `checks.sh` keeps each check's output in files named after the check (`<name>.out` and `<name>.err` in its work directory) and writes every check's JSON only after the last one has run. A generated `checks.sh` never has two checks of one name: `redline-setup.sh checks` refuses a repeated name and any capital letter. A `checks.sh` written by hand, the template's documented fallback, can: a `run_check` line copied and left with its name, or two names that differ only in case (`Tests`, `tests`) on the case-insensitive volume macOS uses for the temp directory. The later check then overwrites the earlier one's files, so a failing check is reported with the other's output; its exit code stays right. And the workflow reads which checks failed at the run's baseline by name, so a new failure in one of the pair is excused as pre-existing when the other failed at baseline. The name rule `run_check` gained in 0.6.0 (letters, digits, an underscore or a hyphen) does not cover either case.
- **Why it is not fixed here.** The fix is in `scripts/checks-template.sh` below its header, which no Redline run may change in this repository: the setup test regenerates this checkout's `checks.sh` and compares it with the committed file, so a person makes the change, regenerates and restamps. The gap predates the pull request that found it.
- **Proposed fix.** In `run_check`, after the name rule, refuse a name an earlier check of the same run already used, compared case-folded, with exit 2 and one line, as the name rule does: `jq -s -e --arg n "$name" 'any(.[]; (.name | ascii_downcase) == ($n | ascii_downcase))' "$checks_ran"`. Pin it in `tests/setup-test.sh` with a hand-written `checks.sh` holding `run_check tests` twice and one holding `Tests` and `tests`, each exiting 2, beside a neighbour with two distinct names that runs, and pin the line again against a copy of the template without it. Bump the template's version line, regenerate this checkout's `checks.sh` and restamp.

### R1-3: List a staged rename's source under checks.sh's uncommitted

- **Mitigation:** a Known limits item in `README.md` (Task 4).
- **What was found.** The gate's git block lists work left uncommitted outside `agent-os/specs/` under `git.uncommitted`, from `tree_state` in `scripts/checks-template.sh`. It reads `git status --porcelain=v1 -z` and, for a rename or a copy, reads the source field and drops it, so a staged rename shows up as its destination alone. A staged, uncommitted `git mv docs/keep.md agent-os/specs/x/keep.md` therefore lists nothing: the destination is under `agent-os/specs/`, which the list leaves out by design, and the deletion of `docs/keep.md` is not listed at all. The git block exits 0 though the checks ran on a tree the push does not carry. `tests/setup-test.sh` pins the destination-only reading ("a staged rename is listed by its destination alone, whatever its source is called"). Before template v4 the source was dropped too, for any name whose third character is not a space.
- **Why it is not fixed here.** The fix is in `scripts/checks-template.sh` below its header, which no Redline run may change in this repository; a person makes it, regenerates `checks.sh` and restamps.
- **Proposed fix.** In `tree_state`, for an `R` entry print `deleted <source>` when the source no longer exists, and keep dropping a `C` entry's source, which a copy leaves unchanged. Change the setup case that pins the destination alone to expect both paths, and add a case that stages a rename from outside `agent-os/specs/` into it and expects the source under `uncommitted`, pinned again against a copy of the template without the line. Make it in the same change as reading the changed-files list with `--no-renames`, which closes the committed form of the same move. Bump the template's version line, regenerate and restamp.

### R1-4: Read the gate's changed files with --no-renames, so a moved file's old path is checked

- **Mitigation:** a Known limits item in `README.md` (Task 5).
- **What was found.** The gate's git block finds what a round changed with `git diff -z --name-only <start_sha>` in `scripts/checks-template.sh`. git detects renames by default, and `--name-only` prints only a rename's destination. Measured with `git diff --no-index -z --name-only` on two trees whose one file moved from `docs/keep.md` to `agent-os/specs/x/keep.md`: the destination alone; with `--no-renames`, both sides. So a commit that moves a file from outside the allowed list onto an allowed path (under `agent-os/specs/` or `agent-os/standards/`, under a plan path ending in `/`, or onto an allowed name) takes it from its old path with no entry under `unexpected_files`, and the git block passes. That list is the check that holds a run's implementer to its approved plan. A repository that sets `diff.renames` to `false` is not affected. The line read the same before template v4.
- **Why it is not fixed here.** The fix is in `scripts/checks-template.sh` below its header, which no Redline run may change in this repository; a person makes it, regenerates `checks.sh` and restamps.
- **Proposed fix.** Read the list with `git diff -z --name-only --no-renames "$start_sha"`, so a rename lists its source and its destination. Add a setup case that commits a `git mv` of a file outside the allowed list into `agent-os/specs/` and expects the source under `unexpected_files`, pinned again against a copy of the template without `--no-renames`, beside a neighbour that moves an allowed file and passes. The `uncommitted` list drops a staged rename's source the same way and is best fixed in the same change; `diff_lines` (`git diff --numstat`) only counts and needs nothing. Bump the template's version line, regenerate and restamp.

### R1-5: Keep the guard's manifest test from being lifted by a role that rewrites the manifest

- **Mitigation:** a `tests/guard-cases.tsv` row pinning that the implementer may write the manifest in a Redline checkout, and a sentence in the README's Known limits (Task 6).
- **What was found.** Since 0.6.0 the guard (`scripts/redline-guard.sh`) refuses `scripts/redline-guard.sh` and `hooks/hooks.json` to every Redline role in any checkout whose `.claude-plugin/plugin.json` names `redline`, so a cached release reviewing the Redline repository does not let a run edit the guard. `names_redline` reads that manifest from the working tree on every call, and the manifest itself is ordinary content: the implementer may write it (`tests/guard-cases.tsv` pins its Edit as allowed). So the implementer can write another name into the manifest, or remove it, in one call, and edit either protected file in the next, which the rows for a manifest naming another plugin pin as allowed. One Bash command doing both is still refused, since the manifest is read before the command runs. Loaded in place, nothing changes: the in-place test protects the two files whatever the manifest says. Before 0.6.0 a cached release refused neither file, so nothing that was there is lost, but the claim that the guard refuses the two files to every role holds only while no role rewrites the manifest.
- **Why it is not fixed here.** The fix is in `scripts/redline-guard.sh`, which a person changes and no Redline run may write; the round pinned today's decision with a row and stated the limit in the README.
- **Proposed fix.** Decide from a copy the run cannot change: treat the checkout as Redline's when the working tree's manifest or the default branch's names `redline` (`git show origin/HEAD:.claude-plugin/plugin.json`, then `origin/main`, read once per call with no configuration from the repository), so a rename in the working tree or on the pull request's branch no longer lifts the refusal. The other way, refusing a write that changes the manifest's `name` while it names `redline`, has to read the new content of every Write and Edit and refuse every Bash write to the file, which is more surface for the same effect. Pin it with a fixture whose working-tree manifest names another plugin while its `origin/HEAD` names `redline` (both files refused), beside the neighbour where neither names it (both allowed), and keep the row that lets the implementer write the manifest. Update the README's Known limits sentence, `docs/guard.md` and `agent-os/standards/scripts/guard.md`.

## For the person (not a task)

- **The pull request's description** quotes the `&&` line word for word, under "One check per command (#142's template option)". After Task 10 that quote is the old line; the description is yours, and this round does not touch it.

## Context

- **Visuals:** None.
- **References:** see `references.md`: the template's `run_check`, `tree_state` and git block; the guard's protected lists, `names_redline` and `writable`; `cmd_config`, `prose_phrase` and the `joined` line in `scripts/redline-setup.sh`; the workflow's reason check and `judge`; the cases that pin each; the pull request's own spec; the #157 round 1 spec for this folder's form, and the #94 round 6 Known limits bullet for the mitigation's.
- **Product alignment:** `agent-os/product/mission.md` lines 15 and 17 (answer 4).

## Standards Applied

- scripts/guard — a person changes the guard; a finding there is deferred with a pinned row or a Known limits line (R1-5); a denial names the file, the rule and who changes it (R1-6's decline).
- scripts/bash-conventions — the header is the documentation and `docs/scripts.md` follows it in the same commit (R1-8, R1-10, R1-11); the rerun rule and `kept` (R1-10); no apostrophe in Python carried in a single-quoted string (R1-9, R1-11); a template change below the header bumps its version line (the deferred drafts); the `&&` rule (R1-11).
- testing/tests — a changed surface gains a case and a neighbour; red before green; a pin that holds before is seen red under a mutation; a non-ASCII character is written as its escape; the baseline time lives in the header (R1-1).
- process/docs-gate — one entry per touched plugin file, naming the section or the reason; a header change names `docs/scripts.md`.
- process/release — the version stays: the pull request bumped it once.
- process/standards-retrospective — proposed here, approved by the standards approver, applied in its own commit; a clause appended to a line is read back whole.
- prompts/attribution — no model or vendor name anywhere in this folder or the drafts.

## Standards retrospective (proposed)

Each item was classified from the Decisions above. R1-6, R1-7 and R1-8 are already in a standard (`scripts/guard.md` line 16; the carriage-return line of `scripts/bash-conventions.md`, which cites answer 6; `scripts/bash-conventions.md` line 10) and need no edit. R1-2 is deferred and taught nothing a standard lacks beyond its draft. Every edit below is read back in its whole line once made.

1. **`agent-os/standards/testing/tests.md` line 43** (R1-1). The line ends `a test that doubles it says why in its own header`. Append:

   ```
   ; the gate text points at the header and says nothing of what takes the time: its clause "almost all of it the guard table" outlived the fact once the setup test grew as long (#163, R1-1)
   ```

2. **`agent-os/standards/scripts/bash-conventions.md` line 31** (R1-3, R1-4). The line ends `(#137, R4-1)`. Append:

   ```
   ; and a list that decides which paths a change touched reads a rename as both its paths, since git detects renames by default and `--name-only` and `git status` then name one by its destination alone, so a file moved onto an allowed path leaves its old path unchecked: `git diff --no-renames`, and a `git status` rename's source read as a path that changed. The gate's two lists do not yet; that is a person's change to the template (#163, R1-3, R1-4)
   ```

3. **`agent-os/standards/scripts/guard.md`**, a new line after line 9 (R1-5):

   ```
   - A decision the guard keys on a file in the repository holds only while no role may write that file: the manifest test (#66) reads the working tree's `.claude-plugin/plugin.json`, which the implementer may rewrite, so a role that renames the plugin there is allowed the guard and the hook in its later calls. Such a test reads a copy the run cannot change, or protects the file it reads; the manifest test does neither yet, a person's change drafted in #163 round 1 (R1-5)
   ```

4. **`agent-os/standards/scripts/bash-conventions.md` line 21** (R1-10). The line ends `in either direction`. Append:

   ```
   . An exit that sends the person to the full reset names what the reset would replace that a rerun keeps, and the flag that keeps it: `config` exited 1 on a file it could not update in place and offered `--force` alone, which writes the baseline's mode, until `kept` and the line named `--force --checker <mode>` there too (#163, R1-10)
   ```

5. **`agent-os/standards/scripts/bash-conventions.md` line 64** (R1-11). The line ends `(#142)`. Append:

   ```
   . The line's advice is conditional, since the script cannot tell a command whose later part needs what the earlier part set from commands joined by hand: it says to list the parts on their own only if they are separate commands (#163, R1-11)
   ```

6. **`agent-os/standards/scripts/bash-conventions.md`**, a new line after line 64 (R1-9):

   ```
   - A phrase that tells one item from a list asks whether a second item follows the first, never which separators it knows: #154's test knew a comma, a hyphen, `and` and `to`, and wrote "Step 8–9 stays as written" for an en dash, and the same for `through`, `or`, `&` and a second step after a description, until it asked for a whole number after the first (#163, R1-9)
   ```

Their commit: `redline: record the round 1 review lessons in the standards (#140)`, touching `agent-os/standards/testing/tests.md`, `agent-os/standards/scripts/bash-conventions.md` and `agent-os/standards/scripts/guard.md`.
