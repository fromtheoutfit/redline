# References for the setup batch: #140, #153, #154, #150, #66 and #142's template option

## Similar Implementations

### #137 round 4 by hand: names read with `-z`

- **Location:** `agent-os/specs/2026-11-27-1642-137-review-round-4-by-hand/` (its `shape.md`, "For you to open", where #140 was drafted); `agent_paths`, `nul_paths` and `status_paths` in `scripts/redline-prefs.sh`.
- **Relevance:** `run check` already reads its two lists with `-z`, and the workflow compares what it prints with the gate's `unexpected_files` by exact string. #140 brings the gate's side to the same reading.
- **Key patterns:**
  - `while IFS= read -r -d '' p` over git's `-z` output, under bash 3.2;
  - a rename or a copy in `git status --porcelain=v1 -z` is followed by its source as a field of its own, read and dropped;
  - every name printed as a JSON string, so a name holding a newline stays one entry.

### #68: the gate result sized for the workflow (template v3)

- **Location:** `agent-os/specs/2026-11-15-0730-68-gate-result-sized-for-the-workflow/`; `scripts/checks-template.sh`; "checks: the printed result is bounded" in `tests/setup-test.sh`.
- **Relevance:** the last template bump. Its budget cases (twelve checks, 300 and 600 files, 100 commits) are what the new git block must still pass, and its upgrade section is the form the v4 one takes.
- **Key patterns:** a template line pinned twice, once by its case and once against a template copy without the line (`REDLINE_TEMPLATE`); lists reach `jq` through files, never an argument.

### #18: the header and `read-checks`

- **Location:** `agent-os/specs/2026-11-02-0851-18-setup-header-and-read-checks/`; `PY_CHECKS` and `PY_READ` in `scripts/redline-setup.sh`.
- **Relevance:** the generator writes the header and `read-checks` reads it back, with the hand-written spellings the generator replaced. Two of this spec's changes move a line `read-checks` reads: the baseline sentence (#153) and the allowed-list `printf` (#140).
- **Key patterns:** a reader that bootstraps a hand-written file accepts the older form beside the new one; a hand-written shape is derived from the generated fixture with `sed … > <copy>`.

### #49: the ask rules, checked in three places

- **Location:** `agent-os/specs/2026-10-30-0826-49-per-repository-ask-rules/`; the launch check in `workflows/redline-loop.js`, `rule_fault` in `scripts/redline-guard.sh`, `ask_rules_fault` in `scripts/redline-setup.sh`.
- **Relevance:** the three validators share one wording and one test. #150 changes the test in all three in one commit.
- **Key patterns:** a validator that shares its messages with another shares its tests too; the ask rules are proven in four harnesses.

### #88: where #150 was drafted

- **Location:** `agent-os/specs/2026-11-30-0735-88-multi-line-posted-text-newline-rule/` (its `shape.md`, "For you to open").
- **Relevance:** it measured that a reason holding a carriage return launches a run, and made the posted form inert (`&#13;`), leaving the check for a change a person makes to the guard.
- **Key patterns:** a fixture that holds a carriage return is JSON, where the byte is an escape.

### #65 round 1: where #66 was deferred

- **Location:** `agent-os/specs/2026-11-03-0852-65-review-round-1/` (R1-3); `SELF_HOSTED` in `scripts/redline-guard.sh`; the `# @cwd PLUGIN` block of `tests/guard-cases.tsv`.
- **Relevance:** the docs were corrected to say what the guard does (the two files are refused only when the checkout loads in place); this spec makes the guard do more and rewords the same sentences.
- **Key patterns:** a fixture repository the guard harness prepares on every run under `~/.cache/redline/`, never under a temp directory; a row for the new decision beside a row for the neighbour that must not change.

### #135 and #137: versions, installs and load modes

- **Location:** `agent-os/specs/2026-11-26-1135-135-refuse-relaunch-other-version/`; `version_plugin` and `version_installs` in `scripts/redline-setup.sh`.
- **Relevance:** how a script tells a checkout loaded in place from a cached release (`plugin: {self, inPlace}`), and the rule that a sentence about what happens next is run for each way a session loads Redline. Answer 3's rider is that rule applied to #66's sentences.
- **Key patterns:** a class of such sentences is settled by a table, each cell a run; a version is checked against every version `main` has carried.

### #105, #75 and #126: class tables before a plan

- **Location:** `agent-os/specs/2026-11-24-1231-105-template-v6-ends-class-rule-defer/` (its `shape.md`).
- **Relevance:** the form of this spec's Tables A, B and C: every reader of a value, each row a run, with the readers no issue names in scope and whatever is left drafted under "For you to open".

## Other repositories read

### Losers League

- **Location:** `~/Code/Sites/loser`: `.claude/commands/agent-os/shape-spec.md` (the gate, step 1 `composer test && composer browsertest`), `.claude/redline/checks.json` (one step `tests`, baseline 401 s), `.claude/redline.json` (`checker: full`, `checkerStallMs: 900000`, written by hand).
- **Relevance:** the one observed case of #142 and of #153. Read only; the measurement ran on a copy in the session's scratchpad.
