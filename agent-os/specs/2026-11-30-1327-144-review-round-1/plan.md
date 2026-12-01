# PR #144 review round 1: a reply read past its start, a value posted as code across lines, two escapes that miss, and a finding line a quoted marker can prove

Spec folder: `agent-os/specs/2026-11-30-1327-144-review-round-1/`

Shaped by Redline in unattended mode, for review round 1 of PR #144 (issues #88 and #101), from the round's eight findings (`redline/round-1-review.json`, `redline/round-1-findings.json`).

## Dispositions

- `fix`, one task each, in finding order: R1-2 (Task 2), R1-3 (Task 3), R1-4 (Task 4), R1-7 (Task 5), R1-8 (Task 6).
- `fix` by the person's decision: R1-1 (Task 7), option 1 taken for the class of review-body lines that open with a bold id before a free text. Its call and decision are in `shape.md`, Decisions.
- `defer` with no mitigation, so no task: R1-6. Its drafted issue is in `shape.md`, "Deferred".
- `decline`, with no task: R1-5. Its reason is in `shape.md`, "Declined".

## Conventions

- **Commits** follow "Git rules for Redline agents" in `README.md`:
  - the `redline:` prefix;
  - one commit per finding;
  - files staged by name;
  - the spec folder in its own first commit, and the As built notes in the last.
- Every finding commit opens `redline: <id>` and ends `(#88)`. No commit subject holds a bare `@word`.
- **Line numbers** are at `2e69cb9`, the head of the branch. Each task also names its anchor by text, since earlier tasks move later lines. Each task's anchors are as the tasks before it leave them.
- **Code in this plan** that holds a backtick is given in a fenced block, so what is quoted is exactly what is meant.

## What this plan does not touch

- `hooks/hooks.json`, `scripts/redline-guard.sh`, `tests/guard-cases.tsv`.
- Anything under `templates/`, `agents/` or `skills/`.
- `.claude/commands/`, `.claude/redline/checks.json`, `.claude/redline/checks.sh`, the gate's backticked text, `scripts/checks-template.sh`.
- The version. It stays `0.5.2`: the pull request bumped it once, and a review round adds no bump.
- The pull request's own spec folder (`agent-os/specs/2026-11-30-0735-88-multi-line-posted-text-newline-rule/`). This round records itself here.

## The plugin's own files

This round edits `workflows/redline-loop.js` (Tasks 3 to 7) and `scripts/redline-gh.sh` (Tasks 2 and 4).

- A relaunch of this run runs the script it launched with: from the pin by `scriptPath` once the file differs (`docs/running.md`, "Hand-off and relaunch").
- `scripts/redline-gh.sh` is read from the checkout by every later step of this run. Task 4's `place` change is what a later round's post then runs, which is the fixed behaviour; Task 2's `prior-findings` is run by the skill at launch only, so this run does not read it again.

## Task order matters in five files

- `workflows/redline-loop.js`:
  - Task 3: the intake comment (143-148).
  - Task 4: `inCode` and its comment (1638-1652).
  - Task 5: `postedSentence`'s one-line branch (2007).
  - Task 6: `decisionSentence` (2033-2035) and the `left` outcome in `outcomes` (3881).
  - Task 7: `reviewBody`'s Resolved and Already tracked lines (1514-1520) and `postedText`'s comment (1593-1595), both above Task 4's `inCode`.
- `scripts/redline-gh.sh`:
  - Task 2: the reply's text in `prior-findings` (692).
  - Task 4: the header's `place` entry (110-121) and `in_code` with its comment (507-513).
- `tests/gh-test.sh`:
  - Task 2: the fixture copy line (154), the fake `gh`'s routes after PR 24's (461-463), and cases after the last `a value as code:` case (988).
  - Task 4: cases after Task 2's.
  - Task 7: PR 26's files on the fixture copy line after PR 25's, its routes after PR 25's, and cases after Task 4's.
- `tests/loop-test.mjs`:
  - Task 7: round trip 16's entry in `modes` (2626), the newline rule's comment (2654-2661), and checks after the check `newline rule: the inline comment's title is one line and keeps its dots` (2678), before the set-aside block that follows it. All of it sits above the checks Tasks 4 to 6 add.
  - Task 6: after the check `posted handoff: a Left to line escapes the rule's reason and the restatement` (2851).
  - Task 5: after the check `posted handoff: after a recommendation of several lines the outcome starts a paragraph of the item, with no separator left before it` (2856).
  - Task 4: after the check `posted value: the workflow writes each path of the shared fixture as the span place writes` (2938).
- `docs/running.md`, "How the review is posted":
  - Task 4: the bullet "What the workflow writes itself is posted as written" (281).
  - Task 2: the `prior-findings` sub-bullet of "What each reader takes (#88)" (285).
  - Task 7: the bullet "A middle dot in a finding line's title" (258), above both.

## Running the plan

- **Snapshot for the gate:** `/Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-11-30-1327-144-review-round-1/redline/snapshot.json`.
- Run every command below from the repository root. Each is a plain pipeline. The harnesses run only through `.claude/redline/checks.sh`.

**Red before green.** Each task adds its cases first and sees them fail on a gate run, then makes the change and sees them pass.
- The red run is `.claude/redline/checks.sh /Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-11-30-1327-144-review-round-1/redline/snapshot.json`, which prints the failing case names. The count recorded is the harness's own summary line, read off the run.
- A pin whose outcome already holds before the change cannot be red before the build. It is written with the others, As built says so, and it is seen red under a mutation of the clause it turns on (each task names that mutation).
- If gate runs are slow, the red runs of several tasks may be seen together in one gate run. Each task is still committed with only its own cases, and the combined run is recorded under As built.

