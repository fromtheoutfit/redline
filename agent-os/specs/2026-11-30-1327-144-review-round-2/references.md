# References for PR #144 Review Round 2

Shaped by Redline in unattended mode. Line numbers are at `f031620`.

## Similar Implementations

### `prior-findings` in `scripts/redline-gh.sh`

- **Location:** `scripts/redline-gh.sh`:
  - the header's `prior-findings` entry (24-70), where 35-36 say the summary is never one and 41-45 give the form a path is written in;
  - `prior-findings` (630-704): `body_lines` and its comment (644-654), `finding_lines` and its comment (655-659), the proof by its own comment or marker (684-686), the reply's selection and text (687-697).
- **Relevance:** R2-3's reader is `finding_lines`. R2-2's reach is `body_lines` plus the proof, and R2-4's decline keeps that proof.
- **Key patterns:** the reply read (697) is the form round 1 gave a read by place. Every comment in the jq is worded without an apostrophe, since the program is single-quoted.

### `place` and `in_code`

- **Location:** `scripts/redline-gh.sh`, `place_comments`: `in_code` and `block` (508-516), the body join under `### Not placed inline` (521).
- **Relevance:**
  - R2-3: `in_code` is the writer whose inverse the reader must be. It pads both ends when the path begins with a backtick.
  - R2-1: the join is where a carried comment's open fence meets every later moved block.

### The workflow's writer and the fallback carry

- **Location:** `workflows/redline-loop.js`:
  - the intake (`priorFindings`, `carryList`, `priorById`, 149-152);
  - `inCode` and `longestRun` (1645-1667);
  - `commentBody` (1894-1921), the reposted description at 1902;
  - `reconcilePrior`'s fallback carry (3782-3795).
- **Relevance:**
  - R2-3: `inCode` pads both ends together, as `in_code` does.
  - R2-2: `carryList` keeps both lines of a forged id, and the fallback carry posts the first.
  - R2-1: the carried description is posted as read, then its `Could not confirm` line.
- **Key patterns:** none to borrow. This round changes no line of the workflow.

### The tests the tasks extend

- **Location:**
  - `tests/gh-test.sh`:
    - the fixture copy line (154);
    - the fake `gh`'s routes (421-475, PR 26's at 467-469);
    - the readers-by-position block (963-1007). In it, the PR 23 cases at 971-976, the swap of a page at 979-981, the `code-spans.json` cases at 991-994, the `code-line-breaks.json` case at 1002-1003, and PR 26's at 1005-1007.
  - `tests/gh-fixtures/reviews-26.json` and `comments-26.json` (the shape PR 27's fixture follows), `code-spans.json` and `code-line-breaks.json` (the shape of `code-spans-leading-space.json`).
  - `tests/loop-test.mjs`: the posted value block (2952-2973; `lineBreaks` at 2968-2973) and the statements block (5101-5117).
- **Relevance:** each task adds its cases beside these, in their form.

### The pull request's own spec

- **Location:** `agent-os/specs/2026-11-30-0735-88-multi-line-posted-text-newline-rule/shape.md`, the decisions and build defaults the round's answers rest on:
  - decision 13 (a finding line only with its own comment), 18 (reposted as read; the riders) and 24 (the carried description's fence);
  - the Build defaults of Task 5 (the summary before the first heading; `place`'s path line; the shared fixture);
  - Evidence, "This repository's run records" (line breaks in summaries and titles).
- **Relevance:** the answers this round's sorting rests on (`shape.md`, Unattended answers 6 to 8).

### Round 1 of this pull request

- **Location:** `agent-os/specs/2026-11-30-1327-144-review-round-1/`: `shape.md` (R1-1 to R1-8) and `plan.md` (its tasks and As built).
- **Relevance:** the form this plan follows: a fixture per PR number, a page swap, a pin seen red under a mutation with a `cmp` after.

### Docs the tasks touch

- **Location:**
  - `docs/upgrading.md`, "Two Redline versions on one pull request (0.5.2, #88)" (71-81);
  - `docs/running.md`, "How the review is posted": "What is posted as read" (276-280) and "What each reader takes (#88)" (283-290);
  - `docs/scripts.md`, `redline-gh.sh`'s quoted header (`prior-findings` at 44-46);
  - `README.md`, Known limits, "Text posted before 0.5.2" (131).

### The reproductions

- **The reviewer's:** this session's scratchpad, `pf.jq` (the script's jq, lines 642-703), `reviews.json` and `comments.json` (R2-2 and R2-4), `probe/` (R2-3).
- **The shaper's:** under `/tmp/redlinerepro/`:
  - `shaper-r2-144-spans.jq` with `shaper-r2-144-spans.json`: R2-3's candidate readers on eleven path forms;
  - `shaper-r2-144-incode.jq`: `place`'s `in_code`, which checks that each span is the writer's;
  - `shaper-r2-144-pf-candidate.jq`: the whole reader with Task 4's change, run against every fixture;
  - `shaper-r2-144-lead-*.json` and `shaper-r2-144-code-spans-leading-space.json`: Task 4's fixture and the body it builds;
  - `shaper-r2-144-forged-*.json`: R2-2's four shapes;
  - `shaper-r2-144-reviews-27.json` and `shaper-r2-144-comments-27.json`: Task 3's PR 27 fixture.
