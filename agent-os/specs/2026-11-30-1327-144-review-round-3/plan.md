# PR #144 review round 3: what the docs say of a one-line fence, a writer's quoted fence, code after a heading and a resolved why, and a teammate's text that opens with Redline's words

Spec folder: `agent-os/specs/2026-11-30-1327-144-review-round-3/`

Shaped by Redline in unattended mode, for review round 3 of PR #144 (issues #88 and #101), from the round's five findings (`redline/round-3-review.json`, `redline/round-3-findings.json`).

## Dispositions

- **`fix`**, one task each, in id order:
  - R3-1 (Task 2), README and pins;
  - R3-3 (Task 4), docs and pins;
  - R3-4 (Task 5), docs and pins;
  - R3-5 (Task 6), docs and a pin.
- **`defer`**, with a mitigation: R3-2 (Task 3), a Known limits item, a sentence in `docs/running.md` and a pin. Its drafted issue is in `shape.md`, "Deferred".
- No `decline`, no `ask`.

Every change this round is to `README.md`, `docs/running.md` and `tests/loop-test.mjs`. The code stays as the pull request's spec chose it (`shape.md`, Unattended answers 6 to 9).

## Conventions

- **Commits** follow "Git rules for Redline agents" in `README.md`:
  - the `redline:` prefix;
  - one commit per finding;
  - files staged by name;
  - the spec folder in its own first commit, and the As built notes in the last.
- Every finding commit opens `redline: <id>` and ends `(#88)`. No commit subject holds a bare `@word`.
- **Line numbers** are at `8db301f`, the head of the branch. Each task also names its anchor by text, since earlier tasks move later lines. Each task's anchors are as the tasks before it leave them.
- **Text in this plan that holds a backtick** is given in a fenced block, so what is quoted is exactly what is meant. A fenced block that holds a run of three backticks is fenced with four.
- **New text this plan drafts** (a doc sentence, a test case, a comment) is written as given, word for word.

## What this plan does not touch

- `hooks/hooks.json`, `scripts/redline-guard.sh`, `tests/guard-cases.tsv`.
- Anything under `scripts/`, `templates/`, `agents/` or `skills/`.
- `workflows/redline-loop.js`, in any commit. The mutations below edit it in place and put it back (Running the plan).
- `.claude/commands/`, `.claude/redline/checks.json`, `.claude/redline/checks.sh`, the gate's backticked text, `scripts/checks-template.sh`.
- `docs/scripts.md`, `docs/upgrading.md`, `tests/gh-test.sh` and `tests/gh-fixtures/`.
- The version. It stays `0.5.2`: the pull request bumped it once, and a review round adds no bump.
- The pull request's own spec folder (`agent-os/specs/2026-11-30-0735-88-multi-line-posted-text-newline-rule/`) and the folders of rounds 1 and 2. This round records itself here.

## The plugin's own files

This round commits no change to a file under `scripts/`, `workflows/`, `agents/`, `skills/`, `templates/`, `hooks/` or `.claude-plugin/`.

## Task order matters in three files

- `README.md`, Known limits, the item "Free text is posted escaped, and that has costs":
  - Task 2: the sentence on a writer's quoted fence, in the sub-bullet at 123;
  - Task 3: a new sub-bullet after "The lookup that keeps an issue from being opened twice" (135), under "What the rule does not reach";
  - Task 4: a new sub-bullet after "a formula is shown as code" (124);
  - Task 5: the sentence on four spaces after a closing fence line, as Task 2 leaves it, in the sub-bullet at 123.
- `docs/running.md`, "How the review is posted":
  - Task 3: a new paragraph after "The GitHub agent's own check for a reply it has already posted" (290);
  - Task 4: the sentence "A text of one line is posted as a one-line field is." (267);
  - Task 5: the bullet "An indented block" (269);
  - Task 6: the block rule's second bullet (263).
- `tests/loop-test.mjs`:
  - the block table `blocks`, after its last entry, `'a fence whose info string only begins with math is as written'` (2771): Task 2's entries, then Task 4's, then Task 5's;
  - the table `fixes`, after its last entry, `'a first line that reads as a list marker still counts as one'` (2787): Task 4's entry;
  - the statements block, after the check `statements: the docs say what is read of a title or a summary posted before 0.5.2 that holds a line break` (5133): Task 2's check, then Tasks 3, 4, 5 and 6's, each after the one before.

