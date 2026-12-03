# References for PR #157 Review Round 2

Shaped by Redline in unattended mode. Every file below was opened for this round; line numbers are at `5d5e9bc` unless a commit is named.

## Similar Implementations

### The version and the relaunch check

- **Location:**
  - `.claude-plugin/plugin.json` line 4, `.claude-plugin/marketplace.json` line 11, `workflows/redline-loop.js` 20-24 (`REDLINE_VERSION`) and 40-74 (the startup check against `args.launch.version`);
  - `scripts/redline-prefs.sh` 231-253 (`version_line`, which `run check` and `run drift` call);
  - `tests/setup-test.sh` 1203-1211 (the three agree and are semver) and `tests/loop-test.mjs` 407 (`RUNNING_VERSION`) with the check at 3197.
- **Relevance:** R2-1 changes the value. The tests read it off its source, so none changes. The relaunch check is why this run ends at its next relaunch after Task 2.
- **History:**
  - `git show 538f5e4:.claude-plugin/plugin.json` (0.5.3) and `git show d9eb5e2:.claude-plugin/plugin.json` (0.5.2);
  - `git log -p origin/main -- .claude-plugin/plugin.json`;
  - `git diff --stat 538f5e4 37b1d3d` (empty) and `git diff --stat 538f5e4 HEAD -- scripts/ workflows/ .claude-plugin/`.

### The marker library and the PR comment reply

- **Location:** `scripts/redline-gh.sh`:
  - `opening("comment")` 316-328, with the body reply's test at 324-325;
  - `pass_in_comment` 369-373;
  - `prior-findings`' issue comment reply at 912;
  - the header on `prior-findings` (107-110) and `last-human-review` (164-166), quoted in `docs/scripts.md`.
- **Relevance:** R2-2. The code still takes a reply posted as a PR comment by its finding's marker and header alone.

### `pr-comments`, then and now

- **Location:**
  - `git show origin/main:scripts/redline-gh.sh`, lines 566-570 (0.5.2's `gh pr view "$1" --comments`) and its header, lines 9-200 (every 0.5.2 read and what it prints);
  - `scripts/redline-gh.sh` 755-770 (the printer, and the 46-PR byte-identity measurement at 761-762) and its header 28-43.
- **Relevance:** R2-3. What 0.5.2 shows its agents, and which 0.5.2 reads print a posted body.
- **The agents that read it, on `main`:** `agents/redline-reviewer.md` line 19, `agents/redline-github.md` line 23, `agents/redline-shaper.md` line 19 (`git show origin/main:agents/<file>`).

### Docs that state the lists

- **Location:**
  - `README.md` 137 and 140 (Known limits);
  - `docs/running.md` 283-308 ("What each reader takes", "The marker", "A post with no marker") and 151-172 ("What `relaunch` runs", with line 170 on a version commit in a session loaded in place);
  - `docs/upgrading.md` 5-7 ("Updating the plugin") and 88-103 ("Two Redline versions on one pull request (0.5.3, #146)");
  - `agent-os/standards/scripts/bash-conventions.md` line 44.
- **Relevance:** each sentence a task changes, and the ones it leaves because they hold.

### The loop test's pins on those docs

- **Location:** `tests/loop-test.mjs` 5168-5178 (the Known limits item by its opening; the five strings of the upgrade section).
- **Relevance:** Tasks 3 and 4 keep every string these checks ask for.

### The specs that answered before

- `agent-os/specs/2026-12-02-1010-146-marker-on-redlines-own-posts/shape.md`: decision 8 (line 29, a patch bump in three places), "Two versions, as built" (289-298, the readers the two-version run ran).
- `agent-os/specs/2026-12-03-0856-157-review-round-1/shape.md`: answer 12 (the version kept at 0.5.3), which R2-1 supersedes.
- `agent-os/specs/2026-11-27-0922-137-review-round-1/shape.md` 33-46: R1-1, a self-review's own version bump ends the run at its next relaunch, declined as deliberate.
- `agent-os/specs/2026-11-09-1423-83-review-round-2/shape.md`: R2-1, the round that wrote `process/release.md` line 9's merged-version sentence.

### The run this round belongs to

- `.claude/redline.local.json`, `runs.157`: `pluginRoot` is the repository, `launch.version` is `0.5.3`, the dial is `guided`. Read to learn whether Task 2's bump reaches this run's next relaunch (it does).
