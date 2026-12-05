# References for PR #163 Review Round 2

Shaped by Redline in unattended mode. Every file below was opened for this round; line numbers are at `76f70c4`.

## The code the findings name

### Setup

- **Location:** `scripts/redline-setup.sh`
- **Relevance:**
  - R2-1: `prose_phrase` and its comment (464-472); its callers, `read_fillins` (from 477, the read-back at 486) and `apply` (from 496, the substitution at 505); `cmd_unattended`'s `--prose-steps`, which checks only that the value is not empty (755, 778).
  - R2-2: the `checks` header (102-115, the line's description at 109-113); `line()` and `one_text()` (999, 1038); the items (the steps from 1047, the formatter 1067-1074, the Octane suite 1075-1080); the gate's order (1093); `joined` and its line (1094-1100); the check block, the formatter's `tree_state` wrapper (1195-1201) and the Octane guard (1202-1206); the JSON that lists `joined` (1234).
  - R2-3: the `config` header (68-95, the rerun's reach at 74-77 and the sentence on a `checker` that holds neither mode at 80-81); `cmd_config`'s check of `--checker` (851), its opening comment on the checker's mode (852-854, adjustment 1), the keep branch (858-864, `kept` at 862), the in-place update's comment (900-902) and `sed` (904-905), its exit 1 and that exit's comment (906-919, the comment at 911-913) and `updated` (921-923).
- **Key patterns:** Python carried in bash single-quoted strings (`PY_UNATTENDED`, `PY_CHECKS`), so no apostrophe anywhere; the header is the documentation, quoted in `docs/scripts.md`.

### The workflow

- **Location:** `workflows/redline-loop.js`
- **Relevance:** R2-3 (the `checker` mode at 198: anything but `git-only` runs as `full`); R2-2 (a check's failing state at 3262, which leaves out a recorded check; the run's baseline at 5624, run with `octane` false; `checkerCommand` at 2925, which sets `REDLINE_OCTANE=1` only when asked).

## The tests that pin them

- `tests/setup-test.sh`:
  - the harness helpers (44-71);
  - the #153 block's comment (228-229) and the `--checker` block's comment (243-244), both members of R2-3's sweep; `--checker` with a word that is no mode (250); the sixteen C8 cases, each keeping the mode it had (252-261); C10, a `checker` that holds neither mode (267-270);
  - the #154 block (433-455): the singular cases, the plural loop at 447, the R1-9 neighbour at 451-455;
  - the `split` and `joined` cases (851-892): `split.json` (855-860), the step's line pinned byte for byte at 875, the Laravel fixture's `joined` at 882, the formatter sharing a step at 884-892.
- `tests/setup-fixtures/checks-input-laravel.json`: its formatter and Octane commands hold no `&&`; its `migrations` and `openapi` steps, which do, are unrecorded steps, so their line does not change.

## The pull request's own spec and description

- **Location:** `agent-os/specs/2026-12-04-1016-140-setup-batch-checks-template-v4/shape.md`
- **Relevance:** answer 1 (37; R2-2: one line, never a stop, and how to get one check per command) and answer 7 (44; R2-3: the file is the record of the mode). The pull request's description, as the invoking prompt gives it: "#154" under "#154 and #150" (R2-1) and "One check per command" (R2-2).

## Round 1 of this pull request

- **Location:** `agent-os/specs/2026-12-04-1603-163-review-round-1/`
- **Relevance:** `shape.md`'s R1-8 (141-151), R1-9 (153-173) and R1-11 (189-215, with its sweep table), the earlier members of each class; `plan.md`'s layout (dispositions, conventions, task order, red before green through the gate, an in-place mutation run with `git diff --stat` after it) and its As built (600-650), whose run 5 is the count this round starts from (setup 658).

## The docs the fixes touch

- `docs/scripts.md`: the `redline-setup.sh` header, quoted (`config` 537-564, `checks` 571-584).
- `docs/setup.md`: "3. Find the gate" (51), "7. `redline.json`" (85), "10. The unattended section, then the stamp" (111).
- `docs/contract.md`: "`redline.json`" (121-131).
- `docs/upgrading.md`: "The checks template, v4 (0.6.0)" (114-130), "The checker's mode is kept (#153)" (132), and the version paragraph (140), which R2-3's sweep reads as holding.
- `skills/setup/SKILL.md`: step 3.3 (37) and 3.5 (39), step 5 (63), the rerun (73), step 7 (109), step 10 (129).
- `CHANGELOG.md` 68, the 0.4.0 `deferTo` line, which R2-3's sweep reads as holding.
- `agent-os/standards/scripts/bash-conventions.md` (21, 64, 65) and `agent-os/standards/process/docs-gate.md` (23), for the retrospective.