Entries are added at the end of each table, so no existing case's id moves. Every check over a table counts it by its length.

## Running the plan

- **Snapshot for the gate:** `/Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-11-30-1327-144-review-round-3/redline/snapshot.json`.
- Run every command below from the repository root. Each is a plain pipeline. The harnesses run only through `.claude/redline/checks.sh`.

**Red before green.** Each task adds its cases first and sees its statements check fail on a gate run, then makes the change and sees it pass.
- The red run is `.claude/redline/checks.sh /Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-11-30-1327-144-review-round-3/redline/snapshot.json`, which prints the failing case names. The count recorded is the harness's own summary line, read off the run.
- A task's green run may be the next task's red run, with the task committed before it. As built says so.
- The block cases Tasks 2, 4 and 5 add hold before the change, since no code changes this round. Each is written with the others, As built says so, and each is seen red under a mutation of the clause it turns on (`testing/tests.md` line 36). Each of those tasks names its mutation and the cases it must turn red.

**Mutations.** A mutation is made in place in `workflows/redline-loop.js`, as a Redline round makes one (`testing/tests.md` line 37):
- change the line;
- run the gate;
- put the line back;
- `git diff --stat workflows/redline-loop.js` prints nothing. The round commits no change to that file, so nothing else may show.

The mutations of Tasks 2, 4 and 5 touch three different lines. On the code as it stands, each reaches only its own task's new cases among the new ones:
- Task 2's changes `inert`. No new case of Tasks 4 or 5 sends a backtick or a tilde through `inert` unless Task 4's own mutation does.
- Task 4's changes what a text of one line becomes. Every new case of Tasks 2 and 5 has several lines.
- Task 5's changes how a prose line of four spaces is posted. No new case of Tasks 2 or 4 has one.

So they may be made together in one gate run after Task 6's commit, then put back together. As built then lists, for each mutation, the new cases it was meant to turn red and that run's failing names. If they are run apart, each is put back before the next.

**Existing checks.** No existing check's expectation changes this round. Any existing check that goes red outside a mutation run is a fault in the task.

**Escapes.** No case holds an invisible or non-ASCII character. `X`, `E` and `WJ` are the block table's own (`tests/loop-test.mjs` 2720-2721 and 42).

**shellcheck.** No `.sh` file changes this round.

---

## Task 1: Save spec documentation

Commit the spec folder as it stands (`plan.md`, `shape.md`, `standards.md`, `references.md`; never anything under `redline/`) on its own: `redline: save review round 3 spec for PR #144 (#88)`.

## Task 2: R3-1 — say a tilde fence in a writer's blockquote is expected to show as code, and pin both fence characters

**Files:** `README.md`, `tests/loop-test.mjs`

### 1. Red

**In `tests/loop-test.mjs`**, append to `blocks` after the entry `'a fence whose info string only begins with math is as written'` (2771):

````js
      // A fence inside a blockquote the writer wrote, or on a list item's marker line, is prose to
      // the scan (#144, R3-1): a backtick run there is written as references, a tilde run is left as
      // written, and the lines are escaped.
      ['a tilde fence inside a blockquote the writer wrote is prose: its run is left as written and its lines escaped (#144, R3-1)', 'p\n> ~~~\n> ' + X + '\n> ~~~\nq', 'p\n> ~~~\n> ' + E + '\n> ~~~\nq'],
      ['a backtick fence inside a blockquote the writer wrote is prose: its runs are written as references, so it shows as lines of text (#144, R3-1)', 'p\n> ```\n> ' + X + '\n> ```\nq', 'p\n> &#96;&#96;&#96;\n> ' + E + '\n> &#96;&#96;&#96;\nq'],
      ['a tilde fence on a list item\'s marker line is prose: its run is left as written and the line after it escaped (#144, R3-1)', 'Steps:\n- ~~~\n  ' + X, 'Steps:\n- ~~~\n  ' + E],
````

These are cases (b), (c) and (d), each checked as `posted block: <its name>` by the existing loop over `blocks`.

