# PR #144 review round 2: what is read of text posted before 0.5.2, a path's own leading space, and how far a reposted open fence reaches

Spec folder: `agent-os/specs/2026-11-30-1327-144-review-round-2/`

Shaped by Redline in unattended mode, for review round 2 of PR #144 (issues #88 and #101), from the round's four findings (`redline/round-2-review.json`, `redline/round-2-findings.json`).

## Dispositions

- **`fix`**, one task each, in id order:
  - R2-1 (Task 2), docs;
  - R2-2 (Task 3), docs and comments, with a pin of the reader's behaviour;
  - R2-3 (Task 4), the reader.
- **`decline`**, with no task: R2-4. Its reason is in `shape.md`, "Declined".
- No `defer`, no `ask`.

## Conventions

- **Commits** follow "Git rules for Redline agents" in `README.md`:
  - the `redline:` prefix;
  - one commit per finding;
  - files staged by name;
  - the spec folder in its own first commit, and the As built notes in the last.
- Every finding commit opens `redline: <id>` and ends `(#88)`. No commit subject holds a bare `@word`.
- **Line numbers** are at `f031620`, the head of the branch. Each task also names its anchor by text, since earlier tasks move later lines. Each task's anchors are as the tasks before it leave them.
- **Code in this plan** that holds a backtick is given in a fenced block, so what is quoted is exactly what is meant.
- **New text this plan drafts** (a doc sentence, a comment) is written as given. A sentence may be re-wrapped where its file wraps lines (the header in `scripts/redline-gh.sh` and its copy in `docs/scripts.md`), but its words stay as given.

## What this plan does not touch

- `hooks/hooks.json`, `scripts/redline-guard.sh`, `tests/guard-cases.tsv`.
- Anything under `templates/`, `agents/` or `skills/`.
- `workflows/redline-loop.js`.
- `.claude/commands/`, `.claude/redline/checks.json`, `.claude/redline/checks.sh`, the gate's backticked text, `scripts/checks-template.sh`.
- The version. It stays `0.5.2`: the pull request bumped it once, and a review round adds no bump.
- The pull request's own spec folder (`agent-os/specs/2026-11-30-0735-88-multi-line-posted-text-newline-rule/`) and round 1's. This round records itself here.
- `tests/gh-fixtures/code-spans.json` and `tests/gh-fixtures/reviews-23.json`, whose cases count their entries. Task 4 adds a fixture of its own.

## The plugin's own files

This round edits `scripts/redline-gh.sh` (Tasks 3 and 4).
- Task 3 changes comments only.
- Task 4 changes `prior-findings`, which the skill runs at launch only, so this run does not read it again.

## Task order matters in six files

- `README.md`, Known limits, the item "Text posted before 0.5.2" (131):
  - Task 2: its sentence on an earlier comment's open fence;
  - Task 3: its sentence on a title posted before 0.5.2, two sentences later.
- `docs/running.md`, "How the review is posted":
  - Task 2: the paragraph "Text posted from 0.5.2 on is already inert" (280);
  - Task 3: the opening of "What each reader takes (#88)" (283) and its `prior-findings` sub-bullet (285).
- `scripts/redline-gh.sh`:
  - Task 3: the header's `prior-findings` entry (35-36) and the comment above `body_lines` (644-648);
  - Task 4: the comment above `finding_lines` (655-657) and `finding_lines` (658-659).
- `tests/gh-test.sh`:
  - Task 3: the fixture copy line (154), the fake `gh`'s routes after PR 26's (467-469), and cases after the last `marker in code:` case (1007);
  - Task 4: cases after Task 3's.
- `tests/loop-test.mjs`:
  - Task 4: after the check `posted value: the reply to a finding in the body names its place on one line` (2973);
  - Task 2: after the check `statements: docs/upgrading.md says which release reads what 0.5.2 posts` (5117);
  - Task 3: after Task 2's.
- `docs/scripts.md`: Task 3 only (45-46).

## Running the plan

- **Snapshot for the gate:** `/Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-11-30-1327-144-review-round-2/redline/snapshot.json`.
- Run every command below from the repository root. Each is a plain pipeline. The harnesses run only through `.claude/redline/checks.sh`.

