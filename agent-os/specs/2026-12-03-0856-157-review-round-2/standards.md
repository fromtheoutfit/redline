# Standards for PR #157 Review Round 2

Shaped by Redline in unattended mode. The following standards apply to this work. Each is copied as it reads at `5d5e9bc`, before this round's tasks and retrospective. For a long line, the part the round applies is copied, with `[...]` where it is cut.

---

## process/release (applied lines)

Line 5 (a patch bump; R2-1 keeps it a patch):

- Every PR bumps `version` in `.claude-plugin/plugin.json`, and the marketplace entry in `.claude-plugin/marketplace.json` and `REDLINE_VERSION` at the top of `workflows/redline-loop.js` carry the same string: minor when the change alters what a setup rerun writes (`scripts/checks-template.sh` below its header, a file under `templates/`, an allow entry, the unattended section's body), with the template markers it touches bumped in the same PR; major for a contract change a rerun cannot carry; patch otherwise. [...]

Line 6 (the three strings move together; the relaunch check compares the string; R2-1's cost to this run):

- The three are kept equal, never one without the others: [...] and the workflow refuses a relaunch whose `args.launch.version` is not its constant (#135); `tests/setup-test.sh`'s last cases prove the three agree and are semver; [...]

Line 9 (the answer to R2-1; retrospective item 1 appends to it):

- [...] A version can be installed from the moment it merges, tag or no tag: an install that updated from that merge stays on those files while later PRs keep the version string, since `claude plugin update` finds nothing to move to, so being untagged is no reason for a PR to keep a merged version (#83, R2-1)

---

## process/docs-gate (applied lines)

Line 5 (gate step 10: Task 2 alters `.claude-plugin/` and `workflows/`):

- Gate step 10 in `.claude/commands/agent-os/shape-spec.md`: for each file added or altered under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/`, and for each new config key, subcommand, allow rule or exit code, the plan names the README section, or the `docs/` file and section (and template, if any), and either the commit that updated it or "no reader-facing change" with the reason

Line 16 (`docs/` and the README need no entry of their own; Tasks 3 and 4):

- A change to `docs/` is reader-facing by nature and needs no Docs entry of its own. `docs/scripts.md` quotes every script's header verbatim, so a change under `scripts/` that touches a header names `docs/scripts.md` in its entry and updates it in the same commit (#14)

Line 22 (the upgrade section's other direction; R2-3; retrospective item 2 appends to it):

- A release that writes a form an older release's reader does not decode gets a section in `docs/upgrading.md` for a pull request that meets the older release and the newer, in the PR that adds the form, with what the older release makes of it measured by running that release's own functions on the new text [...]; and that section's list of what the new release reads differently of what an older one posted is built from every reader the release changed (the spec's table of readers, and each round fix that changed one after it), each run on a post the older release could have made, and states no count, and its other direction names every form the new release posts that the older reader cannot read, not only a title's: [...] until #144, R4-1

---

## process/standards-retrospective (applied lines)

Line 10 (a clause added to a standards line is read back whole; Task 3 and retrospective items 1 and 2):

- A clause appended to a standards line is read back in the whole line: it closes what it opens and replaces the citation it supersedes. Two round fixes of #112 appended to `testing/tests.md` and left an unclosed parenthesis and a doubled citation for the next round to find (#112, R4-2, R4-3)

Line 11 (a sentence that states what the code does moves with its change; Task 3):

- A standards sentence that states what the code does (the replay standard's resume clause) changes in the commit of the code it describes, as a doc does, so the standard is never behind the code between two commits of one spec; what the spec taught lands in the retrospective's own commit, as above (#117, decision 6); the sentences are found before a task's commit by searching `agent-os/standards/` for the names the task changes [...]

Line 12 (the retrospective keeps the files' headings):

- A standards edit keeps the file's headings: they diff empty against `main` unless the spec names the section it adds, renames or removes

---

## scripts/bash-conventions (applied lines)

Line 11 (every description is found by searching; R2-2's sweep):

- A change to what a subcommand selects or prints rewords every description of it in the same commit, found by searching for the old phrase across `README.md`, `docs/`, `skills/` and `agents/` rather than by editing only the `redline-gh.sh` table row that quotes the header [...]

Line 44 (the list R2-2 completes):

- [...] A marker on any other line, of another kind, or quoted in a fenced block proves nothing, and a post with no marker counts only by the workflow's whole lines (a review's first line with its own comment, its own marker or its scope sentence; a reply's opening with its owner; a summary's opening; an issue's last line with its Why and Proposed fix items). The reads print a body without the marker, at that one line and for the kinds the script posts there, so no agent and no prompt sees one; `pr-comments` is printed from gh's JSON in the layout of gh's own text for that reason, since in the text a body's lines cannot be told from the lines around it.

Line 47 (CI's shellcheck before a push that changes a `.sh` file; none does here):

- [...] run CI's command, `shellcheck -S warning -f gcc scripts/*.sh tests/*.sh .claude/redline/checks.sh`, before a push that changes a `.sh` file [...]

---

## prompts/attribution (applied lines)

- `Redline round N` review titles, the `redline:` commit prefix, the `Redline handoff` comment and `decided by: redline` are a tool's name and are allowed everywhere
- No `Co-Authored-By`, no "Generated with", no model or vendor name in a commit message, PR body, review, reply, issue, spec file or standard. The guard refuses a commit message that carries one (`ATTRIBUTION` in `scripts/redline-guard.sh`), after stripping path spellings such as `.claude/` and `CLAUDE.md`
