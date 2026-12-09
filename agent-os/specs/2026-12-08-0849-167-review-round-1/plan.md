# PR #167 review round 1: name the quote in `postedBlock`'s comment, say what a draft item of several lines does, start what follows a one-line text that begins a paragraph on a paragraph of its own, and let the round readers take a reply whose first line ends at the colon

Spec folder: `agent-os/specs/2026-12-08-0849-167-review-round-1/`

Shaped by Redline in unattended mode, for review round 1 of PR #167 (issues #145, #151, #152), from the round's four findings (`redline/round-1-review.json`, `redline/round-1-findings.json`). Corrected in place after the plan approver's adjustment 1 (`shape.md`, "Plan adjustments").

## Dispositions

- **`fix`**, one task each:
  - R1-1 (Task 2): name the quote in each sentence of `postedBlock`'s comment;
  - R1-3 (Task 3): say what a Why or Proposed fix of several lines does inside its item, in `issueDraft`'s comment and in the loop test's comment the sweep found;
  - R1-4 (Task 4): put to the person, who chose "Own paragraph after it" on 2026-12-08 (`shape.md`, Decisions, R1-4);
  - R1-2 (Task 5): declined by the shaper, overruled to `fix` by the person on 2026-12-08 (`shape.md`, Decisions, R1-2). Its cause is a class, closed by a sweep (`shape.md`, "R1-2 sweep"). Its task comes after R1-4's so the tasks the shaper numbered keep their numbers.
- No `decline`, no `defer`, no `accept`.

## Conventions

- **Commits** follow "Git rules for Redline agents" in `README.md`: the `redline:` prefix, one commit per finding, files staged by name, the spec folder in its own first commit, the As built notes in the last. Every finding commit opens `redline: <id>` and ends `(#145)`. No commit subject holds a bare `@word`.
- **Line numbers** are at `99b99af`, the head of the branch. Each task also names its anchor by text, since an earlier task moves later lines. Tasks 2 to 4 change no file Task 5 changes, so Task 5's line numbers hold when it runs.
- **Text in this plan that holds a backtick** is given in a fenced block, so what is quoted is exactly what is meant.
- **New comment lines** are written line for line as given, never reflowed, since each task's proof greps one line.

## What this plan does not touch

- `README.md`, `agents/`, `skills/`, `templates/`, `hooks/`, `.claude-plugin/`, `.claude/`, and every file under `scripts/` and `docs/` but the ones Tasks 4 and 5 name (`scripts/redline-gh.sh`; `docs/running.md`, `docs/scripts.md`, `docs/upgrading.md`).
- The workflow's writer of a reply: R1-2's override changes the readers only.
- The gate's backticked text: nothing is restamped.
- The version. It stays `0.6.1`: the pull request bumped it once, and a review round adds no bump.
- The pull request's own spec folder (`agent-os/specs/2026-12-07-2034-145-151-152-rendering-batch/`) and the pull request's description.

## The plugin's own files

Tasks 2 and 3 change comments in `workflows/redline-loop.js`, and Task 3 a comment in `tests/loop-test.mjs`. Task 4 changes one line of `postedSentence` in `workflows/redline-loop.js` and its comment. Task 5 changes four reader patterns and `classify` in `scripts/redline-gh.sh`, with `classify`'s comment and four places in the header comment (the reply's opening at lines 11-13, `prior-findings` at 104-105 and 115, `human-review` at 134-135). No other file under `scripts/`, `workflows/`, `agents/`, `skills/`, `templates/`, `hooks/` or `.claude-plugin/` changes, and no task adds a config key, subcommand, allow rule or exit code.

## Running the plan