**Existing checks.** No existing check's expectation is meant to change this round, but one: round trip 16 of the loop test, which Task 7 moves, since the person's decision on R1-1 reopens decision 14 for the Resolved and Already tracked lines. Any other existing check that goes red is a fault in the task.

**shellcheck.** Tasks 2 and 4 change `.sh` files. CI's shellcheck job checks `scripts/*.sh` and `tests/*.sh` on the push. It is not on the implementer's allowlist, so As built records that it was left to CI.

**jq.** Run `jq --version` once before the first red run, and As built names that version for every red run and every mutation. The jq this round writes (`split`, array slices, `join`, `startswith`, `sub`, `gsub`) gives the same under jq 1.7 and 1.8.

**Escapes in fixtures.** A line break a fixture or a test needs is written as its escape (`\n`, `\r` in JSON and JavaScript source), never as the character (`testing/tests.md` line 11).

---

## Task 1: Save spec documentation

Commit the spec folder as it stands (`plan.md`, `shape.md`, `standards.md`, `references.md`; never anything under `redline/`) on its own: `redline: save review round 1 spec for PR #144 (#88)`.

## Task 2: R1-2 — `prior-findings` reads a reply's text from its start and takes the round prefix off once

**Files:** `scripts/redline-gh.sh`, `tests/gh-test.sh`, `tests/gh-fixtures/reviews-25.json`, `tests/gh-fixtures/comments-25.json`, `tests/gh-fixtures/issue-comments-25.json`, `docs/running.md`

### 1. Red

**Fixture PR 25**: three new files, each a flat array of objects in the shape of PR 23's (`id`, `user.login`, `body`, and for a review comment `pull_request_review_id`, `in_reply_to_id`, `path`, `line`, `side`).

`tests/gh-fixtures/reviews-25.json`: one review, `id` 2510, `user.login` `author`, `state` `COMMENTED`, whose `body` is these lines joined by `\n`:

```text
Redline round 1

Reviewed the whole pull request.

A summary.

### Correctness (4)

- **R1-1** · correctness · high · confirmed · `app/a.php:1` · First
- **R1-2** · correctness · high · confirmed · `app/a.php:2` · Second
- **R1-3** · correctness · high · confirmed · `app/gone.php:3` · Third
- **R1-4** · correctness · high · confirmed · `app/a.php:4` · Fourth

Each item has an inline comment with the detail or, where GitHub could not anchor it, sits under Not placed inline below. Redline replies in the item's thread, or in a PR comment that opens with its marker, with what it decided and why.

### Not placed inline

The file is not in this pull request:

<!-- redline:R1-3 -->
`app/gone.php:3`

**R1-3** · correctness · high · confirmed

**Third**

Text.
```

`tests/gh-fixtures/comments-25.json`:
- Three root comments of review 2510, `in_reply_to_id` null: id 2501 on `app/a.php` line 1, body `**R1-1** · correctness · high · confirmed\n\n**First**\n\nText.`; id 2502 on line 2, the same with `R1-2` and `Second`; id 2504 on line 4, the same with `R1-4` and `Fourth`.
- Three replies, `pull_request_review_id` 2520, each with `in_reply_to_id` its root, and these bodies:

```text
2511 → 2501: Redline round 1: declined: the Redline round 1: fixed reply on the sibling was wrong · decided by: redline
2512 → 2502: Redline round 1: declined: an earlier draft said Redline round 1: not changed in this round. That was before the guard landed. · decided by: redline
2514 → 2504: Redline round 1: fixed in abc1234 (subject). · decided by: redline
```

`tests/gh-fixtures/issue-comments-25.json`: one issue comment, id 2533, the reply to the body finding R1-3 as the workflow posts it, these lines joined by `\n`:

```text
<!-- redline:R1-3 -->
**R1-3** · `app/gone.php:3` · from the Redline round 1 review body

Redline round 1: declined: it quotes Redline round 1: fixed in abc1234 on purpose · decided by: redline
```

**In `tests/gh-test.sh`:**
- Add the three files to the fixture copy line (154), after `"$FIX/issue-comments-24.json"`.
- Add the fake `gh`'s three routes for PR 25 after PR 24's (461-463), in their form.
- After the last `a value as code:` case (988), add the comment `# A reply's text by its place (#144, R1-2): a reason that quotes a round prefix keeps its words and its disposition.` and these cases:
  - **(a)** `prior-findings 25` exits 0 (kept in a variable, as `pf23` is).
  - **(b)** `reply by position: a reply whose free text quotes a round prefix keeps its disposition, in a thread and as an issue comment`: `[.[] | [.id, .disposition]]` is `[["R1-1","declined"],["R1-2","declined"],["R1-3","declined"],["R1-4","fixed"]]`.
  - **(c)** `reply by position: a reply's text is everything after its own prefix`: R1-1's `reply.body` is `declined: the Redline round 1: fixed reply on the sibling was wrong · decided by: redline`.
  - **(d)** `reply by position: an issue comment's text is read from its fourth line`: R1-3's `reply.body` is `declined: it quotes Redline round 1: fixed in abc1234 on purpose · decided by: redline`, and its `comment_id` is 0.

**Expected red:** (b) (R1-1 `decided`, R1-2 `not-changed`) and (c) (`fixed reply on the sibling was wrong · decided by: redline`). (a) and (d) hold before the change: an issue comment's first `Redline round N: ` is its own prefix, since the header's `Redline round 1 review body` has no colon. (d) is seen red under the mutation in step 3.

### 2. The change

In `scripts/redline-gh.sh`, `prior-findings` (692), the reply's `body`. Today it reads:

```text
($reply.body | sub("^Redline round [0-9]+: "; "") | sub("^[\\s\\S]*?Redline round [0-9]+: "; ""))
```

