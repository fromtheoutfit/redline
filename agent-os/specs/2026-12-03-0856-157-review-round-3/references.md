# References for PR #157 Review Round 3

Shaped by Redline in unattended mode. Every file below was opened for this round; line numbers are at `7523c4c` unless a commit is named.

## Similar Implementations

### The marker library

- **Location:** `scripts/redline-gh.sh`:
  - the `MARKS` heredoc, 309-382: `marker`, `slot` (312), `opening` (316-328, the summary's pattern at 323, the PR comment reply's at 324-325), `mark` (329-334), `marked` (335-338), `unmarked` (339-344);
  - `whole_review`, `redline_review` (351-358); `whole_reply`, `redline_reply` (362-363); `pass_in_thread`, `pass_in_comment` (368-373); `whole_issue`, `redline_issue` (378-381).
- **Relevance:** both findings. R3-1 is where `mark` puts a reply's marker. R3-2 is that `pass_in_comment` reads a summary by its opening and never reads its marker.
- **How it was run:** `sed -n '310,381p' scripts/redline-gh.sh | cat - <expression file> | jq -n -c -f /dev/stdin`, with each expression file under `/tmp/redlinerepro/shaper-r3-*.jq`. The library is read from the script, so nothing is copied by hand.

### The readers in the script

- **Location:** `scripts/redline-gh.sh`:
  - `prior-findings`: the thread reply's select and the issue comment reply's select (910-912), and the reply text it hands on (919);
  - `human-review` (929-992): the answered review bodies (962) and the open comments (964-969);
  - `last-human-review` (1005-1018);
  - the header: `prior-findings` (102-110), `human-review` (125-157), `last-human-review` (158-167), quoted verbatim in `docs/scripts.md` (154 and 176 for the two lines R3-2's sweep reads).
- **Relevance:** R3-2's sweep. Each reader the `docs/running.md` sentence names was run on a teammate's text that holds only an opening.
- **0.5.2, for the "as it was before 0.5.3" sentence:** `git show origin/main:scripts/redline-gh.sh`, `last-human-review` (783-791) and the `prior-findings` header (56-59).

### The workflow's reply and body builders

- **Location:** `workflows/redline-loop.js`:
  - `escaped` (1616-1618), `inert` (1632-1635), `triggered` (1738-1740), `postedBlock` (1800-1853), `postedSentence` (1999-2020);
  - `replyEntry` (2113-2124), `priorReplyEntry` (2129-2140), `carriedReplies` (2144-2148), `mergeThreadReplies` (2154-2186), `withAnswers` (2193-2205), `replyBody` (2224-2265);
  - `reviewBody` (1462), `handoffComment` (5852-5853), `humanSummary` (6050-6114), `capComment` (6116-6120).
- **Relevance:** R3-1's table. These are the shapes of every body under whose first line the marker goes, and which ones put free text on that line.

### Docs that state the two claims

- **Location:**
  - `README.md` 137 and 141 (Known limits);
  - `docs/running.md` 283-308 ("What each reader takes", "The marker", "A post with no marker");
  - `docs/upgrading.md` 88-105 ("Two Redline versions on one pull request (0.5.3, #146)");
  - `agent-os/standards/scripts/bash-conventions.md` line 44.
- **Relevance:** each sentence a task changes, and the ones it leaves because they hold (the two sweeps in `shape.md`).

### The tests that pin them

- **Location:**
  - `tests/loop-test.mjs` 5117 (`read`), 5148-5149 (`readme`, `postedDoc`), 5168-5178 (the #146 statement checks);
  - `tests/gh-test.sh` 1228 (the writer puts a reply's marker between its first two lines).
- **Relevance:** Tasks 2 and 3 each add a check beside these and keep every string they ask for.

### The guard's role table

- **Location:** `scripts/redline-guard.sh` 114-123 (`REDLINE_GUARD_TABLE`) and 963-980 (a `NAME=` prefix is refused).
- **Relevance:** no role in this run can render through `gh api markdown`, so R3-1's sentence is stated as expected. A fake `gh` first on `PATH` could not be used, so R3-2 was measured on the library and the selects themselves.

### The specs that answered before

- `agent-os/specs/2026-12-02-1010-146-marker-on-redlines-own-posts/shape.md`:
  - scope (line 14);
  - decisions 11 and 13 (35-38, 43-45);
  - the whole lines (94-99);
  - Table B (147-162);
  - the renders (235-257, the reply's split at 241 and the constructs at 251).
- `agent-os/specs/2026-12-03-0856-157-review-round-2/shape.md`: R2-2, which completed the whole-line list in the README and the bash standard, and the For the person notes on this run's version.
- `agent-os/specs/2026-12-03-0856-157-review-round-1/shape.md` and `plan.md`: the red-before-green procedure through `checks.sh` (plan, Running the plan, 64-79).

### The round's own files

- `redline/round-3-review.json` and `redline/round-3-findings.json` in this folder.
- `/tmp/redlinerepro/reviewer-r3-tail.jq`, the reviewer's run of R3-1's body through `mark("reply")`.
