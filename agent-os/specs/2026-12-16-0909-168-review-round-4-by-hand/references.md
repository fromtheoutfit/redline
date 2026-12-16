# References for PR #168, round 4 by hand

Every location below was opened at `755edc1`, the head the run left, unless it names `main`.

## The record this round closes

- **Round 4's review and findings:** `agent-os/specs/2026-12-09-1128-168-review-round-4/redline/` (`round-4-review.json`, `round-4-findings.json`, `cap-hit.md`). The two findings, their proposed fixes and the coverage pass's two candidates.
- **Rounds 1 to 3:** `agent-os/specs/2026-12-09-1128-168-review-round-{1,2,3}/shape.md`. Round 1 deferred R1-2 to #169 and added the Known limits item (`4c5404a`); round 3's R3-3 has no issue, by the person's decision.
- **The pull request's own spec:** `agent-os/specs/2026-12-09-0708-147-github-agent-reads-into-redline-gh/shape.md`: Table A, the guard's "no change" answer, and the comment it drafted for #158, which this round replaces.
- **Issues:** #169 (built here), #158 (the whole-line test; gets a comment), #147.

## Similar Implementations

### The earlier by-hand rounds

- **Location:** `agent-os/specs/2026-12-08-1450-167-review-round-4-by-hand/`, and the by-hand rounds of #137, #114, #112 and #97 beside it.
- **Relevance:** the form of a round closed after the cap: decisions as given, tables measured before the plan, the exceptions to "earlier cases stay unedited" named, reply drafts in `redline/`.
- **Key patterns:** `Redline round 4: fixed in <sha> (<subject>). <what was run>. · decided by: @michaelfromtheoutfit` as a reply draft's one line.

### A guard change handed over by a by-hand spec

- **Location:** `agent-os/specs/2026-12-04-1016-140-setup-batch-checks-template-v4/plan.md`, As built ("applied by hand from a patch file and a rows file"); `agent-os/standards/scripts/guard.md` line 11.
- **Relevance:** how decisions 3 and 4 reach `scripts/redline-guard.sh` without this spec editing it.
- **Key patterns:** the rows alone through `tests/guard-test.sh <file>` for the red run; a stand-in copy of the checkout under `~/.cache/redline/` for the green one.

## The code each task changes or reads

### The marker library and the three reads (Tasks 3 to 5)

- **Location:** `scripts/redline-gh.sh`: the header entries of `posted-review` (71-87), `replied` (88-98), `commented` (99-113) and `post-review` (near 286); the marker library (370-466: `marked` at 414, `whole_review` at 427, `redline_review` at 433, `whole_reply` at 437, `redline_reply` at 438, `finding_id` at 464); `posted-review` (964-1001; the select at 985, the print at 990, the exit 1 line at 997); `replied` (1003-1024; the filter at 1020); `commented` (1026-1062; the marker-only select at 1056); `post-review`'s read-back (1295); `human-review`'s line (1184) and its header sentence (233).
- **Relevance:** where whose a post is gets decided, and the two places a posted comment is printed.
- **Key patterns:** `((.body // "") | marked) == "<kind>"`; `line: (.line // .original_line)`.

### The gh harness and PR 38 (Tasks 3 to 5)

- **Location:** `tests/gh-test.sh`: the fixture paragraph for PR 38 (98-119), the fake `gh` (322-558; its served-back comments of PR 20's review near 138 of the shim), `post-review`'s cases (780-790), the `posted-review` cases (1649-1666), the `replied` cases (1668-1689), the `commented` cases (1691-1732); `tests/gh-fixtures/reviews-38.json`, `comments-38.json`, `issue-comments-38.json`.
- **Relevance:** the cases that stay as proof, the three that change, and where the new ones go.
- **Key patterns:** `is "<name>" "$(gh <subcommand> ... | jq -c ...)" '<expected>'`; a `GH_FAKE_*` variable for a behaviour of the fake.

### The guard's fast path and read list (Tasks 2 and 6)

- **Location:** `scripts/redline-guard.sh`: the fast path (41-60; line 52), the group comment (78), the role table (119-128), `allow` and `refuse` (165-209; `MAIN` at 191), `GH_READ` (759), the `redline-gh.sh` rule (1091-1099). `tests/guard-test.sh`: the header (1-43), the row loop (117-156; the `jq` that builds the hook input at 133-136). `tests/guard-cases.tsv`: the table's header (1-8), the #147 group (157-175).
- **Relevance:** read only. The edits are the person's, from `guard/`.

### The revise skill's step 3 (Task 6)

- **Location:** `skills/redline-revise/SKILL.md` line 24; `README.md` line 143 (the Known limits item of `4c5404a`) and line 136 (a post with no marker); `docs/scripts.md` line 9; `docs/guard.md` line 85; `docs/upgrading.md` 158-170 ("The GitHub agent's own reads (0.6.2, #147)"); `docs/running.md` 286-295 ("What each reader takes").
- **Relevance:** the one skill sentence that maps by shape, and every text that describes it or who may run `posted-review`.

### What the workflow does with a post (read only)

- **Location:** `workflows/redline-loop.js`: `POST_SCHEMA` (996-1019; the comment items at 1012), `postPrompt` (2744-2748), `post()` (3940-3970: it reads each comment's `finding` and `id` and nothing else), `pushReplyPrompt` (3148-3156), `threadCandidates` (near 6346).
- **Relevance:** why the schema can stay as it is, and that no prompt states how `replied` or `posted-review` tells a post.

## Measurements

- **Scripts:** the session's scratch folder: `setup.sh` (the fake `gh` and the pages), `measure.sh` (Tables 1 and 2), `mk-gh.py` and `mk-gh2.py` (the script's candidates, each with a copy of the gh harness), `mk-sweep.py` and `cmp.py` (the loop harness under two workflow files), `mk-guard.py` and `mk-rows.py` (the guard's candidates and the drafted rows), `race2.sh` (the race). A scratch folder does not last; `shape.md` says how each was run.
- **shellcheck 0.12.0:** `brew fetch --force-bottle shellcheck`, the bottle unpacked beside the scripts; the installed 0.11.0 untouched.
- **Read from GitHub on 2026-12-16, read-only:** #168's inline comments; the reviews of every open pull request on chalkboard, loser and redline; issues #169 and #158; CI run 49312542196 (the macOS job's shellcheck annotation).