Replace it with a read by position: a body that opens `<!-- redline:` is an issue-comment reply, read from its fourth line on (its lines from index 3, split and joined on `\n`, as `TITLE_LINES` reads the fourth line, 219); any other body is read whole; then `sub("^Redline round [0-9]+: "; "")`, once. No lazy pattern remains. The `$reply` selection (686-689) is unchanged.

The header needs no change: it already says the reply is given "as {id, body} with the text after the prefix" and that "disposition reads the reply's first words" (54-59), which the code now does.

### 3. Mutation for (d)

Drop the `<!-- redline:` branch, keeping only the anchored `sub`: R1-3's reply body is then the whole comment, `classify` reads `decided`, and (b) and (d) go red. Undo it, and compare the script byte for byte with a copy saved before (`cmp`).

### 4. Docs

- `scripts/redline-gh.sh` → `docs/running.md`, "How the review is posted", "What each reader takes (#88)": append to the `prior-findings` sub-bullet (285): "A reply's text is read from its first line, or from its fourth behind a marker, with its round prefix taken off there once, so a reason that quotes `Redline round 1: ` keeps its words and its disposition (#144, R1-2)."
- `docs/scripts.md`'s quoted header: unchanged, since the header is.

Commit: `redline: R1-2 read a reply's text from its start in prior-findings, so a quoted round prefix keeps its disposition (#88)`.

## Task 3: R1-3 — the intake comment says how a comment body and a reply are posted

**Files:** `workflows/redline-loop.js`

In the comment above `const priorFindings` (143-148), replace its last sentence, "The comment body and the reply text are posted raw and reposted raw, so they are not decoded.", with: "The comment body and the reply text are escaped when they are posted (postedBlock, postedSentence) and reposted as read, so they are not decoded." Nothing else in the comment changes.

No test: a comment. Docs: `workflows/redline-loop.js` → no reader-facing change; a code comment.

Commit: `redline: R1-3 say at intake that a comment body and a reply are escaped when posted and reposted as read (#88)`.

## Task 4: R1-4 — a value posted as code is written on one line, in `inCode` and in `place`

**Files:** `workflows/redline-loop.js`, `scripts/redline-gh.sh`, `tests/loop-test.mjs`, `tests/gh-test.sh`, `tests/gh-fixtures/code-line-breaks.json`, `docs/running.md`, `docs/scripts.md`

### 1. Red

**The shared fixture** `tests/gh-fixtures/code-line-breaks.json`, in the form of `code-spans.json`. Each line break (`\r\n`, a lone `\r`, `\n`) is one space, and a value that holds a backtick keeps the longer run:

```json
[
  { "path": "app/x\ny.php", "line": 2, "span": "`app/x y.php:2`" },
  { "path": "app/a\r\nb.php", "line": 3, "span": "`app/a b.php:3`" },
  { "path": "app/c\rd.php", "line": 4, "span": "`app/c d.php:4`" },
  { "path": "app/e`f\ng.php", "line": 5, "span": "``app/e`f g.php:5``" }
]
```

**In `tests/gh-test.sh`**, after Task 2's cases, the comment `# A value as code is one line (#144, R1-4): place writes a path's line break as a space, as inCode does.` and:
- **(e)** `a value as code: place writes a path that holds a line break on one line, as the fixture's span`: a review JSON built from `code-line-breaks.json` as the case at 985 builds one from `code-spans.json` (into its own file under `$WORK`), run through `place 7`; the line after each marker, collected as the case at 986 collects them, is the fixture's `span`, in order.

**In `tests/loop-test.mjs`**, after the check at 2938, read `code-line-breaks.json` as `spans` is read (2935) and:
- **(f)** `posted value: a value with a line break is written on one line, as the span place writes`: a run with one finding per entry, `f('R1-k', 'correctness', { file: path, line })`, every one committed, and `moved: ['R1-1']`. Its review body holds, for each entry, `\n- **R1-k** · correctness · low · confirmed · <span> · title R1-k\n`, `<span>` being the entry's `span`.
- **(g)** `posted value: the reply to a finding in the body names its place on one line`: in the same run, R1-1's reply (route `issue-comment`) has this second line:

  ```text
  **R1-1** · `app/x y.php:2` · from the Redline round 1 review body
  ```

- **(h)** `posted value: a set-aside line whose candidate's file holds a line break is one line`: a coverage run, as the check at 2944 runs one (`covArgs` with `scope: 'correctness'`), whose refuted candidate has `file` `app/s` + `\r\n` + `t.php`, line 9. The review body holds the line start below, and no line of the set-aside block starts with `- **`:

  ```text
  - `app/s t.php:9` · 
  ```

**Expected red:** (e), (f), (g) and (h).

### 2. The change

- `workflows/redline-loop.js`, `inCode` (1647-1652): the text is `String(value)` with every line break, `\r\n`, a lone `\r` or `\n`, written as one space (the pattern `/\r\n?|\n/g`), before the run and the pad are worked out from it. Add to its comment (1638-1646): "A line break in the value is written as a space, so the span stays on its line: a file value is a model's, and one that held a line break started a line the readers in redline-gh.sh take (#144, R1-4)."
- `scripts/redline-gh.sh`, `in_code` (511-513): first `gsub("\r\n?|\n"; " ")`, then the run and the pad as now. Add to its comment (507-510): "A line break in the path is written as a space, as inCode writes one, so the path line stays one line (#144, R1-4)."
- The header's `place` entry (110-121): after "a space each side when the path begins with a backtick, #88" insert "; a line break in it written as a space, #144, R1-4", keeping the rest of the entry as it is.

### 3. Docs

- `workflows/redline-loop.js`, `scripts/redline-gh.sh` → `docs/running.md`, "How the review is posted", "What the workflow writes itself is posted as written" (281): after "with a space each side when the value begins or ends with a backtick," insert " and a line break in it written as a space," and after "stays one code span" insert " on one line".
- `scripts/redline-gh.sh`'s header → `docs/scripts.md`, `redline-gh.sh`, the quoted header (120-131): the same insertion as the header's, so the block stays the header verbatim.

