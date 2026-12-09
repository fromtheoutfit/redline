# References for PR #167 Review Round 2

Shaped by Redline in unattended mode. Every location below was opened at `33b8652`.

## Similar Implementations

### `postedBlock` and the rule's comment

- **Location:** `workflows/redline-loop.js`, lines 1767-1825 (the comment) and 1826-1879 (the function).
- **Relevance:** `INDENTED` (line 1830) is the cause. It is read at line 1866, which opens a block, and at line 1867, which continues one. Lines 1787-1789 of the comment state the rule.
- **Key patterns:** `DEEP_FENCE` (line 1828) already reads any spaces before a tab (`[ \t]*\t`). The new `INDENTED` counts the same way.

### `untabbed`

- **Location:** `workflows/redline-loop.js`, lines 1904-1913.
- **Relevance:** its docblock states how GitHub counts a tab: "to the next multiple of four as GitHub counts them". Under `quote` and `item`, the line the fix keeps goes through it, so two spaces and a tab become four spaces.

### The other indent tests of the scan

- **Location:** `workflows/redline-loop.js`:
  - `fenceOpening` (line 1888);
  - the closing-fence pattern (line 1855);
  - `LIST_OR_NOTE` (line 1829);
  - `unfenced` (line 1648).
- **Relevance:** each allows up to three spaces and no tab. That is right, since a tab there reaches column four. They were read for R2-1's class and are not changed.

### The summary's call

- **Location:** `workflows/redline-loop.js`, lines 1489-1496 (`reviewBody`).
- **Relevance:** `postedBlock(summary, { quote: true })`. Through it the summary meets the scan, new in this pull request (#152).

### Loop-test pins

- **Location:** `tests/loop-test.mjs`:
  - lines 2726-2812, the block rule's cases. Lines 2762-2763 are the indented block cases, which use four spaces and a lone tab only.
  - lines 2850-2860, the summaries that begin with a fence run;
  - line 2861 on, the summary-quote fixture's cases.
- **Relevance:** Task 2 appends its two block cases to the `blocks` list, and adds its summary case after the fence-run summaries.

### The reviewer's reproduction

- **Location:** `/tmp/redlinerepro/reviewer-r2-repro.mjs`.
- **Relevance:** it runs `postedBlock` on the finding's inputs: the description, the summary under `quote: true`, and the one-space and three-space forms. The guard refuses `node` to the shaper, so it was read and not run. Task 2's red run measures the same inputs.

### The #88 spec's statement of the rule

- **Location:** `agent-os/specs/2026-11-30-0735-88-multi-line-posted-text-newline-rule/plan.md`, lines 128 and 147.
- **Relevance:** line 147, "a line of four spaces or a tab after a blank line", states GitHub's rule as it was understood, and is not a choice against the spaces-and-tab form (`shape.md`, Unattended answer 1). Line 128 lists what the #88 spec rendered as not a fence, "a tab or four spaces after a blank line with no list open (an indented block)": the spaces-before-a-tab form was not among them, which is why it is unrendered here (`shape.md`, Unattended answer 5).

### The docs

- **Location:** `docs/running.md`, "How the review is posted", line 269 (the indented block item).
- **Relevance:** its first sentence states the rule, and Task 2 changes it.

### README Known limits

- **Location:** `README.md`, "Known limits", the bullet "Free text is posted escaped, and that has costs." (line 117), its fence sub-bullet (line 124), which ends with the R3-4 sentence.
- **Relevance:** the R3-4 sentence is the model for an expected, unrendered rendering of an indent ("and so, expected, are lines of four spaces directly after a heading or a thematic break ... not rendered as posted; #144, R3-4"), and the title `@word` sentence of the drafted-issue bullet is another of its kind. Task 2's Change 6 adds the spaces-and-tab sentence right after R3-4's (`process/docs-gate.md` line 18).
- **Not changed:**
  - The fence sub-bullet's earlier sentence about a fence indented "by a tab", and `docs/running.md` line 271. They speak of a fence indented by a tab, which `DEEP_FENCE` already reads with any spaces before it.
  - The R3-4 sentence itself, in README and in `docs/running.md` line 269, about four spaces right after a heading, a thematic break or a closing fence. That is a different limit.
