# References for PR #144 Review Round 3

Shaped by Redline in unattended mode. Line numbers are at `8db301f`.

## Similar Implementations

### The block rule and its helpers in `workflows/redline-loop.js`

- **Location:**
  - `postedText` (1603-1611), `escaped` (1616-1618), `inert` (1632-1635), `unfenced` (1641-1643);
  - `textParts`, `triggered` and `spansOf` (1723-1758);
  - `postedBlock` and its docblock (1760-1853): `DEEP_FENCE`, `LIST_OR_NOTE` and `INDENTED` (1801-1803), `own` (1806), the fence branch (1819-1834), the indented block (1835-1840), the prose run (1841-1850);
  - `fenceOpening`, `emptyLine`, `delimiterRow` and `untabbed` (1857-1882).
- **Relevance:**
  - R3-1: `inert` writes a backtick as a reference and leaves a tilde; `fenceOpening` takes a fence only at a line's start, so a quoted fence is prose.
  - R3-3: the fence branch gives a one-line fence its closing line; `own` sets it in a paragraph of its own after the workflow's words.
  - R3-4: the indented block is taken only after an empty line, so four spaces after a heading join the prose run.
- **Key patterns:** none to borrow. This round changes no line of the workflow; the mutations of Tasks 2, 4 and 5 are made at 1633, 1804 and 1850 and put back.

### The callers of the block rule

- **Location:** `workflows/redline-loop.js`:
  - `commentBody` (1894-1921): the description at 1902, the proposed fix at 1904;
  - `issueDraft` (1946-1959): the found at 1950, the Why and Proposed fix items at 1953-1954;
  - `postedSentence` (1999-2023): the one-line branch and the paragraph-starting branch at 2017;
  - `earlierRoundsLines` (6245-6270): the resolved why in `words` (6262), posted as one field (6268);
  - `resolvedReplies` (4562-4572): the resolved why posted with `said` (4571).
- **Relevance:** R3-3's exception names every caller that reads a one-line text whole; R3-5's two places for a resolved why are 6268 and 4571.

### The readers in `scripts/redline-gh.sh`

- **Location:**
  - `FIRST_LINES` and `TITLE_LINES` (221-222);
  - `has-review` (612-623) and `last-round` (625-630);
  - `human-review` (713-774): `redline_review` and `redline_reply` (737-738), `$redline_ids` (744), `$open` (749-752), `$humans` (753);
  - `last-human-review` (783-791).
- **Relevance:** R3-2. Each takes Redline's words from the place Redline writes them, and none checks who posted the body.
- **The base:** `origin/main` `scripts/redline-gh.sh` 570-586 (`has-review` and `last-round` over every line of every body) and 670-671 (the same `human-review` definitions).

### The tests the tasks extend

- **Location:** `tests/loop-test.mjs`:
  - the block table `blocks` (2719-2777; `X` and `E` at 2720-2721), its existing one-line fence case at 2744 and its closing-fence case at 2747;
  - the table `fixes` (2779-2792);
  - the Earlier rounds pin at 2914;
  - the statements block (5108-5133; `readme` and `postedDoc` at 5118-5119);
  - the scenario `left: a decision of several lines, then a dropped draft whose reason begins with a fence run` (5509-5518).
- **Relevance:** each task appends its cases to these tables and its statements check after the last one, in their form.

### The pull request's own spec

- **Location:** `agent-os/specs/2026-11-30-0735-88-multi-line-posted-text-newline-rule/`:
  - `shape.md`:
    - decisions 19 to 22;
    - the Build defaults of Tasks 3 and 4;
    - Table A, rows A19, A22 and A25, and Table B (255-275);
    - Evidence, "What the renders show" (427-453) and the indented-block renders (703-747).
  - `plan.md`, As built:
    - Task 3's notes (283-325), among them "A one-line text goes through the scan" and "An indented block needs an empty line before it";
    - the corpus rows "a fence in a blockquote" (453-455, 1204-1206) and "a one-line text that is a fence line" (603-605);
    - the renders of "a one-line description that is a fence line, closed by the scan" and "a one-line summary that is a tilde fence line" (773-792);
    - "a fence whose info string is an at-word" (814-816);
    - the Known limits renders K15 and K19 (1507-1526).
- **Relevance:** the answers this round's sorting rests on (`shape.md`, Unattended answers 6 to 10).

### Rounds 1 and 2 of this pull request

- **Location:** `agent-os/specs/2026-11-30-1327-144-review-round-1/` and `agent-os/specs/2026-11-30-1327-144-review-round-2/`: `shape.md` and `plan.md`.
- **Relevance:**
  - the form this plan follows: docs fixed with a statements check that is red first, and a pin that already holds seen red under a mutation made in place;
  - R2-1's wording for a behaviour traced and not rendered.

### Docs the tasks touch

- **Location:**
  - `README.md`, Known limits, "Free text is posted escaped, and that has costs": the sub-bullet at 123, the formula line at 124, and "What the rule does not reach" (130-136);
  - `docs/running.md`, "How the review is posted":
    - the one-line fields (239-251);
    - the block rule (261-265), with its one-line sentence at 267 and its indented block at 269;
    - "What each reader takes (#88)" (283-290).

### The reproductions

- **The reviewer's:** `/tmp/redlinerepro/reviewer-r3-probe.mjs` with `reviewer-r3-cases.json`, the block rule's functions cut out of the workflow and run on eight texts. Read, not run: the shaper's guard refuses `node`.
- **The shaper's:** under `/tmp/redlinerepro/`, R3-2's measurement:
  - `shaper-r3-144-reviews.json`: Redline's round 1 review, a teammate's review that opens `Redline round 2 ...`, and another teammate's review;
  - `shaper-r3-144-comments.json`: Redline's comment, a teammate's question, a teammate's reply that opens `Redline round 1 ...`, and a teammate's comment that opens `Redline human review 4 ...`;
  - `shaper-r3-144-comments-b.json`: a teammate's comment under the review that opens with Redline's words, and one under the other review;
  - `shaper-r3-144-human.jq`: `human-review`'s jq, lines 737-773, run with `jq -n --slurpfile`;
  - `shaper-r2-144-empty.json`: an empty list, for the issue comments.
