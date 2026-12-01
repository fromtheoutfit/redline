# PR #144 review round 4: the upgrade section's list of what 0.5.2 reads differently, and a restatement posted from the workflow's parts

Spec folder: `agent-os/specs/2026-11-30-1327-144-review-round-4/`

Shaped by Redline in unattended mode, for review round 4 of PR #144 (issues #88 and #101), from the round's two findings (`redline/round-4-review.json`, `redline/round-4-findings.json`). This is the final nit round.

## Dispositions

- **`fix`**, one task each, in id order:
  - R4-1 (Task 2): `docs/upgrading.md` and a statements check;
  - R4-2 (Task 3): `workflows/redline-loop.js` and its pins.
- No `decline`, no `defer`, no `ask`.

## Conventions

- **Commits** follow "Git rules for Redline agents" in `README.md`:
  - the `redline:` prefix;
  - one commit per finding;
  - files staged by name;
  - the spec folder in its own first commit, and the As built notes in the last.
- Every finding commit opens `redline: <id>` and ends `(#88)`. No commit subject holds a bare `@word`.
- **Line numbers** are at `a6c4214`, the head of the branch. Each task also names its anchor by text, since earlier tasks move later lines. Each task's anchors are as the tasks before it leave them.
- **Text in this plan that holds a backtick** is given in a fenced block, so what is quoted is exactly what is meant.
- **New text this plan drafts** (a doc sentence, a test case, a code comment) is written as given, word for word.

## What this plan does not touch

- `hooks/hooks.json`, `scripts/redline-guard.sh`, `tests/guard-cases.tsv`.
- Anything under `scripts/`, `templates/`, `agents/` or `skills/`.
- `.claude/commands/`, `.claude/redline/checks.json`, `.claude/redline/checks.sh`, the gate's backticked text, `scripts/checks-template.sh`.
- `README.md`, `docs/running.md`, `docs/scripts.md`, `tests/gh-test.sh` and `tests/gh-fixtures/`.
- The version. It stays `0.5.2`: the pull request bumped it once, and a review round adds no bump.
- The pull request's own spec folder (`agent-os/specs/2026-11-30-0735-88-multi-line-posted-text-newline-rule/`) and the folders of rounds 1 to 3.

## The plugin's own files

Task 3 changes `workflows/redline-loop.js`. Its Docs entry is in the task. No other file under `scripts/`, `workflows/`, `agents/`, `skills/`, `templates/`, `hooks/` or `.claude-plugin/` changes.

## Task order matters in one file