- **Snapshot for the gate:** `/Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-12-08-0849-167-review-round-1/redline/snapshot.json`.
- Run every command below from the repository root. Each is a plain pipeline. The harnesses run only through `.claude/redline/checks.sh`.
- **No case is added and no expectation is edited by Tasks 2 and 3.** Both change comments only, so neither has a red run. Each task's proof is the greps it gives.
- **Tasks 4 and 5 are red before green.** Each adds its cases first, runs the gate and sees the cases it names as red fail, then changes the code. A case each task names as a neighbour passes on both runs. The red and green counts go in As built.
- **Counts.** At `99b99af`, `tests/loop-test.mjs` reads 2,355 and `tests/gh-test.sh` 451 (the pull request's description). Tasks 2 and 3 move neither; Task 4 moves the loop count and Task 5 the gh count. The counts recorded are the ones read off the final gate run.

---

## Task 1: Save spec documentation

Commit the spec folder as it stands (`plan.md`, `shape.md`, `standards.md`, `references.md`; never anything under `redline/`) on its own: `redline: save review round 1 spec for PR #167 (#145)`.

**Files:**
- `agent-os/specs/2026-12-08-0849-167-review-round-1/plan.md`
- `agent-os/specs/2026-12-08-0849-167-review-round-1/shape.md`
- `agent-os/specs/2026-12-08-0849-167-review-round-1/standards.md`
- `agent-os/specs/2026-12-08-0849-167-review-round-1/references.md`

## Task 2: R1-1 — name the quote in each sentence of `postedBlock`'s comment

**Files:** `workflows/redline-loop.js`

**Change 1.** The comment above `function postedBlock(`: the two lines at 1805-1806, which now read

```
// pairs with a backtick in it (decision 22). A text of one line is never quoted: it never reaches
// the scan.
```

become

```
// pairs with a backtick in it (decision 22). A text of one line is never escaped whole into such
// a quote: it never reaches the scan.
```

**Change 2.** The same comment: the line at 1825, which now reads

```
// it is, one quote and not two. A text of one line is quoted like any other.
```

becomes the two lines

```
// it is, one quote and not two. Under `quote` a text of one line goes behind `> ` like any
// other.
```

**Proof.** Each prints the count given:

- `grep -c "A text of one line is never escaped whole into such" workflows/redline-loop.js` prints 1;
- `grep -c "Under .quote. a text of one line goes behind" workflows/redline-loop.js` prints 1;
- `grep -c "A text of one line is never quoted" workflows/redline-loop.js` prints 0;
- `grep -c "A text of one line is quoted like any other" workflows/redline-loop.js` prints 0.

**Docs entry.** `workflows/redline-loop.js`: no reader-facing change. It is a comment. `docs/running.md`, "How the review is posted", already names the two quotes apart ("posted inside a blockquote" for a text escaped whole; "The summary's quote (#152)").

**Commit:** `redline: R1-1 name the quote in each sentence of postedBlock's comment (#145)`.

## Task 3: R1-3 — say what a Why or Proposed fix of several lines does inside its item

**Files:** `workflows/redline-loop.js`, `tests/loop-test.mjs`

**Cause:** `sweep` (`shape.md`, "R1-3 sweep"). Two members are fixed here, and nine hold.

**Change 1.** `workflows/redline-loop.js`, the comment above `function issueDraft(`: the two lines at 1969-1970 (1970-1971 after Task 2), which now read

```
// #88, decision 1). Why and Proposed fix sit inside their list items, so their later lines are
// indented two spaces. Between the found and the items stands a line of the workflow's own,
```

become the four lines

```
// #88, decision 1). Why and Proposed fix sit inside their list items: a text of one line stays
// on the item's line, and one of several lines starts a paragraph of its own under it, every
// line indented two spaces (the #145 spec, decision 15). Between the found and the items stands
// a line of the workflow's own,
```

The next line, which opens with `` `<!-- -->`, on every draft (#145) ``, is unchanged.

**Change 2.** `tests/loop-test.mjs`, the comment above the #101 filing cases: the three lines at 4045-4047, which now read

```
  // inside their list items: their later lines are indented two spaces, a first line that opens a
  // fence starts a paragraph of its own, a block indented by a tab keeps its four columns, and a
  // text escaped whole is quoted on lines of its own (decision 21).
```

become the four lines

```
  // inside their list items: a text of several lines starts a paragraph of its own under the
  // item's words, whatever its first line is (the #145 spec, decision 15), every line indented
  // two spaces, a block indented by a tab keeps its four columns, and a text escaped whole is
  // quoted on lines of its own (decision 21).
```

Lines 4043-4044, which open with `// #101: a field with a line break`, are unchanged. No check, label or expectation changes.

**Proof.** Each prints the count given:

- `grep -c "list items: a text of one line stays" workflows/redline-loop.js` prints 1;
- `grep -c "so their later lines are" workflows/redline-loop.js` prints 0;
- `grep -c "item's words, whatever its first line is (the #145 spec, decision 15)" tests/loop-test.mjs` prints 1;
- `grep -c "their later lines are indented two spaces, a first line that opens a" tests/loop-test.mjs` prints 0.

**Docs entry.** `workflows/redline-loop.js`: no reader-facing change. It is a comment. `docs/running.md`, "How the review is posted", "The layout", already states the layout the comment now states. `tests/loop-test.mjs` is not a Docs-step file.

**Commit:** `redline: R1-3 say what a draft item of several lines does in issueDraft's and the filing cases' comments (#145)`.

## Task 4: R1-4 — start whatever follows a free text that begins a paragraph on a paragraph of its own

The person chose **Own paragraph after it** on 2026-12-08 (ends in fix; `shape.md`, Decisions, R1-4). Decided by: `@michaelfromtheoutfit`. The other two options were not chosen and nothing of them is built: no README Known limits line and no issue.

**The case.** After a decision's restatement of several lines, a dropped draft's one-line reason begins a paragraph (`draftCloseParts`, `workflows/redline-loop.js` line 3984; `postedSentence`, line 2060). When the reason opens with `#`, `>`, a bullet and a space, or a number with `.` or `)`, the words after it are drawn inside that heading, quote or list item. Those words are ` No issue was opened.` and the owner.

**Files:** `workflows/redline-loop.js`, `tests/loop-test.mjs`, `docs/running.md`.

- **Code.** In `postedSentence`, keep whether the part began a paragraph, and after a part that is not the workflow's own words keep `apart` set:

  ```
  for (const part of parts.flat(Infinity)) {
    const opened = apart
    ...
    out += `${apart ? '\n\n' : ''}${piece}`
    apart = piece.includes('\n') || (opened && typeof part !== 'string')
  }
  ```

  A string part placed apart is the workflow's own words and opens no block, so it is left as today.
- **Red before green.** Add the new case first and see it red, then change the code.
  - **The new case.** The `hostile` scenario's form with the drop's notes `# not worth tracking`. The reply ends `\n\n# not worth tracking\n\nNo issue was opened. · decided by: @author`. The handoff's item holds `\n\n  # not worth tracking\n\n  No issue was opened. · decided by: @author`. Neither holds `# not worth tracking No issue was opened.`
  - **The three existing pins** (`tests/loop-test.mjs` 5734, 5735, 5739) follow: `\n\n&#126;&#126;&#126; not now &amp; never\n\nNo issue was opened.` in the reply, and the same indented two in the handoff, with the backtick form alike. Their labels say the words start a paragraph of their own. The comment at 5723-5728 says so too.
- **Comment.** The comment above `postedSentence` (2026-2035): the clause ending "and the workflow's words after it stay on its line" becomes: whatever follows such a text starts a paragraph of its own, as after a text of several lines, so a heading, a quote or a list it opens cannot take the workflow's words.
- **Docs.** `docs/running.md`, "How the review is posted", "The layout" (275): "after a text of one line it stays on the line" gains "unless the text begins a paragraph of its own (a reason after a restatement of several lines), where what follows starts a paragraph of its own too".
- **Docs entry.** `workflows/redline-loop.js`: `docs/running.md`, "How the review is posted", "The layout", updated in this task's commit.

**Proof.** Besides the red and green gate runs, each prints the count given:

- `grep -cF "(opened && typeof part !== 'string')" workflows/redline-loop.js` prints 1;
- `grep -c "and the workflow's words after it stay on its line" workflows/redline-loop.js` prints 0;
- `grep -c "where what follows starts a paragraph of its own too" docs/running.md` prints 1;
- `grep -c "words follow on its line (#151)" tests/loop-test.mjs` prints 0;
- `grep -c "# not worth tracking" tests/loop-test.mjs` prints 1 or more.

**Commit:** `redline: R1-4 start what follows a one-line text that begins a paragraph on a paragraph of its own (#145)`.

## Task 5: R1-2 — let the round readers take a reply whose first line ends at the colon

The shaper declined R1-2 as unconfirmed. The person overruled the decline to `fix` on 2026-12-08 (`shape.md`, Decisions, R1-2). Decided by: `@michaelfromtheoutfit`. The writer does not change: the workflow still composes `Redline round N: ` with its space. Only the readers in `scripts/redline-gh.sh` also take the line ending at the colon, as the human pass's pattern already does (`human review [0-9]+:( |$)`, line 321), and every header line and doc line that states the opening says so.

**Cause:** `sweep` (`shape.md`, "R1-2 sweep": every reader, header line and doc line that states a round reply's opening or a decline's `declined: `). Nineteen members are fixed here, and nine hold.

**Files:**
- `scripts/redline-gh.sh`
- `docs/scripts.md`
- `docs/running.md`
- `docs/upgrading.md`
- `tests/gh-test.sh`
- `tests/gh-fixtures/reviews-37.json` (new)
- `tests/gh-fixtures/comments-37.json` (new)
- `tests/gh-fixtures/issue-comments-37.json` (new)

PR number 37 is the first one `tests/gh-test.sh` and `tests/gh-fixtures/` do not use at `99b99af` (36 is the highest).

**What the red run measures.** At `99b99af` the reader code in `scripts/redline-gh.sh` is `main`'s: the pull request changed comments only there (`git diff main 99b99af -- scripts/redline-gh.sh` is two hunks, both in comments). So the red run, taken before Change 1, is the measurement of a release before 0.6.1 that `docs/upgrading.md` states (Change 3).

### Change 1: the readers and the header, in `scripts/redline-gh.sh`

jq's `$` matches only the end of the string (measured at shaping: `"Redline round 1:\nx"` does not match `:( |$)`), so a pattern read over a whole body names the line end itself; a pattern read over a first line already split off and passed through `bare` uses `$`.

**The code.**

- `opening("reply")` (line 321): `^Redline (round [0-9]+: |human review [0-9]+:( |$))` becomes `^Redline (round [0-9]+:( |$)|human review [0-9]+:( |$))`. `mark` places the reply's marker by this pattern, and `marked` and `unmarked` read it, so `reply`, `review-comments`, `prior-findings` and `human-review` take such a reply's marker as theirs.
- `whole_reply` (line 364): the same change to its first-line pattern. `redline_reply` (365), and with it `human-review`'s exclusion of a Redline reply, reads it.
- `prior-findings`' reply pick (line 914): `test("^Redline round [0-9]+: ")` becomes `test("^Redline round [0-9]+:( |\r?\n|\r?$)")`.
- Its substitution (line 922): `sub("^Redline round [0-9]+: "; "")` becomes `sub("^Redline round [0-9]+:( |(?=\r?\n)|\r?$)"; "")`, so the text after the prefix is read from the colon's line end and starts with that line end. It serves the reply in a thread and the reply posted as an issue comment alike (line 4 behind the marker).
- `classify`'s declined (line 895): `elif startswith("declined: ") then "declined"` becomes `elif test("^declined:( |\r?\n|\r?$)") then "declined"`.

Each new pattern was run at shaping with jq over the cases below (`shape.md`, "R1-2 sweep", How it was measured).

**`classify`'s comment.** Line 886, which now reads

```
            # A decline opens "declined: " (#93); a reply that only mentions one is decided. The
```

becomes the two lines

```
            # A decline opens "declined:" and a space or the line's end (#93); a reply that only
            # mentions one is decided. The
```

Line 887, which opens `# person a repository rule leaves`, is unchanged.

**The header comment.** Four places, each written line for line as given.

1. The reply's opening (lines 11-13). They now read

   ```
   # "Redline round <n>: " or "Redline human review <n>:" a reply in a thread (reply); "Redline
   # handoff", "Redline stopped at the round cap" and "Redline human review <n> · review by
   # @<login>: " the handoff, the cap-hit comment and the summary (comment): each carries its marker
   ```

   and become the four lines

   ```
   # "Redline round <n>:" or "Redline human review <n>:", followed by a space or the line's end, a
   # reply in a thread (reply); "Redline handoff", "Redline stopped at the round cap" and "Redline
   # human review <n> · review by @<login>: " the handoff, the cap-hit comment and the summary
   # (comment): each carries its marker
   ```

   Line 10 above them and line 14 below them (`# on line 2 (review, reply, handoff, cap, summary). ...`) are unchanged.
2. `prior-findings`' reply (lines 104-105). They now read

   ```
   #                                  finding in the review body. reply is the newest "Redline round
   #                                  N: " reply in that thread that is Redline's (#146: it carries
   ```

   and become the three lines

   ```
   #                                  finding in the review body. reply is the newest "Redline round
   #                                  N:" reply in that thread, the colon followed by a space or the
   #                                  line's end, that is Redline's (#146: it carries
   ```

3. `prior-findings`' declined (line 115). It now reads

   ```
   #                                  "mitigated" deferred, "declined: "
   ```

   and becomes

   ```
   #                                  "mitigated" deferred, "declined:" and a space or the line's end
   ```

   Line 116, which opens `declined (Redline's own decision`, is unchanged.
4. `human-review`'s Redline reply (lines 134-135). They now read

   ```
   #                                  one, #146), is a Redline reply (it opens "Redline round N: "
   #                                  or "Redline human review N:" and carries <!-- redline:reply -->
   ```

   and become the three lines

   ```
   #                                  one, #146), is a Redline reply (it opens "Redline round N:"
   #                                  or "Redline human review N:", followed by a space or the line's
   #                                  end, and carries <!-- redline:reply -->
   ```

   Line 136, which opens `on its second line or, with no marker`, is unchanged.

### Change 2: the cases, red before green

Add them, run the gate and see the red ones fail, then make Change 1.

**Posting.** Beside the marker cases (`tests/gh-test.sh` 1203-1245, after the case labelled "marker: Redline's words with no colon after the round are not a reply's first line"), three cases. Each writes its body with `printf '%s\n'` into a file under `"$MK"`, posts it through `gh reply 20 1001 <file>` as the neighbouring marker cases do, with stderr sent to `"$WORK/err"`, and checks `"$(posted_reply) $(grep -c "$UNMARKED" "$WORK/err")"`:

- **Red, then green.** Lines `Redline round 1:`, ``, `Track it:`, `a second line`, ``, `· decided by: @author`. Expected `"Redline round 1:\n<!-- redline:reply -->\n\nTrack it:\na second line\n\n· decided by: @author\n" 0`: marked on line 2, nothing on stderr. Before Change 1 it is posted as written with the stderr line (`... 1`). Label: a round reply whose first line ends at the round's colon carries its marker on line 2, with nothing on stderr (#167, R1-2).
- **Neighbour, already marked.** Lines `Redline round 1: declined:`, ``, `the filter is applied upstream,`, `in the scope the controller adds.`, ``, `· decided by: redline`. Expected `"Redline round 1: declined:\n<!-- redline:reply -->\n\nthe filter is applied upstream,\nin the scope the controller adds.\n\n· decided by: redline\n" 0`. It passes before Change 1 too, since the round's colon keeps its space there. Label: a decline whose first line ends at `declined:` is marked, before this change and after it, since the round's colon keeps its space (#167, R1-2).
- **Neighbour that must not change.** The one line `Redline round 1:x`. Expected `"Redline round 1:x\n" 1`: posted as written, with the stderr line, before and after. Label: words that run on after the round's colon are still no reply's first line (#167, R1-2).

**Reading.** A fixture PR 37, the three new files, added to the `cp` line at 161 that copies PR 29 to 33's fixtures into `"$WORK/pages/"`. It is modelled on PR 25's (`tests/gh-fixtures/reviews-25.json`, `comments-25.json`, `issue-comments-25.json`): one Redline round 1 review (id 3710) with five findings, R1-1 to R1-4 each with a root inline comment (ids 3701 to 3704) and R1-5 under "Not placed inline" behind its marker, like PR 25's R1-3. Each thread holds one reply of Redline's (ids 3711 to 3714, review 3720), none carrying the marker except R1-2's, so the others are read by `whole_reply`; R1-5's reply is an issue comment (id 3733) whose first three lines are its marker, its header (`**R1-5** · ` then the code span of its path and line, then ` · from the Redline round 1 review body`) and an empty line. The reply bodies:

- R1-1: `Redline round 1: declined:\n\nthe filter is applied upstream,\nin the scope the controller adds.\n\n· decided by: redline`.
- R1-2: `Redline round 1:\n<!-- redline:reply -->\n\nTrack it:\n\n- in an issue\n\n· decided by: @author`.
- R1-3: `Redline round 1:\n\nKept as is: the guard covers it.\n\n· decided by: @author`.
- R1-4, the neighbour that must not change: `Redline round 1: declined:because it is fine · decided by: redline`.
- R1-5 (line 4 of the issue comment on): `Redline round 1:\n\nKept as is: the caller checks it.\n\n· decided by: @author`.

The cases, on `gh prior-findings 37` read once into a variable as `pf25` is (line 1060):

- It exits 0.
- **Red, then green.** `[.id, .disposition]` for each reads `[["R1-1","declined"],["R1-2","decided"],["R1-3","decided"],["R1-4","decided"],["R1-5","decided"]]`. Before Change 1 it reads `[["R1-1","decided"],["R1-2","none"],["R1-3","none"],["R1-4","decided"],["R1-5","decided"]]`: R1-1's reply is found, since its round colon keeps its space, and `classify` reads `declined:\n...` as decided; R1-2's and R1-3's are not found.
- **Red, then green.** The `reply.body` of R1-1, R1-2 and R1-5 reads `["declined:\n\nthe filter is applied upstream,\nin the scope the controller adds.\n\n· decided by: redline","\n\nTrack it:\n\n- in an issue\n\n· decided by: @author","\n\nKept as is: the caller checks it.\n\n· decided by: @author"]`: the text after the prefix, starting with the colon's line end where no space follows, and without R1-2's marker. Before Change 1, R1-2's is `null` and R1-5's keeps `Redline round 1:` at its start.
- R1-4 reads `decided` on both runs: it is the neighbour, in the list above.

The existing pins on PR 25 (`tests/gh-test.sh` lines 1060-1064) and on PR 14 (lines 911-929) stay as they are.

### Change 3: the docs

- **`docs/scripts.md`**, the `redline-gh.sh` header it quotes verbatim: the same four places, written line for line as Change 1's header comment gives them, in the same commit. At `99b99af` they are lines 21-23, 114-115, 125 and 144-145.
- **`docs/running.md`**, "How the review is posted":
  - line 297 becomes

    ```
      - a reply in a thread (`reply`): `<!-- redline:reply -->` on line 2, under the line that opens `Redline round N:` or `Redline human review N:`, followed by a space or the line's end;
    ```

  - line 307 becomes

    ```
      - a reply in a thread: it opens `Redline round N:` or `Redline human review N:`, followed by a space or the line's end, and holds `· decided by: `;
    ```

  README Known limits' list of whole lines ("a reply's opening with its `· decided by: ` owner") names no pattern and holds; it is read against the code all the same, as `process/docs-gate.md` asks.
- **`docs/upgrading.md`**: a section after "A reply posted by 0.5.3 to 0.6.0 (0.6.1)" and before "What a template bump means", drafted as below. Each measured line is checked against the red run's output for the PR 37 and posting cases and corrected to it where it differs, and what was measured goes in As built.

  ```
  ## A round reply whose first line ends at the colon (0.6.1)

  From 0.6.1 a reply whose text runs to several lines ends its first line in the space after the workflow's words (`Redline round 1: ` alone, or `Redline round 1: declined: `), and `redline-gh.sh` reads a round reply whose first line ends at the round's colon, or a decline whose first line ends at `declined:`, as it reads one where a space follows. So a reply whose trailing space was lost on its way to GitHub is still marked and still read with its disposition ([scripts.md](scripts.md), `reply` and `prior-findings`). A release before 0.6.1 needs the space. Measured with its readers on the gh harness's PR 37:

  - a decline whose first line is `Redline round 1: declined:` is found, and reads as decided where 0.6.1 reads declined, so a later run raises its finding again;
  - a reply whose first line is `Redline round 1:` alone, marked or not, is no reply of Redline's, so its finding reads as having none;
  - `reply` posts a body whose first line is `Redline round 1:` alone without a marker, with the line on stderr.

  A pull request a 0.6.1 run worked on is continued with 0.6.1 or later.
  ```

**Docs entry.** `scripts/redline-gh.sh`: `docs/scripts.md` (the header, verbatim), `docs/running.md`, "How the review is posted", and `docs/upgrading.md`, "A round reply whose first line ends at the colon (0.6.1)", all in this task's commit.

### Proof

Besides the red and green gate runs, each prints the count given (with two files, one count per file):

- `grep -cF '(round [0-9]+:( |' scripts/redline-gh.sh` prints 2 (`opening` and `whole_reply`);
- `grep -cF 'test("^Redline round [0-9]+:( |\r?\n|\r?' scripts/redline-gh.sh` prints 1;
- `grep -cF 'sub("^Redline round [0-9]+:( |(?=\r?\n)|\r?' scripts/redline-gh.sh` prints 1;
- `grep -cF 'test("^declined:( |\r?\n|\r?' scripts/redline-gh.sh` prints 1;
- `grep -cF 'round [0-9]+: |human review' scripts/redline-gh.sh` prints 0;
- `grep -cF 'startswith("declined: ")' scripts/redline-gh.sh` prints 0;
- `grep -cF 'test("^Redline round [0-9]+: ")' scripts/redline-gh.sh` prints 0;
- `grep -cF 'sub("^Redline round [0-9]+: "; "")' scripts/redline-gh.sh` prints 0;
- `grep -cF '"Redline round <n>: " or "Redline human review <n>:" a reply' scripts/redline-gh.sh docs/scripts.md` prints 0 for each file;
- `grep -cF '"Redline round <n>:" or "Redline human review <n>:", followed by a space or the line' scripts/redline-gh.sh docs/scripts.md` prints 1 for each file;
- `grep -cF 'N: " reply in that thread' scripts/redline-gh.sh docs/scripts.md` prints 0 for each file;
- `grep -cF 'it opens "Redline round N: "' scripts/redline-gh.sh docs/scripts.md` prints 0 for each file;
- `grep -cF '"declined: "' scripts/redline-gh.sh docs/scripts.md` prints 0 for each file;
- `grep -c "opens .Redline round N: . or" docs/running.md` prints 0;
- `grep -c "followed by a space or the line" docs/running.md` prints 2;
- `grep -cF 'A round reply whose first line ends at the colon (0.6.1)' docs/upgrading.md` prints 1.

The header comment is read against `docs/scripts.md` line by line, and the reading is recorded in As built.

**Commit:** `redline: R1-2 read a round reply whose first line ends at the colon (#145)`.

## Task 6: Verification Gate

Gate steps 1 to 9: run `.claude/redline/checks.sh /Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-12-08-0849-167-review-round-1/redline/snapshot.json` until it exits 0; its JSON is the evidence.

Steps 10, 11, 12 and 13 stay as written:

- **10. Docs.** One entry per task that changes a file under `workflows/` or `scripts/`:
  - Task 2: `workflows/redline-loop.js`: no reader-facing change, a comment; `docs/running.md`, "How the review is posted", already names the two quotes apart.
  - Task 3: `workflows/redline-loop.js`: no reader-facing change, a comment; `docs/running.md`, "How the review is posted", "The layout", already states the layout.
  - Task 4: `workflows/redline-loop.js`: `docs/running.md`, "How the review is posted", "The layout", updated in Task 4's commit.
  - Task 5: `scripts/redline-gh.sh`: `docs/scripts.md` (the header, verbatim), `docs/running.md`, "How the review is posted", and `docs/upgrading.md`, "A round reply whose first line ends at the colon (0.6.1)", updated in Task 5's commit.

  No task adds a config key, subcommand, allow rule or exit code.
- **11. Version.** `0.6.1` in `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` and `REDLINE_VERSION`, unchanged. The pull request bumped it, and no template body, allow entry or unattended-section body changes this round.
- **12. Standards retrospective.** The list under "Standards retrospective (proposed)" in `shape.md`, as the standards approver approves it.
  - It is applied after the finding commits, in its own commit: `redline: record the round 1 review lessons in the standards (#145)`.
  - Its file: `agent-os/standards/workflow/agents.md`.
  - Each edited line is read back in whole.
- **13. Spec folder.** `plan.md` gains an As built section in the last commit: `redline: record the as-built state of review round 1 for PR #167 (#145)`. It records:
  - each task's commit;
  - each task's proof greps, as they printed;
  - the final gate run's loop and gh counts, read off their summary lines;
  - for Task 4, the option applied (Own paragraph after it) and its red and green loop counts;
  - for Task 5: its red and green gh counts; which cases were red and which passed on the red run (the neighbours); what the red run's readers made of fixture PR 37 and of the three posting cases, the measurement `docs/upgrading.md` states; and the header read against `docs/scripts.md`.

  Any deviation is recorded under Decisions in `shape.md`. Its files:
  - `agent-os/specs/2026-12-08-0849-167-review-round-1/plan.md`
  - `agent-os/specs/2026-12-08-0849-167-review-round-1/shape.md`

---

## As built

### Commits

- Task 1: `2201c7b` redline: save review round 1 spec for PR #167 (#145)
- Task 2 (R1-1): `9a80986` redline: R1-1 name the quote in each sentence of postedBlock's comment (#145)
- Task 3 (R1-3): `22c109b` redline: R1-3 say what a draft item of several lines does in issueDraft's and the filing cases' comments (#145)
- Task 4 (R1-4): `f746b6a` redline: R1-4 start what follows a one-line text that begins a paragraph on a paragraph of its own (#145)
- Task 5 (R1-2): `3123611` redline: R1-2 read a round reply whose first line ends at the colon (#145)
- Task 6, step 12: `a331d5d` redline: record the round 1 review lessons in the standards (#145). The three approved edits to `agent-os/standards/workflow/agents.md`, at lines 10, 50 and 52, each read back whole.
- Task 6, step 13: this commit.

### Task 2 (R1-1)

Proof greps, as printed: 1, 1, 0, 0.

### Task 3 (R1-3)

Proof greps, as printed: 1, 0, 1, 0. No check, label or expectation changed.

### Task 4 (R1-4)

- Option applied: **Own paragraph after it**, as the person chose.
- Red run (the new case added, the code as at `99b99af`): loop `2356 checks passed, 2 failed`. The two red checks were the new case's reply and handoff checks; the reply read `... @&#8288;sam\n\n# not worth tracking No issue was opened. · decided by: @author`, the heading taking the closing sentence and the owner. The other 2,356 passed, so the count before this round's case was 2,356, where the plan's "Counts" took 2,355 from the pull request's description.
- Green run (the code changed, the three pins and their comment following): loop `2358 checks passed, 0 failed`.
- Proof greps, as printed: 1, 0, 1, 0, 3.

### Task 5 (R1-2)

- Red run (the cases and fixture PR 37 added, the readers as at `99b99af`, which are `main`'s): gh `454 passed, 3 failed`. Red: the posting case of a first line ending at the round's colon (got `"Redline round 1:\n\nTrack it:\na second line\n\n· decided by: @author\n" 1`: posted unmarked, with the stderr line), PR 37's dispositions, and PR 37's reply bodies. Passed on the red run, as the neighbours: the `declined:` posting case (marked), the `Redline round 1:x` posting case (unmarked, the stderr line) and `prior-findings 37` exiting 0.
- What the red run's readers made of PR 37. The gate keeps the last 200 lines of a harness's output, and the two PR 37 checks are earlier than that, so their got values were read by running the patterns as at `99b99af` with jq over the fixture's replies; the count above confirms those two checks were the ones red. Dispositions `[["R1-1","decided"],["R1-2","none"],["R1-3","none"],["R1-4","decided"],["R1-5","decided"]]`: R1-1's reply is found (its round colon keeps its space) and `classify` reads `declined:\n...` as decided; R1-2's (marked) and R1-3's (unmarked) are not found; R1-4 is decided on both runs. Reply bodies: R1-1 `declined:\n\nthe filter ...`, R1-2 `null`, R1-5 `Redline round 1:\n\nKept as is: the caller checks it.\n\n· decided by: @author`, the prefix left on. `docs/upgrading.md` states this; its second line was corrected to the R1-5 result (`shape.md`, Decisions, "As built: two deviations in Task 5").
- Green run: gh `457 passed, 0 failed` (451 + the six new checks), loop `2358 checks passed, 0 failed`.
- `classify`'s comment says "the end of the line": the apostrophe of the plan's "the line's end" ended the single-quoted jq program (`shape.md`, Decisions, "As built: two deviations in Task 5").
- Proof greps, as printed: 2, 1, 1, 1, 0, 0, 0, 0; then `scripts/redline-gh.sh` and `docs/scripts.md` 0 and 0, 1 and 1, 0 and 0, 0 and 0, 0 and 0; then 0, 2, 1.
- The header read against `docs/scripts.md`: lines 2 to 289 of `scripts/redline-gh.sh` and lines 12 to 298 of `docs/scripts.md` (inside its `text` fence) differ by nothing, compared with `diff`; the shebang and the empty line after the header are the script's alone.

### Final gate run

`.claude/redline/checks.sh` over the snapshot, after the standards commit: every check exit 0; loop `2358 checks passed, 0 failed`, gh `457 passed, 0 failed`. The version stays `0.6.1`.
