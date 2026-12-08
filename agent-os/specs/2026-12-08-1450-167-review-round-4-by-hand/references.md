# References for PR #167, round 4 by hand

Every location below was opened at `a53d76c`, the head the run left, unless it names `main`.

## Similar Implementations

### Round 4's record

- **Location:** `agent-os/specs/2026-12-08-0849-167-review-round-4/redline/` (`round-4-review.json`, `round-4-findings.json`, `cap-hit.md`).
- **Relevance:** the five findings, each with its proposed fix, and the coverage pass's four candidates. The coverage candidate behind R4-5 names both `[label]:` and `[^label]:`; the finding's title names the link reference definition only (decision 14).

### The three earlier rounds

- **Location:** `agent-os/specs/2026-12-08-0849-167-review-round-1/shape.md`, `-round-2/shape.md`, `-round-3/shape.md`.
- **Relevance:** R1-4's layout ("Own paragraph after it"), R2-1's indented line (stated as expected, not rendered) and R3-5's join (traced, its draft dropped by the person), the three things decision 5 renders. Round 3's "Three places reach it" is the trace R4-1 corrects.
- **Key patterns:** each records that no role in a Redline round can render. This round can, so their sentences are measured here and their files stay as written.

### The block rule (R4-5)

- **Location:** `workflows/redline-loop.js`: `postedText`, `escaped` and `inert` (lines 1609-1641), `unfenced` (1648), `textParts`, `triggered` and `spansOf` (1730-1766), `postedBlock` and its comment (1767-1887), `postedSentence` (2050-2075), `readBack` (1702-1710).
- **Relevance:** the three sites where a line of free text can begin a paragraph: the one-line path that begins a line (1839), the text escaped whole (`quoted`, 1842) and the prose rows (1884). `LIST_OR_NOTE` (1833) holds the footnote branch decision 14 drops.
- **Key patterns:** a replacement that makes text inert is a character reference GitHub decodes after it has read the blocks (`&#8288;`, `&#96;`, `&#126;`, `&#10;`); code spans are left as written; a text escaped whole shows its entities inside code. `readBack` is the exact inverse of the one-line rule and decodes nothing the block rule alone writes, which is why the new reference stays out of one-line fields.

### Where each free text is posted (Table A's places)

- **Location:** `workflows/redline-loop.js`: `reviewBody`'s summary (1496), `commentBody` (1936, 1938), `issueDraft` (1993, 1998, 1999), `replyBody` (2283-2315), `draftCloseParts` (3993), `outcomeParts` (4003-4026), the resolved reply (4632), the handoff's lines (6076, 6092, 6330-6331).
- **Relevance:** every call of `postedBlock` and every `said` part of a sentence; `asRead` and a carried description are reposted as read (decision 15).

### The #145 spec's tables and scripts

- **Location:** `agent-os/specs/2026-12-07-2034-145-151-152-rendering-batch/shape.md`: "How the tables were measured", Table F (its places are Table A's), Table H, "The first sweep".
- **Relevance:** the method this round repeats: the workflow under the loop harness's mock, the script's own `mark`, the markdown endpoint, the readers of each release behind a fake `gh`, the sweep. Its Table F measured each text's opening and ending against lists, headings, quotes, tables and fences, and held no row for a definition.

### #88's decision 18 (decision 15)

- **Location:** `agent-os/specs/2026-11-30-0735-88-multi-line-posted-text-newline-rule/shape.md`, decision 18; `docs/running.md`, "What is posted as read".
- **Relevance:** text already on GitHub is never passed through the rule again, since it would be escaped twice. It stays.

### The statement checks and the scan's cases

- **Location:** `tests/loop-test.mjs`: the scan's cases (2726-2812; the two that hold a footnote label at 2767 and 2774), the reply cases (2970-3000), the summary cases (2850-2882), the left finding's dropped draft (5750-5776), the statement checks (5302-5365; R3-5's at 5310-5313).
- **Relevance:** where Task 6's cases go and which earlier pins change.

### The summary-quote reader rows (R4-4)

- **Location:** `tests/gh-test.sh`, lines 1575-1612; `scripts/redline-gh.sh`, `human-review` (968-1002).
- **Relevance:** `human-review 35 @author` returns `{reviews: [], body: null, comments: []}` when the login matches no review, which is what the row expects of a fixture that holds only Redline's review.

### The decided reply and the outcome's parts (R4-1)

- **Location:** `workflows/redline-loop.js`, `replyBody`'s `decided` and `left` cases (2290-2306), `outcomeParts` (4012-4018), `humanSummary`.
- **Relevance:** a decided reply always has ` Applied in …` or ` No code change.` between the restatement and the drop's reason; a left one has nothing between them.

### What reopens a settled finding (R4-3)

- **Location:** `docs/running.md`, line 49; `workflows/redline-loop.js`, `CARRY` (129) and the history header (2369); `git show redline--v0.6.0:workflows/redline-loop.js` for the same sentences in 0.6.0; `agents/redline-reviewer.md`.
- **Relevance:** a finding declined for want of confirmation can be reopened by a coverage candidate; a decided one stays settled whatever its commits. The exception is in every release from 0.4.0.

### An earlier by-hand round

- **Location:** `agent-os/specs/2026-11-27-1642-137-review-round-4-by-hand/` (`shape.md`, `plan.md`, `redline/round-4-reply-*.md`).
- **Relevance:** the form of a by-hand round's spec folder and of its drafted replies.
