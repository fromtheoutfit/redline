# PR #163 review round 2: a number inside one prose step, the `&&` line for the formatter and the Octane suite, and the rerun's `checker` in the skill, the docs and the comments — Shaping Notes

Shaped by Redline in unattended mode, for review round 2 of PR #163 (issue #140; the pull request also closes #153, #154, #150 and #66), from the round's three findings (`redline/round-2-review.json`, `redline/round-2-findings.json`). The round reviewed round 1's fixes (`ac67db0..76f70c4`); it is the final nit round, and the plan covers the nits only. Line numbers are at `76f70c4`, the head of the branch.

Reshaped once, after the plan approver's adjustment 1 (Task 4, R2-3's sweep): see "Adjustment 1" under Decisions.

## Scope

The round's three findings, nothing more. All three are nits, all confirmed, and each is linked by the verifier to a round 1 finding that was fixed (`sameClassAs`), so each is shaped as a class.

- **R2-1** (nit, `sameClassAs` R1-9): `prose_phrase` (`scripts/redline-setup.sh` 469-472) reads a number inside one step's description as a second step, so `4, the step 3 review,` is written "Steps 4, ... stay as written".
- **R2-2** (nit, `sameClassAs` R1-11): the `&&` line (1099-1100) tells the person to split the formatter's or the Octane suite's command, which `checks.json` holds one of each, and says a failure at baseline covers every part of a check that cannot fail there.
- **R2-3** (nit, `sameClassAs` R1-8): `skills/setup/SKILL.md` 109 and `docs/setup.md` 85 say a `config` rerun updates only the stall window; it also writes the baseline's mode over a `checker` that holds neither `full` nor `git-only`. The sweep finds the same claim, with no exception beside it, in `docs/contract.md`, `docs/upgrading.md`, `cmd_config`'s opening comment and two comments in `tests/setup-test.sh`.

All three are fixed. None is declined, deferred or put to the person.

## Unattended answers

Every question Steps 1 to 5 would put to a person, answered from the findings and the code, with the evidence opened for each.

