# References for #147: the GitHub agent's own reads in `redline-gh.sh`

## Similar Implementations

### #88 and #101: readers by position

- **Location:** `agent-os/specs/2026-11-30-0735-88-multi-line-posted-text-newline-rule/` (its `shape.md`: decisions 12 and 16, Table B, row B14, and "For you to open", item 1, which became #147).
- **Relevance:** the spec that made every reader in the script take the workflow's line from the place the workflow writes it, and left the agent's own reads with a drafted issue.
- **Key patterns:**
  - a reader takes a line from one position, never from wherever a line of that shape appears;
  - a class table measured by running the real script against a fake `gh` and the workflow under the loop harness's mock;
  - a case that forges the shape on a later line of another comment.

### #146: one reader for whose a post is

- **Location:** `agent-os/specs/2026-12-02-1010-146-marker-on-redlines-own-posts/` (its `shape.md`: "The marker", Table B, row B14, and "For you to add", To #147); the marker library in `scripts/redline-gh.sh` (`MARKS`: `mark`, `marked`, `unmarked`, `opening`, `redline_review`, `redline_reply`, `review_round`).
- **Relevance:** the reader the three new reads of a pull request decide through. Its B14 measured the fourth read: `review-comments` lists a teammate's inline comment that opens as a finding's does beside Redline's own.
- **Key patterns:**
  - the marker at one position, or the workflow's whole lines for a post with none;
  - the kind read off a file's own first line, so a subcommand takes the file and no kind argument;
  - teammate texts T1, T2 and T2 open as fixtures beside Redline's own posts (`tests/gh-fixtures/*-teammate.json`).

### `has-review` and `last-round`

- **Location:** `scripts/redline-gh.sh`, `redline_rounds`, and the two subcommands' cases in `tests/gh-test.sh`.
- **Relevance:** the read `posted-review` extends: the reviews that are Redline's, by their first line, with the pull request's inline comments beside them. Its temp files sit in one folder an EXIT trap removes.
- **Key patterns:** two lists read with `gh api --paginate --slurp` into files, one jq program with the library before it, exit 2 on a `gh` error.

### `defer`: a write that is safe to repeat

- **Location:** `scripts/redline-gh.sh`, `defer`; `deferPrompt` in `workflows/redline-loop.js`.
- **Relevance:** the one operation whose duplicate check the script already makes, so its prompt tells the agent to look for nothing. The drafted issue's first part proposes the same for the values the agent relays.
- **Key patterns:** the record first, GitHub second; the agent returns the printed object as printed.

### `place` and the id of a moved comment

- **Location:** `scripts/redline-gh.sh`, `place_comments` (`def id: (.body | capture("^\\*\\*(?<id>R[0-9]+-[0-9]+)\\*\\*") | .id) // ""`).
- **Relevance:** the capture `post-review` and `posted-review` use for `finding`. #88's Table B, row B12, measured that it holds.

### The spec check and the workflow's own checks

- **Location:** `checkSpec`, `checkError` and `stageError` in `workflows/redline-loop.js`; `OWN_CHECKS` in `tests/loop-test.mjs`.
- **Relevance:** where the two "no answer" stops are raised and pinned. #57 added the spec check; #116 added `ownCheck`, which the skill reads to say that nothing needs fixing by hand.

### The gate's `-z` read

- **Location:** `scripts/checks-template.sh` (the git block's file lists, #140).
- **Relevance:** the form `record-status` takes: `git status --porcelain -z`, so no name is quoted and nothing is cut out of a line by its shape.

## The record that was read

- **This repository's run records:** `agent-os/specs/*-review-round-*/redline/` (`handoff.md`, `cap-hit.md`, `round-<n>-reply-<id>.md`), compared with what is posted on each pull request.
- **The GitHub agent's transcripts,** on the machine that ran them; not in the repository.
