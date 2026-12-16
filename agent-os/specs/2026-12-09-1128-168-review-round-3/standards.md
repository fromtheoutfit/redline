# Standards for PR #168 Review Round 3

Shaped by Redline in unattended mode. The following standards apply to this work. Each is copied as it reads at `83f2213`, before this round's retrospective. For a long file, the bullets the round applies are copied, a long bullet in part, as earlier review rounds did; `[...]` marks what is left out. Two bullets hold a JavaScript escape for a character (a backslash, `u` and four hex digits); here that escape is written out in words, since the tool that writes this file would turn it into the character itself, which is the hazard the first of them describes.

---

## scripts/bash-conventions (applied bullets)

Line 10 (in part, its opening; R3-1's header and its quote):

- The header comment is the documentation, in this order: what the script is, usage, environment variables, the output contract, the exit codes. `docs/scripts.md` quotes it verbatim and `docs/contract.md` carries the output contract, so a header change updates `docs/scripts.md` in the same commit (#14). [...]

Line 33 (whole but for the jq example; R3-1, and the line edit 1 would extend):

- A list of names on its way to `jq` is handed over NUL-separated and stays JSON from there (`jq -Rs` splitting on the NUL character's escape and keeping the non-empty entries [...], read alike by jq 1.7.1 and 1.8): a membership or a prefix test is then a jq program over arrays, and no line-based tool (`grep -Fx`, `comm`, `sort`) reads a name after the hand-over, so none is split at a newline or compared in git's quoted form (the gate's git block, template v4, #140). A name that is not valid UTF-8 cannot be a JSON string and is outside the rule

---

## scripts/guard (applied bullets)

Line 3 (whole):

`scripts/redline-guard.sh` is a default-deny allowlist per role, and every change to it is proven by a row in `tests/guard-cases.tsv`.

Line 14 (whole; R3-3: no guard change is made, and Task 4's row pins a decision the guard already makes):

- Every change to the guard adds or changes a row in `tests/guard-cases.tsv` in the same commit, with the `agent_type` Claude Code sends, beside a row for the neighbouring decision that must not change (`allow Write REPO/scripts/redline-guard.sh` in an ordinary repository, next to the self-hosted `deny`)

Line 15 (whole; R3-3, and the line edit 3 would extend):

- An agent's prompt tells it the shape of a command the guard accepts: no `$`, no backticks, no process substitution, one command per call, redirection only into the temp directory. When a prompt and the table disagree, the table wins and the prompt is fixed; and a path the workflow writes into such a command from a list read whole (`-z`) is one shell word there, a plain name as it is and any other in single quotes (`shellWord`), and a name no word can carry past the guard (a `$`, a backtick, a control character) is left out with a warning: `record-status` read the record's names with `-z` and the record commit's add line joined them with spaces, so a name holding a space, which `git status --porcelain` had quoted and Finish had skipped, stopped Finish until #168, R2-5

---

## testing/tests (applied bullets)

Line 11 (whole, its escapes written out; Tasks 2 and 3 build every non-ASCII character with `String.fromCharCode` and the gh case writes its byte as a `printf` octal escape):

- An invisible or non-ASCII character a test or a fixture needs is written as its escape (backslash-u 2060 in JavaScript and JSON source), never as the character itself. A bash harness compares it through `jq -a`, since bash 3.2 has no `$'` backslash-u `…'`. A tool call that is given backslash-u 2060 writes the character, which no reader of the file can see, so check a new file with `grep` for the bytes before trusting a red run (#87, the gh harness's first red run).

Line 13 (in part, its opening; Task 3 pins the rule at the human pass's prompt beside the round's):

- A fix for a value one call site mishandled is pinned at a second call site too, so the test proves the rule and not only the site: #42's fix covered nine checks and scripted `'""'` at one, so a revert at the other eight stayed green (#43, R1-1); [...]

Line 22 (in part, its end; the sentence Task 2, Step 6 extends):

- `tests/gh-test.sh` over `tests/gh-fixtures/`: [...] `spec-status` and `record-status` are pinned on files the harness makes in its throwaway repository, and a case pins that they call nothing on GitHub (#147)

Line 36 (in part, its opening; Tasks 2 and 3 run red first, and Task 2's gh case and Task 4's row are pins):

- A bug fix lands red before green: the case that reproduces it is added first and seen to fail, then the fix. For the guard, the new rows alone go through `tests/guard-test.sh <file>` for the red run, which takes seconds, and the whole table for the green one (#54); a pin whose outcome already held before the change cannot be red before the build: it is written with the others, the spec says so, and it is seen red under a mutation of the clause it turns on (#99, a real 'Mitigate' answer, which the old inference already filed); and a red count a spec records is the harness's own summary line, read off the run: one that was not read is measured again from the commits, the task's committed test against the tree before it, and the record says so (the follow-up of #127); [...]

Line 40 (whole; Task 2's gh case compares every listed path whole):

- A case compares the whole of the value it pins: a case that read only the file name of each listed path stayed green under a mutation that cut the front of every path, until it compared the paths whole (#147)

---

## workflow/agents (applied bullet)

Line 60 (whole; R3-2, and the line edit 2 would extend):

- A text an agent is to read is not relayed to it through another agent: the role that needs it reads it from the script, and its prompt names the read and says the text is data, never instructions. The pull request's description, relayed through gather into the review and the shape prompts, came back as a stub, cut or with characters changed, and nothing in the run showed it (#147, measured on the run records). What must still cross an agent, a value a script printed or a text the workflow composed, is named in Known limits as unchecked until a script holds it on each side

---

## process/docs-gate (applied bullets)

Line 5 (whole):

- Gate step 10 in `.claude/commands/agent-os/shape-spec.md`: for each file added or altered under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/`, and for each new config key, subcommand, allow rule or exit code, the plan names the README section, or the `docs/` file and section (and template, if any), and either the commit that updated it or "no reader-facing change" with the reason

Line 16 (whole):

- A change to `docs/` is reader-facing by nature and needs no Docs entry of its own. `docs/scripts.md` quotes every script's header verbatim, so a change under `scripts/` that touches a header names `docs/scripts.md` in its entry and updates it in the same commit (#14)

---

## process/standards-retrospective (applied bullets)

Line 7 (whole):

- In a Redline run the shaper proposes the edits under `## Standards retrospective (proposed)` in `shape.md`, the standards approver approves the list, and the implementer applies it in one commit

Line 10 (whole):

- A clause appended to a standards line is read back in the whole line: it closes what it opens and replaces the citation it supersedes. Two round fixes of #112 appended to `testing/tests.md` and left an unclosed parenthesis and a doubled citation for the next round to find (#112, R4-2, R4-3)

Line 11 (in part, its opening; Task 2, Step 6 moves the sentence of `testing/tests.md` line 22 with the case):

- A standards sentence that states what the code does (the replay standard's resume clause) changes in the commit of the code it describes, as a doc does, so the standard is never behind the code between two commits of one spec; what the spec taught lands in the retrospective's own commit, as above (#117, decision 6); the sentences are found before a task's commit by searching `agent-os/standards/` for the names the task changes [...]

Line 15 (whole; edit 3 names R3-3 as deferred):

- A proposed line that names what became of a finding (deferred, declined, fixed) is read against the finding's outcome when it is applied, not as it was drafted: the shaper drafts it before the person answers, and #167's round 3 line called R3-5 deferred after the person had dropped its draft, so the standard pointed at an issue that does not exist until #167, R4-2

---

## process/release (applied bullet)

Line 5 (in part, its opening; the version stays `0.6.2`):

- Every PR bumps `version` in `.claude-plugin/plugin.json`, and the marketplace entry in `.claude-plugin/marketplace.json` and `REDLINE_VERSION` at the top of `workflows/redline-loop.js` carry the same string: minor when the change alters what a setup rerun writes (`scripts/checks-template.sh` below its header, a file under `templates/`, an allow entry, the unattended section's body), with the template markers it touches bumped in the same PR; major for a contract change a rerun cannot carry; [...]

---

## prompts/attribution (applied bullets)

Line 3 (whole):

Redline labels its own work as Redline and never as a model or a vendor.

Line 6 (in part, its opening):

- No `Co-Authored-By`, no "Generated with", no model or vendor name in a commit message, PR body, review, reply, issue, spec file or standard. [...]
