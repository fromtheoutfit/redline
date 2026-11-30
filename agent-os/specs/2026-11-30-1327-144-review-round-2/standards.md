# Standards for PR #144 Review Round 2

Shaped by Redline in unattended mode. The following standards apply to this work. Each is copied as it reads at `f031620`, before this round's retrospective. For a long file, the lines the round applies are copied, a long one in part, as earlier review rounds did; `[...]` marks what is left out.

---

## scripts/bash-conventions (applied lines)

Line 26 (Tasks 3 and 4: the comments in `prior-findings`' jq hold no apostrophe):

- A jq program that holds a quote goes in a quoted heredoc (`prog="$(cat <<'JQ' ... JQ)"`, then `jq "$prog"`), never in a bash single-quoted string: `ask_rules_fault` first wrote `'\($r.id)'` inside `jq -r '...'`, which ended the bash string at the first quote and failed `bash -n` (#49)

Line 37 (Task 4: the `capture` on the span drops a line that does not end in its line number, as the pattern did):

- A jq definition that must yield a value for every input does not end in a pattern that may not match: `capture` on no match yields nothing, and the object being built is dropped with it, so a reply with no answers marker vanished from `human-review` until the definition collected the match and took the first (`([... | capture(...) | .ids] | first)`, null when there is none; #88)

Line 44 (R2-2's reach, R2-4's decline):

- A read subcommand that looks for one of the workflow's lines in posted text takes it from the place the workflow writes it, never from any line of that shape: a body's first line (`has-review`, `last-round`), a comment's first line, or the line behind a marker, its header and an empty line (`last-human-review`), the lines between a body's first heading and `### Not placed inline` (`prior-findings`), a body's last line (`human-review`'s answers marker, `defer`'s lookup), and a reply's own text from its first line, or from the line behind a marker, its header and an empty line, with its round prefix taken off there once (`prior-findings`). Free text, a moved comment and a quoted block can each hold a line of the shape, and each was read as the workflow's until #88 (the spec's Table B). A line taken from a range counts only with the record that proves it, as a finding line does with its own root comment or its marker. A pattern that reaches past that place to find the shape (`^[\s\S]*?Redline round [0-9]+: `) is a reader by shape: it cut a reply at a round prefix its own reason quoted and changed the disposition read off it, until #144, R1-2.

---

## workflow/agents (applied lines, in part)

Line 48 (R2-1: the moved case is stated as expected; standards item 4):

- Text is made safe for the surface that renders it, and the rule for a new surface comes from a measurement of that surface, recorded in the spec's Evidence, never from the Markdown specification: an issue's body goes through `postedBlock` field by field (`postedText` until #101), though its words are the shaper's, since an issue is read where the pull request is not; [...] and a prompt sentence that works around a rule goes when the rule does: a drafted issue's found, why and fullFix were escaped whole when they held a line break (#87's trigger), so the prompts asked for one paragraph a field (#97, R3-3) until the block rule kept a field's code as written, and the sentence was removed with its pin inverted (#88, decision 17)

Line 50 (R2-3, Task 4; standards item 1):

- A value the workflow writes as code (a file and line, a path, a command) goes through one helper, `inCode`, which writes a run of backticks longer than any in the value, on one line: a line break in the value is written as a space, since a file value that held one started a line the readers take (#144, R1-4), and a rule that has to be written in more than one place (the helper, and `place`'s jq in `redline-gh.sh`) is pinned through a fixture every harness that tests it reads (#88, decision 23). A text a prompt hands an agent inside a fence or between delimiter lines is wrapped the same way, in a run or a line longer than any the text holds, and every such prompt is found by a table before one is fixed (#88, Table C)

---

## testing/tests (applied lines, in part)

Line 10 (R2-1: no role here can render):

- Text the workflow escapes for GitHub is pinned as the escaped string the workflow writes, byte for byte, never as the raw input, with one case per way the reading can go wrong: [...] and a text reposted as read. The loop test cannot render, so a claim about what GitHub shows is checked once through `gh api markdown -f mode=gfm` on invented text and recorded in the spec (the #85 follow-up spec; #87)

Line 11 (Tasks 3 and 4: the fixtures' line breaks):

- An invisible or non-ASCII character a test or a fixture needs is written as its escape ([...] in JavaScript and JSON source), never as the character itself. A bash harness compares it through `jq -a`, [...] so check a new file with `grep` for the bytes before trusting a red run (#87, the gh harness's first red run).

Line 22 (Tasks 3 and 4; standards item 2):

- `tests/gh-test.sh` over `tests/gh-fixtures/`: [...] and the prior-findings read (`prior-findings`, on PR 14: [...] and on PR 23 and PR 24 the #88 forms: for each reader that takes a line by its position, the forged body it used to take, the workflow's own line and a body in the form posted before 0.5.2; a finding line with its comment, with its marker and with neither; and the code spans of `tests/gh-fixtures/code-spans.json`, which `tests/loop-test.mjs` holds `inCode` to as well; and on PR 25 a reply whose free text quotes a round prefix, in a thread and as an issue comment (#144, R1-2); and the line breaks of `tests/gh-fixtures/code-line-breaks.json`, which `place` and `inCode` each write as a space (#144, R1-4)), against a fake `gh` first on PATH that serves the fixtures by endpoint [...]

Line 30 (every task: a case per change, and its neighbour; a pin that holds before is seen red under a mutation):

- A change that touches a tested surface adds a case in the same commit: a guard row, a loop check, a prefs case, a gate case or a setup case, and a row beside it for the neighbouring decision that must not change; a rule a spec states as a list of accepted and refused forms gets a case per form, each turning on one clause of the code and seen red under a mutation of that clause: [...]

---

## process/docs-gate (applied lines)

Line 5 (gate step 10):

- Gate step 10 in `.claude/commands/agent-os/shape-spec.md`: for each file added or altered under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/`, and for each new config key, subcommand, allow rule or exit code, the plan names the README section, or the `docs/` file and section (and template, if any), and either the commit that updated it or "no reader-facing change" with the reason

Line 16 (Task 3: the header and its verbatim copy):

- A change to `docs/` is reader-facing by nature and needs no Docs entry of its own. `docs/scripts.md` quotes every script's header verbatim, so a change under `scripts/` that touches a header names `docs/scripts.md` in its entry and updates it in the same commit (#14)

Line 18 (Task 2: the moved case, not rendered, is stated as expected):

- A behaviour a spec records as unmeasured is stated as expected, never as fact, everywhere a reader meets it (the README, `docs/`, a line the skill says), and README Known limits lists every case of it: the #81 spec recorded a pinned relaunch's permission prompt as unmeasured both in bypass-permissions and outside it, and `docs/running.md` and the skill's spoken line stated both as fact while Known limits listed only the second, until #91, R2-1

Line 19 (R2-1 and R2-2: each class of sentences settled by a table before any is reworded):

- A sentence that tells the person what happens next is checked for each way a run reaches it: a fresh launch and a relaunch, an installed release and a checkout loaded in place, and an install older than the build that added the check. Where it does not hold, the sentence states the limit or points to the one place that does, and a class of such sentences is settled by a table of every one, each cell a run, before any is reworded: #137's launch warning said a run that switches installs stops at its next relaunch, which the docs' own section on older installs contradicted (R4-3)

Line 22 (Task 3: `docs/upgrading.md`; R2-4's decline; standards item 3):

- A release that writes a form an older release's reader does not decode gets a section in `docs/upgrading.md` for a pull request that meets the older release and the newer, in the PR that adds the form, with what the older release makes of it measured by running that release's own functions on the new text: 0.5.2 writes character references in a title that 0.5.1 reads back as text and posts again escaped (#88); and each cost Known limits names is posted through the rule as built and rendered before its sentence is written, so the sentence is read off what GitHub returns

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