1. **What is being built?** Three fixes inside the pull request's own files: one pattern and its comment in `prose_phrase`, the `&&` line built from each check's kind and `recorded` flag, and one clause in each sentence of the skill, the docs and the comments that says what a `config` rerun does to `checker` without naming a value that is neither mode. Evidence: the findings JSON in the invoking prompt and `redline/round-2-findings.json`. No finding carries `knownAs`, `carriedFrom` or an ask rule; the invoking prompt lists no repository ask rule, and `.claude/redline.json` holds none (`askRules` is absent).
2. **Visuals?** None.
3. **Reference implementations?** The code each finding names, its callers and its tests (`references.md`), and round 1's spec folder (`agent-os/specs/2026-12-04-1603-163-review-round-1/`), whose R1-8, R1-9 and R1-11 entries are the earlier members of each class.
4. **Could the shaper run anything?** No. The guard refuses `scripts/redline-setup.sh` to the shaper ("redline-setup.sh config is not available to the shaper", tried this round), and `python3` is outside the shaper's groups, as round 1 found. This repository has no Pest, so no scratch test was written, and no reviewer reproduction exists for this round under `/tmp/redlinerepro/`. Each behaviour below is read from the code and from the cases and runs that pin it: the reviewer's own run of `redline-setup.sh checks` on a formatter and an Octane command holding `&&` (`redline/round-2-findings.json`, coverage item 2), setup case C10 (`tests/setup-test.sh` 267-270) in round 1's last gate run at the head (setup 658 passed, 0 failed; round 1's `plan.md`, As built, run 5), and Python's documented `re` semantics. The plan's red runs are this round's measurements. R2-3's sweep ran `tr`, `grep` and `paste` over the repository's text, read only.
5. **Product context?** `agent-os/product/mission.md` line 15: the shaper "fixes what a careful author would fix without asking". All three are a careful author's fixes to a sentence a person reads.
6. **Standards?** These apply (`standards.md`): `scripts/bash-conventions` (lines 10, 21, 28, 64, 65), `testing/tests` (lines 11, 30, 31, 36, 40), `process/docs-gate` (lines 5, 16, 23), `process/release` (line 5), `process/standards-retrospective` (lines 7, 10, 11), `prompts/attribution`.
7. **R2-1: which forms are one step?** The pull request's description answers it: "**#154.** `--prose-steps` is singular unless what follows the first number starts a list. `4`, `4, the standards retrospective,` and `4 and the spec folder check` are singular; `8 and 9`, `10, 11, 12 and 13`, `8-9` and `8 to 9` are plural." The skill names the form a described step takes: "one step with its description, `4, the standards retrospective,`, which is written \"Step 4, the standards retrospective, stays as written\"" (`skills/setup/SKILL.md` 129), and `docs/setup.md` 111 says "one step, with or without words after its number, is written \"Step ... stays as written\"". So a number inside the words of one step is no second step, and the plural test asks whether what comes next starts a list. The code disagrees with that answer for a description holding a number: that disagreement is R2-1, fixed in the code, not asked.
8. **R2-2: does every kind stay under `joined` with a line?** Yes. The pull request's description: "A gate command that itself holds `&&` stays one check, and `redline-setup.sh checks` says so in one stderr line and under `joined` in its JSON: a line, never a stop or a question." Its spec's answer 1 (`agent-os/specs/2026-12-04-1016-140-setup-batch-checks-template-v4/shape.md` 37) says the line says "how to get one check per command (list them separately in the gate step, then rerun)". A formatter and the Octane suite cannot be split that way: `checks.json` holds one `formatter` object and one `octane` object (`scripts/redline-setup.sh` 1067-1080), and the generator writes each in a block of its own (1195-1206). So the finding's first option, leaving them out of `joined` and the line, would go against the description, and is not taken; the line stays for every kind and says only what holds for the check it names. Not a question: the description settles which option.
9. **R2-2: what holds for each kind?** Read from the code that decides it. A recorded check never counts as failing (`workflows/redline-loop.js` 3262, `checks.filter((check) => !check.recorded && check.exit !== 0)`), so its failure at baseline excuses nothing; the formatter is always recorded (`scripts/redline-setup.sh` 1074, `"recorded": 1`). The run's baseline runs without `REDLINE_OCTANE` (`workflows/redline-loop.js` 5624, `checker('--baseline', snapshotStart, false, ...)`), so the Octane suite never fails at baseline. A step (`command` or `base-diff`) can be listed several times on one gate step, so the split advice holds for it whether or not it is recorded.
10. **R2-3: does the rerun change `checker`?** Only when it holds neither mode, and the docs follow the code here, not the other way. The pull request's spec, answer 7 (its `shape.md` 44): "**#153: the file is the record.** A rerun never changes `checker`". A value that is neither mode is no record of a mode: the workflow reads anything but `git-only` as `full` (`workflows/redline-loop.js` 198), `--checker` refuses any other word (`scripts/redline-setup.sh` 851, pinned by "--checker with a word that is no mode: exit 2", `tests/setup-test.sh` 250), and round 1 decided, by R1-8, that such a file gets the baseline's mode, stated it in the `config` header (`scripts/redline-setup.sh` 80-81) and pinned it with C10 (`sometimes->full`). That decision is applied as recorded; R2-3 brings every sentence that still says otherwise into line with it.
11. **Has any of this been raised before?** `redline-gh.sh issues-search` for `prose steps` finds #154, the issue this pull request closes and R2-1's source; for `formatter octane` and `checker neither`, nothing that covers R2-2 or R2-3. Round 1's folder dispositions R1-8, R1-9 and R1-11, the earlier members of each class, and none of these three.
12. **Version?** It stays `0.6.0` (`.claude-plugin/plugin.json`, `REDLINE_VERSION` in `workflows/redline-loop.js`): the pull request bumped it once. R2-1 changes how a fill-in phrase reads, as #154 and R1-9 did under the same bump; R2-2 changes a stderr line; R2-3 changes sentences and comments only; none changes the template body, the unattended section's body or an allow entry, and this repository's own `checks.sh` and unattended section read the same (its prose steps, `10, 11, 12 and 13`, stay plural).

Decided by: redline

## Decisions

### R2-1: one prose step's words may hold a number (fix)

**Confirmed by reading.** R1-9 made `prose_phrase` plural when `re.search(r"\b\d+\b", p[m.end():])` finds a whole number anywhere after the first (`scripts/redline-setup.sh` 469-472). A number inside one step's words is a whole number too: in `4, the standards retrospective (#154),` the `#` and in `4, the step 3 review,` the space are non-word characters, so `154` and `3` match. The finding's two forms, and three more of the same cause, are written plural:

