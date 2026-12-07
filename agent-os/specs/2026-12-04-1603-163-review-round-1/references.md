# References for PR #163 Review Round 1

Shaped by Redline in unattended mode. Every file below was opened for this round; line numbers are at `ac67db0`.

## The code the findings name

### The gate template

- **Location:** `scripts/checks-template.sh`
- **Relevance:** R1-2 (`run_check` 191-215 with the name rule at 196; `emit_checks` 222-263, called at 475), R1-3 (`tree_state` 283-293, the rename's source dropped at 288; the `uncommitted` list at 426), R1-4 (the changed list at 399-403). The generated copy, `.claude/redline/checks.sh`, carries the same lines; its header (line 32) holds the baseline note R1-1 reads.
- **Key patterns:** every list crosses into `jq` NUL-separated and stays JSON (`nul_json`); a change below the header bumps the version line and is a person's in this repository.

### The guard

- **Location:** `scripts/redline-guard.sh`
- **Relevance:** R1-5 (the role table, implementer at 124; `PROTECTED_DIRS` and `PROTECTED_FILES` 237-239; `names_redline` 249-258; the manifest test 264), R1-6 (the deny reasons at 464, 468 and 511), R1-7 (`rule_fault`'s reason test at 349).
- **Key patterns:** the manifest is read on every call; `SELF_HOSTED` stays the in-place test.

### Setup

- **Location:** `scripts/redline-setup.sh`
- **Relevance:** R1-8 (the `config` header 68-82), R1-10 (`cmd_config` from 826: the keep test 846-855, the in-place update and its exit 1 at 892-904, the final output and its `kept` line 934-939), R1-9 (`prose_phrase` 459-464, its callers `apply` 488-497 and `read_fillins` 469-484; on `main`, `git show b3b6111:scripts/redline-setup.sh` 443-444), R1-11 (the `checks` header 98-110; the name rule 1066-1069; `joined` and its line 1079-1083), R1-7 (`ask_rules_fault` and its `clean`, 805-824).

### The workflow

- **Location:** `workflows/redline-loop.js`
- **Relevance:** R1-7 (the reason check at 190-194); R1-2 (`failingNames` at 3260 and `judge` at 3276-3278, which read a check's baseline by its name).

## The tests that pin them

- `tests/setup-test.sh`: the harness helpers 44-72; the config cases 200-282 (C4, a file with no `checker`, at 264-266); the #154 block 418-434; the names block 731-813 (a staged rename by its destination alone at 790); the `joined` case 851-856.
- `tests/guard-cases.tsv`: the implementer's Edit of `.claude-plugin/plugin.json` under `# @cwd PLUGIN` (579); the #66 block, `# @cwd MANIFEST` 733-741, `MANIFESTOTHER` 742-745, `MANIFESTBAD` 746-747.
- `tests/guard-test.sh`: the optional fifth column is text the deny reason must contain (header, 42-43); the manifest fixtures (92-108); the `# @cwd` switch (117-129).

## The pull request's own spec

- **Location:** `agent-os/specs/2026-12-04-1016-140-setup-batch-checks-template-v4/`
- **Relevance:** `shape.md` answer 1 (37; R1-11), answer 6 and its declined table (43, 79-91; R1-7), answer 7 (44; R1-10), Table B (176-192; R1-3, R1-4), the #66 load-mode table (265-275; R1-5); `plan.md` line 204, the deny reason left to the person (R1-6).

## The docs the fixes touch

- `docs/scripts.md`: the `redline-setup.sh` header, quoted (`config` 537-566, `checks` 567-579).
- `docs/setup.md`: "3. Find the gate" (45-52), "7. `redline.json`" (77-86), "10. The unattended section, then the stamp" (104-112).
- `docs/upgrading.md`: "The checks template, v4 (0.6.0)" (107-137).
- `skills/setup/SKILL.md`: step 3.3 (37), step 5 (52-84), step 7 (99-110), step 10 (123-141).
- `README.md`: Known limits, the in-place bullet (152) and the #94 round 6 bullet (153-157).
- `.claude/commands/agent-os/shape-spec.md`: the unattended section's point 11 (92) and the Verification Gate (257-284); `scripts/redline-gate.sh` header 22-28 for what the stamp hashes.

## Precedents for this folder's form

### PR #157, review round 1

- **Location:** `agent-os/specs/2026-12-03-0856-157-review-round-1/`
- **Relevance:** the plan's layout (dispositions, conventions, task order, red before green through the gate, an in-place mutation run with `git diff --stat` after it) and `shape.md`'s (unattended answers, a decision per finding with its cause, the sweep table under a heading that names the finding).

### The #94 round 6 Known limits bullet

- **Location:** `README.md` 153-157
- **Relevance:** the form for template gaps a person closes: one bullet naming the round, a sentence on why a run cannot fix them, and one item per finding. Task 3 adds a bullet of the same form for this round.

### #7, R1-3

- **Location:** `agent-os/specs/2026-10-21-1422-7-review-round-1/plan.md` (Task 4, lines 59-65)
- **Relevance:** the earlier rewording of the same gate line, which moved the baseline time to the header and kept the breakdown clause R1-1 drops.