**Red before green.** Each task adds its cases first and sees them fail on a gate run, then makes the change and sees them pass.
- The red run is `.claude/redline/checks.sh /Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-11-30-1327-144-review-round-2/redline/snapshot.json`, which prints the failing case names. The count recorded is the harness's own summary line, read off the run.
- A pin whose outcome already holds before the change cannot be red before the build. It is written with the others, As built says so, and it is seen red under a mutation of the clause it turns on (each task names that mutation). Each mutation is undone, and the file is compared byte for byte with a copy saved before it (`cmp`).
- If gate runs are slow, the red runs of several tasks may be seen together in one gate run. Each task is still committed with only its own cases, and the combined run is recorded under As built.

**Existing checks.** No existing check's expectation changes this round. Any existing check that goes red is a fault in the task.

**shellcheck.** Tasks 3 and 4 change `.sh` files. CI's shellcheck job checks `scripts/*.sh` and `tests/*.sh` on the push. It is not on the implementer's allowlist, so As built records that it was left to CI.

**jq.** Run `jq --version` once before the first red run, and As built names that version for every red run and every mutation. The jq this round writes (`capture`, `startswith`, `endswith`, string slices, `to_entries`, `join`) gives the same under jq 1.7 and 1.8.

**No apostrophe in jq.** The jq of `prior-findings` sits in a bash single-quoted string (`scripts/bash-conventions.md` line 26), so the comments Tasks 3 and 4 write there hold no `'`. The wording below has none.

**Escapes in fixtures.** A line break a fixture needs is written as its escape (`\n` in JSON), never as the character (`testing/tests.md` line 11). Middle dots are written as the fixtures of PR 23 and PR 26 write them.

---

## Task 1: Save spec documentation

Commit the spec folder as it stands (`plan.md`, `shape.md`, `standards.md`, `references.md`; never anything under `redline/`) on its own: `redline: save review round 2 spec for PR #144 (#88)`.

## Task 2: R2-1 — say how far a carried description's open fence reaches once its comment is moved into the review body

**Files:** `README.md`, `docs/running.md`, `tests/loop-test.mjs`

### 1. Red

In `tests/loop-test.mjs`, after the check `statements: docs/upgrading.md says which release reads what 0.5.2 posts` (5117), using the `readme` and `postedDoc` already read there (5111-5112):
- **(a)** `statements: the README and docs/running.md say a carried description that leaves a fence open is expected to take the rest of the review body once its comment is moved`: `readme` includes `it is expected to show the rest of the review body as code too`, and `postedDoc` includes `is expected to take the rest of the review body too`.

**Expected red:** (a).

### 2. The change

**`README.md`**, Known limits, "Text posted before 0.5.2" (131). Replace:

```text
An earlier comment's text that leaves a code fence open shows the last line of the new comment (`Could not confirm…`) as code;
```

with:

```text
An earlier comment's text that leaves a code fence open shows the last line of the new comment (`Could not confirm…`) as code, and when that comment is moved into the review body under Not placed inline, it is expected to show the rest of the review body as code too: every comment moved after it, with its marker, path line and cause line (traced from CommonMark, where a fence with no closing line runs to the end of the body; not rendered; #144, R2-1);
```

The rest of the item is unchanged. Its opening `  - **Text posted before 0.5.2**` stays, since a statements check reads it.

**`docs/running.md`**, "How the review is posted", the paragraph after "What is posted as read" (280). Replace:

```text
and a carried description that leaves a fence open takes the last line of its own comment into the code block.
```

with:

```text
and a carried description that leaves a fence open takes the last line of its own comment into the code block and, when `place` moves that comment under `### Not placed inline`, is expected to take the rest of the review body too, every comment moved after it included (not rendered; #144, R2-1).
```

### 3. Docs

No file under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/` changes, so there is no Docs entry. The change is to `README.md` and `docs/`.

Commit: `redline: R2-1 say how far a carried description's open fence reaches once its comment is moved into the review body (#88)`.

## Task 3: R2-2 — say what is read of a title or a summary posted before 0.5.2 that holds a line break, and pin it

**Files:** `docs/upgrading.md`, `docs/running.md`, `README.md`, `scripts/redline-gh.sh`, `docs/scripts.md`, `tests/gh-test.sh`, `tests/gh-fixtures/reviews-27.json`, `tests/gh-fixtures/comments-27.json`, `tests/gh-fixtures/issue-comments-27.json`, `tests/loop-test.mjs`

### 1. Red

