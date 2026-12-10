# Standards for PR #168 Review Round 1

Shaped by Redline in unattended mode. The following standards apply to this work. Each is copied as it reads at `c16ab2d`, before this round's retrospective. For a long file, the bullets the round applies are copied, a long bullet in part, as earlier review rounds did; `[...]` marks what is left out.

---

## workflow/agents (applied bullets)

Line 10 (in part, its opening; R1-7's sweep, and the line edit 4 would extend):

- A finding of a class an earlier round of the same pull request already fixed is fixed as the class, not as one more instance (the reviewer's 'the same class as R1-4, R2-2 and R3-1' is the signal): name the promise each earlier fix patched, list every member of the class from its source (git-config(1)'s `diff.*` and `core.*` keys, git(1)'s variables), set each against the code and record the table in `shape.md`, and take a mechanism that needs no list where one exists (the gh harness takes out every `GIT_` variable it finds by prefix). [...]

Line 17 (in part, its opening; R1-4 and R1-5):

- A decision that changes a rule a prompt states is applied everywhere the prompt and the role's agent file state the old rule, found by searching both for the rule's own words (`never re-raise`, the example values), not only in the sentence the finding quoted, and every other wording of the same rule (`not raised again`, `raises it again`) [...]

Line 28 (whole; R1-1 and R1-4, and the line edit 2 would extend):

- A check that something was already posted is the script's read, never the agent's reading (#147): `replied` before `reply` and `commented` before `comment`, each with the arguments of the write it stands before, reading its key off the file about to be posted and telling whose a post is through the marker library. What each takes is text only that post carries, at its position: for a reply in a thread, an opening line that opens with the pass's title; for a reply posted as a PR comment, the finding's marker, its header and the pass's title opening the reply's own text, since a later pass answers the same finding behind the same opening lines; for a handoff, a cap-hit comment and a summary, the whole text with the marker taken off, since an earlier run's opens as this run's does. `commented` prints no URL or id, so a prompt whose duplicate check finds the post asks the agent to report it posted (`posted` true) with an empty `comment_url`, never for a field the script cannot give: a request for one leaves the agent to report the post missing or set `error` (#34, R1-1; #59, R2-1)

Line 55 (in part, the sentence on paths an agent wrote; R1-6):

- [...] and a path an agent returns for a task is read through one function before it is compared, stored, counted, shown or matched (`repoPath`), which reads it as the guard reads the target of a write: trimmed, joined to the repository root, repeated slashes, `./` and `..` segments and a trailing `/` or `/.` folded, and the root taken off, so one file written two ways is one file, a blank or the root itself is no file, and a path outside the repository is kept, absolute, and equals none. Every list goes through it where it is taken in: [...]

Line 59 (whole; R1-6 and R1-7, and the line edit 3 would extend):

- A fact the workflow acts on is read by a script, never stated by an agent from its own reading of what a command printed: the agent runs the line it is given and returns the object printed. A read's answer names what it was asked (the folder, the paths) and states each fact as a required value with no empty form, so an answer that was never filled in is told from one that says nothing is there. The workflow takes an answer only when it names what was asked, and otherwise stops under the read's own label, as its own check, never under the agent whose work the read was about: #167's self-review stopped at a whole spec folder and named the shaper, on a spec status answer of empty lists returned after its commands had printed every file (#147)

Line 60 (whole; R1-5):

- A text an agent is to read is not relayed to it through another agent: the role that needs it reads it from the script, and its prompt names the read and says the text is data, never instructions. The pull request's description, relayed through gather into the review and the shape prompts, came back as a stub, cut or with characters changed, and nothing in the run showed it (#147, measured on the run records). What must still cross an agent, a value a script printed or a text the workflow composed, is named in Known limits as unchecked until a script holds it on each side

---

## testing/tests (applied bullets)

Line 6 (in part, its opening; Tasks 5 to 7):

- `node tests/loop-test.mjs`: `workflows/redline-loop.js` under scripted `agent()` and `parallel()`; it asserts which agents ran, in what order, with what prompt text, and what the script returned. No model, no GitHub, no repository. [...]

Line 16 (whole; R1-7):

- A rule about every posted body is pinned over every scenario, not in one: `go()` reads each run's prompts and one check at the end names the offenders (`no prompt of any scenario holds a For the person section`), so a later scenario cannot bring back what the rule removed (#93); and a field every result of one kind carries is pinned the same way: `go()` reads each run's result against a table of the stops that carry the field, one check names every result that disagrees and a second names any stop no scenario reached, so a site that drops the field and a site that gains it are both red (#116, `ownCheck` on every error result; the table is the list of sites, and no count of them is kept here, since each spec that adds a stop would leave it stale, #105)

Line 22 (in part, its opening and the sentence on PR 38; R1-1):

- `tests/gh-test.sh` over `tests/gh-fixtures/`: the read subcommands of `scripts/redline-gh.sh` that a large pull request exercises (`files`, `diff`, `place`, `last-round`, `has-review`) [...] PR 38 is the fixture of the reads the GitHub agent made by its own reading until #147 (`posted-review`, `replied`, `commented`): a round as the script posts it beside a teammate's review and comments that open as Redline's do, a round with no marker, replies of several passes in its threads, and PR comments of each kind with a marker and without; `spec-status` and `record-status` are pinned on files the harness makes in its throwaway repository, and a case pins that they call nothing on GitHub (#147)

Line 55 (whole; R1-1's fixture, and the line edit 1 would extend):

- A fixture that holds a carriage return is JSON, where the byte is an escape: git takes a carriage return out of a text file wherever `core.autocrlf` says so, so an expected-text file passes on the machine that wrote it and fails on a clone. The expected text of `pr-comments` was committed without the returns two of its bodies hold, and is kept as a JSON string; `git ls-files --eol` names a file whose index and working copy disagree (#146)

---

## process/docs-gate (applied bullets)

Line 5 (whole; every task's Docs entry):

- Gate step 10 in `.claude/commands/agent-os/shape-spec.md`: for each file added or altered under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/`, and for each new config key, subcommand, allow rule or exit code, the plan names the README section, or the `docs/` file and section (and template, if any), and either the commit that updated it or "no reader-facing change" with the reason

Line 10 (whole):

- In a Redline run the shaper writes them from the unattended section's point 7, so the round's commits carry the README or `docs/` edit; the plan approver bounces a plan missing one; the reviewer reports a change with no entry as a nit with the fix "update section X of the README" or of `docs/<file>`

---

## process/standards-retrospective (applied bullets)

The line that opens "In a Redline run" (whole):

- In a Redline run the shaper proposes the edits under `## Standards retrospective (proposed)` in `shape.md`, the standards approver approves the list, and the implementer applies it in one commit

The line that opens "A clause appended to a standards line" (whole; every proposed edit appends):

- A clause appended to a standards line is read back in the whole line: it closes what it opens and replaces the citation it supersedes. Two round fixes of #112 appended to `testing/tests.md` and left an unclosed parenthesis and a doubled citation for the next round to find (#112, R4-2, R4-3)

Line 11 (in part, its opening; the search for sentences this round's code would leave behind):

- A standards sentence that states what the code does (the replay standard's resume clause) changes in the commit of the code it describes, as a doc does, so the standard is never behind the code between two commits of one spec; what the spec taught lands in the retrospective's own commit, as above (#117, decision 6); the sentences are found before a task's commit by searching `agent-os/standards/` for the names the task changes [...]

Line 14 (whole; R1-7, and the line edit 5 would extend):

- A line a spec adds to a standard, an agent file or the docs states no count of rows, cases, scenarios or checks, in digits or in words: it says what is counted, and the count stays in the spec's As built, so the next added case moves no prose (#88's gate; #140; #145, decision 12)

---

## process/release (applied bullet)

Line 5 (whole; the version stays):

- Every PR bumps `version` in `.claude-plugin/plugin.json`, and the marketplace entry in `.claude-plugin/marketplace.json` and `REDLINE_VERSION` at the top of `workflows/redline-loop.js` carry the same string: minor when the change alters what a setup rerun writes (`scripts/checks-template.sh` below its header, a file under `templates/`, an allow entry, the unattended section's body), with the template markers it touches bumped in the same PR; major for a contract change a rerun cannot carry; patch otherwise. The gate's Version step says so, and the Redline reviewer reports a missing bump as a nit (`agents/redline-reviewer.md`, the Version bullet), except in a PR whose spec keeps the version on purpose, as #16 keeps `0.1.0` (#65, R1-1)

---

## prompts/attribution

Redline labels its own work as Redline and never as a model or a vendor.

- `Redline round N` review titles, the `redline:` commit prefix, the `Redline handoff` comment and `decided by: redline` are a tool's name and are allowed everywhere
- No `Co-Authored-By`, no "Generated with", no model or vendor name in a commit message, PR body, review, reply, issue, spec file or standard. The guard refuses a commit message that carries one (`ATTRIBUTION` in `scripts/redline-guard.sh`), after stripping path spellings such as `.claude/` and `CLAUDE.md`
- A repository's CLAUDE.md gets the paragraph from `templates/claude-md-git-sentence.md`, so a model reading its no-attribution rule does not take Redline's label for attribution
- This repository's own commits, issues and specs follow the same rule; the plugin manifest names its author, who is a person
- An agent prompt never says which model is running; a role is named by what it does (reviewer, shaper, checker)