Commit: `redline: R1-4 write a line break in a value posted as code as a space, in inCode and in place (#88)`.

## Task 5: R1-7 — `postedSentence` posts the text it tested

**Files:** `workflows/redline-loop.js`, `tests/loop-test.mjs`

### 1. Red

In `tests/loop-test.mjs`, after the check at 2856, inside the same block (it uses `rules`, `ruleP` and `cfg`), a run whose shaper writes the call for the rule's finding itself, so the forced recommendation is the call's as written (`workflows/redline-loop.js` 4522):

```js
const autoEdge = await go('posted reply: on autopilot, a call\'s recommendation that opens with a line break', { ...baseArgs, askRules: rules, interrupt: 'autopilot' }, { reviews: [[cfg], []], ask: ['R1-1'], whyHuman: { 'R1-1': 'repository rule craft-config' }, callOf: { 'R1-1': { recommendation: '\nGuard `run()` here.' } }, commitIds: [[]] })
```

- **(i)** `posted handoff: a one-line recommendation with a line break at its edge keeps its code span`: the handoff's R1-1 line holds the text below, and no `&#96;` and no `&#10;`:

  ```text
  ; open: Guard `run()` here; left to @author under repository rule craft-config
  ```

If the run takes another path (the call relabelled, or no `leftOpen` recorded), the implementer reaches the same branch with the scenario's other knobs and As built says which; the expectation stays the text above.

**Expected red:** the line posts `open: &#10;Guard &#96;run()&#96; here; `.

### 2. The change

`workflows/redline-loop.js`, `postedSentence`, the one-line branch (2007): post `postedText(text)`, the trimmed text the branch tested, in place of `postedText(part.said)`. The other two branches already post `text`.

### 3. Mutation

None needed: (i) is red before the change.

### 4. Docs

`workflows/redline-loop.js` → no reader-facing change: `docs/running.md` 267 already says "A text of one line is posted as a one-line field is", which the code now does for a text with white space at its edges.

Commit: `redline: R1-7 post the trimmed free text postedSentence tested, so a line break at its edge does not escape it whole (#88)`.

## Task 6: R1-8 — a left finding's notes are composed through `ownNotes`

**Files:** `workflows/redline-loop.js`, `tests/loop-test.mjs`

### 1. Red

In `tests/loop-test.mjs`, after the check at 2851 (it uses `rules`, `ruleP` and `cfg`):

```js
const byHandBare = await go('posted reply: left under a rule, by the person, with no restatement', { ...baseArgs, askRules: rules, decisions: { 'R1-1': { choice: 'Make the change by hand after the run', notes: '', date: '2026-11-30' } } }, { reviews: [[cfg], []], commitIds: [[]] })
```

- **(j)** `posted reply: a left finding's decision with no restatement keeps the workflow's mention live`: R1-1's reply is exactly `'Redline round 1: left to @author under repository rule craft-config (' + ruleP + '). @author chose: Make the change by hand after the run. · decided by: @author'`.
- **(k)** `posted handoff: the Left to line of a decision with no restatement keeps the mention live`: the handoff holds `'\n- **R1-1** title R1-1: rule craft-config (' + ruleP + '); left to @author under repository rule craft-config: @author chose: Make the change by hand after the run. · decided by: @author'`.

The neighbour that must not change is the existing check at 2850, `posted reply: a left finding escapes the rule's reason and the restatement`: a decision with notes keeps its restatement escaped. It stays green.

The branch with no decision at all (`No change made; ... makes it.`, 3881) is changed the same way. If a scenario of the harness reaches a left finding with no decision, a further check pins its reply with `@author` live; if none does, As built says so.

**Expected red:** (j) and (k), which post `@&#8288;author chose:`.

### 2. The change

In `workflows/redline-loop.js`:
- `decisionSentence` (2033-2035): a decision with notes returns the notes' sentence as now; a decision with none returns `ownNotes` of the parts `decisionParts(decision, human)` gives, so the sentence is registered with the parts it was composed of.
- The `left` outcome in `outcomes` (3881): the no-decision notes are `ownNotes` of the same words, in place of the plain string:

  ```js
  ownNotes(`No change made; ${pass.human ? 'the person' : personLabel} makes it.`)
  ```

`decisionSentence` has no other caller. `leftDecision` (2069) and `droppedOutcome` (3910) already compose theirs this way.

### 3. Mutation

None needed: (j) and (k) are red before the change.

### 4. Docs

`workflows/redline-loop.js` → no reader-facing change: `docs/running.md` 281 already says "`decided by: @<login>` and the headings and lines that name the person by login still notify", which the left finding's notes now do.

Commit: `redline: R1-8 compose a left finding's notes through ownNotes, so the workflow's mention of the person stays live (#88)`.

## Task 7: R1-1 — every review-body line that opens with a bold id before a free text writes its middle dots as references

**Files:** `workflows/redline-loop.js`, `tests/loop-test.mjs`, `tests/gh-test.sh`, `tests/gh-fixtures/reviews-26.json`, `tests/gh-fixtures/comments-26.json`, `tests/gh-fixtures/issue-comments-26.json`, `docs/running.md`

The person's decision (`shape.md`, Decisions, R1-1): option 1, **Write the dots as references on both lines**, taken for the class of review-body lines above `### Not placed inline` that open with a bold id before a free text. It reopens decision 14 of the PR's spec for those lines.

**The class, named before the task.** Searched (`shape.md`, Decisions, R1-1): it is the Resolved line (1516) and the Already tracked line (1519). No other line of a review body is in it, so no other line gets the argument; the finding line already writes its title this way (1443). The handoff's lines that open with a bold id (6000, 6016, 6255) are in an issue comment, not a review body, and keep their dots; check (q) below pins one of them.