`tests/loop-test.mjs`:
- Task 2: the statements block, after the check `statements: docs/running.md puts a resolved why under the block rule in its reply alone, and under the one-line rule on the Earlier rounds line` (5169).
- Task 3:
  - the posted-text block, after the check `posted reply: the autopilot's sentence is recorded plain` (2894);
  - the left-finding block, after the check `left: dropped at the end, the finding stays left, with the drop in its late reply, and is listed as overruled by nobody` (5563, moved down by Task 2's lines).

## Running the plan

- **Snapshot for the gate:** `/Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-11-30-1327-144-review-round-4/redline/snapshot.json`.
- Run every command below from the repository root. Each is a plain pipeline. The harnesses run only through `.claude/redline/checks.sh`.

**Red before green.** Each task adds its cases first and sees them fail on a gate run, then makes the change and sees them pass.
- The red run is `.claude/redline/checks.sh /Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-11-30-1327-144-review-round-4/redline/snapshot.json`, which prints the failing case names. The count recorded is the harness's own summary line, read off the run.
- A task's green run may be the next task's red run, with the task committed before it. As built says so.
- A case that holds before its change (Task 3's (c), (d) and (e)) is seen red under a mutation of the line it turns on (`testing/tests.md` line 36). Task 3 names each mutation and the cases it must turn red.

**Mutations.** A mutation is made in place in `workflows/redline-loop.js`, after Task 3's commit, as a Redline round makes one (`testing/tests.md` line 37):
- change the line;
- run the gate;
- put the line back;
- `git diff --stat workflows/redline-loop.js` prints nothing. Task 3's change is committed by then, so nothing else may show.

Task 3's three mutations touch three different lines and reach different scenarios: M1 only the autopilot's decisions under a rule, M2 and M3 only an outcome held to the end of the run and answered there. So they may be made together in one gate run and put back together. As built then lists, for each, the cases it was meant to turn red and that run's failing names. If they are run apart, each is put back before the next.

**Existing checks.** No existing check's expectation changes this round. Any existing check that goes red outside a mutation run is a fault in the task.

**Escapes.** No case holds an invisible or non-ASCII character beyond the middle dots the existing cases already use. `WJ` is the harness's own (`tests/loop-test.mjs` 42).

**shellcheck.** No `.sh` file changes this round.

---

## Task 1: Save spec documentation

Commit the spec folder as it stands (`plan.md`, `shape.md`, `standards.md`, `references.md`; never anything under `redline/`) on its own: `redline: save review round 4 spec for PR #144 (#88)`.

## Task 2: R4-1 — list every reader that reads an older release's post differently, with no count

**Files:** `docs/upgrading.md`, `tests/loop-test.mjs`

### 1. Red

**In the statements block** of `tests/loop-test.mjs`, after the check at 5169, using `read` as the checks above it do:

```js
  // What 0.5.2 reads differently of what an older release posted (#144, R4-1): the list names each
  // reader whose reading changed, each run on a post an older release could have made, and states
  // no count; the first paragraph names the finding line an older release cannot read.
  const upgrading = read('docs', 'upgrading.md')
  check('statements: docs/upgrading.md lists every reader that reads an older release\'s post differently, with no count', !upgrading.includes('with three differences') && ['or decodes a reference 0.5.2 writes', 'A title a release before 0.2.3 posted raw (#87) is decoded at intake all the same', '- A finding line whose path holds a backtick, which a release before 0.5.2 posted in one run of backticks, is read', '- A reply is read from its own start', '- `has-review` and `last-round` read only the first line of a review body', '- `human-review` reads the answers marker on a reply\'s last line', '- `defer` finds an issue Redline already opened by the issue\'s last line', 'and a release before 0.5.2 does not read that line, as it did not read its own line for such a path'].every((s) => upgrading.includes(s)), 'docs/upgrading.md, Two Redline versions on one pull request (0.5.2, #88)')
```

This is case (a).

**Expected red:** (a).

### 2. The change

**`docs/upgrading.md`**, "Two Redline versions on one pull request (0.5.2, #88)". Four edits. The heading, the sentence `Continue a pull request that a 0.5.2 run reviewed with 0.5.2 or later.`, the first and third items of the list and the closing paragraph (`A stopped run does not cross the change: ...`) are kept as they are; the checks at 5141 and 5150 read them.

**(i)** In the paragraph at 73, replace:

```text
A title that holds none of the four reads the same under both. Continue a pull request that a 0.5.2 run reviewed with 0.5.2 or later.
```

with:

```text
A title that holds none of the four reads the same under both. A finding line whose path holds a backtick is posted from 0.5.2 with the path in a longer run of backticks, and a release before 0.5.2 does not read that line, as it did not read its own line for such a path: it does not carry that finding forward (measured by running 0.5.1's pattern on both lines; #144, R4-1). Continue a pull request that a 0.5.2 run reviewed with 0.5.2 or later.
```

**(ii)** Replace the line at 75:

```text
0.5.2 reads what an older release posted, with three differences:
```

with:

```text
0.5.2 reads what an older release posted as that release did, except where a reader now takes a line from the place Redline writes it ([running.md](running.md), "What each reader takes"), or decodes a reference 0.5.2 writes. The items after the third were measured by running both releases' readers on one post (#144, R4-1):
```

**(iii)** At the end of the second item (78), which ends `reads back with a line break in its place.`, append, on the same line after one space:

```text
A title a release before 0.2.3 posted raw (#87) is decoded at intake all the same: a `&#96;`, `&#183;`, `&#10;` or `&#13;` typed in it outside a code span now reads back as its character, and a `&#8288;` typed after a `$` before a code span is taken off, where before 0.5.2 each read back as typed (read off `readBack`, which cannot tell which release posted a title).
```

**(iv)** After the third item (79, `- A finding line is read only with its own inline comment, ...`), before the empty line that ends the list, add these five items, each on its own line:

```text
- A finding line whose path holds a backtick, which a release before 0.5.2 posted in one run of backticks, is read, with its own comment or marker as above. Before 0.5.2 the line was not read at all, so its finding was never carried.
- A reply is read from its own start: its first line, or its fourth behind a marker, with its round prefix taken off once. Before 0.5.2 a reply that held `Redline round N: ` again after its prefix was read from there, so a reply that quoted those words was read by the quote: a decline whose reason quoted `Redline round 1: not changed in this round.` read as not changed, and its finding was carried again. It now reads as declined, and the finding is settled (#144, R1-2).
- `has-review` and `last-round` read only the first line of a review body, and `last-human-review` only a comment's first line, or its fourth behind a marker. Before 0.5.2 they read every line, so a review body whose summary or moved description held a line break and then `Redline round N`, or a comment whose free text held a line `Redline human review N`, counted as that round or that pass. It no longer does: a run that reaches round N posts it, and the next round or pass is numbered from the first lines alone.
- `human-review` reads the answers marker on a reply's last line. Before 0.5.2 it read the first marker in the reply, so a reply whose free text quoted a marker answered the comments the quote named, and a comment only its own marker named stayed open to a later human review pass. That comment now reads as answered.
- `defer` finds an issue Redline already opened by the issue's last line. Before 0.5.2 any line of the body counted, so an issue an older release opened that someone added text below is no longer found: a revise pass over that round that defers the same finding again, with no record of the filing in the round's spec folder, opens a second issue (see Known limits in the README).
```

Read the section back whole after the edit: one list of eight items, each opening `- `, with an empty line before and after it.

### 3. Docs

No file under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/` changes, so there is no Docs entry. The change is to `docs/`.

Commit: `redline: R4-1 list every reader that reads an older release's post differently in the upgrade section, with no count (#88)`.

## Task 3: R4-2 — keep a composed sentence's parts beside the object that carries it, so a restatement in the same words is free text

**Files:** `workflows/redline-loop.js`, `tests/loop-test.mjs`

### 1. Red

**In the posted-text block** of `tests/loop-test.mjs`, after the check `posted reply: the autopilot's sentence is recorded plain` (2894), inside the same braces, using `rules`, `ruleP`, `cfg`, `handoffOf` and `WJ` (2873-2875, 2847, 42):

```js
    // A restatement whose words are a sentence the workflow composed in the same run (#144, R4-2):
    // the parts follow the decision or the outcome that carries them, never the words, so the
    // person's restatement is free text whatever it says, and the workflow's sentence beside it
    // keeps its mention live.
    const echo = '@author chose: Make the change by hand after the run.'
    const echoP = '@' + WJ + 'author chose: Make the change by hand after the run.'
    const twin = await go('posted reply: a restatement that reads word for word like a sentence the workflow composed', { ...baseArgs, askRules: rules, decisions: { 'R1-1': { choice: 'Make the change by hand after the run', notes: '', date: '2026-11-30' }, 'R1-2': { choice: 'Make the change by hand after the run', notes: echo, date: '2026-11-30' }, 'R1-3': { choice: 'Keep it', notes: echo, date: '2026-11-30' } } }, { reviews: [[cfg, f('R1-2', 'correctness', { file: 'config/project/other.yaml', line: 4 }), f('R1-3', 'correctness')], []], ask: ['R1-3'], commitIds: [['R1-3']] })
    const twinSaid = (id) => replyFor(twin.calls, 'push and reply r1', id)
    check('posted reply: the workflow\'s own sentence keeps its mention live beside a restatement in the same words (#144, R4-2)', twin.res.status === 'done' && twinSaid('R1-1') === 'Redline round 1: left to @author under repository rule craft-config (' + ruleP + '). ' + echo + ' · decided by: @author', [twin.res.status, twin.res.error, twinSaid('R1-1')])
    check('posted reply: a left finding\'s restatement in the words of the workflow\'s sentence is free text (#144, R4-2)', twinSaid('R1-2') === 'Redline round 1: left to @author under repository rule craft-config (' + ruleP + '). ' + echoP + ' · decided by: @author', twinSaid('R1-2'))
    check('posted reply: a decision\'s restatement in the words of the workflow\'s sentence is free text (#144, R4-2)', twinSaid('R1-3') === 'Redline round 1: ' + echoP + ' Applied in 1bbbbbb (redline: R1-3 fix). · decided by: @author', twinSaid('R1-3'))
    check('posted handoff: the Left to line and the decision\'s line post such a restatement as free text, beside the workflow\'s sentence (#144, R4-2)', handoffOf(twin).includes('\n- **R1-1** title R1-1: rule craft-config (' + ruleP + '); left to @author under repository rule craft-config: ' + echo + ' · decided by: @author') && handoffOf(twin).includes('\n- **R1-2** title R1-2: rule craft-config (' + ruleP + '); left to @author under repository rule craft-config: ' + echoP + ' · decided by: @author') && handoffOf(twin).includes('\n- **R1-3** title R1-3: ' + echoP + ' Applied in 1bbbbbb. · decided by: @author\n'), handoffOf(twin))
    check('posted reply: the result holds the three notes plain (#144, R4-2)', !/&lt;|&amp;|&#8288;|&#96;/.test(JSON.stringify(twin.res)) && ['R1-1', 'R1-2', 'R1-3'].every((id) => (twin.res.decided || []).some((d) => d.id === id && d.notes === echo)), twin.res.decided)
```

These are cases (b1) to (b5): (b1) the composed sentence's reply, (b2) the left restatement's reply, (b3) the decision's reply, (b4) the handoff lines, (b5) the result.

**In the left-finding block**, after the check `left: dropped at the end, the finding stays left, with the drop in its late reply, and is listed as overruled by nobody` (5563 before Task 2), using `ruleArgs`, `pickOf`, `DEFER`, `LEFT`, `reason`, `goAhead`, `dropAnswer`, `dropNotes`, `deferredUnderRule` and `detail` (5423-5441, 5540-5541, 404):

```js
  // A left finding picked with no restatement, its draft held to the end (#144, R4-2): the
  // sentence that stands in is the workflow's, its parts kept beside the outcome, and the copy the
  // answer makes at Finish carries them, so the late reply keeps the mention live.
  const bareChoice = `@author chose: ${DEFER}.`
  const heldBareFiled = await go('left: a deferred rule call picked with no restatement, its draft filed at the end of the run', { ...ruleArgs, deferAt: 'end', decisions: pickOf(DEFER, ''), deferrals: goAhead('R1-1') }, deferredUnderRule)
  check('left: filed at the end, the late reply of a pick with no restatement keeps the workflow\'s mention live (#144, R4-2)', heldBareFiled.res.status === 'done' && replyFor(heldBareFiled.calls, 'deferred replies r1', 'R1-1') === `Redline round 1: ${LEFT} (${reason}). ${bareChoice} Deferred to #301. · decided by: @author`, [detail(heldBareFiled), replyFor(heldBareFiled.calls, 'deferred replies r1', 'R1-1')])
  const heldBareDropped = await go('left: a deferred rule call picked with no restatement, its draft dropped at the end of the run', { ...ruleArgs, deferAt: 'end', decisions: pickOf(DEFER, ''), deferrals: dropAnswer }, deferredUnderRule)
  check('left: dropped at the end, the late reply of a pick with no restatement keeps the workflow\'s mention live (#144, R4-2)', heldBareDropped.res.status === 'done' && replyFor(heldBareDropped.calls, 'deferred replies r1', 'R1-1') === `Redline round 1: ${LEFT} (${reason}). ${bareChoice} ${dropNotes} No issue was opened. · decided by: @author`, [detail(heldBareDropped), replyFor(heldBareDropped.calls, 'deferred replies r1', 'R1-1')])
```

These are cases (c), the draft filed, and (d), the draft dropped.

Case (e) is no new check: the existing checks of the autopilot's sentence under a rule pin the copy `withOwner` makes (`rules: the autopilot reply`, 1569; `posted reply: on autopilot the workflow's own sentence keeps its mention live, around a rule reason that is escaped`, 2885; `posted handoff: what Redline would have done is the shaper's text, escaped, before the outcome`, 2886; `posted handoff: after a recommendation of several lines the outcome starts a paragraph of the item, with no separator left before it`, 2888; `left: on autopilot nothing is filed and nothing is asked, and the Left to line names the recommended option`, 5575).

**Expected red:** (b2), (b3) and (b4): the text map finds `echo`, registered by R1-1's outcome, so both restatements are posted with `@author` live. (b1), (b5), (c), (d) and (e) hold before the change. If (b1) or (b5) does not hold, the scenario is wrong, not the code: As built records it and the scenario is put right before the change.

### 2. The change

All in `workflows/redline-loop.js`. Every object keeps its keys in their order, so no prompt, record or result changes (`workflow/replay.md` line 3).

**(i) The map, keyed by the object.** Replace the block from the comment `// A sentence of the workflow's that is carried on as a decision's notes, with the parts it was` (2025) through the closing `}` of `decisionSentence` (2048) with:

```js
// A sentence of the workflow's that is carried on as a decision's or an outcome's notes, with the
// parts it was composed from kept beside the object that carries it (never on it, since the record
// and the result hold the decision), so the notes are posted as they were composed: the workflow's
// words as written, a field escaped. The parts follow the object, never the words: notes with none
// kept beside their object are the person's restatement, one free text, even when they read word
// for word like a sentence the workflow composed (#144, R4-2). Until R4-2 the parts were found by
// the notes' text, so such a restatement was posted from the workflow's parts, its login live. A
// copy of a decision or an outcome takes the parts on through sameNotes.
const composedNotes = new WeakMap()
function ownNotes(holder, parts) {
  composedNotes.set(holder, parts)
  return holder
}
function sameNotes(copy, from) {
  return composedNotes.has(from) ? ownNotes(copy, composedNotes.get(from)) : copy
}
const notesParts = (holder) => composedNotes.get(holder) || [said((holder.notes || '').trim())]

// A decision as it reaches GitHub: the session's one-sentence restatement (choice and reasoning),
// never the person's chat. The choice label stands in only when a decision carries no notes, with
// the workflow's own words around it, so its mention of the person stays live (#144, R1-8).
function decisionParts(decision, human) {
  return (decision.notes || '').trim() !== '' ? notesParts(decision) : [`${human ? 'The author' : personLabelStart} chose: `, field(decision.choice), '.']
}
```

`decisionSentence` goes: its one caller, the left outcome, is (iv).

**(ii) `withOwner`** (2055-2059). Replace:

```js
// A person's decision as the run records it: the workflow owns the attribution, so a decision
// from args carries the login whatever the session wrote, except an autopilot one.
function withOwner(decision) {
  return { ...decision, decidedBy: decision.decidedBy === AUTOPILOT ? AUTOPILOT : personLabel }
}
```

with:

```js
// A person's decision as the run records it: the workflow owns the attribution, so a decision
// from args carries the login whatever the session wrote, except an autopilot one. The copy keeps
// the parts of a sentence the workflow composed as the decision's notes (#144, R4-2).
function withOwner(decision) {
  return sameNotes({ ...decision, decidedBy: decision.decidedBy === AUTOPILOT ? AUTOPILOT : personLabel }, decision)
}
```

**(iii) `leftDecision`** (2079-2088). Replace the function with:

```js
function leftDecision(forced, human) {
  const parts = [`${forced.own ? "Redline's own files" : `Repository rule ${forced.rule}`}: `, field(forced.reason), `. No change made; ${human ? 'the person' : personLabel} makes it.`]
  return ownNotes({
    choice: 'Left to the person',
    notes: plainSentence(parts),
    date: launchDate,
    decidedBy: AUTOPILOT,
    rule: forced.rule,
    ...(forced.own ? { own: true } : {}),
  }, parts)
}
```

The two comment lines above it (2077-2078) are kept.

**(iv) The left outcome** in `outcomesFor` (3894). After the comment that ends `held for the end of the run.` (3893), replace the line:

```js
      outcomes[f.id] = { kind: 'left', rule: left.rule, ...(left.own ? { own: true } : {}), reason: left.reason, notes: decision ? decisionSentence(decision, pass.human) : ownNotes(`No change made; ${pass.human ? 'the person' : personLabel} makes it.`), commits: [], decidedBy: decision ? decision.decidedBy || personLabel : personLabel, filed: (deferredItem && filed[f.id]) || null, dropped: Boolean(deferredItem && dropped[f.id]), dropNotes: ((deferredItem && dropped[f.id] && dropped[f.id].notes) || '').trim(), held: Boolean(deferredItem) && held.has(f.id) }
```

with:

```js
      // Its notes are the decision's restatement, or the workflow's words around the choice when
      // the decision carries none (#144, R1-8), or with no decision the workflow's sentence that
      // the person makes the change. The parts they were composed from are kept beside the outcome,
      // so the workflow's words keep their mention live and a restatement stays free text whatever
      // its words (#144, R4-2).
      const leftParts = decision ? decisionParts(decision, pass.human) : [`No change made; ${pass.human ? 'the person' : personLabel} makes it.`]
      outcomes[f.id] = ownNotes({ kind: 'left', rule: left.rule, ...(left.own ? { own: true } : {}), reason: left.reason, notes: plainSentence(leftParts), commits: [], decidedBy: decision ? decision.decidedBy || personLabel : personLabel, filed: (deferredItem && filed[f.id]) || null, dropped: Boolean(deferredItem && dropped[f.id]), dropNotes: ((deferredItem && dropped[f.id] && dropped[f.id].notes) || '').trim(), held: Boolean(deferredItem) && held.has(f.id) }, leftParts)
```

`plainSentence(leftParts)` is the text `decisionSentence` returned in each branch: the trimmed restatement, or the composed sentence.

**(v) `droppedOutcome`** (3922-3924). Replace:

```js
function droppedOutcome(answer, commits) {
  return { kind: 'decided', draftDropped: true, choice: 'drop', notes: answer.notes || ownNotes(`${personLabelStart} does not want this tracked.`), commits, decidedBy: personLabel }
}
```

with:

```js
function droppedOutcome(answer, commits) {
  const outcome = { kind: 'decided', draftDropped: true, choice: 'drop', notes: answer.notes || `${personLabelStart} does not want this tracked.`, commits, decidedBy: personLabel }
  return answer.notes ? outcome : ownNotes(outcome, [outcome.notes])
}
```

**(vi) The copies in `settleHeld`** (4723-4725). Replace:

```js
      const outcome = answer.action !== 'drop'
        ? { ...d.outcome, held: false, filed: filed[id] }
        : d.outcome.kind === 'decided' || d.outcome.kind === 'left' ? { ...d.outcome, held: false, dropped: true, dropNotes: (answer.notes || '').trim() } : droppedOutcome(answer, d.outcome.commits)
```

with:

```js
      // A copy of a held outcome keeps the parts of a sentence the workflow composed as its notes
      // (#144, R4-2).
      const outcome = answer.action !== 'drop'
        ? sameNotes({ ...d.outcome, held: false, filed: filed[id] }, d.outcome)
        : d.outcome.kind === 'decided' || d.outcome.kind === 'left' ? sameNotes({ ...d.outcome, held: false, dropped: true, dropNotes: (answer.notes || '').trim() }, d.outcome) : droppedOutcome(answer, d.outcome.commits)
```

**(vii) The two readers that took the text.** In `replyBody`'s `left` case (2252) and in `outcomeParts`' `left` case (3956), replace `notesParts(outcome.notes)` with `notesParts(outcome)`. The calls of `decisionParts(outcome, ...)` (2241, 2243, 3950, 3952) are unchanged: `decisionParts` now passes the object.

After the change, this prints nothing:

```bash
grep -n 'decisionSentence\|notesParts(outcome.notes)\|composedNotes = new Map' workflows/redline-loop.js
```

**Mutations, after the commit** (Running the plan):
- **M1**, `withOwner` (ii): make its return `return { ...decision, decidedBy: decision.decidedBy === AUTOPILOT ? AUTOPILOT : personLabel }`. Case (e), the five checks named above, must go red: the autopilot's sentence is posted with `@&#8288;author`. Others that read the same reply may go red too, and are listed by name.
- **M2**, `settleHeld` (vi), the filed branch: make it `? { ...d.outcome, held: false, filed: filed[id] }`. Case (c) must go red.
- **M3**, `settleHeld` (vi), the dropped branch: make it `{ ...d.outcome, held: false, dropped: true, dropNotes: (answer.notes || '').trim() }`, leaving the rest of the line as it is. Case (d) must go red.

Put each back; `git diff --stat workflows/redline-loop.js` prints nothing.

### 3. Docs

- **`workflows/redline-loop.js`**: `docs/running.md`, "How the review is posted", the bullet "What the workflow writes itself is posted as written" (281), and `README.md`, Known limits (129). No reader-facing change: both already say a login the session wrote in a decision's restatement is free text and no longer notifies, and the change makes the code hold to that when the restatement's words equal a sentence the workflow composed.
- No standards sentence turns false: `workflow/agents.md` line 18 says a sentence the workflow carries as a decision's notes is registered with `ownNotes` in every branch that builds one, which still holds. What the round taught is the proposed retrospective's item 1.

Commit: `redline: R4-2 keep a composed sentence's parts beside the object that carries it, so a restatement in the same words is free text (#88)`.

## Task 4: Verification Gate

Gate steps 1 to 9: run `.claude/redline/checks.sh /Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-11-30-1327-144-review-round-4/redline/snapshot.json` until it exits 0; its JSON is the evidence.

Steps 10, 11, 12 and 13 stay as written:

- **10. Docs.** One entry, in Task 3: `workflows/redline-loop.js`, `docs/running.md`, "How the review is posted", and `README.md`, Known limits, with "no reader-facing change" and its reason. No task adds a config key, subcommand, allow rule or exit code. Task 2's change is to `docs/`. The mutations of `workflows/redline-loop.js` are put back, and As built records the `git diff --stat` that printed nothing.
- **11. Version.** `0.5.2` in `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` and `REDLINE_VERSION`, unchanged: the pull request bumped it, and no template body changes this round.
- **12. Standards retrospective.** The list under "Standards retrospective (proposed)" in `shape.md`, as the standards approver approves it.
  - It is applied after the finding commits, in its own commit: `redline: record the round 4 review lessons in the standards (#88)`.
  - Its files: `agent-os/standards/workflow/agents.md`, `agent-os/standards/process/docs-gate.md`.
  - Each edited line is read back in whole.
- **13. Spec folder.** `plan.md` gains an As built section in the last commit: `redline: record the as-built state of review round 4 for PR #144 (#88)`. It records:
  - each task's commit;
  - its red and green counts, read off the gate's summary lines;
  - every mutation run, with the cases it turned red, and the `git diff --stat workflows/redline-loop.js` after it;
  - any existing check that followed a task, and why.

  Any deviation is recorded under Decisions in `shape.md`. Its files: `agent-os/specs/2026-11-30-1327-144-review-round-4/plan.md`, `agent-os/specs/2026-11-30-1327-144-review-round-4/shape.md`.

## As built

Built by the round 4 implementer on 2026-12-01 from `a6c4214`. Every count below is the harness's own summary line, read off the gate's printed output or its kept result, except where run 3 says otherwise.

### Commits

| Task | Finding | Commit | Subject |
|---|---|---|---|
| 1 | spec | `99599f0` | `redline: save review round 4 spec for PR #144 (#88)` |
| 2 | R4-1 | `ad59101` | `redline: R4-1 list every reader that reads an older release's post differently in the upgrade section, with no count (#88)` |
| 3 | R4-2 | `7bfc001` | `redline: R4-2 keep a composed sentence's parts beside the object that carries it, so a restatement in the same words is free text (#88)` |
| 4, step 12 | standards | `3e807a3` | `redline: record the round 4 review lessons in the standards (#88)` |
| 4, step 13 | as built | this commit | `redline: record the as-built state of review round 4 for PR #144 (#88)` |

The standards commit names no finding: both approved edits are lessons, and no part of either finding's fix goes through them.

### Gate runs

Each run is `.claude/redline/checks.sh` with this round's snapshot. Counts are loop (`tests/loop-test.mjs`). Every other check exited 0 in every run.

1. **Task 2 red** (HEAD `99599f0`, Task 2's case added, the doc unchanged): loop 2273 passed, 1 failed, Task 2's (a): `statements: docs/upgrading.md lists every reader that reads an older release's post differently, with no count`.
2. **Task 2 green, Task 3 red** (HEAD `ad59101`, Task 3's cases added, the code unchanged): loop 2281 passed, 3 failed, exactly (b2), (b3) and (b4):
   - `posted reply: a left finding's restatement in the words of the workflow's sentence is free text (#144, R4-2)`;
   - `posted reply: a decision's restatement in the words of the workflow's sentence is free text (#144, R4-2)`;
   - `posted handoff: the Left to line and the decision's line post such a restatement as free text, beside the workflow's sentence (#144, R4-2)`.

   Task 2's (a) passed. (b1), (b5), (c), (d) and the five checks of (e) held before the change, as planned, so no scenario needed putting right. The run counts 2284 checks, ten more than run 1: Task 3's seven, and the run-record check the harness adds for each of its three scenarios that finishes (`tests/loop-test.mjs` 525).
3. **Task 3 green** (HEAD `ad59101`, Task 3's change in the tree, before its commit): loop exited 0, `git.uncommitted` held `tests/loop-test.mjs` and `workflows/redline-loop.js` and nothing else, and `unexpected_files` was empty. Its summary line was not read: a passing check's output is not printed, and the next run replaced the kept result. Run 5, on the same test file and code, reads 2284 passed, 0 failed.
4. **M1, M2 and M3 together** (HEAD `7bfc001`, after Task 3's commit): loop 2277 passed, 7 failed. The printed tail was cut before the summary line, so the count and the names are read off the kept result:
   - M1 (`withOwner` returning `{ ...decision, decidedBy: decision.decidedBy === AUTOPILOT ? AUTOPILOT : personLabel }`), case (e), all five: `rules: the autopilot reply`; `posted reply: on autopilot the workflow's own sentence keeps its mention live, around a rule reason that is escaped`; `posted handoff: what Redline would have done is the shaper's text, escaped, before the outcome`; `posted handoff: after a recommendation of several lines the outcome starts a paragraph of the item, with no separator left before it`; `left: on autopilot nothing is filed and nothing is asked, and the Left to line names the recommended option`;
   - M2 (`settleHeld`'s filed branch as `? { ...d.outcome, held: false, filed: filed[id] }`), case (c): `left: filed at the end, the late reply of a pick with no restatement keeps the workflow's mention live (#144, R4-2)`;
   - M3 (`settleHeld`'s dropped branch as `{ ...d.outcome, held: false, dropped: true, dropNotes: (answer.notes || '').trim() }`), case (d): `left: dropped at the end, the late reply of a pick with no restatement keeps the workflow's mention live (#144, R4-2)`.

   No other check went red, so no other check reads those lines. Put back together; `git diff --stat workflows/redline-loop.js` printed nothing.
5. **After the standards commit** (HEAD `3e807a3`): `ok: true`, all nine checks exit 0. Loop 2284 passed, 0 failed, read off the kept result. `unexpected_files` and `uncommitted` are empty.

### What each task records

- **Task 2:** (a) was red before the change (run 1) and green after (run 2). The section reads back as one list of eight items, each opening `- `, with an empty line before and after it; the checks at 5141 and 5150 kept their strings and passed.
- **Task 3:** (b2), (b3) and (b4) were red before the change (run 2) and green after (run 3). (b1), (b5), (c), (d) and (e) held before it, as planned, and each of (c), (d) and (e) was seen red under its mutation (run 4). After the change, `grep -n 'decisionSentence\|notesParts(outcome.notes)\|composedNotes = new Map' workflows/redline-loop.js` printed nothing.
- **Existing checks:** none changed its expectation, and none went red outside the mutation run.
- **Standards:** the two approved edits, `workflow/agents.md` line 18 and `process/docs-gate.md` line 22, read back whole: each closes every parenthesis it opens (three and two pairs).
- **Version:** `0.5.2`, unchanged.

### Deviations

None. The gate's output form shaped two records, as runs 3 and 4 say: run 3's count is taken from run 5, and run 4's from the kept result.
