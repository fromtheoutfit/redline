# Standards for PR #168 Review Round 2

Shaped by Redline in unattended mode. The following standards apply to this work. Each is copied as it reads at `66ef0fd`, before this round's retrospective. For a long file, the bullets the round applies are copied, a long bullet in part, as earlier review rounds did; `[...]` marks what is left out.

---

## scripts/bash-conventions (applied bullets)

Line 10 (in part, its opening; R2-1, R2-2):

- The header comment is the documentation, in this order: what the script is, usage, environment variables, the output contract, the exit codes. `docs/scripts.md` quotes it verbatim and `docs/contract.md` carries the output contract, so a header change updates `docs/scripts.md` in the same commit (#14). [...]

Line 31 (in part; R2-2 and R2-5, and the line edit 1 would extend):

- A list of paths read from git (`diff --name-only`, `ls-files`) is read with `-z` and a NUL-delimited read (`while IFS= read -r -d '' p`): without it git C-quotes a name holding a byte above 0x7f, a double quote, a backslash or a control character, and `core.quotePath=false` lifts only the first, [...]; `git status` is read as `--porcelain=v1 -z`, an entry its two status letters, a space and the path, with a rename's or a copy's source following as a field of its own unless git is asked with `--no-renames`, since without `-z` it also quotes a name holding a space and a `sed` on ` -> ` cuts a name that holds it; [...] `--no-renames` on `git diff` and on `git status`, which then prints a rename as a deletion and an addition and follows no entry with a source field, so the read keeps no condition for one. [...] (#163, R1-3, R1-4)

---

## scripts/guard (applied bullets)

Line 3 (whole):

`scripts/redline-guard.sh` is a default-deny allowlist per role, and every change to it is proven by a row in `tests/guard-cases.tsv`.

Line 7 (whole; R2-5):

- Write targets are checked, not only command names: redirections, `tee`, `sed -i`, `mv`, `cp`, `rm`, `mkdir`, `touch`, `git add` paths, `find -exec` and process substitutions all go through `writable()`

Line 14 (whole; R2-3, R2-5: no guard change is made, and the rows Task 6 adds pin decisions the guard already makes):

- Every change to the guard adds or changes a row in `tests/guard-cases.tsv` in the same commit, with the `agent_type` Claude Code sends, beside a row for the neighbouring decision that must not change (`allow Write REPO/scripts/redline-guard.sh` in an ordinary repository, next to the self-hosted `deny`)

Line 15 (whole; R2-5, and the line edit 2 would extend):

- An agent's prompt tells it the shape of a command the guard accepts: no `$`, no backticks, no process substitution, one command per call, redirection only into the temp directory. When a prompt and the table disagree, the table wins and the prompt is fixed

---

## testing/tests (applied bullets)

Line 6 (in part, its opening; Tasks 4 to 6):

- `node tests/loop-test.mjs`: `workflows/redline-loop.js` under scripted `agent()` and `parallel()`; it asserts which agents ran, in what order, with what prompt text, and what the script returned. No model, no GitHub, no repository. [...]

Line 11 (in part; Task 6 builds its accented name with `String.fromCharCode(0xe9)`, so the test source holds neither the character nor a typed escape, which the tool that writes the file decodes):

- An invisible or non-ASCII character a test or a fixture needs is written as its escape [...], never as the character itself. [...] A tool call that is given [the escape] writes the character, which no reader of the file can see, so check a new file with `grep` for the bytes before trusting a red run (#87, the gh harness's first red run).

Line 14 (in part, its opening; Task 6's checks read an absent prompt as `''`):

- A check fails, it does not throw, when the run it reads took another path: a prompt or a body that may be absent is read as `''`, so a red run reports its count. A `TypeError` in one check hides every check after it (#93). [...]

Line 22 (in part, its opening; Task 3):

- `tests/gh-test.sh` over `tests/gh-fixtures/`: the read subcommands of `scripts/redline-gh.sh` that a large pull request exercises [...]

Line 36 (in part; Tasks 3 and 6):

- A bug fix lands red before green: the case that reproduces it is added first and seen to fail, then the fix. [...] a pin whose outcome already held before the change cannot be red before the build: it is written with the others, the spec says so, and it is seen red under a mutation of the clause it turns on (#99, a real 'Mitigate' answer, which the old inference already filed); and a red count a spec records is the harness's own summary line, read off the run [...]

---

## workflow/agents (applied bullets)

Line 10 (in part, its opening; R2-4):

- A finding of a class an earlier round of the same pull request already fixed is fixed as the class, not as one more instance (the reviewer's 'the same class as R1-4, R2-2 and R3-1' is the signal): name the promise each earlier fix patched, list every member of the class from its source [...], set each against the code and record the table in `shape.md` [...]

Line 59 (in part, its opening; R2-2, R2-5):

- A fact the workflow acts on is read by a script, never stated by an agent from its own reading of what a command printed: the agent runs the line it is given and returns the object printed. A read's answer names what it was asked (the folder, the paths) and states each fact as a required value with no empty form, so an answer that was never filled in is told from one that says nothing is there. [...]

---

## process/docs-gate (applied bullets)

Line 16 (whole; Tasks 2 and 3):

- A change to `docs/` is reader-facing by nature and needs no Docs entry of its own. `docs/scripts.md` quotes every script's header verbatim, so a change under `scripts/` that touches a header names `docs/scripts.md` in its entry and updates it in the same commit (#14)

Line 25 (in part, its opening; the R2-3 and R2-4 sweeps):

- A sweep for the sentences that state one behaviour searches for the words such a sentence uses (`updates only`, `re-derived`, `keeps the mode`, `one way`), never only for the words of the sentence a fix corrected, and searches the code's and the tests' comments as well as the docs, each file read with its lines joined so a wrapped sentence is matched whole [...]

---

## process/standards-retrospective (applied bullets)

Line 11 (in part, its opening; no task moves a standards sentence: `agent-os/standards/` was searched for `record-status`, the record commit and staging by name):

- A standards sentence that states what the code does (the replay standard's resume clause) changes in the commit of the code it describes, as a doc does, so the standard is never behind the code between two commits of one spec; [...]

Line 14 (in part; the docblocks Task 5 rewrites keep no count):

- A line a spec adds to a standard, an agent file or the docs states no count of rows, cases, scenarios or checks, in digits or in words: [...]; and a code comment that lists where a rule is applied keeps no count either and names the list a test keeps in step [...] (#168, R1-7)

---

## process/release (applied bullet)

Line 5 (in part, its opening; the version stays `0.6.2`):

- Every PR bumps `version` in `.claude-plugin/plugin.json`, and the marketplace entry in `.claude-plugin/marketplace.json` and `REDLINE_VERSION` at the top of `workflows/redline-loop.js` carry the same string: minor when the change alters what a setup rerun writes [...]

---

## prompts/attribution (whole)

Redline labels its own work as Redline and never as a model or a vendor.

- `Redline round N` review titles, the `redline:` commit prefix, the `Redline handoff` comment and `decided by: redline` are a tool's name and are allowed everywhere
- No `Co-Authored-By`, no "Generated with", no model or vendor name in a commit message, PR body, review, reply, issue, spec file or standard. The guard refuses a commit message that carries one (`ATTRIBUTION` in `scripts/redline-guard.sh`), after stripping path spellings such as `.claude/` and `CLAUDE.md`
- A repository's CLAUDE.md gets the paragraph from `templates/claude-md-git-sentence.md`, so a model reading its no-attribution rule does not take Redline's label for attribution
- This repository's own commits, issues and specs follow the same rule; the plugin manifest names its author, who is a person
- An agent prompt never says which model is running; a role is named by what it does (reviewer, shaper, checker)
