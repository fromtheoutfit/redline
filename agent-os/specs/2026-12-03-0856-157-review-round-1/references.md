# References for PR #157 Review Round 1

Shaped by Redline in unattended mode. Every file below was opened for this round; line numbers are at `37b1d3d`.

## Similar Implementations

### The marker library and its readers

- **Location:** `scripts/redline-gh.sh` 286-372 (`MARKS`: `opening`, `mark`, `marked`, `unmarked`, `review_round`, `whole_review`, `redline_review`, `whole_reply`, `redline_reply`, `pass_in_thread`, `pass_in_comment`, `whole_issue`, `redline_issue`).
- **Relevance:** R1-1 (`opening`'s summary test, 315), R1-2 (`whole_review`, 344-349) and R1-3 (`whole_issue`, 366-371) are each one definition of it; every reader goes through it.
- **Key patterns:** a test reads one position; a post with no marker counts by the workflow's whole lines; comments inside the quoted heredoc are jq comments, so an apostrophe in one is safe.

### The readers that call it

- **Location:** `scripts/redline-gh.sh`: `redline_rounds` (703-719) for `has-review` (797-809) and `last-round` (811-816); `prior-findings` (818-896); `human-review` (898-961, `$humans` at 939, `latest` at 940-943, the printed `user` at 956-958); `last-human-review` (969-982); `pr-comments` (741-755, the review select at 752); `comment` (1081-1093); `defer`'s lookup (1149-1163).
- **Relevance:** what each finding costs a reader; R1-4's temp files (708-709) and R1-5's select (752).
- **Key patterns:** `place` (781-795) and `post-review` (995-1000) make one `mktemp -d` folder, set `trap 'rm -rf "$scratch"' EXIT` and point `TMPDIR` at it before their first temp file, the shape Task 5 copies.

### The workflow's writers

- **Location:** `workflows/redline-loop.js`: `reviewBody` (1462-1499, the scope sentences at 1465-1473, the first three lines at 1484); `issueDraft` (1946-1959, the conditional Where line at 1952); `passOf` (553-574, `reviewer` at 558); the human review summary's first line (6113); `replyBody` (2224-2264) and `decidedBy` (2051-2053); `personLabel` (265-270); the coverage candidate kept at `(no file)` (2614-2619).
- **Relevance:** what the whole-line tests must read. Each writer was read at the tags `redline--v0.1.0`, `v0.2.1`, `v0.2.3`, `v0.4.0`, `v0.4.1`, `v0.4.5`, `v0.5.1` (`git grep`) and at `b0063d8` (`git show`), and `git log -G` named the commits that changed the scope lines (`dbb27ec`, `d46e771`, `b4e08d7`) and the draft's items (`b0063d8`, `478cee7`, `faa66da`, `76f49dc`).

### The skills that feed the readers

- **Location:** `skills/redline-revise/SKILL.md` line 22 (the reviewer login is the one the script printed; a body finding has `file: ""`); `skills/redline/SKILL.md` line 100 (`firstRound` from `last-round`).
- **Relevance:** R1-1 (where the summary's login comes from), R1-2 and R1-3 (what an undercount or a no-file finding sets off).

### The gh harness

- **Location:** `tests/gh-test.sh`: the header (1-96, the watch at 91-93); the fake `gh` (`gh pr comment` at 337-344, `gh pr view` at 345-351, the watch at 432-438, the PR-by-files fallback at 511-520); the place/post-review watch case (871-877); the #146 blocks: writers (1183-1279), has-review and last-round (1281-1348), prior-findings (1350-1377), human-review and last-human-review (1379-1414), `defer`'s lookup (1416-1448), `pr-comments` (1450-1478).
- **Relevance:** every case this round adds sits beside the #146 case it neighbours; `rounds`, `looked`, `posted_comment`, `UNMARKED`, `TAKEN`, `OPENED`, `THREE` and `LAST` are the harness's own helpers.
- **Key patterns:** a pull request built in the harness is served from `$PAGES/reviews-<n>.json`, `comments-<n>.json` and `issue-comments-<n>.json`; the fake gh user is `author` (167); an apostrophe in a single-quoted jq program is written `'"'"'` (934).
- **Fixtures:** `tests/gh-fixtures/pr-view-33.json` (six reviews, ten comments) and `tests/gh-fixtures/pr-comments-33.json` (the expected text, one JSON string).

### The pull request's own spec

- **Location:** `agent-os/specs/2026-12-02-1010-146-marker-on-redlines-own-posts/shape.md`: decision 11 (35), the marker table (81-90), the whole-line tests (94-99), the record's measurements (211-233), `pr-comments` not measured on a pending review (287), the mutations (303), behaviour that changes on purpose (305-317), the drafts for the person (333-396).
- **Relevance:** the decision every fix keeps; the rendering R1-2 and R1-3 correct; the drafts whose wording `shape.md` corrects under For the person.

### Docs that state the tests

- **Location:** `docs/running.md` 292-310 ("The marker", "A post with no marker"); `docs/upgrading.md` 88-103 ("Two Redline versions on one pull request (0.5.3, #146)"); `README.md` 137 (Known limits); `docs/scripts.md` (the header, quoted verbatim: has-review at 60-72, `pr-comments` at 46-49, `defer` at 246-258).
- **Relevance:** each sentence a task rewords.

### The reviewer's and the shaper's reproductions

- `/tmp/redlinerepro/reviewer-r1-checks.jq` and `/tmp/redlinerepro/reviewer-r1-pending.json`: the reviewer's runs of the library and of `pr-comments`' printer.
- `/tmp/redlinerepro/shaper-r1-ReproTest.php`: the shaper's jq program over every login form, scope sentence and draft layout, run on the library as built and as planned.