**In the statements block**, after the check at 5133, using `readme` (5118):

```js
  // A fence inside a blockquote the writer wrote (#144, R3-1): the scan reads it as prose, so a
  // backtick fence shows as lines of text, and a tilde fence, whose run the rule leaves as written,
  // is expected to show as code with its entities; traced, not rendered.
  check('statements: the README says a backtick fence in a writer\'s blockquote shows as lines of text and a tilde fence is expected to show as code', readme.includes('a backtick fence there is shown as lines of text, and a tilde fence, there or on a list item\'s marker line, is expected to show as code with those entities') && !readme.includes('A fence inside a blockquote the writer wrote is shown as lines of text'), 'README.md, Known limits')
```

This is case (a).

**Expected red:** (a). (b), (c) and (d) hold before the change: the code does not change.

**Mutation for (b), (c) and (d).** In `inert` (1633), the line reads:

```js
  const made = escaped(text).replace(/`/g, '&#96;')
```

Make it:

```js
  const made = escaped(text).replace(/~/g, '&#126;')
```

That writes a tilde run as references and leaves a backtick as written. (b) and (d) must go red, from the tilde, and (c) from the backtick. Other existing cases that pass a backtick through `inert` go red as well, and are listed by name. Put the line back; `git diff --stat workflows/redline-loop.js` prints nothing.

### 2. The change

**`README.md`**, Known limits, the sub-bullet that opens "a text of several lines with a fence the scan cannot place" (123). Replace:

```text
A fence inside a blockquote the writer wrote is shown as lines of text, and lines of four spaces directly after a closing fence line are shown as code with those entities;
```

with:

```text
A fence inside a blockquote the writer wrote is read as prose: a backtick fence there is shown as lines of text, and a tilde fence, there or on a list item's marker line, is expected to show as code with those entities, since the rule writes a backtick run as references and leaves a tilde run as written (traced from CommonMark, where a quote or a list item opens a fence on its line; not rendered; #144, R3-1). Lines of four spaces directly after a closing fence line are shown as code with those entities;
```

The rest of the sub-bullet is unchanged.

### 3. Docs

No file under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/` changes, so there is no Docs entry. The change is to `README.md`.

Commit: `redline: R3-1 say a tilde fence in a writer's blockquote is expected to show as code, and pin both fence characters (#88)`.

## Task 3: R3-2 (deferred) — say in Known limits that a teammate's text that opens with Redline's own words is read as Redline's

The finding is deferred with a drafted issue (`shape.md`, "Deferred"). This task is its mitigation alone: it changes no reader.

**Files:** `README.md`, `docs/running.md`, `tests/loop-test.mjs`

### 1. Red

**In the statements block**, after Task 2's check, using `readme` and `postedDoc` (5118-5119):

```js
  // A teammate's text that opens with Redline's own words (#144, R3-2, deferred): the readers tell
  // a line by its place and not by who posted it, which Known limits and docs/running.md say.
  check('statements: the README and docs/running.md say a teammate\'s text that opens with Redline\'s own words is read as Redline\'s', readme.split('\n').some((line) => line.startsWith('  - **A teammate\'s text that opens with Redline\'s own words** is read as Redline\'s.')) && postedDoc.includes('A reader tells one of the workflow\'s lines by its place, never by who posted the body'), 'README.md, Known limits; docs/running.md, What each reader takes')
```

This is case (a).

**Expected red:** (a).

### 2. The change

**`README.md`**, Known limits, under "What the rule does not reach": insert this sub-bullet on its own line directly after the one that opens `  - **The lookup that keeps an issue from being opened twice**` (135), before the one that opens `  - **Not measured:**`:

```text
  - **A teammate's text that opens with Redline's own words** is read as Redline's. The readers tell Redline's lines by their place, never by who posted them, since Redline posts from the account of whoever runs it, the account the person also writes from by hand. A review whose body opens `Redline round <N>` is taken for Redline's round N: submitted before Redline posts that round, it has the run skip the post as already done; a later launch numbers its first round after N; and a human review pass leaves out its body and every inline comment under it. An inline comment or a reply that opens `Redline round <N>` or `Redline human review <N>` is taken for a Redline reply, so a human review pass leaves it out, with every comment before it in its thread, and a comment that opens `Redline human review <N>` has the next pass numbered after N. Open such a text with other words (#144, R3-2).
```