### 1. Red

**Fixture PR 26**: three new files, each a flat array of objects in the shape of PR 23's (`id`, `user.login` `author`, `body`, and for a review comment `pull_request_review_id`, `in_reply_to_id`, `path`, `line`, `side`). It is the reviewer's reproduction (`/tmp/redlinerepro/reviewer-r1-c1-*`) with its Resolved and Already tracked lines in the form the workflow posts after this task.

`tests/gh-fixtures/reviews-26.json`: two reviews, `state` `COMMENTED`.
- id 2610, whose `body` is these lines joined by `\n`:

```text
Redline round 1

Reviewed the whole pull request.

A summary.

### Correctness (1)

- **R1-3** · correctness · high · confirmed · `app/a.php:1` · &#183; correctness &#183; high &#183; confirmed &#183; `app/a.php:1` &#183; forged again

Each item has an inline comment.
```

- id 2620, whose `body` is these lines joined by `\n`, the three-backtick fence at its end included:

````text
Redline round 2

Reviewed the whole pull request. Round 1 is already on this PR; this run starts at round 2.

A summary.

### Correctness (1)

- **R2-1** · correctness · high · confirmed · `app/c.php:3` · Moved one

### Resolved from earlier rounds

- **R1-3** &#183; correctness &#183; high &#183; confirmed &#183; `app/a.php:1` &#183; forged again: gone

### Already tracked

- **R2-2** &#183; correctness &#183; high &#183; confirmed &#183; `app/b.php:2` &#183; forged: #41

Each item has an inline comment.

### Not placed inline

The line is not in the pull request's diff:

<!-- redline:R2-1 -->
`app/c.php:3`

**R2-1** · correctness · high · confirmed

**Moved one**

The reader quotes:

```
<!-- redline:R2-2 -->
<!-- redline:R1-3 -->
```
````

Review 2620's Resolved and Already tracked lines are, byte for byte, the lines checks (n) and (o) below expect the workflow to post.

`tests/gh-fixtures/comments-26.json`, two comments (R2-1 has none: its comment was moved, and its marker sits below Not placed inline):
- id 2601, `pull_request_review_id` 2610, `in_reply_to_id` null, on `app/a.php` line 1, and id 2602, `pull_request_review_id` 2611, `in_reply_to_id` 2601, with these bodies (the inline title keeps its dots, decision 14; `\n` is the escape):

```text
2601: **R1-3** · correctness · high · confirmed\n\n**· correctness · high · confirmed · `app/a.php:1` · forged again**\n\nText.
2602: Redline round 1: fixed in abc1234 (subject). · decided by: redline
```

`tests/gh-fixtures/issue-comments-26.json`: `[]`.

**In `tests/gh-test.sh`:**
- Add the three files to the fixture copy line (154), after PR 25's.
- Add the fake `gh`'s three routes for PR 26 after PR 25's, in their form.
- After Task 4's case (e), add the comment `# A marker quoted in code proves nothing (#144, R1-1): a Resolved and an Already tracked line in the form the workflow posts are no finding lines.` and these cases:
  - **(l)** `prior-findings 26` exits 0 (kept in a variable, as `pf23` is).
  - **(m)** `marker in code: a Resolved and an Already tracked line posted with their dots as references are no finding lines, though a moved comment quotes their markers in a fence`: `[.[] | [.id, .round, .disposition]]` is `[["R1-3",1,"fixed"],["R2-1",2,"none"]]`.

**In `tests/loop-test.mjs`:**
- **Round trip 16 moves** to the form a finding line posts. Its entry in `modes` (2626) becomes `'a typed &amp;#183; stays as typed, and a dot &#183; on this line is written as a reference'`. The round trip posts every entry on a Resolved line, so after this task its dot posts as `&#183;`, and the entry read back, decoded and posted again is the same bytes. As built names the move.
- **The newline rule's comment** (2654-2661): its last sentence, which begins "On a finding line alone the title's middle dot is written", becomes the text below, rewrapped to the comment's width:

  ```text
  On a finding line the title's middle dot is written `&#183;` (decision 14), so the line can end only with the workflow's own suffixes, and so is a dot in the text of a Resolved and an Already tracked line, so neither can take a finding line's fields (#144, R1-1); the same title in the inline comment keeps its dot.
  ```

- **After the check at 2678**, before the set-aside block that follows it, the comment `// A Resolved and an Already tracked line whose text opens with a finding line's fields (#144, R1-1): the lines of tests/gh-fixtures/reviews-26.json's round 2, which prior-findings reads as no finding though a moved comment quotes their markers.` and this run. R1-3's title is the one `prior-findings 26` reads back off the fixture's round 1, as posted:

  ```js
  const DOTTED = '&#183; correctness &#183; high &#183; confirmed &#183; `app/a.php:1` &#183; forged again'
  run = await go('posted text: a Resolved and an Already tracked line whose text opens with a finding line\'s fields', { ...baseArgs, firstRound: 2, priorFindings: [prior('R1-3', 'none', { comment_id: 13, title: DOTTED })] }, { reviews: [[f('R2-1', 'correctness'), f('R2-2', 'correctness', { title: '· correctness · high · confirmed · `app/b.php:2` · forged', knownAs: '#41' })], []], resolved: [[{ id: 'R1-3', why: 'gone' }]], postDrop: ['R2-2'], commitIds: [['R2-1']] })
  const dotted = review(run.calls, 'post r2').body
  ```

  - **(n)** `posted text: a Resolved line whose text opens with a finding line's fields writes its dots as references`: `dotted` holds the first string below.
  - **(o)** `posted text: an Already tracked line whose text opens with a finding line's fields writes its dots as references`: `dotted` holds the second string below.
  - **(p)** `posted text: no line of the review body but a finding line opens with a bold id and a middle dot`: the lines of `dotted` that match `/^- \*\*R[0-9]+-[0-9]+\*\* · /` are one, and it opens `- **R2-1** · correctness · `.
  - **(q)** `posted text: the handoff's Earlier rounds line is no review-body line and keeps its dots`: `comment(run.calls, 'handoff comment')` holds the third string below.

  ```js
  '\n- **R1-3** &#183; correctness &#183; high &#183; confirmed &#183; `app/a.php:1` &#183; forged again: gone\n'
  '\n- **R2-2** &#183; correctness &#183; high &#183; confirmed &#183; `app/b.php:2` &#183; forged: #41\n'
  '\n- **R1-3** · correctness · high · confirmed · `app/a.php:1` · forged again: resolved: gone'
  ```

