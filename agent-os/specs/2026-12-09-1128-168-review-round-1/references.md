# References for PR #168 Review Round 1

Shaped by Redline in unattended mode. Every file below was opened at `c16ab2d`; line numbers are at that commit.

## The code each finding names

### `commented` and the marker library (R1-1)

- **Location:** `scripts/redline-gh.sh`: the header's `commented` entry (99-112), the marker library `MARKS` (363-416: `bare`, `opening`, `marked`, `unmarked`), the `commented` subcommand (1017-1053), and the other readers that take a line without its carriage return (`body_lines` 475, `answers` 1143, the issue marker match 1378, `replied` 995-1014).
- **Relevance:** the whole-text compare at 1050 is the cause; the other readers show the rule it misses.
- **Key patterns:** `split("\n") | map(bare)`, as the body-reply branch at 1049 already does.

### The gh harness on PR 38 (R1-1)

- **Location:** `tests/gh-test.sh` (the PR 38 paragraph of the header, 94-118; the `commented` cases, 1690-1728); `tests/gh-fixtures/issue-comments-38.json` (comments 6001-6012; 6008 is the one-line summary stored with GitHub's line ends).
- **Relevance:** where the new fixture comment and case go; only `commented` reads PR 38's issue comments.
- **Key patterns:** `posted()` and `is`; a carriage return written as a JSON escape.

### The revise skill's mapping (R1-2)

- **Location:** `skills/redline-revise/SKILL.md`, step 3 (line 24) and step 6 (29); `workflows/redline-loop.js`, the revise-only pass (6648-6677) and `sweepThreads`' one caller (6284); `tests/guard-cases.tsv` 160-163 (`posted-review` for each role).
- **Relevance:** the read the finding names, and where a revise-only pass ends (it never sweeps threads).

### The post step (R1-4)

- **Location:** `workflows/redline-loop.js`: `postPrompt` (2728-2760), `post()` (3902-3950), `POST_SCHEMA` (980); `agents/redline-github.md`, the `post-review` bullet (22) and the Rules (37-41).
- **Relevance:** the prompt's one sentence on errors, and the error path that stops a review with no id.

### The prompts beside it that run one of #147's reads (R1-4's siblings)

- **Location:** `workflows/redline-loop.js`: `pushReplyPrompt` (3127-3156), `finishPrompt` (3188-3216), `resumeLine` (778-842, the Finish comment clause at 836-838), `specStatusPrompt` (3263-3274), `recordStatusPrompt` (3248-3259), `deferPrompt`, `updatePrompt`, `resolveThreadsPrompt` and `lastRoundPrompt` for how each names a failure; the stops on a push-and-reply error (4863, 4885, 5918) and on a Finish comment error (6290).
- **Relevance:** read to settle whether R1-4's cause is a class.

### The shape prompts and the shaper's rule 2 (R1-5)

- **Location:** `workflows/redline-loop.js`: `shapePrompt` (2782-2790), the human pass's shape prompt (2833), `reviewPrompt`'s read (2410), `gatherPrompt` (2371); `agents/redline-shaper.md`, rule 2 (19); `agents/redline-reviewer.md`, "What you receive" (as this pull request changed it).
- **Relevance:** every prompt that names `redline-gh.sh pr`, and each role's agent file.

### The two no-answer checks (R1-6)

- **Location:** `workflows/redline-loop.js`: `RUN_LINE` (490), `specFolderFor` (548), `abs` (578), `pathSegments` and `repoPath` (584-624), `cleanPaths` (658), `checkSpec` (4460-4492), `commitRecord` (6457-6493); `scripts/redline-gh.sh`, `spec-status` (1475-1490), `record-status` (1492-1504), the change to the repository root (837).
- **Relevance:** the exact compares, the reader the standard names, and what the script echoes.
- **Key patterns:** `repoPath(path).path`, as `cleanPaths` reads a list.

### The sites of `checkError` (R1-7)

- **Location:** `workflows/redline-loop.js`, `stageError` and `checkError` with their docblock (753-766); `tests/loop-test.mjs`, the comment above `OWN_CHECKS` and the table (455-490), the resume section's comment (1798-1804); `docs/running.md` 38, 178, 225; `agents/redline-github.md` 31-32; `skills/redline/SKILL.md` 52, 277; `agent-os/standards/testing/tests.md` 16.
- **Relevance:** every text the R1-7 sweep found, exposed or holding.

### The schema comments (R1-3)

- **Location:** `workflows/redline-loop.js` 1005-1051 (`FILE_OP_SCHEMA`, `RECORD_STATUS_SCHEMA`, `LAST_ROUND_SCHEMA`, `DEFER_SCHEMA`, `SPEC_FACTS` and `SPEC_STATUS_SCHEMA`), and the line above each `_SCHEMA` constant.

## The loop harness

- **Location:** `tests/loop-test.mjs`: the header and `baseArgs` (1-35, 429-435), the mock's answers for gather, post, spec status and record files (80-196), `go()` (503-551, returning `{ res, calls, thrown }`), the record scenarios (830-842), the block "The GitHub agent's own reads (#147)" (6650-6700).
- **Relevance:** where each new check and scenario goes, and the knobs it uses (`postError`, `postReviewId`, `specFolder`, `recordPaths`).

## The pull request's own record

- **`agent-os/specs/2026-12-09-0708-147-github-agent-reads-into-redline-gh/shape.md`:** decisions 2, 13 and 16; Table A (rows A3 to A7, A16, A18) and its As built; Evidence; "For you to open"; the standards retrospective's thirteen edits.
- **The pull request's description,** read with `scripts/redline-gh.sh pr 168`.
- **`git diff main...HEAD`** for `README.md` (the Known limits item removed and the one added), `docs/running.md`, `agents/redline-reviewer.md` and `workflows/redline-loop.js`.
- **`docs/upgrading.md`,** "The GitHub agent's own reads (0.6.2, #147)" (157-173); **`docs/scripts.md`** 108-122 (the header's copy).

## Form

- **`agent-os/specs/2026-12-08-0849-167-review-round-1/`:** the form of a review round's four files, its sweep table and its Task and gate wording.

## Scratch files

- `/tmp/redlinerepro/reviewer-r1-commented.jq` and `/tmp/redlinerepro/reviewer-r1-commented.json`: the reviewer's reproduction for R1-1.
- `/tmp/redlinerepro/shaper-r1-commented.jq`: the shaper's measurement of R1-1's compare, as it stands and as proposed (`shape.md`, R1-1).
- `/tmp/redlinerepro/shaper-r1-prompts.mjs`: written to build the prompts R1-4's siblings run; not run, since the guard refuses `node` to the shaper.
