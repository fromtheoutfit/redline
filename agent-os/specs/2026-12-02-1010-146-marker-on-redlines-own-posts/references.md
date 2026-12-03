# References for #146: a marker on Redline's own posts

## Similar Implementations

### #88 and #101: readers by position

- **Location:** `agent-os/specs/2026-11-30-0735-88-multi-line-posted-text-newline-rule/` (its `shape.md`: decisions 12, 13 and 16, Table B, "How the tables were measured").
- **Relevance:** the spec this one follows. It made every reader take the workflow's line from the place the workflow writes it, and left who counts as Redline alone. Its round 3 (R3-2 on #144) deferred that as #146.
- **Key patterns:**
  - two tables, measured by running the real script against a fake `gh` and the workflow under the loop harness's mock;
  - a reader takes a line from one position, never from wherever a line of that shape appears;
  - a drafted issue under For you to open for whatever is left, and a comment under For you to add for an issue that shares a reader.

### The markers already written

- **Location:** `scripts/redline-gh.sh`, `place_comments` (`<!-- redline:<id> -->` before a comment moved under `### Not placed inline`); `workflows/redline-loop.js`, `replyEntry` and `priorReplyEntry` (the same marker on line 1 of a reply posted as a PR comment) and `withAnswers` (`<!-- redline:answers <ids> -->` on a human pass reply's last line).
- **Relevance:** the form the new marker takes, and the three names it must not collide with. A reply posted as a PR comment is already told by a hidden marker on one line, which is why Table A's row A6 holds today.
- **Key patterns:** an HTML comment on a line of its own; plain ASCII; read at one position.

### #36, #38 and #39: the human review pass and the sweep

- **Location:** `human-review`, `last-human-review` and `resolve-threads` in `scripts/redline-gh.sh`; their fixtures, PRs 10 to 13 in `tests/gh-fixtures/`.
- **Relevance:** the readers that leave a comment out as Redline's, and the sweep that resolves a thread by the ids Redline posted. "Redline posts from the author's login, so its comments are told by id, never by author" is decision 1's source.
- **Key patterns:** a reply answers the comments its last line names; a thread is resolved only when every comment in it is one of Redline's ids.

### #95 and #97: the filed issue

- **Location:** `defer` in `scripts/redline-gh.sh`; `issueDraft` in `workflows/redline-loop.js`; the defer cases of `tests/gh-test.sh`.
- **Relevance:** the one writer in the script that already composes what it posts (the title from the draft's first line, the body from its third on), and the lookup that keeps an issue from being opened twice. The marker goes on the body's first line there, and the draft is not touched.
- **Key patterns:** the record first, GitHub's search second; a failed lookup opens nothing.

### #87: one fixture for two writers

- **Location:** `tests/gh-fixtures/code-spans.json`, read by `tests/gh-test.sh` (`place`) and `tests/loop-test.mjs` (`inCode`).
- **Relevance:** how two helpers are pinned against each other. Here both are in one file, so the pin is a round trip: the reader reads what the writer posted through the shim.

## The code this spec changes

- **Location:** `scripts/redline-gh.sh`: `FIRST_LINES` and `TITLE_LINES`; `has-review`, `last-round`, `prior-findings`, `human-review`, `last-human-review`, `review-comments`, `pr-comments`; `post-review`, `reply`, `comment`, `defer`.
- **The shim:** `tests/gh-test.sh`, the `gh` written into `$WORK/bin`, which serves the fixtures by endpoint and refuses every write but the ones it names.
- **What `be51917` added:** the Known limits item "A teammate's text that opens with Redline's own words", the last paragraph of "What each reader takes" in `docs/running.md`, and the `statements:` check for both in `tests/loop-test.mjs`.

## The measurements

The scripts ran in the shaping session's scratch folder and are not kept in the repository: the fixtures and their generator, the fake `gh`, the loop harness's first 601 lines beside this spec's scenarios, the whole-line tests as a jq program over both records, the `pr-comments` rebuild, and the render inputs with their HTML. `shape.md` holds every row, with its input and what was printed, so each can be built again.