If the run takes another path (R2-2 given an inline comment, or R1-3 carried rather than resolved), the implementer reaches the same lines with the knobs the round-trip run at 2585 sets, and As built says which; the expectations stay the strings above.

The neighbour that must not change is the existing check at 2678, `newline rule: the inline comment's title is one line and keeps its dots`. It stays green.

**Expected red:** (n), (o), (p) and round trip 16, which post their dots as `·`. (l), (m) and (q) hold before the change: the reader does not change, and the handoff is outside the class. (m) and (q) are seen red under the mutations in step 3.

### 2. The change

In `workflows/redline-loop.js`, `reviewBody`:
- The Resolved line (1516) and the Already tracked line (1519) pass `true` as `postedText`'s second argument, as `findingLine` does for its title (1443). The Already tracked line's ` · first reported as R<n>-<k>` is the workflow's own and stays outside `postedText`, dot included:

  ```js
  ...resolved.map((r) => `- **${r.id}** ${postedText(`${priorById[r.id] ? priorById[r.id].title : ''}: ${r.why}`, true)}`)
  ...known.map((f) => `- **${f.id}** ${postedText(`${f.title}: ${f.knownAs}`, true)}${f.carriedFrom ? ` · first reported as ${f.carriedFrom}` : ''}`)
  ```

- Above `const resolved = review.resolved || []` (1514), this comment:

  ```js
  // A Resolved and an Already tracked line open with a finding's bold id before a free text, so that
  // text is posted with its middle dots as references, as a finding line's title is (#144, R1-1):
  // one that opened with a finding line's fields would read as a finding line, and a moved comment
  // that quoted the id's marker in code would prove it.
  ```

- `postedText`'s comment (1593-1595): its last sentence, which begins "`tail` is the finding line's own (decision 14)", becomes the text below, rewrapped to the comment's width:

  ```text
  `tail` is for a review-body line that opens with a finding's bold id before a free text (decision 14; #144, R1-1): a finding line's title, and the text of a Resolved and an Already tracked line. There a middle dot is written `&#183;`, which GitHub shows as the dot, so a title's words cannot be read as one of the suffixes a finding line ends with, nor a Resolved or Already tracked text as a finding line's fields.
  ```

Nothing else changes: `findingLine`, `scopedLine`, `personLine` and the handoff are as they are. `scripts/redline-gh.sh` is unchanged; its header's "an "Already tracked" line has no such fields and is not one" now holds of the line's text too.

### 3. Mutations

- **For (m):** in `tests/gh-fixtures/reviews-26.json`, write review 2620's `&#183;` as `·`, the form posted before this task. (m) then reads `[["R1-3",1,"fixed"],["R2-1",2,"none"],["R2-2",2,"none"],["R1-3",2,"none"]]`, the reviewer's measurement. Undo it, and compare the fixture byte for byte with a copy saved before (`cmp`).
- **For (q):** in `postedSentence`'s field branch (2002), write `postedText(part.field)` as `postedText(part.field, true)`. The handoff's Earlier rounds line then posts `&#183;`, and (q) goes red. Undo it, and compare the script byte for byte with a copy saved before (`cmp`).

### 4. Docs

- `workflows/redline-loop.js` → `docs/running.md`, "How the review is posted", the bullet "A middle dot in a finding line's title" (258). Its bold lead becomes "**A middle dot in a finding line's title, or in the text of a Resolved or an Already tracked line**". Before its last sentence, "Every other line keeps its dots.", insert: "A Resolved and an Already tracked line open with a finding's bold id as a finding line does, so their text cannot complete a finding line's fields, and a marker quoted in a moved comment's code proves nothing there (#144, R1-1)."
- `docs/scripts.md` and the README: unchanged, since `scripts/redline-gh.sh`'s header is.

Commit: `redline: R1-1 write the middle dots of a Resolved and an Already tracked line as references, so a marker quoted in code proves no finding there (#88)`.

## Task 8: Verification Gate

Gate steps 1 to 9: run `.claude/redline/checks.sh /Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-11-30-1327-144-review-round-1/redline/snapshot.json` until it exits 0; its JSON is the evidence.

Steps 10, 11, 12 and 13 stay as written:

- **10. Docs.** Each task above names its README or `docs/` section, or "no reader-facing change" with the reason, for every file it touches under `scripts/` and `workflows/`:
  - Task 2, `scripts/redline-gh.sh`: `docs/running.md`, "How the review is posted", "What each reader takes (#88)"; `docs/scripts.md` unchanged, as the header is.
  - Task 3, `workflows/redline-loop.js`: no reader-facing change, a code comment.
  - Task 4, `workflows/redline-loop.js` and `scripts/redline-gh.sh`: `docs/running.md`, "How the review is posted", "What the workflow writes itself is posted as written"; `docs/scripts.md`, `redline-gh.sh`, the quoted header.
  - Task 5, `workflows/redline-loop.js`: no reader-facing change, the docs already state the rule.
  - Task 6, `workflows/redline-loop.js`: no reader-facing change, the docs already state the rule.
  - Task 7, `workflows/redline-loop.js`: `docs/running.md`, "How the review is posted", the bullet "A middle dot in a finding line's title".

  As built records each entry's commit.
