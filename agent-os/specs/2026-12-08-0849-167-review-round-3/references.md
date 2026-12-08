# References for PR #167 Review Round 3

Shaped by Redline in unattended mode. Every location below was opened at `521e91c`, unless it names `main`.

## Similar Implementations

### `reviewBody` on `main` (R3-1)

- **Location:** `git show main:workflows/redline-loop.js`, line 1492, and `unfenced` and `postedText` there.
- **Relevance:** how 0.5.2 to 0.6.0 posted the summary: `unfenced(postedText(review.summary.trim()))`, one line, a leading `#` kept. A summary that opens `### ` is therefore the body's first heading line.

### `prior-findings` and `body_lines` (R3-1)

- **Location:** `scripts/redline-gh.sh`, lines 71-100 (the header's `prior-findings` entry) and 866-879 (the `body_lines` comment and definition).
- **Relevance:** `$from` is the first line that `startswith("### ")`, and `listed` starts after it. The header (82-86) and the comment (869-873) state where a summary sits.
- **Key patterns:** the comment sits inside a single-quoted jq program, so a new comment line holds no single quote.

### The header's copy and the reader docs (R3-1)

- **Location:** `docs/scripts.md`, lines 81-100 (the header, quoted verbatim); `docs/running.md`, line 287 ("What each reader takes", the `prior-findings` item); `docs/upgrading.md`, line 77, and `README.md`, line 131, which speak of a summary posted before 0.5.2 and hold.

### `postedBlock` (R3-3, R3-4)

- **Location:** `workflows/redline-loop.js`, lines 1767-1828 (the comment), 1829-1886 (the function), 1906-1915 (`untabbed`).
- **Relevance:** `inQuote` (line 1835) untabs every row, fenced ones included; the comment's `quote` paragraph (1820-1828) gives the indented-block reason only. `own` (1839), `laid` (1840), `quoted` (1841) and the return (1885) hold the unreachable branch.
- **On `main`:** `const own = after && Boolean(fenceOpening(lines[0]))`, where the branch was live; `f7cca14` made `own` an alias.

### `postedSentence` and the drop branch (R3-5)

- **Location:** `workflows/redline-loop.js`, lines 2030-2071 (`postedSentence` and its comment), 3992 (`draftCloseParts`), 2296 and 2305 (`replyBody`'s decided and left replies), 3998-4024 (`outcomeParts`).
- **Relevance:** a set-apart free text is joined with `\n\n` (the `out +=` line); the drop branch's `' '` part strips to empty after a set-apart restatement, so the drop reason follows it directly.

### `issueDraft`'s line under the found (R3-5's proposed fix)

- **Location:** `docs/running.md`, "Deferred items", "The draft"; the #145 spec's decisions on the `<!-- -->` line (`agent-os/specs/2026-12-07-2034-145-151-152-rendering-batch/shape.md`).
- **Relevance:** the separator the deferred issue proposes for the join in `postedSentence`, written on every draft rather than after a test of the text.

### The #145 spec's decision on the summary's tabs (R3-3)

- **Location:** `agent-os/specs/2026-12-07-2034-145-151-152-rendering-batch/shape.md`, line 65.
- **Relevance:** "A tab that indents a line inside a fenced block of a summary is written as spaces too, since the layout does not tell the two apart; Known limits says so." Unattended answer 1 answers R3-3 from it.

### Loop-test anchors

- **Location:** `tests/loop-test.mjs`:
  - lines 2866-2873, round 2's R2-1 summary case, the model for Task 3's pin, which goes directly after it;
  - line 5298-5299, `readme` and `postedDoc`;
  - line 5301, the "Not measured" statement check, after which Task 5's check goes;
  - line 5313, the statement check Task 2 rewords;
  - line 5344, the summary-under-the-block-rule check, after which Task 3's statement check goes;
  - line 5346, the "from 0.6.1 a blockquote, every line" check, after which Task 2's new check goes.

### README Known limits (R3-5)

- **Location:** `README.md`, "Known limits", "What the rule does not reach:" (line 130), its last bullet `  - **Not measured:**` (line 140), before which Task 5's bullet goes; line 126, which already says a tab in a summary's quote is posted as spaces (R3-3).

### The PR description and `pr-body.md` (R3-2)

- **Location:** `workflows/redline-loop.js` lines 6212-6225 (Finish reads each round's `pr-body.md`, newest first); `templates/shape-spec-unattended.md` line 101 (the template's PR-description point, absent from this repository's unattended section); `agent-os/specs/2026-11-11-1409-86-review-round-2/shape.md` line 78 (Unattended answer 7, the same answer); `git show --stat 3123611` (R1-2's reader changes and its `docs/upgrading.md` section).