| `--prose-steps` | As built (R1-9) | Planned |
|---|---|---|
| `4` | Step | Step |
| `4, the standards retrospective,` | Step | Step |
| `4 and the spec folder check` | Step | Step |
| `4, the v2 check` | Step | Step |
| `4, the standards retrospective (#154),` | **Steps** | Step |
| `4, the step 3 review,` | **Steps** | Step |
| `4, step 3,` | **Steps** | Step |
| `4 and the step 3 review` | **Steps** | Step |
| `4 (#154)` | **Steps** | Step |
| `8 and 9`, `8-9`, `8 to 9`, `8, 9 and 10`, `8–9`, `8 through 9`, `8 or 9`, `8 & 9`, `6 and 7`, `10, 11, 12 and 13` | Steps | Steps |
| `4, the standards retrospective, and 5` | Steps | Steps |
| `8 (the tests) and 9` | Steps | Steps |

The "As built" column is read from the code; the plan's red run measures the five bold rows.

**Proportionality.** A nit: the grammar of one generated sentence, for a hand-typed description that holds a number. Cost: one pattern, two lines of Python and its comment, and setup cases, all in files the pull request changed.

**Instance or class: one-place.** `prose_phrase` is the one place the sentence's number is chosen: the fresh insert and `apply` both call it (505), and `read_fillins` reads either form back (`\bSteps? (.+?) stays? as written`, 486). A search of `scripts/`, `templates/`, `workflows/` and `skills/` for `stays as written` and `prose_phrase` finds no other place that chooses `Step` or `Steps`. The class is every form of one step's words that can hold a number: a description a comma opens (`4, the step 3 review,`, with or without its closing comma), words joined after the number (`4 and the step 3 review`), and words in parentheses (`4 (#154)`). R1-9's test asked whether a whole number comes anywhere after the first; the cause is that "anywhere" reaches into the first step's own words. The fix asks what the pull request's description says (answer 7): whether what comes next starts a list. Words in parentheses are set aside first; then the sentence is plural when a number comes next, after the first number or after a description a comma opens and closes, with only marks or one word between, whatever they are. That keeps R1-9's lesson (`scripts/bash-conventions.md` line 65: never a list of separators, so an en dash, `through`, `&` or any other mark or word still joins) and closes every form above at once.

**What it reads as one step's words.** The description is the words between the comma that opens it and the next comma, as the skill's form writes it (`skills/setup/SKILL.md` 129). A description that holds a comma of its own is read up to that comma, and what follows is read as what comes next: `4, the review, step 3,` is written plural. That form is outside the one the skill documents, and the same reading is what keeps `4, the standards retrospective, and 5` plural; the comment says where the description ends.

**The change.** In the plan (Task 2). The Python sits in a bash single-quoted string (`PY_UNATTENDED`), so the comment and the pattern hold no apostrophe (`scripts/bash-conventions.md` line 28). Five singular forms are added red first; one plural neighbour (`8 (the tests) and 9`) holds before and is seen red under mutation M2, and the existing `4, the standards retrospective, and 5` case is seen red under M1, each pinning one clause of the new test.

Decided by: redline

### R2-2: the `&&` line says only what holds for the check it names (fix)

**Confirmed by reading, and by the reviewer's run.** `joined` (`scripts/redline-setup.sh` 1098) holds every item whose command holds `&&`, the formatter (appended at 1074, `kind` `formatter`, `recorded` 1) and the Octane suite (1080, `kind` `octane`, name `octane`) included, and the line (1100) prints the same text for each. The reviewer ran `redline-setup.sh checks` on a `checks.json` whose formatter is `vendor/bin/rector process && vendor/bin/pint` and whose Octane command is `composer test:octane && composer test:queue`: both got the line and both were listed under `joined` (`redline/round-2-findings.json`, coverage item 2). Two of the line's claims do not hold for every kind (answer 9):

| Check | "a part after one that fails does not run" | "a failure at baseline covers every part" | the split advice |
|---|---|---|---|
| a step, `recorded` 0 (`command` or `base-diff`) | holds | holds | holds |
| a step, `recorded` 1 | holds | **does not**: a recorded check never counts as failing | holds |
| the formatter | holds | **does not**: always recorded | **cannot be followed**: one formatter in `checks.json`; a second part made a step loses the `tree_state` wrapper (1195-1201) |
| the Octane suite | holds | **does not**: the run's baseline does not run it | **cannot be followed**: one Octane command; a second part made a step runs on every check, outside `REDLINE_OCTANE` (1202-1206) |