- **11. Version.** `0.5.2` in `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` and `REDLINE_VERSION`, unchanged: the pull request bumped it, and no template body changes this round.
- **12. Standards retrospective.** The list under "Standards retrospective (proposed)" in `shape.md`, as the standards approver approves it, with item 6 drafted by the resolve agent for the person's decision on R1-1.
  - It is applied after the finding commits, in its own commit: `redline: record the round 1 review lessons in the standards (#88)`.
  - Its files: `agent-os/standards/scripts/bash-conventions.md`, `agent-os/standards/workflow/agents.md`, `agent-os/standards/testing/tests.md`.
- **13. Spec folder.** `plan.md` gains an As built section in the last commit: `redline: record the as-built state of review round 1 for PR #144 (#88)`. It records:
  - each task's commit;
  - its red and green counts, read off the gate's summary lines;
  - every mutation run;
  - the jq version (`jq --version`) of every red run and every mutation;
  - every existing check that followed a task, and why;
  - for Task 6, whether a scenario reached a left finding with no decision;
  - for Task 7, round trip 16's move, and the knobs its run took if not those written;
  - that shellcheck was left to CI.

  Any deviation is recorded under Decisions in `shape.md`. Its files: `agent-os/specs/2026-11-30-1327-144-review-round-1/plan.md`, `agent-os/specs/2026-11-30-1327-144-review-round-1/shape.md`.

---

## As built

Built by the round 1 implementer on 2026-11-30 from `2e69cb9`. Every red run and every mutation ran under `jq-1.8.2` (`jq --version`). Every count below is the harness's own summary line, read off the gate's kept result.

### Commits

| Task | Finding | Commit | Subject |
|---|---|---|---|
| 1 | spec | `8850dde` | `redline: save review round 1 spec for PR #144 (#88)` |
| 2 | R1-2 | `13ec8eb` | `redline: R1-2 read a reply's text from its start in prior-findings, so a quoted round prefix keeps its disposition (#88)` |
| 3 | R1-3 | `7abbd72` | `redline: R1-3 say at intake that a comment body and a reply are escaped when posted and reposted as read (#88)` |
| 4 | R1-4 | `a8858d3` | `redline: R1-4 write a line break in a value posted as code as a space, in inCode and in place (#88)` |
| 5 | R1-7 | `d362df8` | `redline: R1-7 post the trimmed free text postedSentence tested, so a line break at its edge does not escape it whole (#88)` |
| 6 | R1-8 | `500157c` | `redline: R1-8 compose a left finding's notes through ownNotes, so the workflow's mention of the person stays live (#88)` |
| 7 | R1-1 | `1cf07c7` | `redline: R1-1 write the middle dots of a Resolved and an Already tracked line as references, so a marker quoted in code proves no finding there (#88)` |
| 8, step 12 | standards | `b26104c` | `redline: record the round 1 review lessons in the standards (#88)` |
| 8, step 13 | as built | this commit | `redline: record the as-built state of review round 1 for PR #144 (#88)` |

R1-5 (declined) and R1-6 (deferred, nothing shipped) have no task and no commit.

### Gate runs

Each run is `.claude/redline/checks.sh` with this round's snapshot. Counts are loop (`tests/loop-test.mjs`) and gh (`tests/gh-test.sh`); every other check exited 0 in every run.

