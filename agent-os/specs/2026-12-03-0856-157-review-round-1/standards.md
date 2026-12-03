# Standards for PR #157 Review Round 1

Shaped by Redline in unattended mode. The following standards apply to this work. Each is copied as it reads at `37b1d3d`, before this round's tasks and retrospective. For a long line, the part the round applies is copied, with `[...]` where it is cut.

---

## scripts/bash-conventions (applied lines)

Line 11 (every description of what a subcommand selects is reworded; Tasks 3, 4 and 6 search for the old phrase):

- A change to what a subcommand selects or prints rewords every description of it in the same commit, found by searching for the old phrase across `README.md`, `docs/`, `skills/` and `agents/` rather than by editing only the `redline-gh.sh` table row that quotes the header [...]

Line 14 (R1-4's scratch folder; retrospective item 2):

- A subcommand that makes temp files, directly or through the functions it calls, makes them in one `mktemp -d` directory its `EXIT` trap removes (`place` and `post-review` point `TMPDIR` at it), made before the subcommand's first call that makes one, the listing's read in `pr_files` included (#112, R2-3), so a failure or an interrupt leaves nothing in the temp directory: a function that removes its own files on return leaves them behind when the subcommand stops inside it (#112, R1-2)

Line 44 (the readers by position and the whole-line tests; Task 4 changes its issue clause in its own commit):

- A read subcommand that looks for one of the workflow's lines in posted text takes it from the place the workflow writes it, never from any line of that shape [...] Whose a post is is told at a position too, never by how the post opens or by who posted it (#146): `redline-gh.sh` writes one hidden line, `<!-- redline:<kind> -->`, on what it posts, directly under the workflow's opening line [...] and one jq library (`mark`, `marked`, `unmarked`) is the only place that writes the line, reads it and takes it off what a read prints. A marker on any other line, of another kind, or quoted in a fenced block proves nothing, and a post with no marker counts only by the workflow's whole lines (a review's first line with its own comment, its own marker or its scope sentence; a reply's opening with its owner; a summary's opening; an issue's last line with its three items). [...]

Line 47 (CI's shellcheck before a push that changes a `.sh` file; Task 7):

- [...] Until the gate runs it (the issue drafted in that spec), run CI's command, `shellcheck -S warning -f gcc scripts/*.sh tests/*.sh .claude/redline/checks.sh`, before a push that changes a `.sh` file, and count files with a glob, never `ls | grep` (SC2010)

Line 56 (R1-1's pattern; retrospective item 1):

- A reader that bootstraps a hand-written file (`redline-setup.sh read-checks`) accepts the hand-written spellings the generator replaced [...]; a pattern that skips past a field the generator wrote accepts every character the field's validator lets through, so the reader's optional `(default …)` tail is `\(default .*\)` to the line's last `)`, never `[^)]*`, since a default may hold a parenthesis (#18; #62, R1-1)

Line 62 (one library; every change of this round is inside it or beside it):

- jq that several subcommands share is one library, read into a variable from a quoted heredoc (`read -r -d '' MARKS <<'JQ' || true`) and put before each program (`jq "$MARKS"'…'`). What the library writes is spelled nowhere else in the script, so its writer and its reader cannot drift apart (#146)

---

## testing/tests (applied lines)

Line 22 (the gh harness; Task 5 changes the watch's clause in its own commit):

- `tests/gh-test.sh` over `tests/gh-fixtures/`: [...] against a fake `gh` first on PATH that serves the fixtures by endpoint [...]; with `GH_FAKE_TMP_WATCH=<dir>` it logs, on each files read, how many of the script's temp files sit directly in `<dir>`, which is what an interrupt then would leave behind (#112, R2-3), logs every read, so a case pins how many calls a subcommand made [...], serves `gh pr view --json comments,reviews` from a fixture for `pr-comments` and refuses the text form (#146), and plays an older gh that rejects `--slurp`; nothing reaches GitHub (#33). [...]

Line 30 (a form refused beside each form accepted):

- A change that touches a tested surface adds a case in the same commit [...] and a row beside it for the neighbouring decision that must not change; a rule a spec states as a list of accepted and refused forms gets a case per form, each turning on one clause of the code and seen red under a mutation of that clause [...]; and a change that widens such a parse pins the form it still refuses beside the one it now accepts [...]

Line 36 (red before green; a pin that holds before is seen red under a mutation):

- A bug fix lands red before green: the case that reproduces it is added first and seen to fail, then the fix. [...] a pin whose outcome already held before the change cannot be red before the build: it is written with the others, the spec says so, and it is seen red under a mutation of the clause it turns on [...]; and a red count a spec records is the harness's own summary line, read off the run [...]

Line 37 (a Redline round makes a mutation in place and puts it back):

- [...] and a Redline round, whose roles may run no interpreter, makes the mutation in place instead: the line changed, the gate run, the line put back before the commit with `git diff` on the file printing nothing [...]

Line 53 (a case the neighbouring test cannot also pass; Tasks 2 and 3 pin a post that only the new clause reads):

- A case that pins a new proof is built so the test it stands beside cannot also pass it: the reviews and replies the script posted held the workflow's whole lines beside their marker, so the mutation that stopped reading the marker stayed green until a review and a reply that only the marker tells were added (#146)

Line 54 (the lookup cases keep pinning their own clause; Task 4):

- When a test gains a clause, the earlier fixtures whose cases pin another clause are given what the new one asks, so each case still fails for its own reason: the issues of `defer`'s lookup gained the items the new clause reads, and their cases went on pinning the last line (#146)

Line 57 (what `pr-comments` differs from gh by; R1-5; retrospective item 3):

- Text printed in another tool's layout is measured against the tool: on every pull request of the real record, and on public data, read-only, for a state the record does not hold (a hidden comment, a changes-requested review). What differs is said in the script's header, and what could not be measured is said in the spec (#146, `pr-comments` against `gh pr view --comments`)

---

## process/docs-gate (applied lines)

Line 5 (gate step 10: Tasks 2 to 6 alter `scripts/redline-gh.sh`):

- Gate step 10 in `.claude/commands/agent-os/shape-spec.md`: for each file added or altered under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/`, and for each new config key, subcommand, allow rule or exit code, the plan names the README section, or the `docs/` file and section (and template, if any), and either the commit that updated it or "no reader-facing change" with the reason

Line 16 (`docs/scripts.md` with any header change):

- A change to `docs/` is reader-facing by nature and needs no Docs entry of its own. `docs/scripts.md` quotes every script's header verbatim, so a change under `scripts/` that touches a header names `docs/scripts.md` in its entry and updates it in the same commit (#14)

Line 18 (R1-5: gh's half is stated as not measured):

- A behaviour a spec records as unmeasured is stated as expected, never as fact, everywhere a reader meets it (the README, `docs/`, a line the skill says), and README Known limits lists every case of it [...]

Line 22 (the upgrade section's list is built from every reader, each run on a post an older release could make; Tasks 4 and 6):

- A release that writes a form an older release's reader does not decode gets a section in `docs/upgrading.md` [...]; and that section's list of what the new release reads differently of what an older one posted is built from every reader the release changed [...], each run on a post the older release could have made, and states no count [...]

---

## process/standards-retrospective (applied lines)

Line 10 (a clause appended is read back whole; Tasks 4 and 5, retrospective items 2 and 3):

- A clause appended to a standards line is read back in the whole line: it closes what it opens and replaces the citation it supersedes. Two round fixes of #112 appended to `testing/tests.md` and left an unclosed parenthesis and a doubled citation for the next round to find (#112, R4-2, R4-3)

Line 11 (a sentence that states what the code does moves with the code; Tasks 4 and 5):

- A standards sentence that states what the code does (the replay standard's resume clause) changes in the commit of the code it describes, as a doc does, so the standard is never behind the code between two commits of one spec; what the spec taught lands in the retrospective's own commit, as above (#117, decision 6); the sentences are found before a task's commit by searching `agent-os/standards/` for the names the task changes [...]

---

## process/release (applied line)

Line 5 (the version stays `0.5.3`):

- Every PR bumps `version` in `.claude-plugin/plugin.json`, and the marketplace entry in `.claude-plugin/marketplace.json` and `REDLINE_VERSION` at the top of `workflows/redline-loop.js` carry the same string: minor when the change alters what a setup rerun writes [...]; major for a contract change a rerun cannot carry; patch otherwise. [...]

---

## prompts/attribution (applied lines)

- `Redline round N` review titles, the `redline:` commit prefix, the `Redline handoff` comment and `decided by: redline` are a tool's name and are allowed everywhere
- No `Co-Authored-By`, no "Generated with", no model or vendor name in a commit message, PR body, review, reply, issue, spec file or standard. The guard refuses a commit message that carries one (`ATTRIBUTION` in `scripts/redline-guard.sh`), after stripping path spellings such as `.claude/` and `CLAUDE.md`
