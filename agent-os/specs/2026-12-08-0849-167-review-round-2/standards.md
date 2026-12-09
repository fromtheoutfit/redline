# Standards for PR #167 Review Round 2

Shaped by Redline in unattended mode. The following standards apply to this work. Each is copied as it reads at `33b8652`, before this round's retrospective. For a long file, only the bullets the round applies are copied, and a long bullet only in part, as earlier review rounds did. `[...]` marks what is left out.

---

## workflow/agents (applied bullets)

Line 9 (in part, its opening; R2-1's disposition):

- The shaper decides, and a person is asked in named cases only (#93): the verifier states what is true and the shaper sorts every finding into `fix`, `decline` (with the reason a teammate reads), `defer` or `ask`. [...] It returns an `ask`, with a story, options and a recommendation, in five cases (the options differ in what the product does or a user sees; the fix changes an assumption, the approach or the architecture the spec agreed; it reaches outside the pull request; two options are defensible with no clear pick; the finding is still unconfirmed after the shaper's second look and serious if true), beside a repository ask rule and a finding on one of Redline's own files. Everything else it decides, a decline included, as `decided by: redline` with its reason. [...]

Line 52 (in part, its opening; R2-1's cause):

- A construct found live is settled by its class, not by its instance: every member is measured in a table in the spec, each live one is closed the same way, and what the table cannot measure is named (#88: a code span between dollar signs led to Table D, a path holding a backtick to Table E). [...]

---

## testing/tests (applied bullets)

Line 30 (in part, its opening; Task 2's cases and their neighbour):

- A change that touches a tested surface adds a case in the same commit: a guard row, a loop check, a prefs case, a gate case or a setup case, and a row beside it for the neighbouring decision that must not change [...]

Line 36 (in part, its opening; Task 2's red run):

- A bug fix lands red before green: the case that reproduces it is added first and seen to fail, then the fix. [...]

Line 38 (in part, its opening; the plan's counts):

- A count a question or a plan states (how many scenarios pass a resume entry, how many sites raise a check) is read off a run of the harness or a search of the source before it is stated, never estimated [...]

---

## process/docs-gate (applied bullets)

Line 5 (whole; Task 2's Docs entry):

- Gate step 10 in `.claude/commands/agent-os/shape-spec.md`: for each file added or altered under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/`, and for each new config key, subcommand, allow rule or exit code, the plan names the README section, or the `docs/` file and section (and template, if any), and either the commit that updated it or "no reader-facing change" with the reason

Line 10 (whole):

- In a Redline run the shaper writes them from the unattended section's point 7, so the round's commits carry the README or `docs/` edit; the plan approver bounces a plan missing one; the reviewer reports a change with no entry as a nit with the fix "update section X of the README" or of `docs/<file>`

Line 18 (in part, its opening; the new `docs/running.md` sentence states the rendering as expected, and Task 2's Change 6 lists it under README Known limits):

- A behaviour a spec records as unmeasured is stated as expected, never as fact, everywhere a reader meets it (the README, `docs/`, a line the skill says), and README Known limits lists every case of it [...]

Line 25 (in part, its opening; the comment at line 1787 and `docs/running.md` change with the code):

- A sweep for the sentences that state one behaviour searches for the words such a sentence uses (`updates only`, `re-derived`, `keeps the mode`, `one way`), never only for the words of the sentence a fix corrected, and searches the code's and the tests' comments as well as the docs, each file read with its lines joined so a wrapped sentence is matched whole [...]

---

## process/release (applied bullet)

Line 5 (in part, its opening; the version stays 0.6.1):

- Every PR bumps `version` in `.claude-plugin/plugin.json`, and the marketplace entry in `.claude-plugin/marketplace.json` and `REDLINE_VERSION` at the top of `workflows/redline-loop.js` carry the same string [...]

---

## prompts/attribution (applied bullets)

- `Redline round N` review titles, the `redline:` commit prefix, the `Redline handoff` comment and `decided by: redline` are a tool's name and are allowed everywhere
- No `Co-Authored-By`, no "Generated with", no model or vendor name in a commit message, PR body, review, reply, issue, spec file or standard. The guard refuses a commit message that carries one (`ATTRIBUTION` in `scripts/redline-guard.sh`), after stripping path spellings such as `.claude/` and `CLAUDE.md`