**Proportionality.** A nit: advice a person cannot follow for two kinds, and a claim about the baseline that is false for three. Cost: the line built in parts (about ten lines of Python and its comment), the `checks` header and its quote, one sentence in `docs/upgrading.md`, and four setup cases, all in files the pull request changed.

**Instance or class: one-place.** The cause is the line printed with one text for every item, whatever its kind and whether it is recorded. The `for i in joined` loop (1099-1100) is the one place the line is built, so building it there from each item's `kind` and `recorded` closes every row of the table at once: the formatter, the Octane suite, and a recorded step, which the finding does not name and which reaches the same cause (its baseline clause). R1-11's sweep found every copy of the advice; each copy describes a step's command (step 3.3 of the skill, `docs/setup.md` "3. Find the gate", `docs/upgrading.md`'s quoted line, which is a step's) and still holds, except the `checks` header (109-113) and its quote in `docs/scripts.md` (578-582), which say the line gives every check the split advice; they follow the change in its commit. The skill's step 5 quotes only the line's opening, which every kind keeps.

**The change.** In the plan (Task 3). A step's unrecorded line is byte for byte as it is (the existing case at `tests/setup-test.sh` 875 pins it and stays). A recorded step's line drops the baseline clause and keeps the advice. The formatter's and the Octane suite's lines drop the baseline clause and end "checks.json holds one formatter command, so its parts cannot be checks of their own" (or "one Octane command"). Every kind stays under `joined` (answer 8). Three cases red first, one per kind, each finding its line by the check's name; one neighbour (`joined` lists all three) holds before and is seen red under mutation M3. The Python sits in `PY_CHECKS`, which already defines `line()` (999), so the line is built in a variable named `says`.

Decided by: redline

### R2-3: every sentence that says what a rerun does to `checker` names a value that is neither mode (fix)

Decided again after adjustment 1, which named this finding's sweep; the disposition stays `fix` and the outcome stays `sweep`, with one member added by the approver and three more found by the re-read.

**Confirmed by reading and by C10.** In `cmd_config` the keep branch runs only when the file's `checker` is `full` or `git-only` (`scripts/redline-setup.sh` 858-864); otherwise `checker` stays the derived mode, the in-place `sed` (904-905) writes it over the old value, and `updated.checker` lists it (921-923). C10 (`tests/setup-test.sh` 269-270) runs it: `sometimes->full|true`. The `config` header says so since R1-8 (80-81). `skills/setup/SKILL.md` 109 says a rerun "updates only `checkerStallMs` and, when `--ask-rules` gives a different list, `askRules`, and keeps every other value, the reviewer and the checker's mode included", and `docs/setup.md` 85 that it "updates only the stall window (and the rules when a different list is given)". The skill is what the setup session follows when it explains a dry run, so for such a file its words contradict the `updated` it shows.

