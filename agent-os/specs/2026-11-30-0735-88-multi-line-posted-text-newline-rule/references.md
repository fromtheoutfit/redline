# References for #88 and #101: one escaping rule for multi-line posted text, and a newline rule

## Similar Implementations

### #87: text Redline posts from the finder and the verifier

- **Location:** `agent-os/specs/2026-11-12-0948-87-posted-text-mentions-and-escaping/` (its `shape.md`: decisions 13 to 18, Evidence, Round trip).
- **Relevance:** the rule this spec extends. `postedText`, `textParts` and `readBack` are its functions, and its Evidence is why a trigger escapes a text whole.
- **Key patterns:**
  - one function for every field, with fields that share a line read as one text;
  - every construct rendered through `gh api markdown -f mode=gfm` on invented text before it is decided;
  - the inverse shares the span reader, so a text read back splits as it was written;
  - a decode at intake, so a title posted again is escaped once.

### The #87 follow-up: the joiner as a reference

- **Location:** `agent-os/specs/2026-11-12-1310-87-joiner-reference-and-closing-line/`.
- **Relevance:** why the joiner is written `&#8288;` and never as the character: the GitHub agent copies a body with the Write tool and nothing compares the copy. `&#10;`, `&#13;` and `&#183;` follow the same reasoning.
- **Key patterns:** `readBack` strips the workflow's reference before it decodes `&amp;`, so a reference the finder typed reads back as typed.

### #89 round 3: the backslash trigger

- **Location:** `agent-os/specs/2026-11-12-1337-89-review-round-3/` (Decision 3; the round's For the person line on a fence after a newline).
- **Relevance:** how a trigger is narrowed: nine texts rendered through a scratch copy of the function. This spec's corpus is the same method. The fence after a newline is #88's third Done when.

### #95 and #97: the drafted issue

- **Location:** `agent-os/specs/2026-11-16-1026-95-defer-means-tracked/` and `agent-os/specs/2026-11-16-1358-97-review-round-3/`; in the code, `issueDraft`, `draftTitle`, `draftParts` and `DRAFT_FORM` in `workflows/redline-loop.js`, and `defer` in `scripts/redline-gh.sh`.
- **Relevance:** #101 was deferred from #97's round 3 (R3-3), which asked the agents for one paragraph a field in place of a rule. The draft's last line is what the lookup of a filed issue reads (Table B, B10).
- **Key patterns:** a title is plain text on GitHub and is never escaped; the session fences a printed draft with a run of backticks longer than any in it (#97, R2-3), which Table C's fix repeats for the finish prompt.

### The functions that post

- **Location:** `workflows/redline-loop.js`:
  - `postedText`, `readBack`, `textParts` (about lines 1575 to 1638);
  - `findingLine` (1439), `reviewBody` (1467), `personLine` and `setAsideBlock` (1542, 1560);
  - `commentBody` (1650), `issueDraft` (1699);
  - `decisionSentence` (1728), `replyEntry` and `priorReplyEntry` (1790, 1806), `replyBody` (1898);
  - `outcomesFor` (3530), `describeOutcome` (3602);
  - `reconcilePrior` (3419), which copies an earlier comment's body into a fallback carry;
  - `handoffComment` (5489), `deferredSection` (5651), `leftToYou` (5660), `capComment` (5743), `earlierRoundsLines` (5882);
  - `finishPrompt` (2761) and the three `<<<` sites (1982, 2361, 2392).
- **Relevance:** every row of Table A is one of these.

### The readers

- **Location:** `scripts/redline-gh.sh`: `place_comments` (438), `has-review` (570), `last-round` (581), `prior-findings` (588), `human-review` (646), `last-human-review` (713), `defer` (827); the header, lines 1 to 181, quoted in `docs/scripts.md`.
- **Relevance:** every row of Table B is one of these.
- **Key patterns:** jq's `^` matches only at the start of a string (measured), so a reader anchored there already reads one position; the `grep` readers and `split("\n")` read every line.

### The harnesses

- **Location:**
  - `tests/loop-test.mjs`: `mock`, `go`, `review`, `comment`, `replies` (lines 45 to 588); section 16, "Posted text (#87)", from line 2521; the draft-form pin at line 3394;
  - `tests/gh-test.sh`: the fake `gh` (line 272), PR 14's and PR 16's `prior-findings` cases, the `defer` cases near line 1000.
- **Relevance:** the tables were measured by loading the loop harness's own mock beside scenarios of this spec, and by running the real script against a fake `gh`. The pins go where the #87 pins are.
- **Key patterns:** escaped text is pinned as the string the workflow writes; a pin that already holds is seen red under a mutation of its clause, with the harness loaded against a mutated copy in the temp directory; a claim that prompts are unchanged is proven by a sweep of every scenario.

## Issues

- **#88** and **#101**: the two this spec closes.
- **#82**: shares `classify` with Table B's B5; left to it, with a drafted comment.
- **#104**: counts a draft's version over the text `issueDraft` composes; unchanged within a run.
- **#135**: a run never relaunches under another version, which is why a changed prompt costs no replay.