1. **Task 2 red** (HEAD `8850dde`): gh 304 passed, 2 failed, (b) and (c). (b) read `[["R1-1","decided"],["R1-2","not-changed"],["R1-3","declined"],["R1-4","fixed"]]` and (c) `fixed reply on the sibling was wrong · decided by: redline`. (a) and (d) passed, as planned. Loop 2241 passed, 0 failed.
2. **Task 2 green** (HEAD `8850dde`): gh 306 passed, 0 failed; loop 2241 passed, 0 failed.
3. **Task 2's mutation for (d), seen together with Task 4's gh red** (HEAD `7abbd72`): with the `<!-- redline:` branch dropped, gh 300 passed, 7 failed. (b) read R1-3 `decided`, and (d) read the whole comment. Four existing cases that read an issue-comment reply turned red on the same clause: `prior-findings: a body finding's issue comment is its reply; mitigated is deferred`, `prior-findings: the issue comment's text after its header and the round prefix`, `#93 forms: a body item's issue comment that opens declined: is declined`, and `by position: a finding whose comment was moved is read by its marker under Not placed inline, with no comment id`. The seventh was Task 4's (e), red as planned, reading ``["`app/x","`app/a\r","`app/c\rd.php:4`","``app/e`f"]``. The loop harness did not load in this run, because a name Task 4 used was already declared in its block (see Deviations), so Task 4's loop red is run 4. Undone; `cmp` against the copy saved before the mutation: identical.
4. **Task 4 red** (HEAD `7abbd72`): gh 306 passed, 1 failed, (e); loop 2243 passed, 3 failed, (f), (g) and (h).
5. **Task 4 green** (HEAD `7abbd72`): loop 2246 passed, 0 failed; gh 307 passed, 0 failed.
6. **Tasks 5 and 6 red, seen together** (HEAD `a8858d3`): loop 2248 passed, 3 failed, (i), (j) and (k). (i) posted `open: &#10;Guard &#96;run()&#96; here; `; (j) and (k) posted `@&#8288;author chose:`. gh 307 passed, 0 failed. Task 6's checks were then taken out, so Task 5 committed with only its own (run 7), and put back for Task 6 (run 8).
7. **Task 5 green** (HEAD `a8858d3`, Task 6's checks out): loop 2248 passed, 0 failed; gh 307 passed, 0 failed.
8. **Task 6 green** (HEAD `d362df8`): loop 2251 passed, 0 failed; gh 307 passed, 0 failed.
9. **Task 7 red** (HEAD `500157c`): loop 2252 passed, 4 failed: the moved round-trip entry, (n), (o) and (p). gh 309 passed, 0 failed: (l) and (m) hold before the change, as planned, and (q) held too.
10. **Task 7's mutations for (m) and (q), seen together** (HEAD `500157c`, the change in place):
    - gh 308 passed, 1 failed: (m) read `[["R1-3",1,"fixed"],["R2-1",2,"none"],["R2-2",2,"none"],["R1-3",2,"none"]]`, the reviewer's measurement.
    - Loop 2255 passed, 1 failed: (q) alone. The round trip, (n), (o) and (p) passed with the change.
    - Both mutations undone. `cmp` of `tests/gh-fixtures/reviews-26.json` and `workflows/redline-loop.js` against the copies saved before: identical.
11. **After the standards commit** (HEAD `b26104c`): `ok: true`, all nine checks exit 0, loop 2256 passed, 0 failed, gh 309 passed, 0 failed, `unexpected_files` and `uncommitted` empty.

### What each task records

- **Task 2:** (a) and (d) held before the change, as planned. (d) and (b) were seen red under the mutation in run 3, together with four existing issue-comment cases that turn on the same clause.
- **Task 4:** every check was red before the change and green after. In the shared fixture, the lone `\r` case was already one line in the gh red. Its span still failed, because the carriage return was kept.
- **Task 5:** the scenario ran as written. The call kept its reason (no relabel), and `leftOpen` was recorded, so no other knob was needed.
- **Task 6:** no scenario of the harness reaches a left finding with no decision. In run 6, a temporary probe made the branch at `outcomes`' `left` case (`No change made; ...`) throw. It never fired in any scenario. It was undone before any change was made, and `cmp` against the copy saved before it showed the file identical. So no further check pins that branch; its change (`ownNotes`) stands on the same path as `leftDecision`'s.
- **Task 7:**
  - The moved existing check is the round trip of the `modes` entry at line 2626. The harness names it `posted text: round trip 15, a posted title read back and posted again is unchanged`: it is the fifteenth entry, where this plan says "round trip 16". Its entry became `'a typed &amp;#183; stays as typed, and a dot &#183; on this line is written as a reference'`.
  - The run took the knobs as written.
  - (l), (m) and (q) held before the change. (m) and (q) were seen red under the mutations in run 10.

### Existing checks that followed a task

Only the round trip at line 2626 (Task 7), as planned: the person's decision on R1-1 writes a Resolved line's dot as a reference. No other existing check changed its expectation. The four existing gh cases red in run 3 were red only under Task 2's mutation, and green in every run of the built code.

### Docs (gate step 10)

| Task | File | Docs | Commit |
|---|---|---|---|
| 2 | `scripts/redline-gh.sh` | `docs/running.md`, "How the review is posted", "What each reader takes (#88)", the `prior-findings` sub-bullet; `docs/scripts.md` unchanged, as the header is | `13ec8eb` |
| 3 | `workflows/redline-loop.js` | no reader-facing change: a code comment | `7abbd72` |
| 4 | `workflows/redline-loop.js`, `scripts/redline-gh.sh` | `docs/running.md`, "What the workflow writes itself is posted as written"; `docs/scripts.md`, `redline-gh.sh`'s quoted header, the same insertion as the header's `place` entry | `a8858d3` |
| 5 | `workflows/redline-loop.js` | no reader-facing change: `docs/running.md` already states the one-line rule | `d362df8` |
| 6 | `workflows/redline-loop.js` | no reader-facing change: `docs/running.md` already says the person's login still notifies | `500157c` |
| 7 | `workflows/redline-loop.js` | `docs/running.md`, "How the review is posted", the bullet "A middle dot in a finding line's title, or in the text of a Resolved or an Already tracked line" | `1cf07c7` |

### Version (gate step 11)

`0.5.2`, unchanged in `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` and `REDLINE_VERSION`.

### Standards retrospective (gate step 12)

The five edits the standards approver approved, applied in `b26104c`:
- item 1 in `scripts/bash-conventions.md`, line 44;
- items 2, 3 and 4 in `workflow/agents.md`, lines 50, 18 and 49;
- item 5 in `testing/tests.md`.

Item 6 (R1-1's sentence for `bash-conventions.md` line 44) was not among the approved edits, so it was not applied, and the standards commit names no finding. Each edited line was read back in whole: `tests.md` line 22's parentheses close as before.

### shellcheck

Tasks 2 and 4 change `scripts/redline-gh.sh` and `tests/gh-test.sh`. shellcheck is not on the implementer's allowlist, so it is left to CI's shellcheck job on the push.

### Deviations

Each is recorded under Decisions in `shape.md`, "Build deviations".
- **Task 4:** the loop checks (f), (g) and (h) sit after the posted value block's last check (the set-aside check), not directly after the check at 2938, since (h) runs on `covArgs`, which the block declares after 2938. Their run's names are `lineBreaks`, `oneLineRun`, `oneLineBody` and `oneLineReply`, since the block already declares `broken` and `brokenReply`. The first try used those names, and the loop harness did not load in run 3.
- **Task 2:** a two-line jq comment stands beside the new reply read in `prior-findings`. It has no apostrophe, since the jq sits in a single-quoted string.
- **Task 6:** a two-line comment stands above `decisionSentence`.
- **Task 7:** committed after the mutation run (run 10) and its two `cmp`s, not after a run of its own. Its green run is run 11, after the standards commit.
- **Standards item 4:** the approved text was appended to `workflow/agents.md` line 49 after a period added to the line's last words, "(#88, decisions 19 and 21)". The line had none, and the appended text is a sentence of its own.