**Proportionality.** A nit: needs a hand-written `checker` outside the two modes. Cost: one clause in each of eight sentences and comments, in six files the pull request changed (`git diff --stat b3b6111 HEAD` lists all six; every sentence and comment the task edits came in with #153's slice, `f96d84a` and `247a68d`, or round 1). No code and no test expectation changes.

**Instance or class: sweep.** The cause is one fact kept in several places: what a `config` rerun does to `checker`. R1-8 swept for the words of its own corrected sentence (`or absent`, `neither mode`) and found the header and its quote; sentences that state the rerun's reach in other words were missed. This round's first sweep searched for such words line by line and left out the tests' comments, so it missed `cmd_config`'s opening comment (adjustment 1) and two comments in `tests/setup-test.sh`.

**How the sweep was run.** Each file was read with its lines joined and split at full stops (`tr '\n' ' ' < <file> | tr -s ' #' '  ' | tr '.' '\n' | grep -n -i -E '<words>'`), so a sentence a comment or a paragraph wraps is matched whole. The words: `record of the`, `one way`, `only --checker`, `keeps the mode`, `keeps what it holds`, `keep the mode`, `keeps the checker`, `mode it finds`, `mode the file holds`, `rerun keeps`, `updates only`, `re-derived`, `derived once`, `derives only`, `holds neither`, `neither mode`, `none of the two`, `checker is kept`, `mode is kept`, `mode is yours`, `never changes`. The files: `README.md`, `CONTRIBUTING.md`, `CLAUDE.md`, `CHANGELOG.md`, every file under `docs/`, the four skills, the eight agents, `templates/shape-spec-unattended.md` and `templates/claude-md-git-sentence.md`, `scripts/redline-setup.sh`, `scripts/redline-prefs.sh`, `scripts/redline-background.sh`, `scripts/redline-gate.sh`, `scripts/redline-gh.sh`, `workflows/redline-loop.js`, `tests/setup-test.sh`, `tests/loop-test.mjs`, and the standards and product files that name the checker. Each hit was read against the behaviour the gate's setup run measures: C10 (`sometimes->full|true`) for a value that is neither mode, and the sixteen C8 cases (`tests/setup-test.sh` 252-261) for a file that holds one. A sentence counts as holding when it names the case, or when the block or paragraph it sits in names it, as the header does (74-77 against 80-81).

#### Sweep for R2-3: every statement of what a `config` rerun does to `checker`

| Member | Where | What it says, its lines joined | Found |
|---|---|---|---|
| the `config` header | `scripts/redline-setup.sh` 68-95 | "a rerun keeps the checker it holds, whoever wrote it, and only --checker changes it" (74-75) and "it updates only checkerStallMs in place, and checker when --checker names another mode" (76-77), with "A file whose checker holds neither mode gets the baseline's" (80-81) in the same block | holds |
| the header's quote | `docs/scripts.md` 537-564 | verbatim, the exception included (its joined text matches the header's sentence for sentence) | holds |
| `cmd_config`'s opening comment on the mode | `scripts/redline-setup.sh` 852-854 | "An existing file is the record of the mode: a rerun keeps what it holds, whoever wrote it, and --checker is the one way to change it", with no exception in its block; the comment at 900-902 that carries one is fifty lines on | fixed |
| the in-place update's comment | `scripts/redline-setup.sh` 900-902 | "A rerun updates only the stall window, derived from the baseline, and the checker when --checker names one or the file holds none of the two modes" | holds |
| the exit 1 comment | `scripts/redline-setup.sh` 911-913 | "When the file holds the other mode, the line names --checker with it, so the rewrite keeps the mode the file is the record of" | holds: it speaks of a file that holds a mode, and `kept` is set only then (861-862) |
| step 7 of the skill | `skills/setup/SKILL.md` 109 | "updates only `checkerStallMs` and ... `askRules`, and keeps every other value, the reviewer and the checker's mode included, as the person's (#153: the file is the record of the mode, whoever wrote it)"; later in the paragraph, "the rewrite then keeps the mode the file holds" | fixed: the clause goes in the first sentence; the later one speaks of `kept.checker.have`, set only for a mode |
| step 7 of the setup doc | `docs/setup.md` 85 | "On a rerun it updates only the stall window (and the rules when a different list is given) and keeps every other value as yours" and, in the next sentence, "a rerun keeps the mode the file holds" | fixed: one clause in the first sentence names the case for both, in the same paragraph, as the header does |
| the contract's `redline.json` opening | `docs/contract.md` 123 | "(only `checkerStallMs` is re-derived; ...)" | fixed |
| the contract's `checker` row | `docs/contract.md` 130 | "a rerun keeps the mode it finds", default column "derived once, then kept" | fixed |
| the #153 upgrade paragraph | `docs/upgrading.md` 132 | "after that the file is the record: a rerun keeps the mode it finds, derives `checkerStallMs` again in either mode", with no exception in its paragraph | fixed: re-read joined, it makes the contract row's claim in the contract row's words; the first shaping held it because an upgrader has nothing new to learn, which says why the case is no news, not that the sentence is true, so its clause says the case is as before 0.6.0 |
| the version paragraph | `docs/upgrading.md` 140 | "The rerun keeps `redline.json` as yours, so a key a newer `templates/redline.json.example` adds is not written into an existing file" | holds: it speaks of a key the template adds, and the in-place update writes only `checker` and `checkerStallMs` (904-905) |
| the 0.4.0 changelog line | `CHANGELOG.md` 68 | "A rerun keeps an existing `redline.json` as it is and lists the key under differs" | holds: it speaks of `deferTo`, and is a tagged release's entry, written at tag time |
| the rerun standard | `agent-os/standards/scripts/bash-conventions.md` 21 | "changes only the values the script derives from its inputs ... A value the script derives at a fresh setup and the person may then change is the person's from then on ... A rerun keeps it, a flag sets it (`config --checker`)" | holds: its subject is a value the script derived and the person then set, and a derived `checker` is one of the two modes, which is all the flag it names accepts (851; "--checker with a word that is no mode: exit 2", `tests/setup-test.sh` 250); its first sentence says a rerun changes the values the script derives from its inputs, which is what C10 measures for a value outside the two |
| the #153 block's comment | `tests/setup-test.sh` 228-229 | "#153: the file is the record of the checker's mode. A rerun keeps the mode it finds, derives the stall window from the baseline in either mode", with no exception in its block; C10's comment is forty lines on | fixed |
| the `--checker` block's comment | `tests/setup-test.sh` 243-244 | "--checker sets the mode: on an existing file it is the one way a rerun changes it", the claim adjustment 1 names in `cmd_config`'s comment | fixed |
| C10's comment | `tests/setup-test.sh` 267-268 | "a checker that holds neither mode gets the baseline's, in place" | holds |

