# References for the rendering batch: #145, #151 and #152

## Similar Implementations

### #88 and #101: one rule for multi-line posted text

- **Location:** `agent-os/specs/2026-11-30-0735-88-multi-line-posted-text-newline-rule/` (its `shape.md`: Tables A and B, decisions 12, 18, 21 and 22, the build defaults of Task 3; its `plan.md`, As built).
- **Relevance:** the rule this spec changes. Table F's rows are Table A's rows that go through the block rule or are reposted, and Table H's readers are Table B's readers of a review body. Decision 12 there made the summary one line so that no line of it starts a line a reader takes; decision 14 here keeps that guarantee and gives the summary its lines back.
- **Key patterns:**
  - one function for every multi-line free text, and a doubt form (a blockquote) where the scan cannot place a fence;
  - "GitHub ends every block inside a quote where the quote ends" (decision 21), which is why a quote is safe around a summary;
  - every construct rendered through `gh api markdown -f mode=gfm` on invented text before it is decided;
  - a build default this spec reverses: "a one-line text goes through the scan, so one that opens a fence is given its closing line".

### #144's round 3: the one-line fence, documented

- **Location:** commit `51c0dda` (`README.md`, `docs/running.md`, `tests/loop-test.mjs`); the round's spec folder `agent-os/specs/2026-11-30-1327-144-review-round-3/`.
- **Relevance:** R3-3 found #151 and could only document it. Its two loop pins and its statement check are the ones this spec inverts.

### #146: the marker on Redline's own posts

- **Location:** `agent-os/specs/2026-12-02-1010-146-marker-on-redlines-own-posts/`; `mark`, `marked` and `unmarked` in `scripts/redline-gh.sh`.
- **Relevance:** the marker sits on line 2 of a reply, between the workflow's opening line and whatever follows. Until this spec a text of several lines ran on from line 1, so the marker split its first paragraph (#157, R3-1). The measurements here put the marker on with the script's own `mark`.

### #95 and #97: the drafted issue

- **Location:** `issueDraft`, `draftTitle` and `draftParts` in `workflows/redline-loop.js`; `defer`, `whole_issue` and `redline_issue` in `scripts/redline-gh.sh`.
- **Relevance:** the layout #145 changes. An issue filed before 0.5.3 is told by its Why and Proposed fix lines at line starts, and every issue by its last line, so the new line goes between the found and the items and nowhere else.

### The functions that post

- **Location:** `workflows/redline-loop.js` at `29e8c85`:
  - `postedText` (1605), `unfenced` (1643), `postedBlock` (1802), `fenceOpening`, `emptyLine`, `untabbed` after it;
  - `reviewBody` (1464), whose line 1492 posts the summary;
  - `commentBody` (1896), `issueDraft` (1948);
  - `postedSentence` (2001), whose line 2019 is the sixth call of `postedBlock`;
  - `replyBody` (2226), `outcomeLine` (6025) and `leftToYou` (6034), `earlierRoundsLines` (6258).
- **Relevance:** every row of Tables F and G is one of these.

### The readers

- **Location:** `scripts/redline-gh.sh`: the jq library `MARKS` (309), `redline_rounds` (715), `has-review` (818), `last-round` (837), `prior-findings` (849, with `body_lines`, `finding_lines` and `classify`), `human-review` (929), `pr-comments` (755), `place_comments` (638), `post-review` (1020), `defer` (1137).
- **Relevance:** every row of Table H. None changes; two comments do.

### The harnesses

- **Location:**
  - `tests/loop-test.mjs`: `mock`, `go`, `comment`, `replies`, `replyFor` (to line 600); the posted-text section from line 2546, with `review` (2550), the block rule's cases (2735 to 2830) and the reply and handoff cases after them; the filing cases from line 3895; the `left:` cases near line 5598; the statement checks near line 5176.
  - `tests/gh-test.sh`: the fake `gh` (from line 297), the `prior-findings` and `defer` cases, `tests/gh-fixtures/`.
- **Relevance:** the tables were measured by loading the loop harness's own mock beside scenarios of this spec, and by running the real script and each release's copy against a fake `gh`. The pins go where the earlier ones are.
- **Key patterns:** escaped text is pinned as the string the workflow writes; a pin that already holds is seen red under a mutation of its clause; a fixture shared by both harnesses holds the workflow and the script to the same text (`tests/gh-fixtures/code-spans.json`); a claim about prompts is proven by a sweep of every scenario, the whole harness once under each script.

## Issues

- **#145**, **#151** and **#152**: the three this spec closes. #145's comment (2026-12-03) says which lines of a draft tell an issue filed before the marker.
- **#157**, R3-1: the Known limits line on a link or emphasis across a reply's first line break, traced then and rendered here.
- **#147**, **#82**, **#158**, **#161**, **#142**: out of scope. No reader's behaviour changes here, so none shares a changed reader.
- **#135**: a run never relaunches under another version, which is why a changed prompt costs no replay.