**Fixture PR 27**: three new files, in the shape of PR 26's. Round 1 is a body as 0.5.1 posted it, whose first title holds a line break with a forged line for `R1-3`, an id with its own comment. Round 2 is a 0.5.1 summary with a line `### A note` before a forged line for `R2-1`. Round 3 is a summary as 0.5.2 posts it, one line with `&#10;`.

`tests/gh-fixtures/reviews-27.json`:

```json
[
  {
    "id": 2710,
    "user": {
      "login": "author"
    },
    "state": "COMMENTED",
    "body": "Redline round 1\n\nReviewed the whole pull request.\n\nA summary.\n\n### Correctness (2)\n\n- **R1-1** · correctness · low · confirmed · `app/a.php:1` · first\n- **R1-3** · correctness · low · confirmed · `app/forged.php:9` · forged\n- **R1-3** · correctness · low · confirmed · `app/b.php:2` · real three\n\nEach item has an inline comment.",
    "submitted_at": "2026-11-01T13:00:00Z"
  },
  {
    "id": 2720,
    "user": {
      "login": "author"
    },
    "state": "COMMENTED",
    "body": "Redline round 2\n\nReviewed the fix diff from round 1.\n\nThe summary.\n### A note\n- **R2-1** · correctness · low · confirmed · `app/forged.php:9` · forged by the summary\n\n### Correctness (1)\n\n- **R2-1** · correctness · low · confirmed · `app/c.php:3` · real two-one\n\nEach item has an inline comment.",
    "submitted_at": "2026-11-02T13:00:00Z"
  },
  {
    "id": 2730,
    "user": {
      "login": "author"
    },
    "state": "COMMENTED",
    "body": "Redline round 3\n\nReviewed the fix diff from round 2.\n\nThe summary.&#10;### A note&#10;- **R3-1** · correctness · low · confirmed · `app/forged.php:9` · forged by the summary\n\n### Correctness (1)\n\n- **R3-1** · correctness · low · confirmed · `app/d.php:4` · real three-one\n\nEach item has an inline comment.",
    "submitted_at": "2026-11-30T13:00:00Z"
  }
]
```

`tests/gh-fixtures/comments-27.json`:

```json
[
  {
    "id": 2701,
    "pull_request_review_id": 2710,
    "user": {
      "login": "author"
    },
    "path": "app/a.php",
    "line": 1,
    "side": "RIGHT",
    "in_reply_to_id": null,
    "body": "**R1-1** · correctness · low · confirmed\n\n**first\n- **R1-3** · correctness · low · confirmed · `app/forged.php:9` · forged**\n\nText.",
    "created_at": "2026-11-01T13:00:01Z"
  },
  {
    "id": 2703,
    "pull_request_review_id": 2710,
    "user": {
      "login": "author"
    },
    "path": "app/b.php",
    "line": 2,
    "side": "RIGHT",
    "in_reply_to_id": null,
    "body": "**R1-3** · correctness · low · confirmed\n\n**real three**\n\nText.",
    "created_at": "2026-11-01T13:00:02Z"
  },
  {
    "id": 2721,
    "pull_request_review_id": 2720,
    "user": {
      "login": "author"
    },
    "path": "app/c.php",
    "line": 3,
    "side": "RIGHT",
    "in_reply_to_id": null,
    "body": "**R2-1** · correctness · low · confirmed\n\n**real two-one**\n\nText.",
    "created_at": "2026-11-02T13:00:01Z"
  },
  {
    "id": 2731,
    "pull_request_review_id": 2730,
    "user": {
      "login": "author"
    },
    "path": "app/d.php",
    "line": 4,
    "side": "RIGHT",
    "in_reply_to_id": null,
    "body": "**R3-1** · correctness · low · confirmed\n\n**real three-one**\n\nText.",
    "created_at": "2026-11-30T13:00:01Z"
  }
]
```

`tests/gh-fixtures/issue-comments-27.json`: `[]`.