**`docs/running.md`**, "How the review is posted", "What each reader takes (#88)": after the paragraph that opens `  The GitHub agent's own check for a reply it has already posted` (290), add an empty line and then this paragraph, indented two spaces as that one is:

```text
  A reader tells one of the workflow's lines by its place, never by who posted the body: Redline posts from the account of whoever runs it, which is also the account the person writes from by hand. So a teammate's review, comment or reply that opens with the workflow's own words (`Redline round N`, `Redline human review N`) is read as the workflow's (see Known limits in the README; #144, R3-2).
```

The bullet after it, the one on the `comments[].id` values `post-review` prints, stays as it is.

### 3. Docs

No file under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/` changes, so there is no Docs entry. The change is to `README.md` and `docs/`.

Commit: `redline: R3-2 say in Known limits that a teammate's text opening with Redline's own words is read as Redline's (#88)`.

## Task 4: R3-3 — say a one-line text the block rule reads whole that opens a fence is a fenced block, and pin it with words after its run

**Files:** `docs/running.md`, `README.md`, `tests/loop-test.mjs`

### 1. Red

**In `tests/loop-test.mjs`**, append to `blocks` after Task 2's entries:

```js
      // A text of one line that opens a fence is a fenced block given its closing line, as the
      // spec's build defaults of Tasks 3 and 4 have it; the words after its run are its info string
      // (#144, R3-3).
      ['a one-line text that opens a fence with words after its run is given its closing line, its words left as the info string (#144, R3-3)', '~~~ is the separator the parser misses <b>', '~~~ is the separator the parser misses <b>\n~~~'],
```

This is case (b). Then append to `fixes` after its last entry (2787):

````js
      ['a one-line fix that opens a fence with words after its run starts a paragraph of its own and is given its closing line (#144, R3-3)', '```js use the guard', 'Proposed fix: \n\n```js use the guard\n```'],
````

This is case (c), checked as `posted block: the proposed fix, <its name>` by the existing loop over `fixes`.

**In the statements block**, after Task 3's check:

```js
  // A text of one line that opens a fence (#144, R3-3): where the block rule reads it whole it is a
  // fenced block given its closing line, so GitHub shows an empty code block and not its words,
  // which docs/running.md and Known limits say.
  check('statements: the docs say a one-line text the block rule reads whole that opens a fence is a fenced block, shown empty', postedDoc.includes('and its one line opens a fence, it is a fenced block like any other') && !postedDoc.includes('A text of one line is posted as a one-line field is. In a longer one') && readme.includes('is a fenced block given its closing line, so it shows as an empty code block'), 'docs/running.md, How the review is posted; README.md, Known limits')
```

This is case (a).

**Expected red:** (a). (b) and (c) hold before the change.

**Mutation for (b) and (c): the reviewer's proposed code.** In `postedBlock`, directly after the line that builds `lines` (1804):

```js
  const lines = text.replace(/\r\n?/g, '\n').split('\n')
```

add the line:

```js
  if (lines.length === 1) { return unfenced(postedText(text)) }
```

(b) and (c) must go red. So must the existing `posted block: a one-line text that opens a fence is given its closing line` (2744), and the two checks of the scenario `left: a decision of several lines, then a dropped draft whose reason begins with a fence run` (5517-5518), which pin the spec's build defaults. Put the line back; `git diff --stat workflows/redline-loop.js` prints nothing.

### 2. The change

**`docs/running.md`**, "How the review is posted", after the block rule's list (267). Replace:

```text
  A text of one line is posted as a one-line field is. In a longer one, code stays as written and the prose around it is escaped:
```

with:

```text
  A text of one line is posted as a one-line field is, with one exception. Where the block rule reads it (an inline comment's description or proposed fix, a drafted issue's field, or the free text of a reply or a handoff line that starts a paragraph of its own after a text of several lines) and its one line opens a fence, it is a fenced block like any other: it is given its closing line and starts a paragraph of its own, so GitHub shows an empty code block, and the words after the fence run, which GitHub reads as the block's info string, are not shown (#144, R3-3). In a longer one, code stays as written and the prose around it is escaped:
```