The README, `docs/running.md`, `docs/guard.md`, `CONTRIBUTING.md`, the agents, the other skills, the templates and `workflows/redline-loop.js` hold no sentence on what a `config` rerun does to `checker` (the workflow reads the mode at 198 and states nothing about a rerun). `templates/redline.json.example` holds no prose. The pull request's own spec folder and round 1's record what was decided when; no plan rewrites another spec folder, and the pull request's description is the person's ("For the person", below).

**The change.** In the plan (Task 4): one clause in each of the eight members marked fixed (the setup doc's two sentences take one). C10 already pins the behaviour; nothing in the code or the tests runs differently, and no test expectation changes. A search after the change finds every `neither mode` and `one way` line where the plan says, and every `updates only` and `re-derived` sentence naming the case.

Decided by: redline

### Adjustment 1 (plan approver, Task 4)

The approver found `cmd_config`'s opening comment (`scripts/redline-setup.sh` 852-854) missing from R2-3's sweep, and asked for it to be added and either fixed in Task 4 or held with a reason, and for the other rows to be re-read with comment lines joined.

Applied as its option (1): the comment is a member and is fixed. It cannot hold: it states what a rerun does to `checker` with no exception in its block, and C10 shows the rerun changing `sometimes` without `--checker`; the exception at 900-902 is a different comment, and the header holds only because its exception sits in the same block. Task 4 gains `scripts/redline-setup.sh` (one clause, apostrophe free, written line for line), its Docs entry ("no reader-facing change: a comment, not the header") and a proof grep that covers it.

The re-read, with every file's lines joined and the tests' comments searched as well, found three more members exposed the same way and fixed in Task 4: `docs/upgrading.md` 132, held in the first shaping on a reason that did not make the sentence true, and the two comments in `tests/setup-test.sh` (228-229, 243-244), which the first sweep did not search. Task 4 gains `docs/upgrading.md` and `tests/setup-test.sh`. The other rows were re-read joined and read as before; two holding rows were added (the exit 1 comment, `CHANGELOG.md` 68). Every task still names its files by path. R2-1 and R2-2 are as decided.

Decided by: redline

### As built

Built as planned (`plan.md`, As built). Three deviations of record, none of them a change to what a task builds:

- **The red runs' failing names were not read.** The gate's result keeps a failing check's last lines, and the setup harness prints its `FAIL` lines well before them. Each red count (659/5, 665/3, the mutation run's 662/6) matches the plan's exactly, and which cases failed is read from which cases each change and each mutation can reach, traced against every `--prose-steps` value the harness passes (`plan.md`, As built, "The mutation run").
- **The gate ran through `scripts/redline-background.sh`.** Every run outlasted the Bash tool's foreground cap; the same `checks.sh` with the same snapshot ran through the helper's `start` and `wait`.
- **The `docs-gate.md` line went after line 24.** The proposal above says after line 23; the approved edit says after line 24, the file's last line, and the approved edit was applied.

Decided by: redline

### Standards retrospective