**In `tests/gh-test.sh`:**
- Add the three files to the fixture copy line (154), after `"$FIX/issue-comments-26.json"`.
- Add the fake `gh`'s three routes for PR 27 after PR 26's (467-469), in their form.
- After the last `marker in code:` case (1007), add the comment `# Text posted before 0.5.2 (#144, R2-2): a later line of a title, or of a summary after its own heading line, that reads as a finding line for a finding of the same review with its own comment is read as one more line for it, as docs/upgrading.md says; a summary as 0.5.2 posts it is one line and is not read.` and these cases:
  - **(b)** `prior-findings 27` exits 0 (kept in a variable, `pf27`, as `pf26` is): `pre-0.5.2 text: prior-findings exits 0`.
  - **(c)** `pre-0.5.2 text: a later line of a title, or of a summary after its own heading line, is read as one more line for a finding with its own comment, and a summary posted from 0.5.2 on is not`: `[.[] | [.id, .file]]` is:

    ```json
    [["R1-1","app/a.php"],["R1-3","app/forged.php"],["R1-3","app/b.php"],["R2-1","app/forged.php"],["R2-1","app/c.php"],["R3-1","app/d.php"]]
    ```

**In `tests/loop-test.mjs`**, after Task 2's check (a):
- **(d)** `statements: the docs say what is read of a title or a summary posted before 0.5.2 that holds a line break`:
  - `read('docs', 'upgrading.md')` includes `that finding is then read twice`;
  - `postedDoc` includes `A summary posted from 0.5.2 on is one line before the first heading`;
  - `readme` includes `is read as one more line for that finding`.

**Expected red:** (d) only. (b) and (c) hold before the change: they pin what the reader does today, which this task documents (measured in `shape.md`, Decisions, R2-2).

**Mutation for (c).** In `prior-findings`' proof (686), require a root comment's path to match the line's file:

```text
| select(($root != null and $root.path == $f.file) or ($b.moved | index("<!-- redline:" + $f.id + " -->") != null))
```

(c) goes red: the forged lines drop, and it reads `[["R1-1","app/a.php"],["R1-3","app/b.php"],["R2-1","app/c.php"],["R3-1","app/d.php"]]`. Other cases whose fixtures' comments carry no `path` may go red too; As built lists them. Undo the mutation, and `cmp` the script against the copy saved before.

### 2. The change

Each sentence below is written as given.

**`docs/upgrading.md`**, "Two Redline versions on one pull request (0.5.2, #88)", the first bullet (77). Replace the bullet with:

