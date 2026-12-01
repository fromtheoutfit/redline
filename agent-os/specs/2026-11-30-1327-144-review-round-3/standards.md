# Standards for PR #144 Review Round 3

Shaped by Redline in unattended mode. The following standards apply to this work. Each is copied as it reads at `8db301f`, before this round's retrospective. For a long file, the lines the round applies are copied, a long one in part, as earlier review rounds did; `[...]` marks what is left out.

---

## scripts/bash-conventions (applied line)

Line 44 (R3-2's deferral: the readers take a line by its place, which holds, and do not prove who posted it):

- A read subcommand that looks for one of the workflow's lines in posted text takes it from the place the workflow writes it, never from any line of that shape: a body's first line (`has-review`, `last-round`), a comment's first line, or the line behind a marker, its header and an empty line (`last-human-review`), the lines between a body's first heading and `### Not placed inline` (`prior-findings`), a body's last line (`human-review`'s answers marker, `defer`'s lookup), and a reply's own text from its first line, or from the line behind a marker, its header and an empty line, with its round prefix taken off there once (`prior-findings`). Free text, a moved comment and a quoted block can each hold a line of the shape, and each was read as the workflow's until #88 (the spec's Table B). A line taken from a range counts only with the record that proves it, as a finding line does with its own root comment or its marker. A pattern that reaches past that place to find the shape (`^[\s\S]*?Redline round [0-9]+: `) is a reader by shape: it cut a reply at a round prefix its own reason quoted and changed the disposition read off it, until #144, R1-2.

---

## workflow/agents (applied lines, in part)

Line 12 (R3-2: Redline runs as the person running it, on a teammate's pull request too):

- Every decision carries its owner, in `shape.md`, in each finding's reply and in the handoff comment: [...] A posted line names the person running Redline by login, never by role or as "you" (`left to @<login> under repository rule <id>`, `### Put to @<login>`), since on a teammate's pull request that person is not its author; with no login the words are "the person running Redline", and `redline-gh.sh prior-findings` reads the older wording too

Line 44 (R3-5; standards item 1):

- [...] Every free text the workflow posts goes through one rule, entered by the kind of text (#87; #88 and #101). A one-line field (the block's lines; finding lines and the line under one saying what would confirm it; scope-declined, Already tracked and Resolved lines; the summary; a title and a why on the handoff's lines; an inline comment's title; a rule's reason; a commit subject) goes through `postedText`, with fields the workflow joins into one text read as one. A text that may run over several lines (a comment's description and proposed fix; the reason, the restatement or the why in a reply and after the title on a handoff line; a drafted issue's fields) goes through `postedBlock`, which keeps a fenced block, an indented block and a code span as written, and posts a text whose fence it cannot place escaped whole, inside a blockquote. [...]

Line 48 (R3-1 and R3-4: why the code alternatives are not taken):

- Text is made safe for the surface that renders it, and the rule for a new surface comes from a measurement of that surface, recorded in the spec's Evidence, never from the Markdown specification: [...]

Line 49 (R3-1 and R3-4: the stated cost of the scan):

- A function that makes a text safe guarantees it at any call site: what it returns leaves nothing open that the caller's next words, or another field's, could close. `postedText` left a backtick open that paired with the opening backtick of a span in the next field on the line, and that span's text stopped being code, until every backtick outside a span was written as its reference (#88, decision 22). Where the scan behind such a function cannot place a construct it does not guess: it errs only toward escaping, and posts the text where the renderer ends every block, a blockquote, so the cost is an entity shown in code and never a live tag or mention (#88, decisions 19 and 21). Such a function posts the text it tested: `postedSentence` tested a free text trimmed and posted it untrimmed, so a line break at either end escaped a one-line text whole and its code spans showed as backticks, until #144, R1-7.

---

## testing/tests (applied lines, in part)

Line 10 (Tasks 2, 4 and 5: one case per clause of the block scan):

- Text the workflow escapes for GitHub is pinned as the escaped string the workflow writes, byte for byte, never as the raw input, with one case per way the reading can go wrong: [...] one case per clause of the block scan (each fence form taken and refused, a fence left open, an indented block and what gates it, each reason a paragraph is escaped whole, the doubt and its quote), each seen red under a mutation of its clause; [...] The loop test cannot render, so a claim about what GitHub shows is checked once through `gh api markdown -f mode=gfm` on invented text and recorded in the spec (the #85 follow-up spec; #87)

Line 30 (every task: a case per change, and its neighbour):

- A change that touches a tested surface adds a case in the same commit: a guard row, a loop check, a prefs case, a gate case or a setup case, and a row beside it for the neighbouring decision that must not change; [...]

Line 36 (every task: red before green; a pin that already holds is seen red under a mutation):

- A bug fix lands red before green: the case that reproduces it is added first and seen to fail, then the fix. [...] a pin whose outcome already held before the change cannot be red before the build: it is written with the others, the spec says so, and it is seen red under a mutation of the clause it turns on (#99, a real 'Mitigate' answer, which the old inference already filed); and a red count a spec records is the harness's own summary line, read off the run: [...]

Line 37 (the mutations of Tasks 2, 4 and 5, made in place):

- [...] and a Redline round, whose roles may run no interpreter, makes the mutation in place instead: the line changed, the gate run, the line put back before the commit with `git diff` on the file printing nothing, so the mutation is the first edit the round makes to that file (PR #114 round 1, Task 7; #120, R2-1, R3-3); [...]

---

## process/docs-gate (applied lines)

Line 5 (gate step 10: no file under the listed directories changes):

- Gate step 10 in `.claude/commands/agent-os/shape-spec.md`: for each file added or altered under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/`, and for each new config key, subcommand, allow rule or exit code, the plan names the README section, or the `docs/` file and section (and template, if any), and either the commit that updated it or "no reader-facing change" with the reason

Line 17 (R3-3 and R3-4; standards item 2):

- A cost a spec's renderer Evidence records (a link that breaks, an entity that shows) is named in README Known limits in the same PR, each Evidence row read against the costs list before the docs are written: the #87 follow-up spec recorded an inline link's href taking the joiner, and Known limits named only the bare URL until #89, R3-1

Line 18 (R3-1 and R3-4: what was traced, not rendered, is stated as expected):

- A behaviour a spec records as unmeasured is stated as expected, never as fact, everywhere a reader meets it (the README, `docs/`, a line the skill says), and README Known limits lists every case of it: the #81 spec recorded a pinned relaunch's permission prompt as unmeasured both in bypass-permissions and outside it, and `docs/running.md` and the skill's spoken line stated both as fact while Known limits listed only the second, until #91, R2-1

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
- A standards sentence that states what the code does (the replay standard's resume clause) changes in the commit of the code it describes, as a doc does, so the standard is never behind the code between two commits of one spec; [...]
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
