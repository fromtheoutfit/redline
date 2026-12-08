# Standards for PR #167 Review Round 3

Shaped by Redline in unattended mode. The following standards apply to this work. Each is copied as it reads at `521e91c`, before this round's retrospective. For a long file, only the bullets the round applies are copied, and a long bullet only in part, as earlier review rounds did. `[...]` marks what is left out.

---

## workflow/agents (applied bullets)

Line 9 (in part, its opening; every disposition):

- The shaper decides, and a person is asked in named cases only (#93): the verifier states what is true and the shaper sorts every finding into `fix`, `decline` (with the reason a teammate reads), `defer` or `ask`. [...]

Line 50 (in part, its opening; R3-5's deferral and the proposed retrospective line):

- A layout the workflow writes around a free text holds by what the writer always writes, never by a test of the text: the `<!-- -->` line under a drafted issue's found is on every draft, every summary is quoted, and after the workflow's words every text of several lines starts a paragraph of its own, whatever its lines hold [...]

Line 52 (in part, its opening; R3-1's and R3-3's sweeps):

- A construct found live is settled by its class, not by its instance: every member is measured in a table in the spec, each live one is closed the same way, and what the table cannot measure is named (#88: a code span between dollar signs led to Table D, a path holding a backtick to Table E). [...]

---

## testing/tests (applied bullets)

Line 17 (in part, its opening and its last sentence; Tasks 2, 3 and 5's statement checks, and Task 2's change to the check at line 5313):

- The statements of the endings and the done rule that a person or an agent meets are pinned by key phrase in the loop test (#95): the README's opening and its Known limits entries, both plugin descriptions, the skill's description, the mission, the reviewer file's opening, the workflow's `meta.description` and the facts-only sentence of every review prompt. [...] A plan that rewords or removes a docs sentence names every statement check that pins it, found by searching the loop test for the sentence's key phrases and for each list of Known limits entries a check expects [...]

Line 30 (in part, its opening; Task 2's neighbour check):

- A change that touches a tested surface adds a case in the same commit: a guard row, a loop check, a prefs case, a gate case or a setup case, and a row beside it for the neighbouring decision that must not change [...]

Line 36 (in part, its opening; the red runs, and Task 3's pin that held before the change):

- A bug fix lands red before green: the case that reproduces it is added first and seen to fail, then the fix. [...] a pin whose outcome already held before the change cannot be red before the build: it is written with the others, the spec says so [...]

Line 38 (in part, its opening; the plan's counts):

- A count a question or a plan states (how many scenarios pass a resume entry, how many sites raise a check) is read off a run of the harness or a search of the source before it is stated, never estimated [...]

---

## process/docs-gate (applied bullets)

Line 5 (whole; the Docs entries):

- Gate step 10 in `.claude/commands/agent-os/shape-spec.md`: for each file added or altered under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/`, and for each new config key, subcommand, allow rule or exit code, the plan names the README section, or the `docs/` file and section (and template, if any), and either the commit that updated it or "no reader-facing change" with the reason

Line 10 (whole):

- In a Redline run the shaper writes them from the unattended section's point 7, so the round's commits carry the README or `docs/` edit; the plan approver bounces a plan missing one; the reviewer reports a change with no entry as a nit with the fix "update section X of the README" or of `docs/<file>`

Line 16 (whole; Task 2's Change 5):

- A change to `docs/` is reader-facing by nature and needs no Docs entry of its own. `docs/scripts.md` quotes every script's header verbatim, so a change under `scripts/` that touches a header names `docs/scripts.md` in its entry and updates it in the same commit (#14)

Line 17 (in part; R3-3):

- A cost a spec's renderer Evidence records (a link that breaks, an entity that shows) is named in README Known limits in the same PR [...] and against every build default and decision that says what the rule does with a kind of input, each for every form the rule treats apart [...]

Line 18 (in part, its opening; Task 5's Known limits line, stated as expected):

- A behaviour a spec records as unmeasured is stated as expected, never as fact, everywhere a reader meets it (the README, `docs/`, a line the skill says), and README Known limits lists every case of it [...]

Line 20 (in part, its opening; R3-1, in the retrospective):

- A sentence the docs keep about what a reader was shown before a change is read off the base's code, through every branch of its condition, never off a summary of it [...]

Line 23 (in part, its opening; R3-1's four copies):

- A list a reader meets in more than one place (the whole lines that tell a post with no marker: README Known limits, `docs/running.md` and `scripts/bash-conventions.md`) is checked item by item against the code that decides it whenever any copy is written, not only when the code changes [...]

Line 25 (in part, its opening; the sweeps of R3-1 and R3-3):

- A sweep for the sentences that state one behaviour searches for the words such a sentence uses (`updates only`, `re-derived`, `keeps the mode`, `one way`), never only for the words of the sentence a fix corrected, and searches the code's and the tests' comments as well as the docs, each file read with its lines joined so a wrapped sentence is matched whole [...]

---

## process/release (applied bullet)

Line 5 (in part, its opening; the version stays 0.6.1):

- Every PR bumps `version` in `.claude-plugin/plugin.json`, and the marketplace entry in `.claude-plugin/marketplace.json` and `REDLINE_VERSION` at the top of `workflows/redline-loop.js` carry the same string [...]

---

## prompts/attribution (applied bullets)

- `Redline round N` review titles, the `redline:` commit prefix, the `Redline handoff` comment and `decided by: redline` are a tool's name and are allowed everywhere
- No `Co-Authored-By`, no "Generated with", no model or vendor name in a commit message, PR body, review, reply, issue, spec file or standard. The guard refuses a commit message that carries one (`ATTRIBUTION` in `scripts/redline-guard.sh`), after stripping path spellings such as `.claude/` and `CLAUDE.md`