**`README.md`**, Known limits, the item "Free text is posted escaped, and that has costs": insert this sub-bullet on its own line directly after the one that opens `  - a formula is shown as code` (124):

```text
  - a description, a proposed fix or a drafted issue's field of one line that opens a fence (three or more backticks or tildes, then words) is a fenced block given its closing line, so it shows as an empty code block and its words, which GitHub reads as the block's info string, are not shown; so is such a line in a reply or a handoff line that starts a paragraph of its own after a text of several lines (#144, R3-3);
```

### 3. Docs

No file under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/` changes, so there is no Docs entry. The change is to `README.md` and `docs/`.

Commit: `redline: R3-3 say a one-line text the block rule reads whole that opens a fence is a fenced block shown empty, and pin it (#88)`.

## Task 5: R3-4 — say four spaces right after a heading or a thematic break show as code with their entities, and pin them

**Files:** `README.md`, `docs/running.md`, `tests/loop-test.mjs`

### 1. Red

**In `tests/loop-test.mjs`**, append to `blocks` after Task 4's entry:

```js
      // Four spaces directly after a line that leaves no paragraph open are prose to the scan, which
      // reads an indented block only after an empty line; GitHub starts one there, so the code shows
      // its entities (#144, R3-4).
      ['four spaces right after a heading are prose (#144, R3-4)', '# Steps\n    ' + X, '# Steps\n    ' + E],
      ['four spaces right after a heading\'s underline are prose (#144, R3-4)', 'Steps\n===\n    ' + X, 'Steps\n===\n    ' + E],
      ['four spaces right after a thematic break are prose (#144, R3-4)', 'p\n\n---\n    ' + X, 'p\n\n---\n    ' + E],
```

These are cases (b), (c) and (d).

**In the statements block**, after Task 4's check:

```js
  // Four spaces right after a heading or a thematic break (#144, R3-4): GitHub reads an indented
  // block there and the scan escapes the lines as prose, so the docs name the class, the heading
  // and the thematic break as expected.
  check('statements: the docs say four spaces right after a heading or a thematic break are expected to show as code with their entities', readme.includes('and so, expected, are lines of four spaces directly after a heading or a thematic break') && postedDoc.includes('GitHub also starts one directly after a line that leaves no paragraph open'), 'README.md, Known limits; docs/running.md, How the review is posted')
```

This is case (a).

**Expected red:** (a). (b), (c) and (d) hold before the change.

**Mutation for (b), (c) and (d).** In `postedBlock`, the line that posts a prose run (1850) reads:

```js
    out.push(...prose.map((row) => (whole ? inert(row) : postedText(row))))
```

Make it post a line of four spaces as written:

```js
    out.push(...prose.map((row) => (whole ? inert(row) : /^ {4}/.test(row) ? row : postedText(row))))
```

(b), (c) and (d) must go red. So must the existing cases with a prose line of four spaces, `four spaces right after a closing fence line are prose` (2747) among them. Put the line back; `git diff --stat workflows/redline-loop.js` prints nothing.

### 2. The change

**`README.md`**, Known limits, the sub-bullet at 123, as Task 2 leaves it. Replace:

```text
Lines of four spaces directly after a closing fence line are shown as code with those entities;
```

with:

```text
Lines of four spaces directly after a closing fence line are shown as code with those entities, and so, expected, are lines of four spaces directly after a heading or a thematic break: the scan reads an indented block only after an empty line, and neither leaves a paragraph open (the #88 spec rendered a heading's layout as code; not rendered as posted; #144, R3-4);
```

**`docs/running.md`**, "How the review is posted", the bullet "An indented block" (269). Replace:

```text
  - **An indented block** is the lines of four spaces or a tab that follow an empty line, when no list item and no footnote came before them in the text.
```

with:

```text
  - **An indented block** is the lines of four spaces or a tab that follow an empty line, when no list item and no footnote came before them in the text. GitHub also starts one directly after a line that leaves no paragraph open: a closing fence line, a heading or a thematic break. The scan reads lines of four spaces there as prose and escapes them, so they show as code with their entities (measured after a closing fence line; expected after a heading or a thematic break, not rendered as posted; #144, R3-4).
```

### 3. Docs

No file under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/` changes, so there is no Docs entry. The change is to `README.md` and `docs/`.

Commit: `redline: R3-4 say four spaces right after a heading or a thematic break show as code with their entities, and pin them (#88)`.

## Task 6: R3-5 — say the Earlier rounds line posts a resolved why as part of a one-line field

**Files:** `docs/running.md`, `tests/loop-test.mjs`

### 1. Red

**In the statements block**, after Task 5's check:

```js
  // A resolved why (#144, R3-5): the reply in its earlier thread posts it through the block rule,
  // and the handoff's Earlier rounds line through the one-line rule with the title, as Table A of
  // the #88 spec has it (A19, A25); the behaviour is pinned by the Earlier rounds check above.
  check('statements: docs/running.md puts a resolved why under the block rule in its reply alone, and under the one-line rule on the Earlier rounds line', postedDoc.includes('and, in the reply in its earlier thread only, why an earlier finding is resolved') && !postedDoc.includes('and why an earlier finding is resolved;') && postedDoc.includes('  - the `knownAs` and the why on Earlier rounds lines;'), 'docs/running.md, How the review is posted')
```

This is case (a).

**Expected red:** (a). The behaviour is pinned already, by `posted handoff: Earlier rounds posts this run's outcome from its parts, and an earlier reply as read, its later lines indented into the item` (2914), whose expectation does not change.

### 2. The change

**`docs/running.md`**, "How the review is posted", the block rule's second bullet (263). Replace:

```text
why no change was requested (a human review pass), and why an earlier finding is resolved;
```

with:

```text
and why no change was requested (a human review pass); and, in the reply in its earlier thread only, why an earlier finding is resolved, which on the handoff's Earlier rounds line goes through the one-line rule with the title (#144, R3-5);
```

The bullet's opening, up to "the reason a finding was not acted on at the review dial, ", is unchanged.

### 3. Docs

No file under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/` changes, so there is no Docs entry. The change is to `docs/`.

Commit: `redline: R3-5 say the Earlier rounds line posts a resolved why as part of a one-line field (#88)`.

## Task 7: Verification Gate

Gate steps 1 to 9: run `.claude/redline/checks.sh /Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-11-30-1327-144-review-round-3/redline/snapshot.json` until it exits 0; its JSON is the evidence.

Steps 10, 11, 12 and 13 stay as written:

- **10. Docs.** No task changes a file under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/`, and none adds a config key, subcommand, allow rule or exit code, so there is no Docs entry. Every change is to `README.md`, `docs/running.md` or `tests/loop-test.mjs`. The mutations of `workflows/redline-loop.js` are put back, and As built records the `git diff --stat` that printed nothing.
- **11. Version.** `0.5.2` in `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` and `REDLINE_VERSION`, unchanged: the pull request bumped it, and no template body changes this round.
- **12. Standards retrospective.** The list under "Standards retrospective (proposed)" in `shape.md`, as the standards approver approves it.
  - It is applied after the finding commits, in its own commit: `redline: record the round 3 review lessons in the standards (#88)`.
  - Its files: `agent-os/standards/workflow/agents.md`, `agent-os/standards/process/docs-gate.md`.
  - Each edited line is read back in whole.
- **13. Spec folder.** `plan.md` gains an As built section in the last commit: `redline: record the as-built state of review round 3 for PR #144 (#88)`. It records:
  - each task's commit;
  - its red and green counts, read off the gate's summary lines;
  - every mutation run, with the cases it turned red, and the `git diff --stat workflows/redline-loop.js` after it;
  - any existing check that followed a task, and why.

  Any deviation is recorded under Decisions in `shape.md`. Its files: `agent-os/specs/2026-11-30-1327-144-review-round-3/plan.md`, `agent-os/specs/2026-11-30-1327-144-review-round-3/shape.md`.

## As built

Built by the round 3 implementer on 2026-12-01 from `8db301f`. Every count below is the harness's own summary line, read off the gate's output or its kept result, except where run 6 says otherwise.

### Commits

| Task | Finding | Commit | Subject |
|---|---|---|---|
| 1 | spec | `ef15480` | `redline: save review round 3 spec for PR #144 (#88)` |
| 2 | R3-1 | `83a3d58` | `redline: R3-1 say a tilde fence in a writer's blockquote is expected to show as code, and pin both fence characters (#88)` |
| 3 | R3-2 (deferred) | `be51917` | `redline: R3-2 say in Known limits that a teammate's text opening with Redline's own words is read as Redline's (#88)` |
| 4 | R3-3 | `51c0dda` | `redline: R3-3 say a one-line text the block rule reads whole that opens a fence is a fenced block shown empty, and pin it (#88)` |
| 5 | R3-4 | `dc174bc` | `redline: R3-4 say four spaces right after a heading or a thematic break show as code with their entities, and pin them (#88)` |
| 6 | R3-5 | `1db1335` | `redline: R3-5 say the Earlier rounds line posts a resolved why as part of a one-line field (#88)` |
| 7, step 12 | standards | `00806a7` | `redline: record the round 3 review lessons in the standards (#88)` |
| 7, step 13 | as built | this commit | `redline: record the as-built state of review round 3 for PR #144 (#88)` |

R3-2's commit is its mitigation alone; its drafted issue, under Deferred in `shape.md`, is filed by the run.

### Gate runs

Each run is `.claude/redline/checks.sh` with this round's snapshot. Counts are loop (`tests/loop-test.mjs`). Every other check exited 0 in every run.

1. **Task 2 red** (HEAD `ef15480`): loop 2263 passed, 1 failed, Task 2's (a).
2. **Task 2 green, Task 3 red** (HEAD `83a3d58`): loop 2264 passed, 1 failed, Task 3's (a) only. So Task 2's (a) passed, and its (b), (c) and (d) held.
3. **Task 3 green, Task 4 red** (HEAD `be51917`): loop 2267 passed, 1 failed, Task 4's (a) only. Task 4's (b) and (c) held before the change, as planned.
4. **Task 4 green, Task 5 red** (HEAD `51c0dda`): loop 2271 passed, 1 failed, Task 5's (a) only. Task 5's (b), (c) and (d) held before the change, as planned.
5. **Task 5 green, Task 6 red** (HEAD `dc174bc`): loop 2272 passed, 1 failed, Task 6's (a) only.
6. **Task 2's mutation** (HEAD `1db1335`, `inert` at 1633 made `escaped(text).replace(/~/g, '&#126;')`): loop exited 1. Its summary line was not read: the kept result holds the last 200 lines of the harness's output, and the harness prints the summary line before the FAIL list, so with this many failures and their details it fell outside. The FAIL names in that tail, in the harness's order:
   - `newline rule: the handoff's set-aside line is one line too`;
   - `posted block:` `a one-line text with a backtick left open keeps the span before it and writes that backtick as a reference, as the one-line rule does`, `a one-line text with a trigger is escaped whole, its backticks written as references, as the one-line rule does`, `a backtick run whose info string holds a backtick opens no fence`, `several lines with a backtick left open on one are escaped whole, their backticks written as references`, `several lines with a link on one are escaped whole`, `the rows of a table are escaped whole`, `the rows of a table in a blockquote are escaped whole`;
   - Task 2's (b), (c) and (d): `posted block: a tilde fence inside a blockquote the writer wrote is prose: ...`, `posted block: a backtick fence inside a blockquote the writer wrote is prose: ...`, `posted block: a tilde fence on a list item's marker line is prose: ...`;
   - `posted block: a summary that begins with a backtick fence run and a line break opens no code block`, `posted handoff: a title that leaves a backtick open cannot take a span of the reason after it`, `posted reply: a commit subject that leaves a backtick open cannot take a span of the next subject, in a list of three`, `posted text: a finding line whose title leaves a backtick open cannot take a span of its Would confirm line`, `posted handoff: Earlier rounds posts this run's outcome from its parts, and an earlier reply as read, its later lines indented into the item`.

   The tail starts before the block table's fourth case, so every new case of Tasks 4 and 5, all checked after Task 2's, is inside it, and none of them went red. Put back; `git diff --stat workflows/redline-loop.js` printed nothing.
7. **Task 4's mutation** (HEAD `1db1335`, `if (lines.length === 1) { return unfenced(postedText(text)) }` after the line that builds `lines` at 1804): loop 2268 passed, 5 failed:
   - Task 4's (b) and (c): `posted block: a one-line text that opens a fence with words after its run is given its closing line, its words left as the info string (#144, R3-3)` and `posted block: the proposed fix, a one-line fix that opens a fence with words after its run starts a paragraph of its own and is given its closing line (#144, R3-3)`;
   - the existing `posted block: a one-line text that opens a fence is given its closing line`;
   - the two checks of the scenario `left: a decision of several lines, then a dropped draft whose reason begins with a fence run`: `left: after a restatement of several lines the drop's reason begins a paragraph and is read as a block, and the workflow's words after it start their own` and `left: the handoff posts the same parts inside the finding's item, every later line indented two`.

   As the plan expected. No other new case went red, and Task 6's (a) passed: this run is Task 6's green. Put back; `git diff --stat workflows/redline-loop.js` printed nothing.
8. **Task 5's mutation** (HEAD `1db1335`, the prose run at 1850 posting a row of four spaces as written): loop 2264 passed, 9 failed:
   - Task 5's (b), (c) and (d): `posted block: four spaces right after a heading are prose (#144, R3-4)`, `... a heading's underline are prose (#144, R3-4)`, `... a thematic break are prose (#144, R3-4)`;
   - the existing `posted block:` `four spaces right after a closing fence line are prose`, `four spaces right after a paragraph line are prose`, `after a list marker an indented line is prose`, `after a footnote label an indented line is prose`, `a line of other white space is not a blank line`, and `posted block: the proposed fix, a first line that reads as a list marker still counts as one`.

   As the plan expected. No other new case went red. Put back; `git diff --stat workflows/redline-loop.js` printed nothing.
9. **After the standards commit** (HEAD `00806a7`): `ok: true`, all nine checks exit 0. Loop 2273 passed, 0 failed. `unexpected_files` and `uncommitted` are empty.

### What each task records

- **Task 2:** (a) was red before the change (run 1) and green after (run 2). (b), (c) and (d) held before the change, as planned, and each was seen red under its mutation (run 6).
- **Task 3:** (a) was red before the change (run 2) and green after (run 3).
- **Task 4:** (a) was red before (run 3) and green after (run 4). (b) and (c) held before, as planned, and each was seen red under the reviewer's proposed code (run 7).
- **Task 5:** (a) was red before (run 4) and green after (run 5). (b), (c) and (d) held before, as planned, and each was seen red under its mutation (run 8).
- **Task 6:** (a) was red before (run 5) and green after (runs 7 and 9).

### Existing checks that followed a task

None. No existing check changed its expectation, and none went red outside a mutation run.

### Docs (gate step 10)

No task changes a file under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/`, and none adds a config key, subcommand, allow rule or exit code, so there is no Docs entry. Every change is to `README.md`, `docs/running.md` and `tests/loop-test.mjs`, besides the standards and this folder. `git diff --stat 8db301f HEAD -- .claude-plugin workflows scripts` prints nothing.

### Version (gate step 11)

`0.5.2`, unchanged in `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` and `REDLINE_VERSION`.

### Standards retrospective (gate step 12)

The two edits the standards approver approved, applied in `00806a7`:
- item 1 in `workflow/agents.md`, line 44;
- item 2 in `process/docs-gate.md`, line 17.

Item 3 (R3-2) changes nothing. Each edited line was read back in whole. Line 44's parentheses close as before: the list that opens "(a comment's description and proposed fix;" still closes after "a drafted issue's fields", and the new citation "(#144, R3-5)" closes on itself. No finding lists a standards file among its fix's files, so each edit is a lesson and the commit names no finding, as Task 7 gives it.

### shellcheck

No `.sh` file changes this round.

### Deviations

Each is recorded under Decisions in `shape.md`, "Build deviations".
- **Every finding task was committed before a green run of its own**, as the plan allows: each task's green is the next task's red run (runs 2 to 5), and Task 6's green is run 7, Task 4's mutation run, and run 9.
- **The three mutations were run apart** (runs 6, 7 and 8), each put back before the next, which the plan allows.
- **Run 6 records no count.** Its summary line fell outside the kept result's 200-line tail, so the run is recorded by the FAIL names the tail holds, not by an invented count.
