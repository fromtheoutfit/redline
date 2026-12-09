# Standards for PR #167, round 4 by hand

The following standards apply to this work. Each is copied as it reads at `a53d76c`, before this round's edits and retrospective. For a long file only the bullets the round applies are copied, and a long bullet only in part, as the earlier review rounds did. `[...]` marks what is left out.

---

## workflow/agents (applied bullets)

Line 17 (in part, its opening; Task 6's comment and docs follow the rule):

- A decision that changes a rule a prompt states is applied everywhere the prompt and the role's agent file state the old rule, found by searching both for the rule's own words (`never re-raise`, the example values), not only in the sentence the finding quoted [...]

Line 50 (whole; the mechanism, decision 13):

- A layout the workflow writes around a free text holds by what the writer always writes, never by a test of the text: the `<!-- -->` line under a drafted issue's found is on every draft, every summary is quoted, and after the workflow's words every text of several lines starts a paragraph of its own, whatever its lines hold, and whatever the workflow writes after a free text that begins a paragraph starts a paragraph of its own, one line or many, so a heading, a quote or a list a one-line text opens cannot take the workflow's words or the owner (#167, R1-4). A form that tests the text is taken only when the form without the test fails a row the tested form holds, measured before the plan on the same places, the readers of this release and of each older one, and the sweep. And a free text that sits in a range a reader takes lines from is quoted, every line behind `> `: moving the reader's start does not hold, since the text can carry the very heading the reader would start at, inside a fenced block or outside it (#145, #152: decisions 13 to 15, Table H)

Line 52 (in part, its opening; Table A):

- A construct found live is settled by its class, not by its instance: every member is measured in a table in the spec, each live one is closed the same way, and what the table cannot measure is named (#88: a code span between dollar signs led to Table D, a path holding a backtick to Table E). [...]

Line 57 (whole; the bullet R4-2 corrects):

- The places a free text is laid beside are measured against every neighbour it can have, another free text included, never only the workflow's own lines: the #145 spec's Table F ran each text's endings against the lines the workflow writes after it, and missed a decision's restatement of several lines followed by the reason the person gave for dropping its draft, two free texts `postedSentence` sets apart by an empty line only, so a reason that opens with the restatement's list marker is drawn as one more item of its list (#167, R3-5, deferred; README Known limits names it)

---

## testing/tests (applied bullets)

Line 17 (in part; Tasks 6 and 7's statement checks):

- The statements of the endings and the done rule that a person or an agent meets are pinned by key phrase in the loop test (#95): the README's opening and its Known limits entries, both plugin descriptions, the skill's description, the mission, the reviewer file's opening, the workflow's `meta.description` and the facts-only sentence of every review prompt. #79 left three of them on the old rule until a fifth round, and #93 left `meta.description` stale until #95. A plan that rewords or removes a docs sentence names every statement check that pins it [...]

Line 30 (in part, its opening; a case and its neighbour, each clause seen red under a mutation):

- A change that touches a tested surface adds a case in the same commit: a guard row, a loop check, a prefs case, a gate case or a setup case, and a row beside it for the neighbouring decision that must not change; a rule a spec states as a list of accepted and refused forms gets a case per form, each turning on one clause of the code and seen red under a mutation of that clause [...]

Line 36 (in part, its opening; red before green):

- A bug fix lands red before green: the case that reproduces it is added first and seen to fail, then the fix. For the guard, the new rows alone go through `tests/guard-test.sh <file>` for the red run, which takes seconds, and the whole table for the green one (#54); a pin whose outcome already held before the change cannot be red before the build: it is written with the others, the spec says so, and it is seen red under a mutation of the clause it turns on [...]

Line 37 (in part; the sweep, Task 8):

- A claim that prompts stay byte-identical across a change is proven by a sweep as well as by a check: a copy of the harness in the temp directory runs every scenario under the script as it read before the change and as built (`go()` takes the script as an argument), hashes every call's label, prompt and options, and the spec records the counts and explains every scenario that differs [...] and the sweep runs the whole harness once under each script and compares the two records, never both scripts inside one `go()` [...] the harness is loaded with its read of `workflows/redline-loop.js` pointed at a mutated copy in the temp directory, so the checkout is never edited [...]

Line 38 (in part, its opening; counts):

- A count a question or a plan states (how many scenarios pass a resume entry, how many sites raise a check) is read off a run of the harness or a search of the source before it is stated, never estimated [...]

Line 59 (whole; R4-4):

- A row that says a reader takes nothing it should not is run beside an input the reader does return, under the same arguments, or the row proves nothing: Table H's `human-review` row ran with the selector `latest`, which leaves out a review by the `gh` user, who was the author of every review in the fixture, so the reader printed nothing for any summary and the row read as holding, until it was run with `@author` and returned a review that is not Redline's beside them (#152)

---

## process/docs-gate (applied bullets)

Line 5 (whole; the Docs entries):

- Gate step 10 in `.claude/commands/agent-os/shape-spec.md`: for each file added or altered under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/`, and for each new config key, subcommand, allow rule or exit code, the plan names the README section, or the `docs/` file and section (and template, if any), and either the commit that updated it or "no reader-facing change" with the reason

Line 16 (whole):

- A change to `docs/` is reader-facing by nature and needs no Docs entry of its own. `docs/scripts.md` quotes every script's header verbatim, so a change under `scripts/` that touches a header names `docs/scripts.md` in its entry and updates it in the same commit (#14)

Line 17 (in part, its opening; the costs the renders record go into Known limits):

- A cost a spec's renderer Evidence records (a link that breaks, an entity that shows) is named in README Known limits in the same PR, each Evidence row read against the costs list before the docs are written [...]

Line 18 (in part, its opening; decision 5 turns an expected sentence into a measured one):

- A behaviour a spec records as unmeasured is stated as expected, never as fact, everywhere a reader meets it (the README, `docs/`, a line the skill says), and README Known limits lists every case of it [...]

Line 20 (in part, its opening; R4-3, and what main posted):

- A sentence the docs keep about what a reader was shown before a change is read off the base's code, through every branch of its condition, never off a summary of it [...]

Line 25 (in part, its opening; the sweep for sentences that name a footnote):

- A sweep for the sentences that state one behaviour searches for the words such a sentence uses (`updates only`, `re-derived`, `keeps the mode`, `one way`), never only for the words of the sentence a fix corrected, and searches the code's and the tests' comments as well as the docs, each file read with its lines joined so a wrapped sentence is matched whole [...]

---

## process/release (applied bullet)

Line 5 (in part; the version stays 0.6.1):

- Every PR bumps `version` in `.claude-plugin/plugin.json`, and the marketplace entry in `.claude-plugin/marketplace.json` and `REDLINE_VERSION` at the top of `workflows/redline-loop.js` carry the same string [...]

---

## process/standards-retrospective (applied bullets)

- Gate step 12 in `.claude/commands/agent-os/shape-spec.md`: list every Decision in `shape.md`, every deviation in `plan.md`'s As built, and every check that went red and was fixed by learning something; classify each as already in a standard, missing, or contradicting one

- Approved edits land in their own commit, separate from the spec's code. Code that enforces a new rule (a guard-cases row, a loop-test check) follows in its own commit with the case proving a violation fails

- A round a person finishes by hand, outside the run (a pending decision applied, a deferred full fix made), still owes its record in the same PR: [...]

- A clause appended to a standards line is read back in the whole line: it closes what it opens and replaces the citation it supersedes. Two round fixes of #112 appended to `testing/tests.md` and left an unclosed parenthesis and a doubled citation for the next round to find (#112, R4-2, R4-3)

- A standards sentence that states what the code does (the replay standard's resume clause) changes in the commit of the code it describes, as a doc does, so the standard is never behind the code between two commits of one spec; what the spec taught lands in the retrospective's own commit, as above (#117, decision 6); the sentences are found before a task's commit by searching `agent-os/standards/` for the names the task changes (an outcome kind, a list, what a decision carries), as the docs are searched: [...]

- A line a spec adds to a standard, an agent file or the docs states no count of rows, cases, scenarios or checks, in digits or in words: it says what is counted, and the count stays in the spec's As built, so the next added case moves no prose (#88's gate; #140; #145, decision 12)

---

## process/internal-notes (applied bullets)

- Step notes, spike notes, API notes and the design document live in the private sibling repository `redline-internal` (`DESIGN.md`, `docs/`). A spec here may cite one by file name; it never copies the text in

- `agent-os/specs/` holds the specs of changes to this repository, including the rounds Redline runs on itself. They are public and carry no attribution and no private detail (no token, no cost figure, no person's name beyond a GitHub login where a decision names its owner)

---

## prompts/attribution (applied bullets)

- `Redline round N` review titles, the `redline:` commit prefix, the `Redline handoff` comment and `decided by: redline` are a tool's name and are allowed everywhere

- No `Co-Authored-By`, no "Generated with", no model or vendor name in a commit message, PR body, review, reply, issue, spec file or standard. The guard refuses a commit message that carries one (`ATTRIBUTION` in `scripts/redline-guard.sh`), after stripping path spellings such as `.claude/` and `CLAUDE.md`
