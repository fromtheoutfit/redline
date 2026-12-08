# Standards for PR #167 Review Round 1

Shaped by Redline in unattended mode. The following standards apply to this work. Each is copied as it reads at `99b99af`, before this round's retrospective. For a long file, the bullets the round applies are copied, a long bullet in part, as earlier review rounds did; `[...]` marks what is left out.

---

## workflow/agents (applied bullets)

Line 9 (in part, its opening; every disposition, R1-2's decline and R1-4's ask):

- The shaper decides, and a person is asked in named cases only (#93): the verifier states what is true and the shaper sorts every finding into `fix`, `decline` (with the reason a teammate reads), `defer` or `ask`. Since #95 these are four endings, and `defer` is its own: an item of any kind that is worth doing and not in this pull request, with a mitigation only when a cheap one exists inside it, and always with a drafted issue (a title, what was found, why it is not fixed here, the fix proposed) that the run files; `decline` is for what is not worth doing (the claim is wrong, the conditions will not occur, the spec chose otherwise, or it could not be confirmed) and never points at follow-up work, so the proportionality rule and a refactor that fails a small-refactor test end in `defer`. It returns an `ask`, with a story, options and a recommendation, in five cases (the options differ in what the product does or a user sees; the fix changes an assumption, the approach or the architecture the spec agreed; it reaches outside the pull request; two options are defensible with no clear pick; the finding is still unconfirmed after the shaper's second look and serious if true), beside a repository ask rule and a finding on one of Redline's own files. Everything else it decides, a decline included, as `decided by: redline` with its reason. The rule is cases, never a confidence figure, [...]

Line 10 (in part; R1-2's sweep, recorded at the plan approver's adjustment 1):

- A finding of a class an earlier round of the same pull request already fixed is fixed as the class, not as one more instance [...]: name the promise each earlier fix patched, list every member of the class from its source [...], set each against the code and record the table in `shape.md` [...]; and a class of the kind "the same thing is read two ways" is settled against the component that has the last word on it [...], with a column for that component in the table, each cell measured by running the code, never traced [...]; and since #75 the rule is a step with fields: every fix the shaper sorts states `cause` (where the cause lives, and `one-place`, `sweep` with what the sweep covered, or `instance`) [...]; that the cause is where the shaper says, and that a sweep was measured by running and is complete, stay the plan approver's judgement [...]

Line 17 (in part, its opening; R1-3):

- A decision that changes a rule a prompt states is applied everywhere the prompt and the role's agent file state the old rule, found by searching both for the rule's own words (`never re-raise`, the example values), not only in the sentence the finding quoted, and every other wording of the same rule (`not raised again`, `raises it again`) [...]; and a comment in the workflow that restates the rule is changed with it [...]

Line 50 (whole; R1-4):

- A layout the workflow writes around a free text holds by what the writer always writes, never by a test of the text: the `<!-- -->` line under a drafted issue's found is on every draft, every summary is quoted, and after the workflow's words every text of several lines starts a paragraph of its own, whatever its lines hold. A form that tests the text is taken only when the form without the test fails a row the tested form holds, measured before the plan on the same places, the readers of this release and of each older one, and the sweep. And a free text that sits in a range a reader takes lines from is quoted, every line behind `> `: moving the reader's start does not hold, since the text can carry the very heading the reader would start at, inside a fenced block or outside it (#145, #152: decisions 13 to 15, Table H)

Line 52 (in part, its opening and its last sentence; R1-4):

- A construct found live is settled by its class, not by its instance: every member is measured in a table in the spec, each live one is closed the same way, and what the table cannot measure is named (#88: a code span between dollar signs led to Table D, a path holding a backtick to Table E). [...] A text laid beside the workflow's words is measured where it opens as well as where it ends, in every place it is laid: what the block it ends in does to the workflow's line after it, and what the workflow's words before it on its line do to the block it opens with, a line of `===` or `---` under those words included. #88 measured the ends; after the workflow's words a list, a heading, a quote or a table that opened a text showed its marks as text, and an underline made a heading of the workflow's own words, until the opening rows were run (#145, Table F)

---

## process/docs-gate (applied bullets)

Line 5 (whole; every task's Docs entry):

- Gate step 10 in `.claude/commands/agent-os/shape-spec.md`: for each file added or altered under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/`, and for each new config key, subcommand, allow rule or exit code, the plan names the README section, or the `docs/` file and section (and template, if any), and either the commit that updated it or "no reader-facing change" with the reason

Line 10 (whole):

- In a Redline run the shaper writes them from the unattended section's point 7, so the round's commits carry the README or `docs/` edit; the plan approver bounces a plan missing one; the reviewer reports a change with no entry as a nit with the fix "update section X of the README" or of `docs/<file>`

Line 16 (whole; R1-4's option 1 edits `docs/running.md`, and Task 5 changes the `redline-gh.sh` header that `docs/scripts.md` quotes):

- A change to `docs/` is reader-facing by nature and needs no Docs entry of its own. `docs/scripts.md` quotes every script's header verbatim, so a change under `scripts/` that touches a header names `docs/scripts.md` in its entry and updates it in the same commit (#14)

Line 25 (whole; R1-2's and R1-3's sweeps):

- A sweep for the sentences that state one behaviour searches for the words such a sentence uses (`updates only`, `re-derived`, `keeps the mode`, `one way`), never only for the words of the sentence a fix corrected, and searches the code's and the tests' comments as well as the docs, each file read with its lines joined so a wrapped sentence is matched whole: R1-8 searched for the words of the `config` header it corrected and left the setup skill, `docs/setup.md`, `docs/contract.md` and `docs/upgrading.md` saying a rerun keeps the mode or updates only the stall window, and the first sweep for #163, R2-3 left `cmd_config`'s opening comment and two comments in `tests/setup-test.sh` saying `--checker` is the one way a rerun changes it

---

## testing/tests (applied bullets)

Line 30 (in part, its opening; R1-4's option 1 and R1-2's reader change):

- A change that touches a tested surface adds a case in the same commit: a guard row, a loop check, a prefs case, a gate case or a setup case, and a row beside it for the neighbouring decision that must not change [...]

Line 36 (in part, its opening; R1-4's option 1 and R1-2's reader change):

- A bug fix lands red before green: the case that reproduces it is added first and seen to fail, then the fix. [...]

---

## process/release (applied bullet)

Line 5 (in part, its opening; the version stays 0.6.1):

- Every PR bumps `version` in `.claude-plugin/plugin.json`, and the marketplace entry in `.claude-plugin/marketplace.json` and `REDLINE_VERSION` at the top of `workflows/redline-loop.js` carry the same string [...]

---

## prompts/attribution (applied bullets)

- `Redline round N` review titles, the `redline:` commit prefix, the `Redline handoff` comment and `decided by: redline` are a tool's name and are allowed everywhere
- No `Co-Authored-By`, no "Generated with", no model or vendor name in a commit message, PR body, review, reply, issue, spec file or standard. The guard refuses a commit message that carries one (`ATTRIBUTION` in `scripts/redline-guard.sh`), after stripping path spellings such as `.claude/` and `CLAUDE.md`
