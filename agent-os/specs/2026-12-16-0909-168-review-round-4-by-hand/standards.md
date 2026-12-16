# Standards for PR #168, round 4 by hand

The following standards apply to this work. Each is copied as it reads at `755edc1`, before this round's edits and retrospective. For a long file only the bullets the round applies are copied, and a long bullet only in part, as the earlier review rounds did. `[...]` marks what is left out.

---

## scripts/bash-conventions (applied bullets)

The script's header and its quote (Tasks 3 to 5); a subcommand and the guard's groups (Task 6); shellcheck as a check of the gate (Task 2); a read that stands before a write (Task 3).

Line 5:

- Every script starts `#!/usr/bin/env bash` and `set -euo pipefail` (`redline-gh.sh`, `redline-guard.sh`, `redline-prefs.sh`, `redline-gate.sh`, `redline-setup.sh`, `checks-template.sh`). The test harnesses use `set -uo pipefail` instead, because one failing case must not stop the table

Line 10 (in part):

- The header comment is the documentation, in this order: what the script is, usage, environment variables, the output contract, the exit codes. `docs/scripts.md` quotes it verbatim and `docs/contract.md` carries the output contract, so a header change updates `docs/scripts.md` in the same commit (#14). A field added to `checks.sh`'s JSON, or a limit changed in it (`run_check` in `scripts/checks-template.sh`), [...]

Line 12 (in part):

- A subcommand added to `redline-gh.sh` or `redline-prefs.sh` is added to the guard's groups in the same change (`GH_READ` for a read subcommand that the skill or a role other than the GitHub agent runs; `gh-all` already covers a write one, and a read that only the GitHub agent runs, which changes no group and gets `tests/guard-cases.tsv` rows for each decision: allowed to that agent, refused to a role that holds `gh-read`, inert in a session with no role, #147), and the agent or skill that calls it names the exact spelling; a subcommand removed (`issue-create`, replaced by `defer`) takes its callers with it in the same commit: the skill section that ran it, the agent operation, its guard rows and [...]

Line 49 (in part):

- Every script runs under Apple's bash 3.2 with BSD tools (the macOS CI leg pins `/bin/bash`) and under bash 5 with GNU tools (Ubuntu), so bash 4 features (`declare -A`, `mapfile`, `${x,,}`) and GNU-only flags stay out; shellcheck covers `scripts/*.sh`, `tests/*.sh` and the generated `checks.sh` at severity warning, set by `-S warning` on the gate's command, required, and every code `.shellcheckrc` disables names the line that needs it (#17). `.shellcheckrc` holds no severity: shellcheck 0.11.0 ignores a `severity=` key there and honours `-S`, so a severity in the rc file reads as set and is not (#47, R1-2); and [...]

Line 59:

- A read that answers whether a write already happened takes that write's arguments and reads its key off the same file (`replied` and `reply`, `commented` and `comment`), so the check and the post cannot name different things, and it refuses, with a usage exit, a file it cannot key on. A git read whose answer a workflow acts on asks with `-z`, and with `--no-renames` where an entry must be a path alone, as the gate's own reads do (#140, #147)

---

## scripts/guard (applied bullets)

The guard is a person's file; how a by-hand spec hands its change over (Tasks 2 and 6).

Line 3:

`scripts/redline-guard.sh` is a default-deny allowlist per role, and every change to it is proven by a row in `tests/guard-cases.tsv`.

Line 11:

- In a spec shaped by hand the guard change is still a person's. The spec hands over the edit as a patch file and the rows as a file to append; it writes the fixtures the rows need in `tests/guard-test.sh`. Before the hand-over the rows run red against the guard as it stands, and the whole table runs green on a stand-in copy of the checkout, outside the temp directory, with the patch and the rows applied (#140's spec)

Line 13:

- What the guard allows it also approves (`permissionDecision: allow`), so a role never meets a permission prompt for a vetted command and the shared `settings.json` carries no git write rule

Line 14:

- Every change to the guard adds or changes a row in `tests/guard-cases.tsv` in the same commit, with the `agent_type` Claude Code sends, beside a row for the neighbouring decision that must not change (`allow Write REPO/scripts/redline-guard.sh` in an ordinary repository, next to the self-hosted `deny`)

Line 17:

- A guard denial is a sentence a person can act on: which file or command, which rule, and for the self-hosted files, who changes them

---

## testing/tests (applied bullets)

Each changed surface gains a case, red before green; the PR 38 fixture; the sweep; a stand-in checkout; a main-session row.

Line 5:

- `tests/guard-test.sh` over `tests/guard-cases.tsv`: every row is the hook input Claude Code would send (`agent_type`, tool, command or path) and the decision expected. A `# @cwd PLUGIN` line sends the rows after it from the checkout, where the repository is the plugin. A `# @cwd MANIFEST` line sends them from a fixture checkout whose manifest names the plugin while the plugin loads from elsewhere, with its neighbours beside it, a manifest that names another plugin and one that is not JSON (#66). About 60 ms a row; 350 rows on 2026-10-21

Line 22 (in part):

- [...] PR 38 is the fixture of the reads the GitHub agent made by its own reading until #147 (`posted-review`, `replied`, `commented`): a round as the script posts it beside a teammate's review and comments that open as Redline's do, a round with no marker, replies of several passes in its threads, and PR comments of each kind with a marker and without [...]

Line 23:

- A harness that starts to test a subcommand it did not (the gh shim answering PR 20's review for `post-review`, #96) updates, in the same change, every sentence that lists what it pins, found by searching for the harness's name across `README.md`, `docs/` and these standards: `docs/scripts.md` still said `tests/gh-test.sh` pinned the read subcommands, `resolve-threads` and `defer` until #112, R3-4

Line 30 (in part):

- A change that touches a tested surface adds a case in the same commit: a guard row, a loop check, a prefs case, a gate case or a setup case, and a row beside it for the neighbouring decision that must not change; a rule a spec states as a list of accepted and refused forms gets a case per form, each turning on one clause of the code and seen red under a mutation of that clause: the #85 follow-up's duplicate-ref [...]

Line 36 (in part):

- A bug fix lands red before green: the case that reproduces it is added first and seen to fail, then the fix. For the guard, the new rows alone go through `tests/guard-test.sh <file>` for the red run, which takes seconds, and the whole table for the green one (#54); a pin whose outcome already held before the change cannot be red before the build: it is written with the others, the spec says so, and it is seen red under a mutation of the clause it turns on (#99, a real 'Mitigate' answer, which the old inference already filed); and a red count a spec records is the harness's own summary line, read off the run: one that was not read is measured again from the commits, the task's committed test against the tree before it, and the record says so (the [...]

Line 37 (in part):

- A claim that prompts stay byte-identical across a change is proven by a sweep as well as by a check: a copy of the harness in the temp directory runs every scenario under the script as it read before the change and as built (`go()` takes the script as an argument), hashes every call's label, prompt and options, and the spec records the counts and explains every scenario that differs (#106: 564 scenarios, 451 identical, the 113 that differ each holding a decided finding). A mutation that stays green is called an equivalent only with the reason no input can tell the two apart and with the red mutation that pins the neighbouring clause (#106, the hold's filter over findings left to the person, pinned through the update loop's); and the sweep runs the whole harness once under each script and compares the two records, never both scripts inside one `go()`: the mock consumes what a scenario [...]

Line 40:

- A case compares the whole of the value it pins: a case that read only the file name of each listed path stayed green under a mutation that cut the front of every path, until it compared the paths whole (#147)

Line 43:

- The tests write only under the temp directory and `~/.cache/redline/`, never into the checkout; a fixture copy is changed with `sed ... > <copy>` (or `awk`) in the temp directory, never `sed -i`, whose argument differs between BSD and GNU sed (#12, R1-9); a case over this checkout's own files that calls a writing subcommand passes `--dry-run`, so a missing file reads red instead of being written back into the tree (#63, R1-3)

Line 45:

- A stand-in checkout (a copy of the working tree made to prove a rerun or a fresh setup) goes outside the temp directory: the guard's `TMP` prefix lets every role write there, so the guard test's write rows show false allows from a checkout under it (#6)

Line 48:

- A main-session row uses `-` as the agent and expects `allow` for the plugin's scripts by real path, the repository's `checks.sh` and read-only git, and `inert` for everything else (a copy under `/tmp`, a reserved subcommand, a refused flag, a pipe into another command, and since #54 a wrapper or prefix in front of an approved word, a keyword, a builtin, `sed`, `find`, or git away from the repository root), never `deny` (#50)

Line 57:

- When a test gains a clause, the earlier fixtures whose cases pin another clause are given what the new one asks, so each case still fails for its own reason: the issues of `defer`'s lookup gained the items the new clause reads, and their cases went on pinning the last line (#146)

Line 59:

- A measurement that runs a script in the background runs a copy of it: bash reads a script as it runs, so an edit to the file during the run broke one read of a long comparison with a shell error after its output (#146)

---

## workflow/agents (applied bullets)

A class is fixed as the class; a rule is applied everywhere it is stated; the script's read says whose a post is; Finish's sweep.

Line 10 (in part):

- A finding of a class an earlier round of the same pull request already fixed is fixed as the class, not as one more instance (the reviewer's 'the same class as R1-4, R2-2 and R3-1' is the signal): name the promise each earlier fix patched, list every member of the class from its source (git-config(1)'s `diff.*` and `core.*` keys, git(1)'s variables), set each against the code and record the table in `shape.md`, and take a mechanism that needs no list where one exists (the gh harness takes out every `GIT_` [...]

Line 10 (in part):

- [...] and a table scoped to one role's reads names the readers of the same fact outside that role, so each is fixed or tracked: #147's Table A was found from the GitHub agent's prompts and agent file, and the revise skill's step 3 still mapped a round's inline comments to its findings by how each opens, as row A5 had, until #168, R1-2 named it and deferred it [...]

Line 17 (in part):

- A decision that changes a rule a prompt states is applied everywhere the prompt and the role's agent file state the old rule, found by searching both for the rule's own words (`never re-raise`, the example values), not only in the sentence the finding quoted, and every other wording of the same rule (`not raised again`, `raises it again`): #93's decline reopening reached the candidates block and the handled-list header and left the agent file's "is not raised again", the history header, the README's Known limits [...]

Line 28 (in part):

- A check that something was already posted is the script's read, never the agent's reading (#147): `replied` before `reply` and `commented` before `comment`, each with the arguments of the write it stands before, reading its key off the file about to be posted and telling whose a post is through the marker library. What each takes is text only that post carries, at its position: for a reply in a thread, an opening [...]

Line 30 (in part):

- [...] The duplicate check for a reply is `replied`, which counts a reply of Redline's that opens with this pass's title, so an earlier round's reply in a carried finding's thread is not one (#35, #147) [...]

Line 35 (in part):

- Finish resolves the threads Redline opened for the findings it settled, and never a human's (#39). The workflow picks, the GitHub agent calls, as with the run-record commit: the workflow lists each settled finding's inline comment id and reply id (`record.commentIds`, and `record.replyIds` kept from the agent's `replies[].reply_id`, which the loop dropped before), the agent runs the one `resolve-threads` line it is given, and the script resolves only a thread every comment of which is in the list, so a thread a [...]

---

## process/docs-gate (applied bullets)

A Docs entry for each touched plugin file; the header's quote; one place for older behaviour; a sweep for sentences.

Line 5:

- Gate step 10 in `.claude/commands/agent-os/shape-spec.md`: for each file added or altered under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/`, and for each new config key, subcommand, allow rule or exit code, the plan names the README section, or the `docs/` file and section (and template, if any), and either the commit that updated it or "no reader-facing change" with the reason

Line 8 (in part):

- No commit exists at shaping time: a plan's entry names the README section, or the `docs/` file and section (and template), its task updates, or the reason there is no reader-facing change, and its commit is that task's own, named in `plan.md`'s As built when it lands and confirmed at the gate. The plan approver checks the section or the reason only: its check 8 first asked for the commit too, which no reshape [...]

Line 16:

- A change to `docs/` is reader-facing by nature and needs no Docs entry of its own. `docs/scripts.md` quotes every script's header verbatim, so a change under `scripts/` that touches a header names `docs/scripts.md` in its entry and updates it in the same commit (#14)

Line 22 (in part):

- A release that writes a form an older release's reader does not decode gets a section in `docs/upgrading.md` for a pull request that meets the older release and the newer, in the PR that adds the form, with what the older release makes of it measured by running that release's own functions on the new text: 0.5.2 writes character references in a title that 0.5.1 reads back as text and posts again escaped (#88); and [...]

Line 23 (in part):

- A list a reader meets in more than one place (the whole lines that tell a post with no marker: README Known limits, `docs/running.md` and `scripts/bash-conventions.md`) is checked item by item against the code that decides it whenever any copy is written, not only when the code changes: the README and the standard left out a reply posted as a PR comment, which `opening("comment")` and `prior-findings` still take by its finding's marker and header and `docs/running.md` listed, until #157, R2-2; and a sentence [...]

Line 25:

- A sweep for the sentences that state one behaviour searches for the words such a sentence uses (`updates only`, `re-derived`, `keeps the mode`, `one way`), never only for the words of the sentence a fix corrected, and searches the code's and the tests' comments as well as the docs, each file read with its lines joined so a wrapped sentence is matched whole: R1-8 searched for the words of the `config` header it corrected and left the setup skill, `docs/setup.md`, `docs/contract.md` and `docs/upgrading.md` saying a rerun keeps the mode or updates only the stall window, and the first sweep for #163, R2-3 left `cmd_config`'s opening comment and two comments in `tests/setup-test.sh` saying `--checker` is the one way a rerun changes it

---

## process/standards-retrospective (applied bullets)

The round ends with the retrospective; a sentence that states the code moves with it; no count; a line read against the outcome.

Line 9:

- A round a person finishes by hand, outside the run (a pending decision applied, a deferred full fix made), still owes its record in the same PR: the round's `shape.md` records the decision with its owner and commit, its proposed retrospective lands or reads 'Standards retrospective: no changes', and every standard that named the change pending says what landed, not only the README and `docs/`: `6ef58a9` applied R3-4 with neither record, and `a70c243` narrowed the guard while `scripts/guard.md` still called it pending, until the next round found both (#80, R4-1, R4-2)

Line 10:

- A clause appended to a standards line is read back in the whole line: it closes what it opens and replaces the citation it supersedes. Two round fixes of #112 appended to `testing/tests.md` and left an unclosed parenthesis and a doubled citation for the next round to find (#112, R4-2, R4-3)

Line 11 (in part):

- A standards sentence that states what the code does (the replay standard's resume clause) changes in the commit of the code it describes, as a doc does, so the standard is never behind the code between two commits of one spec; what the spec taught lands in the retrospective's own commit, as above (#117, decision 6); the sentences are found before a task's commit by searching `agent-os/standards/` for the names the task changes (an outcome kind, a list, what a decision carries), as the docs are searched: two tasks of #105 changed what a left finding and a call's decision end in and left three sentences of `workflow/agents.md` on [...]

Line 14 (in part):

- A line a spec adds to a standard, an agent file or the docs states no count of rows, cases, scenarios or checks, in digits or in words: it says what is counted, and the count stays in the spec's As built, so the next added case moves no prose (#88's gate; #140; #145, decision 12); and a code comment that lists where a rule is applied keeps no count either and names the list a test keeps in step: the `checkError` [...]

Line 15:

- A proposed line that names what became of a finding (deferred, declined, fixed) is read against the finding's outcome when it is applied, not as it was drafted: the shaper drafts it before the person answers, and #167's round 3 line called R3-5 deferred after the person had dropped its draft, so the standard pointed at an issue that does not exist until #167, R4-2

---

## process/release (applied bullets)

The version stays `0.6.2`: the pull request bumped it once and nothing here changes what a setup rerun writes.

Line 5:

- Every PR bumps `version` in `.claude-plugin/plugin.json`, and the marketplace entry in `.claude-plugin/marketplace.json` and `REDLINE_VERSION` at the top of `workflows/redline-loop.js` carry the same string: minor when the change alters what a setup rerun writes (`scripts/checks-template.sh` below its header, a file under `templates/`, an allow entry, the unattended section's body), with the template markers it touches bumped in the same PR; major for a contract change a rerun cannot carry; patch otherwise. The gate's Version step says so, and the Redline reviewer reports a missing bump as a nit (`agents/redline-reviewer.md`, the Version bullet), except in a PR whose spec keeps the version on purpose, as #16 keeps `0.1.0` (#65, R1-1)

Line 7:

- A template marker and the version stay as they are when a change below the header lands before any repository has received that version: the spec says what was read to know it (every branch and tag, the plugin cache and the marketplace copy, the set-up repositories on the machine) and records the version as kept on purpose, which is what the reviewer's Version nit excepts (#164, on #163's branch: v4 and 0.6.0)

---

## prompts/attribution (applied bullets)

No model or vendor name in the spec, the code, the drafts or the docs.

Line 5:

- `Redline round N` review titles, the `redline:` commit prefix, the `Redline handoff` comment and `decided by: redline` are a tool's name and are allowed everywhere

Line 6:

- No `Co-Authored-By`, no "Generated with", no model or vendor name in a commit message, PR body, review, reply, issue, spec file or standard. The guard refuses a commit message that carries one (`ATTRIBUTION` in `scripts/redline-guard.sh`), after stripping path spellings such as `.claude/` and `CLAUDE.md`
