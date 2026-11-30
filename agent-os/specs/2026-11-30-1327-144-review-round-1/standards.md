# Standards for PR #144 Review Round 1

Shaped by Redline in unattended mode. The following standards apply to this work. Each is copied as it reads at `2e69cb9`, before this round's retrospective. For a long file, the lines the round applies are copied, a long one in part, as earlier review rounds did; `[...]` marks what is left out.

---

## scripts/bash-conventions (applied lines)

Line 37 (Tasks 2 and 4: any jq the round writes yields a value for every input):

- A jq definition that must yield a value for every input does not end in a pattern that may not match: `capture` on no match yields nothing, and the object being built is dropped with it, so a reply with no answers marker vanished from `human-review` until the definition collected the match and took the first (`([... | capture(...) | .ids] | first)`, null when there is none; #88)

Line 44 (R1-2, Task 2; R1-1's call; standards items 1 and 6):

- A read subcommand that looks for one of the workflow's lines in posted text takes it from the place the workflow writes it, never from any line of that shape: a body's first line (`has-review`, `last-round`), a comment's first line, or the line behind a marker, its header and an empty line (`last-human-review`), the lines between a body's first heading and `### Not placed inline` (`prior-findings`), a body's last line (`human-review`'s answers marker, `defer`'s lookup). Free text, a moved comment and a quoted block can each hold a line of the shape, and each was read as the workflow's until #88 (the spec's Table B). A line taken from a range counts only with the record that proves it, as a finding line does with its own root comment or its marker

---

## workflow/agents (applied lines, in part)

Line 18 (R1-8, Task 6; standards item 3):

- An agent whose words reach GitHub in a comment or a reply says so in its file. [...] The workflow makes every free text it posts inert itself, in every post that carries one: the Would confirm line went through `postedText` in the review body and was posted raw in the inline comment until #94, R3-2, and a comment's description, a reply and a commit subject were posted as written until #88. The pull request's description is the one text the workflow never holds: `update` posts `pr-body.md` as the round committed it, so there nothing but the sentence stands between a bare `@word` and GitHub. [...]

Line 48 (R1-5's decline and R1-6's deferral; Unattended answer 11):

- Text is made safe for the surface that renders it, and the rule for a new surface comes from a measurement of that surface, recorded in the spec's Evidence, never from the Markdown specification: an issue's body goes through `postedBlock` field by field (`postedText` until #101), though its words are the shaper's, since an issue is read where the pull request is not; [...] and a prompt sentence that works around a rule goes when the rule does: a drafted issue's found, why and fullFix were escaped whole when they held a line break (#87's trigger), so the prompts asked for one paragraph a field (#97, R3-3) until the block rule kept a field's code as written, and the sentence was removed with its pin inverted (#88, decision 17)

Line 49 (R1-4 and R1-7, Tasks 4 and 5; standards item 4):

- A function that makes a text safe guarantees it at any call site: what it returns leaves nothing open that the caller's next words, or another field's, could close. `postedText` left a backtick open that paired with the opening backtick of a span in the next field on the line, and that span's text stopped being code, until every backtick outside a span was written as its reference (#88, decision 22). Where the scan behind such a function cannot place a construct it does not guess: it errs only toward escaping, and posts the text where the renderer ends every block, a blockquote, so the cost is an entity shown in code and never a live tag or mention (#88, decisions 19 and 21)

Line 50 (R1-4, Task 4; standards item 2):

- A value the workflow writes as code (a file and line, a path, a command) goes through one helper, `inCode`, which writes a run of backticks longer than any in the value, and a rule that has to be written in more than one place (the helper, and `place`'s jq in `redline-gh.sh`) is pinned through a fixture every harness that tests it reads (#88, decision 23). A text a prompt hands an agent inside a fence or between delimiter lines is wrapped the same way, in a run or a line longer than any the text holds, and every such prompt is found by a table before one is fixed (#88, Table C)

---

## testing/tests (applied lines, in part)

Line 10 (Tasks 4 to 6; R1-5 and R1-6):

- Text the workflow escapes for GitHub is pinned as the escaped string the workflow writes, byte for byte, never as the raw input, with one case per way the reading can go wrong: [...] for #88, a line break of each kind as its reference, with a reference the finder typed read back as typed; a backtick left open in one field beside a span in the next; a middle dot in a finding line's title beside the same title in its comment; [...] a reply and a handoff line posted from parts, the owner live in a paragraph of its own after a text of several lines; and a text reposted as read. The loop test cannot render, so a claim about what GitHub shows is checked once through `gh api markdown -f mode=gfm` on invented text and recorded in the spec (the #85 follow-up spec; #87)

Line 11 (Tasks 2 and 4: the fixtures' line breaks):

- An invisible or non-ASCII character a test or a fixture needs is written as its escape (`⁠` in JavaScript and JSON source), never as the character itself. A bash harness compares it through `jq -a`, since bash 3.2 has no `$'\u…'`. A tool call that is given `⁠` writes the character, which no reader of the file can see, so check a new file with `grep` for the bytes before trusting a red run (#87, the gh harness's first red run).

Line 22 (Tasks 2 and 4; standards item 5):

- `tests/gh-test.sh` over `tests/gh-fixtures/`: [...] and the prior-findings read (`prior-findings`, on PR 14: one finding per disposition, a body finding answered by an issue comment, [...] and on PR 23 and PR 24 the #88 forms: for each reader that takes a line by its position, the forged body it used to take, the workflow's own line and a body in the form posted before 0.5.2; a finding line with its comment, with its marker and with neither; and the code spans of `tests/gh-fixtures/code-spans.json`, which `tests/loop-test.mjs` holds `inCode` to as well), against a fake `gh` first on PATH that serves the fixtures by endpoint (an array of pages for `--paginate --slurp`, a `--jq` filter applied with the real jq), [...]

Line 30 (every task: a case per change, and its neighbour):

- A change that touches a tested surface adds a case in the same commit: a guard row, a loop check, a prefs case, a gate case or a setup case, and a row beside it for the neighbouring decision that must not change; a rule a spec states as a list of accepted and refused forms gets a case per form, each turning on one clause of the code and seen red under a mutation of that clause: [...]

---

## process/docs-gate (applied lines)

Line 5 (gate step 10):

- Gate step 10 in `.claude/commands/agent-os/shape-spec.md`: for each file added or altered under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/`, and for each new config key, subcommand, allow rule or exit code, the plan names the README section, or the `docs/` file and section (and template, if any), and either the commit that updated it or "no reader-facing change" with the reason

Line 16 (Task 4: the header and its verbatim copy):

- A change to `docs/` is reader-facing by nature and needs no Docs entry of its own. `docs/scripts.md` quotes every script's header verbatim, so a change under `scripts/` that touches a header names `docs/scripts.md` in its entry and updates it in the same commit (#14)

---

## process/release (applied line)

Line 5 (gate step 11: the version stays `0.5.2`):

- Every PR bumps `version` in `.claude-plugin/plugin.json`, and the marketplace entry in `.claude-plugin/marketplace.json` and `REDLINE_VERSION` at the top of `workflows/redline-loop.js` carry the same string: minor when the change alters what a setup rerun writes [...]; major for a contract change a rerun cannot carry; patch otherwise. [...]

---

## process/standards-retrospective

# Standards retrospective

Every spec ends by asking what it taught, mechanically, and the answer lands in a standard or is recorded as "no changes".

- Gate step 12 in `.claude/commands/agent-os/shape-spec.md`: list every Decision in `shape.md`, every deviation in `plan.md`'s As built, and every check that went red and was fixed by learning something; classify each as already in a standard, missing, or contradicting one
- Approved edits land in their own commit, separate from the spec's code. Code that enforces a new rule (a guard-cases row, a loop-test check) follows in its own commit with the case proving a violation fails
- In a Redline run the shaper proposes the edits under `## Standards retrospective (proposed)` in `shape.md`, the standards approver approves the list, and the implementer applies it in one commit
- When nothing changes, `shape.md` records "Standards retrospective: no changes" under Decisions, so the absence is deliberate and visible
- A round a person finishes by hand, outside the run [...]
- A clause appended to a standards line is read back in the whole line: it closes what it opens and replaces the citation it supersedes. Two round fixes of #112 appended to `testing/tests.md` and left an unclosed parenthesis and a doubled citation for the next round to find (#112, R4-2, R4-3)
- A standards sentence that states what the code does (the replay standard's resume clause) changes in the commit of the code it describes, as a doc does, so the standard is never behind the code between two commits of one spec; [...] the sentences are found before a task's commit by searching `agent-os/standards/` for the names the task changes [...]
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
