# Standards for PR #144 Review Round 4

Shaped by Redline in unattended mode. The following standards apply to this work. Each is copied as it reads at `a6c4214`, before this round's retrospective. For a long file, the lines the round applies are copied, with `[...]` where a line is cut.

---

## process/docs-gate (applied lines)

Line 5 (gate step 10: Task 3 alters `workflows/redline-loop.js`):

- Gate step 10 in `.claude/commands/agent-os/shape-spec.md`: for each file added or altered under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/`, and for each new config key, subcommand, allow rule or exit code, the plan names the README section, or the `docs/` file and section (and template, if any), and either the commit that updated it or "no reader-facing change" with the reason

Line 16 (Task 2: a change to `docs/` needs no Docs entry):

- A change to `docs/` is reader-facing by nature and needs no Docs entry of its own. `docs/scripts.md` quotes every script's header verbatim, so a change under `scripts/` that touches a header names `docs/scripts.md` in its entry and updates it in the same commit (#14)

Line 18 (R4-1: the raw title's decode is read off the code, and said so):

- A behaviour a spec records as unmeasured is stated as expected, never as fact, everywhere a reader meets it (the README, `docs/`, a line the skill says), and README Known limits lists every case of it: the #81 spec recorded a pinned relaunch's permission prompt as unmeasured both in bypass-permissions and outside it, and `docs/running.md` and the skill's spoken line stated both as fact while Known limits listed only the second, until #91, R2-1

Line 22 (R4-1; standards item 2):

- A release that writes a form an older release's reader does not decode gets a section in `docs/upgrading.md` for a pull request that meets the older release and the newer, in the PR that adds the form, with what the older release makes of it measured by running that release's own functions on the new text: 0.5.2 writes character references in a title that 0.5.1 reads back as text and posts again escaped (#88); and each cost Known limits names is posted through the rule as built and rendered before its sentence is written, so the sentence is read off what GitHub returns; and a sentence that says what the new release no longer reads of what an older one posted is run against every proof the reader asks for, not only against the line it reads: `docs/upgrading.md` said the later lines of a title posted before 0.5.2 are no longer read as finding lines, which held only for a line naming a finding with no comment or marker of its own, until #144, R2-2

---

## workflow/agents (applied line, in part)

Line 18 (R4-2; standards item 1):

- [...] The workflow makes every free text it posts inert itself, in every post that carries one: the Would confirm line went through `postedText` in the review body and was posted raw in the inline comment until #94, R3-2, and a comment's description, a reply and a commit subject were posted as written until #88. [...] The workflow's own words are never posted as free text: a sentence it carries as a decision's notes is registered with `ownNotes` in every branch that builds one, a fallback included, so its mention of the person stays live; a left finding's notes with no decision, and a decision with no notes, were escaped until #144, R1-8.

---

## workflow/replay (applied line)

Line 3 (R4-2: no prompt, record or result changes; every object keeps its keys):

A relaunch replays every agent before the stopping point from cache, so every prompt before that point is byte-identical between the first launch and the relaunch.

---

## testing/tests (applied lines, in part)

Line 30 (both tasks: a case per change, and its neighbour):

- A change that touches a tested surface adds a case in the same commit: a guard row, a loop check, a prefs case, a gate case or a setup case, and a row beside it for the neighbouring decision that must not change; [...]

Line 36 (both tasks: red before green; a pin that already holds is seen red under a mutation):

- A bug fix lands red before green: the case that reproduces it is added first and seen to fail, then the fix. [...] a pin whose outcome already held before the change cannot be red before the build: it is written with the others, the spec says so, and it is seen red under a mutation of the clause it turns on (#99, a real 'Mitigate' answer, which the old inference already filed); and a red count a spec records is the harness's own summary line, read off the run: one that was not read is measured again from the commits, the task's committed test against the tree before it, and the record says so (the follow-up of #127)

Line 37 (Task 3's mutations, made in place):

- [...] and a Redline round, whose roles may run no interpreter, makes the mutation in place instead: the line changed, the gate run, the line put back before the commit with `git diff` on the file printing nothing, so the mutation is the first edit the round makes to that file (PR #114 round 1, Task 7; #120, R2-1, R3-3); [...]

---

## process/release (applied line)

Line 5 (the version stays `0.5.2`):

- Every PR bumps `version` in `.claude-plugin/plugin.json`, and the marketplace entry in `.claude-plugin/marketplace.json` and `REDLINE_VERSION` at the top of `workflows/redline-loop.js` carry the same string: minor when the change alters what a setup rerun writes (`scripts/checks-template.sh` below its header, a file under `templates/`, an allow entry, the unattended section's body), with the template markers it touches bumped in the same PR; major for a contract change a rerun cannot carry; patch otherwise. [...]

---

## process/standards-retrospective

# Standards retrospective

Every spec ends by asking what it taught, mechanically, and the answer lands in a standard or is recorded as "no changes".

- Gate step 12 in `.claude/commands/agent-os/shape-spec.md`: list every Decision in `shape.md`, every deviation in `plan.md`'s As built, and every check that went red and was fixed by learning something; classify each as already in a standard, missing, or contradicting one
- Approved edits land in their own commit, separate from the spec's code. Code that enforces a new rule (a guard-cases row, a loop-test check) follows in its own commit with the case proving a violation fails
- In a Redline run the shaper proposes the edits under `## Standards retrospective (proposed)` in `shape.md`, the standards approver approves the list, and the implementer applies it in one commit
- When nothing changes, `shape.md` records "Standards retrospective: no changes" under Decisions, so the absence is deliberate and visible
- A round a person finishes by hand, outside the run (a pending decision applied, a deferred full fix made), still owes its record in the same PR: [...]
- A clause appended to a standards line is read back in the whole line: it closes what it opens and replaces the citation it supersedes. Two round fixes of #112 appended to `testing/tests.md` and left an unclosed parenthesis and a doubled citation for the next round to find (#112, R4-2, R4-3)
- A standards sentence that states what the code does (the replay standard's resume clause) changes in the commit of the code it describes, as a doc does, so the standard is never behind the code between two commits of one spec; what the spec taught lands in the retrospective's own commit, as above (#117, decision 6); the sentences are found before a task's commit by searching `agent-os/standards/` for the names the task changes (an outcome kind, a list, what a decision carries), as the docs are searched: [...]
- A standards edit keeps the file's headings: they diff empty against `main` unless the spec names the section it adds, renames or removes
- `index.yml` lists every standard and nothing else; a new file is added to it in the same commit, alphabetised by folder and file

---

## prompts/attribution

# Attribution

Redline labels its own work as Redline and never as a model or a vendor.

- `Redline round N` review titles, the `redline:` commit prefix, the `Redline handoff` comment and `decided by: redline` are a tool's name and are allowed everywhere
- No `Co-Authored-By`, no "Generated with", no model or vendor name in a commit message, PR body, review, reply, issue, spec file or standard. The guard refuses a commit message that carries one (`ATTRIBUTION` in `scripts/redline-guard.sh`), after stripping path spellings such as `.claude/` and `CLAUDE.md`
- A repository's CLAUDE.md gets the paragraph from `templates/claude-md-git-sentence.md`, so a model reading its no-attribution rule does not take Redline's label for attribution
- This repository's own commits, issues and specs follow the same rule; the plugin manifest names its author, who is a person
- An agent prompt never says which model is running; a role is named by what it does (reviewer, shaper, checker)