Proposed, not applied: the list is under "Standards retrospective (proposed)" below. The standards approver approves it and the implementer applies it in its own commit.

Decided by: redline

## Declined

None.

## Deferred

None.

## For the person (not a task)

- **The pull request's description**, under "The checker's mode is kept (#153)", says "a rerun keeps the one it finds and derives only `checkerStallMs` again, in either mode". After Task 4 the docs say a `checker` that holds neither mode also gets the baseline's mode on a rerun, as the code has done since `f96d84a`. The description is yours; this round does not touch it.
- The description's quoted `&&` line, under "One check per command (#142's template option)", is a step's line, which Task 3 leaves byte for byte as it is.

## Context

- **Visuals:** None.
- **References:** see `references.md`: `prose_phrase` and its callers, the `checks` generator's items, `joined` and the check block, `cmd_config`'s comments, keep branch and in-place update, the workflow's reading of a recorded check, the baseline call and the `checker` mode; the setup cases that pin each; the pull request's own spec; round 1's spec folder.
- **Product alignment:** `agent-os/product/mission.md` line 15 (answer 5).

## Standards Applied

- scripts/bash-conventions — the header is the documentation and `docs/scripts.md` follows it in the same commit (R2-2); the rerun rule and what it keeps (R2-3); no apostrophe in Python carried in a single-quoted string (R2-1, R2-2); the `&&` rule and its conditional advice (R2-2); a phrase that tells one item from a list never knows its separators (R2-1).
- testing/tests — a changed surface gains a case and a neighbour, a case per form each turning on one clause; a case compares the clause it is about (R2-2's cases find their line by name); red before green, a pin that holds before seen red under a mutation, the count read off the run; tests write only under the temp directory.
- process/docs-gate — one entry per touched plugin file, naming the section or the reason; a header change names `docs/scripts.md`; a fact kept in several places is checked copy by copy (R2-3).
- process/release — the version stays: the pull request bumped it once.
- process/standards-retrospective — proposed here, approved by the standards approver, applied in its own commit; a clause appended to a line is read back whole; no standards sentence this round's code changes is contradicted, so no standards edit rides in a task's commit.
- prompts/attribution — no model or vendor name anywhere in this folder.

## Standards retrospective (proposed)

Each item was classified from the Decisions above. R2-3's behaviour is already in a standard (`scripts/bash-conventions.md` line 21 holds; see its sweep), and nothing in this round contradicts a standard's line. Every edit below is read back in its whole line once made.

1. **`agent-os/standards/scripts/bash-conventions.md` line 65** (R2-1). The line ends `until it asked for a whole number after the first (#163, R1-9)`. Append:

   ```
   ; and the first item's own words are no list: a whole number anywhere after the first read `4, the step 3 review,` and `4, the standards retrospective (#154),` as two steps, until the test set words in parentheses aside and asked whether a number comes next, after the first item or after a description a comma opens and closes, with only marks or one word between (#163, R2-1)
   ```

2. **`agent-os/standards/scripts/bash-conventions.md` line 64** (R2-2). The line ends `only if they are separate commands (#163, R1-11)`. Append:

   ```
   . The line says only what holds for the check it names: the formatter and the Octane suite are one command each in `checks.json`, so their line offers no split, and a check that cannot fail at a run's baseline (a recorded one, or the Octane suite, which the baseline does not run) is not said to hide a failure there (#163, R2-2)
   ```

3. **`agent-os/standards/process/docs-gate.md`**, a new line after line 23 (R2-3, and adjustment 1):

   ```
   - A sweep for the sentences that state one behaviour searches for the words such a sentence uses (`updates only`, `re-derived`, `keeps the mode`, `one way`), never only for the words of the sentence a fix corrected, and searches the code's and the tests' comments as well as the docs, each file read with its lines joined so a wrapped sentence is matched whole: R1-8 searched for the words of the `config` header it corrected and left the setup skill, `docs/setup.md`, `docs/contract.md` and `docs/upgrading.md` saying a rerun keeps the mode or updates only the stall window, and the first sweep for #163, R2-3 left `cmd_config`'s opening comment and two comments in `tests/setup-test.sh` saying `--checker` is the one way a rerun changes it
   ```

Their commit: `redline: record the round 2 review lessons in the standards (#140)`, touching `agent-os/standards/scripts/bash-conventions.md` and `agent-os/standards/process/docs-gate.md`.
