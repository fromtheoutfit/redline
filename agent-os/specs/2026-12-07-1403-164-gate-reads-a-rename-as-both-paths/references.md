# References for the gate reads a rename as both its paths (#164, R1-4 and R1-3)

## Similar Implementations

### #163 round 1: where R1-3 and R1-4 were deferred

- **Location:** `agent-os/specs/2026-12-04-1603-163-review-round-1/` (`shape.md`, "R1-3" and "R1-4", and their entries under "Deferred"); issue #164; the two threads on pull request #163.
- **Relevance:** the findings this spec builds, the fix each proposed, and the two Known limits lines that mitigated them and now go.
- **Key patterns:**
  - R1-4 proposed `git diff -z --name-only --no-renames`, with a case that moves a file into `agent-os/specs/` and a twin against a template without the flag;
  - R1-3 proposed printing an `R` entry's source as deleted; measured here against `git status --no-renames`, which needs no source read.

### #140: the git block reads every name as it is (template v4)

- **Location:** `agent-os/specs/2026-12-04-1016-140-setup-batch-checks-template-v4/`; `nul_json`, `tree_state` and the git block in `scripts/checks-template.sh`; "checks: the git block reads every name as it is (#140)" in `tests/setup-test.sh`.
- **Relevance:** the reads this spec changes, and the helpers its cases run on.
- **Key patterns:**
  - `nrepo`, `nsnap`, `jnames`, `ngit` and `brun`: a fresh repository with a generated `checks.sh`, a snapshot from its start commit, one list of the git block printed as ASCII;
  - a mutation twin: the same repository run against a `checks.sh` generated from a template copy with one clause taken off (`REDLINE_TEMPLATE=<copy> redline-setup.sh checks`), so the case is shown to be that clause's;
  - the gate's side of the hand-fix comparison: `unexpected_files` holds the name as `run check` prints it.

### #137 round 4 by hand: `run check`'s two lists

- **Location:** `agent-os/specs/2026-11-27-1642-137-review-round-4-by-hand/`; `nul_paths`, `status_paths` and `agent_paths` in `scripts/redline-prefs.sh`; "run check: a path is read as it is named (#137, R4-1)" in `tests/prefs-test.sh`.
- **Relevance:** the three reads answer 1 brings under the same rule, and the two cases that pinned a staged rename by its destination.
- **Key patterns:**
  - `while IFS= read -r -d '' p` over git's `-z` output, each name printed as a JSON string;
  - `runj` and `runx` over a repository with a marker saved from a record; a hand commit accepted only on an error marker and only under `.claude/`.

### The reviewer's rules pinned in its agent file

- **Location:** `tests/loop-test.mjs`, the `reviewerAgent` checks; `agent-os/standards/testing/tests.md`, the bullet on `agents/redline-reviewer.md`.
- **Relevance:** how a sentence in an agent file is pinned: by a short key phrase, so rewording the text around it stays green.
- **Key patterns:** `fs.readFileSync` of the agent file beside the workflow's source; one `check` per rule on `includes(<key phrase>)`.

### Replies posted by hand in Redline's form

- **Location:** `agent-os/specs/2026-12-04-1603-163-review-round-1/redline/round-1-reply-R1-4.md` and `round-1-reply-R1-3.md`; `docs/running.md`, the reply forms.
- **Relevance:** the form of the two drafts in this folder's `redline/`: a reply opens `Redline round <n>: ` and ends with its owner line, which is what a later run's `prior-findings` reads.