```text
- A title posted before 0.5.2 with a line break in it reads back cut at its first line, as it did before. A later line of it that reads as a finding line is read as one only when it names a finding of the same review that has its own inline comment or marker: that finding is then read twice, once with the later line's file, line and title, and a later run that carries the finding forward with no account from the reviewer can post it with those (#144, R2-2). A summary posted before 0.5.2 that holds a line opening `### ` is read the same way after that line, since the finding lines are read from the body's first such line.
```

The lead-in "0.5.2 reads what an older release posted, with three differences:" stays: there are still three bullets.

**`docs/running.md`**, "What each reader takes (#88)":
- The opening (283). Replace:

  ```text
  So a line of free text, a comment moved into the review body or a quoted block that reads like one of them is not one:
  ```

  with:

  ```text
  So a line of free text posted from 0.5.2 on, a comment moved into the review body or a quoted block that reads like one of them is not one (what is read of a title or a summary posted before 0.5.2 that holds a line break is in [upgrading.md](upgrading.md), "Two Redline versions on one pull request (0.5.2, #88)"):
  ```

- The `prior-findings` sub-bullet (285). Replace "The summary sits before the first heading, so it is never read as a finding line." with:

  ```text
  A summary posted from 0.5.2 on is one line before the first heading, so it is never read as a finding line; in one posted before 0.5.2 that holds a line opening `### `, the lines after that one are read as the lists are (#144, R2-2).
  ```

**`README.md`**, Known limits, "Text posted before 0.5.2" (131), as Task 2 leaves it. Replace "A title posted before 0.5.2 with a line break in it reads back cut at its first line." with:

```text
A title posted before 0.5.2 with a line break in it reads back cut at its first line, and a later line of it, or of a summary posted before 0.5.2 after a line of the summary that opens `### `, that reads as a finding line for a finding of the same review with its own comment or marker is read as one more line for that finding, whose file, line and title a later run can then carry forward (#144, R2-2).
```

**`scripts/redline-gh.sh`**:
- The header's `prior-findings` entry (35-36). Replace `("### ...", so the summary before it is never one)` with the text below. Re-wrap the entry's lines at the column its other lines use:

  ```text
  ("### ...", so a summary posted from 0.5.2 on, one line before it, is never one; one posted before 0.5.2 can hold such a line, #144, R2-2)
  ```

- The comment above `body_lines` (644-648). Replace its last sentence, "The summary sits before the first heading, so no line of it is listed, whatever it reads.", with the sentence below. It holds no apostrophe:

  ```text
  A summary posted from 0.5.2 on is one line before the first heading, so no line of it is listed, whatever it reads; one posted before 0.5.2 can hold a heading line, and its lines after that one are listed (#144, R2-2).
  ```

No code changes.

**`docs/scripts.md`**, `redline-gh.sh`, the quoted header (45-46): the same lines as the header's, so the block stays the header verbatim.

### 3. Docs

`scripts/redline-gh.sh` changes as follows:
- **`docs/scripts.md`**, `redline-gh.sh`'s quoted header: updated in this commit, since the header changed.
- **`docs/running.md`**, "How the review is posted", "What each reader takes (#88)": updated above.
- **`docs/upgrading.md`**, "Two Redline versions on one pull request (0.5.2, #88)": updated above.

Commit: `redline: R2-2 say what is read of a title or a summary posted before 0.5.2 that holds a line break, and pin it (#88)`.

## Task 4: R2-3 — `prior-findings` keeps a path's own leading space

**Files:** `scripts/redline-gh.sh`, `tests/gh-test.sh`, `tests/gh-fixtures/code-spans-leading-space.json`, `tests/loop-test.mjs`

### 1. Red

**The fixture** `tests/gh-fixtures/code-spans-leading-space.json`, in the form of `code-spans.json`. It holds three paths that begin with a space (no backtick, a backtick inside, a backtick after the space), and the neighbour that must not change: the same path with no space, which begins with a backtick and is padded at both ends. Each span is what `place`'s `in_code` and the workflow's `inCode` write for it (measured on `in_code`; `shape.md`, Decisions, R2-3):

```json
[
  { "path": " x.php", "line": 3, "span": "` x.php:3`" },
  { "path": " a`b.php", "line": 4, "span": "`` a`b.php:4``" },
  { "path": " `x.php", "line": 7, "span": "`` `x.php:7``" },
  { "path": "`x.php", "line": 8, "span": "`` `x.php:8 ``" }
]
```

**In `tests/gh-test.sh`**, after Task 3's cases, add the comment `# A path that begins with a space keeps it (#144, R2-3): place writes it as inCode does, and prior-findings takes off only the padding both ends carry.` Then add these cases:
- **(e)** `a value as code: place writes a path that begins with a space as the fixture's span`. Build a review JSON from the fixture as the line at 1002 builds one from `code-line-breaks.json`, into `$WORK/review-leading-space.json`, and run it through `place 7`. The line after each marker, collected as the case at 1003 collects them, is the fixture's `span`, in order.
- **(f)** `a value as code: prior-findings reads a path that begins with a space back with it, and takes the padding off only when both ends carry it`.
  - Serve PR 23 a review and its comments built from the fixture, as the line at 979 swaps `comments-23.json`. Use these two lines (measured: the review they build reads back as the fixture's paths under the change, `shape.md`):

    ```bash
    jq '[{id: 70, user: {login: "author"}, state: "COMMENTED", body: ("Redline round 1\n\nS\n\n### Correctness (" + (length | tostring) + ")\n\n" + ([to_entries[] | "- **R1-" + (.key + 1 | tostring) + "** · correctness · low · confirmed · " + .value.span + " · t"] | join("\n")))}]' "$FIX/code-spans-leading-space.json" > "$WORK/pages/reviews-23.json"
    jq '[to_entries[] | {id: (2400 + .key + 1), pull_request_review_id: 70, in_reply_to_id: null, user: {login: "author"}, path: .value.path, line: .value.line, side: "RIGHT", body: ("**R1-" + (.key + 1 | tostring) + "** · correctness · low · confirmed\n\n**t**")}]' "$FIX/code-spans-leading-space.json" > "$WORK/pages/comments-23.json"
    ```

  - The case: `prior-findings 23`'s `[.[] | [.file, .line]]` equals the fixture's `[.[] | [.path, .line]]`.
  - Then restore both pages: `cp "$FIX/reviews-23.json" "$FIX/comments-23.json" "$WORK/pages/"`.

**In `tests/loop-test.mjs`**, after the check at 2973, add a comment naming #144, R2-3 and the fixture. Read `code-spans-leading-space.json` as `lineBreaks` is read (2968), under names the block does not yet declare (`leadSpaces`, `leadRun`, `leadBody`):
- **(g)** `posted value: a path that begins with a space keeps it, as the span place writes`. Make a run with one finding per entry, `f('R1-k', 'correctness', { file: path, line })`, every one committed, as the check at 2971 runs `lineBreaks`. Its review body holds, for each entry, `\n- **R1-k** · correctness · low · confirmed · <span> · title R1-k\n`, `<span>` being the entry's `span`. The check also asserts that the fixture has four entries.

**Expected red:** (f), which reads this before the change:

```json
[["x.php",3],["a`b.php",4],["`x.php",7],["`x.php",8]]
```

(e) and (g) hold before it, since the writers are right. Each is seen red under a mutation:
- **For (e):** in `in_code`, take the leading spaces off first: `sub("^ +"; "") |` before `gsub`. Undo, then `cmp`.
- **For (g):** in `inCode`, use `String(value).trimStart()` for `String(value)`. Undo, then `cmp`.

### 2. The change

`scripts/redline-gh.sh`, `finding_lines` (658-659). Today the place part of its pattern reads:

```text
(?<run>`+) ?(?<file>.+?):(?<line>[0-9]+) ?\\k<run> · (?<tail>.*)$
```

Read the whole span between the runs, then take its padding off only when both ends carry it:

```text
(?<run>`+)(?<span>.+?)\\k<run> · (?<tail>.*)$")
                | . + (.span | if startswith(" ") and endswith(" ") then .[1:-1] else . end | capture("^(?<file>.+):(?<line>[0-9]+)$"))];
```

The rest of the pattern, before the run, is unchanged. A line whose span does not end in `:<line>` yields nothing and is dropped, as the pattern dropped it before.

This is the reader measured in `/tmp/redlinerepro/shaper-r2-144-pf-candidate.jq`:
- it gives the same output as the reader as it stands on every `prior-findings` fixture (PRs 10, 14 to 19, 22 to 26);
- it gives the same output on PR 27's;
- it reads all eleven path forms of `shape.md`'s table exactly.

The comment above it (655-657). After "with a space each side when it begins or ends with one." add the sentence below. It holds no apostrophe:

```text
The two spaces are taken off only together: the value ends in its line number, so a span that ends in a space was padded at both ends, and the leading space of a path is kept (#144, R2-3).
```

The header's `prior-findings` entry needs no change: it states the form a path is written in (41-45), which the reader now reads back exactly.

### 3. Docs

`scripts/redline-gh.sh` has no reader-facing change:
- the header and `docs/running.md`'s "What the workflow writes itself is posted as written" state the form a path is written in, which is unchanged;
- the reader now reads that form back exactly;
- `docs/scripts.md` is unchanged, as the header is.

Commit: `redline: R2-3 keep a path's own leading space in prior-findings, taking off only the padding both ends carry (#88)`.

## Task 5: Verification Gate

Gate steps 1 to 9: run `.claude/redline/checks.sh /Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-11-30-1327-144-review-round-2/redline/snapshot.json` until it exits 0; its JSON is the evidence.

Steps 10, 11, 12 and 13 stay as written:

- **10. Docs.** Each task above names its README or `docs/` section, or "no reader-facing change" with the reason, for every file it touches under `scripts/` and `workflows/`:
  - Task 2 touches no such file.
  - Task 3, `scripts/redline-gh.sh`: these sections, all updated in the task's commit:
    - `docs/scripts.md`, `redline-gh.sh`, the quoted header;
    - `docs/running.md`, "How the review is posted", "What each reader takes (#88)";
    - `docs/upgrading.md`, "Two Redline versions on one pull request (0.5.2, #88)".
  - Task 4, `scripts/redline-gh.sh`: no reader-facing change. The form a path is written in is unchanged and is stated in the header and in `docs/running.md`. `docs/scripts.md` is unchanged, as the header is.

  As built records each entry's commit.
- **11. Version.** `0.5.2` in `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` and `REDLINE_VERSION`, unchanged: the pull request bumped it, and no template body changes this round.
- **12. Standards retrospective.** The list under "Standards retrospective (proposed)" in `shape.md`, as the standards approver approves it.
  - It is applied after the finding commits, in its own commit: `redline: record the round 2 review lessons in the standards (#88)`.
  - Its files: `agent-os/standards/workflow/agents.md`, `agent-os/standards/testing/tests.md`, `agent-os/standards/process/docs-gate.md`.
  - Each edited line is read back in whole.
- **13. Spec folder.** `plan.md` gains an As built section in the last commit: `redline: record the as-built state of review round 2 for PR #144 (#88)`. It records:
  - each task's commit;
  - its red and green counts, read off the gate's summary lines;
  - every mutation run, with the cases it turned red;
  - the jq version (`jq --version`) of every red run and every mutation;
  - any existing check that followed a task, and why;
  - that shellcheck was left to CI.

  Any deviation is recorded under Decisions in `shape.md`. Its files: `agent-os/specs/2026-11-30-1327-144-review-round-2/plan.md`, `agent-os/specs/2026-11-30-1327-144-review-round-2/shape.md`.

## As built

Built by the round 2 implementer on 2026-11-30 and 2026-12-01 from `f031620`. Every red run and every mutation ran under `jq-1.8.2` (`jq --version`). Every count below is the harness's own summary line, read off the gate's kept result, except where run 1 says otherwise.

### Commits

| Task | Finding | Commit | Subject |
|---|---|---|---|
| 1 | spec | `2b48517` | `redline: save review round 2 spec for PR #144 (#88)` |
| 2 | R2-1 | `87edb7a` | `redline: R2-1 say how far a carried description's open fence reaches once its comment is moved into the review body (#88)` |
| 3 | R2-2 | `0abd3c9` | `redline: R2-2 say what is read of a title or a summary posted before 0.5.2 that holds a line break, and pin it (#88)` |
| 4 | R2-3 | `a9530fc` | `redline: R2-3 keep a path's own leading space in prior-findings, taking off only the padding both ends carry (#88)` |
| 5, step 12 | standards | `7ff560c` | `redline: record the round 2 review lessons in the standards (#88)` |
| 5, step 13 | as built | this commit | `redline: record the as-built state of review round 2 for PR #144 (#88)` |

R2-4 (declined) has no task and no commit.

### Gate runs

Each run is `.claude/redline/checks.sh` with this round's snapshot. Counts are loop (`tests/loop-test.mjs`) and gh (`tests/gh-test.sh`). Every other check exited 0 in every run but run 5 (see there). The machine was slow from run 3 on: a run's steps (setup from run 3, then validate and guard too) ran for many minutes each, against about 2.5 minutes for the whole of runs 1 and 2.

1. **Task 2 red** (HEAD `2b48517`): loop 2256 passed, 1 failed, (a). gh exited 0. Its summary line was not read: the gate's JSON leaves out a passing check's output, and the next run replaced the kept result.
2. **Task 3 red, and Task 2 green** (HEAD `87edb7a`): loop 2257 passed, 1 failed, (d) only, so (a) passed. gh 311 passed, 0 failed: (b) and (c) hold before the change, as planned.
3. **Task 3's mutation for (c)** (HEAD `87edb7a`, the `select` at 686 requiring `$root.path == $f.file`): gh 310 passed, 1 failed, (c) alone. It read `[["R1-1","app/a.php"],["R1-3","app/b.php"],["R2-1","app/c.php"],["R3-1","app/d.php"]]`, as the plan expected. No other case went red. Loop 2257 passed, 1 failed, (d). Undone, then `cmp` against the copy saved before the mutation: identical.
4. **Task 3 green** (HEAD `87edb7a`, Task 3 not yet committed): all nine checks exit 0. Loop 2258 passed, 0 failed; gh 311 passed, 0 failed.
5. **Task 4 red** (HEAD `0abd3c9`): gh 312 passed, 1 failed, (f), which read ``[["x.php",3],["a`b.php",4],["`x.php",7],["`x.php",8]]``, as the plan expected. (e) passed. Loop 2260 passed, 0 failed, so (g) passed. Both hold before the change, as planned. The background harness gave 37 passed, 2 failed: `a rerun's wait returns the new result, not the earlier one` (got 3, still running) and `a rerun's wait prints the new run's JSON`. That case's stub sleeps 2 s against a 240 s slice, so this was the machine's load. No file that harness reads changed this round, the baseline had no failure, and it passed in runs 6 and 7.
6. **Task 4's mutations for (e) and (g), seen together** (HEAD `0abd3c9`, the change in place):
   - With `sub("^ +"; "") |` before `gsub` in `in_code`: gh 312 passed, 1 failed, (e) alone. It read ``["`x.php:3`","``a`b.php:4``","`` `x.php:7 ``","`` `x.php:8 ``"]``. (f) passed with the change.
   - With `String(value).trimStart()` in `inCode`: loop 2259 passed, 1 failed, (g) alone.
   - Background 39 passed, 0 failed.
   - Both mutations undone. `cmp` of `scripts/redline-gh.sh` and `workflows/redline-loop.js` against the copies saved before: identical.
7. **After the standards commit** (HEAD `7ff560c`): `ok: true`, all nine checks exit 0. Loop 2260 passed, 0 failed; gh 313 passed, 0 failed; background 39 passed, 0 failed. `unexpected_files` and `uncommitted` are empty.

### What each task records

- **Task 2:** (a) was red before the change and green after (runs 1 and 2).
- **Task 3:** (b) and (c) held before the change, as planned, and (c) was seen red under the mutation in run 3. (d) was red before and green after (runs 2 and 4).
- **Task 4:** (e) and (g) held before the change, as planned, and each was seen red under its mutation in run 6. (f) was red before (run 5) and green with the change (runs 6 and 7).

### Existing checks that followed a task

None. No existing check changed its expectation, and none went red in any run of the built code. Run 5's two background failures were load, and that harness passed in runs 6 and 7.

### Docs (gate step 10)

| Task | File | Docs | Commit |
|---|---|---|---|
| 2 | none under `scripts/` or `workflows/` | `README.md`, Known limits, "Text posted before 0.5.2"; `docs/running.md`, "What is posted as read" | `87edb7a` |
| 3 | `scripts/redline-gh.sh` | `docs/scripts.md`, `redline-gh.sh`'s quoted header, the same lines as the header's; `docs/running.md`, "How the review is posted", "What each reader takes (#88)"; `docs/upgrading.md`, "Two Redline versions on one pull request (0.5.2, #88)" | `0abd3c9` |
| 4 | `scripts/redline-gh.sh` | no reader-facing change: the form a path is written in is unchanged, stated in the header and in `docs/running.md`, and the reader now reads it back exactly; `docs/scripts.md` unchanged, as the header is | `a9530fc` |

### Version (gate step 11)

`0.5.2`, unchanged in `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` and `REDLINE_VERSION`. Nothing under `.claude-plugin/` or `workflows/` differs from `f031620`.

### Standards retrospective (gate step 12)

The four edits the standards approver approved, applied in `7ff560c`:
- items 1 and 4 in `workflow/agents.md`, lines 50 and 48 (a period added after "(#88, Table C)" on line 50, as item 1 says);
- item 2 in `testing/tests.md`, line 22;
- item 3 in `process/docs-gate.md`, line 22.

Items 5 and 6 are already in a standard and change nothing. Each edited line was read back in whole. `tests.md` line 22's parentheses close as before: 14 pairs before the edit, 16 after, the two added being the new citations. No edit carries part of a finding's fix, so the commit names no finding.

### shellcheck

Tasks 3 and 4 change `scripts/redline-gh.sh` and `tests/gh-test.sh`. shellcheck is not on the implementer's allowlist, so it is left to CI's shellcheck job on the push.

### Deviations

Each is recorded under Decisions in `shape.md`, "Build deviations".
- **Task 2 and Task 4 were each committed before a green run of their own.** Task 2's green is run 2, Task 3's red run. Task 4's green is its mutation run (run 6, (f) with the change) and run 7, after the standards commit.
- **Task 3's header re-wrap** (`scripts/redline-gh.sh` and its copy in `docs/scripts.md`): the new text takes five lines within the entry's 99 columns and rejoins the unchanged lines at "a root". So one line, "its own comment, a root", is short. Both files hold the same lines.
- **Task 4's fixture** `tests/gh-fixtures/code-spans-leading-space.json` is laid out as `code-spans.json` is, one field a line, not one object a line as the plan's block shows. Its values are the plan's.
- **Task 4's loop check (g)** runs with no `moved` knob. The `lineBreaks` run passes `moved: ['R1-1']` for its reply check, and (g) checks no reply.
- **Run 3:** Task 3's `docs/upgrading.md` sentence was written while the run was past its loop step. The loop harness is the one harness that reads that file (`tests/gh-test.sh` names it only in a comment), so the run's counts are as they would have been without the edit.
