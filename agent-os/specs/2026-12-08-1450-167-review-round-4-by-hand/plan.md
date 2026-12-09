# PR #167, review round 4 by hand

## Context

The Redline run on PR #167 (rendering batch, 0.6.1; #145, #151, #152) stopped at its round cap. Round 4's review is posted with five findings and no fixes: R4-1 to R4-4 (nits) and R4-5 (correctness, low). This round closes them by hand on the PR's branch, with no further run. The record is in `agent-os/specs/2026-12-08-0849-167-review-round-4/redline/`.

The twelve decisions in the brief stand as given and are copied into `shape.md` as decisions 1 to 12. Three answers were given while shaping (2026-12-08) and become decisions 13 to 15:

13. **R4-5's mechanism: the colon after a bracket.** In prose the block rule posts where a line can begin a paragraph, outside code, `]:` is written `]&#58;`. No test of shape or position. The three hand-made forms it leaves (the label's closing bracket and its destination inside one code span) are declined: closing them would take code formatting from ordinary text such as `` `if a[i]:` ``. Known limits names them; no draft.
14. **Footnote definitions are closed by the same rule, and the scan's footnote clause is dropped.** No footnote can form, so the scan no longer takes a footnote label for a container.
15. **Text an older release posted, reposted as read: declined, no issue.** Reposting as read is #88's decision 18 and stays. The case needs a definition an older release posted on a pull request 0.6.1 then continues, so it ends with the last such pull request. The `docs/upgrading.md` line and the Known limits pointer are the outcome.

## What was measured before planning

Nothing below is traced. The scripts are in the session's scratch folder (`m/`); Task 1 writes every row into `shape.md` so the tables can be rebuilt without them.

- **Writers.** `workflows/redline-loop.js` ran under the loop harness's own mock, one body a row. A candidate is a scratch copy with replacements, each asserted to match once.
- **As GitHub receives it.** The script's own `mark` put the marker on each reply, comment and issue; a moved comment went through the real `place`.
- **Renders.** Each body went through `gh api markdown -f mode=gfm -f context=fromtheoutfit/redline`, about one a second: 3,857 rows, 2,614 distinct bodies, none refused. Each HTML was read as a tree.
- **Readers.** `prior-findings` of this release and of thirteen older ones read each candidate's replies behind a fake `gh`.
- **Sweep.** The whole harness ran once under each script (922 scenario runs, 15,348 calls; two runs of the head's script are identical).

### Table A: every place a prose paragraph begins in a body Redline posts

Nineteen places, each run with 36 definition forms (33 link reference definitions by form and by where they sit in the text, 3 footnote definitions), 7 neighbours that are no definition, and 4 real links. "Taken" means GitHub shows nothing for the definition's line.

| Place | Before the text | main: first line / after an empty line / one line | Head | Colon rule |
|---|---|---|---|---|
| Inline comment: description | nothing | taken / taken / taken | every form taken | hand-made forms only |
| Inline comment: proposed fix | `Proposed fix: ` | shown / taken / shown | several lines: taken | the same |
| Moved comment (`place`): description | nothing | taken / taken / taken | every form taken | the same |
| Moved comment: proposed fix | `Proposed fix: ` | shown / taken / shown | several lines: taken | the same |
| Drafted issue: found | nothing | taken / taken / taken | every form taken | the same |
| Drafted issue: why, proposed fix | the item's bold label | shown / taken / shown | several lines: taken | the same |
| Reply: decline, decision, not picked, resolved, human pass | `Redline round N: …` | shown / taken / shown | several lines: taken | the same |
| Handoff item: declined, decided, Left to | `- **id** title: …` | shown / taken / shown | several lines: taken | the same |
| Handoff, Earlier rounds: this release's reply, reposted | `… already handled in round N: ` | shown / taken / shown | several lines: taken | the same |
| Review body: the summary | `> ` (one line, unquoted, on main) | shown / shown / taken | every form taken | the same |
| Reply and handoff item, left finding: a dropped draft's reason | a restatement of several lines | taken / taken / shown | every form taken | the same |

- On main a first-line definition was taken only where the text already began a paragraph. Decision 15 of the #145 spec made it so in the places a text follows the workflow's words, and R1-4's layout made a one-line dropped-draft reason a definition too.
- A definition after an empty line, or in a list item of the text, was taken on main in 18 of 19 places.

### Decision 3: a definition leaves its own text

Rendered at the head: a definition in a description linked `[zk]` in the comment's title and proposed fix; one in the summary linked it in a finding line's title and a moved comment; one in a decline reason linked it in another finding's title and reason on the handoff; one in a draft's found linked it in its Why and Proposed fix. A footnote's note is drawn at the foot of the body, below the workflow's last line; one nothing refers to is not shown at all, with the indented lines under it. The workflow itself writes no bare bracketed word (its one bracket is an inline link).

### The candidates

| | Shape test (the reviewer's) | Leading bracket | Colon after a bracket (chosen) | Colon, plus the span clause |
|---|---|---|---|---|
| Definition forms still taken, of 36 | 7 | 4 | 3, hand-made | 0 |
| A real link that begins a line | drawn, 19 of 19 | shown as text, 19 of 19 | drawn | drawn |
| A code span that holds `]:` | drawn | drawn | drawn | shown as text, with every span of its paragraph |
| A reference-style link and its definition | shown as typed | shown as typed | shown as typed | shown as typed |
| Neighbours taken | none | none | none | none |
| Sweep against the head: calls that differ, of 15,348 | 1 | 1 | 1 | 1 |
| Earlier checks red | 2 (the scan's footnote cases, from #88) | the same 2 | the same 2 | the same 2 |
| `prior-findings`, this release and thirteen older | as the head | as the head | as the head | not run |

The scan's footnote clause, rendered on three cases: with the clause kept, an indented line after a footnote-shaped line is drawn as code with `&lt;b>` and `@&#8288;param` showing; with it dropped, the line is code as written, with no live tag or mention.

**One cost the questions did not spell out, rendered after them:** in a text the scan escapes whole (posted inside a blockquote), code holding `]:` shows `]&#58;`, in a fenced block and in a code span, beside the `&lt;` that mode already shows. Known limits names it with the other entities.

### Decision 5

- **R1-4's layout holds.** After a one-line reason that opens a heading, a quote, a `-` item, a `1.` item, a tilde run or a backtick run, the closing sentence and the owner are a paragraph of their own, in the reply and inside the handoff item.
- **R2-1's line is code.** One, two and three spaces before a tab, alone and as a block of three lines: drawn as code as written, no live tag or mention, in a description, a proposed fix, the summary's quote and a draft's found and why.
- **R3-5's join is real.** `-` then `-`, and `1.` then `3.`: the reason is one more item of the restatement's list (of the nested list on a handoff line). `-` then `*`, `1.` then `1)`, and a plain reason: a block of their own.

### Reposted text (decision 15)

Under the head and the colon rule alike: an earlier reply as 0.6.0 posted it, on an Earlier rounds line, has a definition after an empty line and one in a `-` item taken again; an earlier comment's text carried as a description has a first-line definition taken too, and a footnote's note at the foot of the body.

## Tasks

One commit a task, made by the user. I stop at each boundary with the file list, what went red then green, and any difference from this plan. A `.sh` change gets CI's shellcheck by hand before its boundary.

### Task 1: Save spec documentation

`agent-os/specs/2026-12-08-1450-167-review-round-4-by-hand/`:

- `plan.md`: this plan.
- `shape.md`: decisions 1 to 15; how the tables were measured; Table A row by row (each form's text, each place's posted frame, every verdict under main, the head and each candidate); the decision 3 and decision 5 renders; the readers; the sweep; Declined (the three hand-made forms; reposted text, in the user's words); "For you to open": nothing; "For you" in order; "Earlier pins this spec edits".
- `standards.md`, `references.md`. No `visuals/`.

### Task 2: R4-1, Known limits names two places

- `README.md`, "A reason right after a restatement that ends in a list": the place list becomes "(a reply or a handoff line for a finding left to the person)".
- Proof, before the edit: a harness run of a human review pass with a decided finding whose draft is dropped, reading every posted body for the drop's reason. If a body does post the join, I stop and ask.

### Task 3: R4-2, "not tracked"

- `agent-os/standards/workflow/agents.md`, last bullet: "(#167, R3-5, not tracked; README Known limits names it)".
- `tests/loop-test.mjs`, the comment above the R3-5 statement check: "not tracked" for "deferred". The check itself is untouched here.

### Task 4: R4-3, the real effect

- `docs/upgrading.md`, first bullet of "A round reply whose first line ends at the colon (0.6.1)": "…and reads as decided where 0.6.1 reads declined, so it stays settled even when a later coverage pass confirms a finding that was declined for want of confirmation".
- Measured first under 0.6.0's workflow in the harness: the review prompt for an earlier finding read as decided, beside one read as declined.
- Round 1's `plan.md` keeps its copy of the old sentence, as the record of what was planned.

### Task 5: R4-4, the reader row beside a review the selector returns

- `tests/gh-test.sh`, the summary-quote loop: `reviews-35.json` and `pr-view-35.json` gain a teammate's unmarked review (id 351, `Looks fine.`, its own time). The row expects `human-review 35 @author` to return review 351 and no other under every summary; the `pr-comments` counts are read off the run.
- Seen red under a selector that matches nothing (`@nobody`), recorded in As built.

### Task 6: R4-5, the colon rule (decisions 13 and 14)

`workflows/redline-loop.js`:

- A helper beside `unfenced`: the colon after a closing bracket written `&#58;`.
- `postedText` takes a third argument, set only by the block rule, that applies it to each part outside a code span.
- `postedBlock` applies it at its three sites: a one-line text that begins a line, each prose line of a longer text (whole or by parts), each line of a text escaped whole. A one-line text on the workflow's line is untouched, and so is every one-line field (a title is read back by `readBack`, which stays as it is).
- `LIST_OR_NOTE` loses its footnote branch and is renamed for what is left.
- The comment above `postedBlock` states the rule, what it costs and what it leaves, and loses its two mentions of a footnote label.

`tests/loop-test.mjs`, red before green:

- Cases in the scan's list: a definition on a first line (by parts, and in a paragraph escaped whole); in the text's own item and quote; a one-line text that begins a line; a text escaped whole. Neighbours that must not change: a fenced block and a code span that hold `]:`, and a one-line proposed fix on the workflow's line.
- The reviewer's case: a decline whose reason is `[1]: https://example.com/doc` then `see [1] above`, the reply holding `[1]&#58; https://example.com/doc`.
- One case each for the summary's quote, a draft's Why item, a handoff item, and a left finding's one-line dropped reason.
- Statement checks, by key phrase, for the new `docs/running.md` sentence and the README clause.
- Each site, and the dropped footnote branch, is seen red under a mutation on a scratch copy.

Docs, in the same commit:

- `docs/running.md`, "How the review is posted": the rule in the list of what the block rule does; "no footnote" leaves the indented-block and the "does not guess" sentences.
- `README.md`, Known limits: a cost item (a link by reference and a footnote show as typed; what GitHub did until now, rendered; the three hand-made forms still taken and why); `]&#58;` joins the entities code shows in a text escaped whole; "or a footnote" leaves the fence item; the "Text posted before 0.5.2" item gains a pointer.
- `docs/upgrading.md`: one short section on a definition in text posted before 0.6.1 and reposted as read.

No change to `scripts/`, `agents/`, `skills/`, `templates/`, the guard or `hooks.json`. The version stays 0.6.1.

### Task 7: R2-1 and R3-5 as rendered (decision 5)

- `README.md`: the R2-1 sentence says GitHub draws the line as code (rendered) and loses its "if GitHub drew it as prose" clause; the R3-5 item says "takes in", says which markers join as the render shows, and reads "(rendered; #167, R3-5)".
- `docs/running.md`: the indented-block sentence reads "rendered" for the spaces before a tab.
- `tests/loop-test.mjs`: the R3-5 statement check follows the sentence, and its comment says rendered.
- R1-4 has no sentence marked traced; its render is recorded only. Rounds 2 and 3's `shape.md` stay as written.

### Task 8: The record as built, the sweep and the reply drafts

- **Sweep, the standard's way:** the whole harness once under `workflows/redline-loop.js` at `a53d76c` and once as built. Expected differences: the one `post` call of `posted block: a description per clause of the scan`, and the scenarios this spec adds. Any other is put to the user before the boundary.
- **Table A as built:** every row composed again under the built workflow and compared byte for byte with the measured candidate's body; a body that differs is rendered.
- **Reply drafts:** `redline/round-4-reply-R4-1.md` to `R4-5.md`, in Redline's form (`Redline round 4: fixed in <sha> (<subject>). · decided by: @michaelfromtheoutfit`), R4-5's naming the class, the three forms left and the reposted row. Nothing is posted.
- `plan.md` gains As built; `shape.md` its deviations.

### Task 9: Verification Gate

`.claude/redline/checks.sh --baseline`; the Docs step (entries for `workflows/redline-loop.js`: `docs/running.md` "How the review is posted" and README Known limits, Task 6's commit); the version check (0.6.1 kept, on purpose); the standards retrospective, drafted with no count in any line and put to the user before anything is applied, in its own commit.

## Earlier cases this spec edits (decision 8)

- **Exception, a round's case:** round 3's statement check for the R3-5 Known limits sentence, whose key phrase holds "is expected to" (Task 7). Named in `shape.md` and in Task 7's commit.
- **Earlier pins, not a round's:** #88's two scan cases that hold a footnote label (Task 6), and the #145 spec's summary-quote reader row (Task 5, the finding's own fix).
- Every other case from rounds 1 to 3 stays unedited.

## For you

1. Each task's commit, at its boundary.
2. The five replies, from the drafts; the threads.
3. The PR description, stale since R1-2 (round 3's R3-2 lists the sentences).
4. After the merge: the tag and the `CHANGELOG.md` entry.

## Verification

- `node tests/loop-test.mjs` and `tests/gh-test.sh` at each task that touches them, red before green.
- `.claude/redline/checks.sh --baseline` green at the end.
- The as-built bodies equal the rendered candidate's, so the table stands for what ships.

## As built

Built on 2026-12-08, one commit a task, each made by the person.

| Task | Commit | Red, then green |
|---|---|---|
| 1. Spec folder | `81ffca3` | none |
| 2. R4-1 | `bd866f8` | no check pins the clause; `node tests/loop-test.mjs` 2367 passed, 0 failed |
| 3. R4-2 | `4072bd9` | words no check pins; 2367 passed, 0 failed |
| 4. R4-3 | `6ddb5b7` | no check pins the sentence; 2367 passed, 0 failed |
| 5. R4-4 | `93a18b8` | `tests/gh-test.sh` 457 passed, 0 failed; the new row under `@nobody` 456 passed, 1 failed; the old row under `@nobody` 457 passed, 0 failed |
| 6. R4-5 | `71e8513` | cases first: 2373 passed, 16 failed; with the rule: green; statement checks red with the docs set aside (2389 passed, 3 failed); final 2392 passed, 0 failed |
| 7. R2-1 and R3-5 as rendered | `2fb3379` | the check first: 2391 passed, 1 failed; with the README: 2392 passed, 0 failed |
| 8. The record as built and the reply drafts | `9543379` | none |
| 9. The standards retrospective | (its own commit, and this record's) | none |

What was built is what the plan says, with these differences (each is under "Deviations as built" in `shape.md`):

- **Task 5.** The `pr-comments` row counts two bodies (four delimiter lines, two author lines), read off the run. Both rows' names changed to say what they prove.
- **Task 6.** One case more: two definitions on one line, which the mutation that replaces only the first colon needed. The proposed-fix neighbour and its pair sit in the proposed-fix list, an earlier scenario, so the sweep shows that scenario too (decision 20, accepted by the person). `docs/upgrading.md`'s new section also says each older release reads a 0.6.1 reply as its own.
- **Task 6, a slip.** `git stash` and `git stash pop` were used once to see the statement checks red. Nothing was staged and the tree came back as it was. Every other red run used a scratch copy.
- **Task 8.** Two questions were put to the person while it was built: the sweep difference (decision 20) and a typed numeric character reference linked as an issue (decision 21, declined). The gate's baseline ran before this record, so its result is here and Task 9 is the standards retrospective alone.

**The sweep** (Task 8; the detail is in `shape.md`, "As built"): 927 scenario runs and 15,448 calls under each script. 7 scenario runs differ, in 9 calls and 1 result: the scan's scenario (the two #88 footnote cases and this spec's cases in its list), the proposed-fix scenario (one line, in this spec's case), and the five scenarios this spec added. No other earlier scenario differs.

**Table A as built:** every one of its 893 rows, and the 60 bodies of decisions 3 and 5, the footnote clause, the text escaped whole and the reposted rows, equals the body that was rendered, byte for byte.

**Mutations:** eight, one a clause of the rule, each red on a scratch copy (`shape.md`, "As built").

**The gate** (`.claude/redline/checks.sh --baseline`, at `2fb3379` with this folder's record uncommitted): `ok: true`; syntax, hooks, shellcheck, validate, guard, loop, prefs, gate, setup, gh and background each exit 0. Read off their own runs: loop 2392 checks passed, 0 failed; gh 457 passed, 0 failed.

**Docs (gate step 10).** `workflows/redline-loop.js` is the one plugin file this round changed: `docs/running.md`, "How the review is posted" (the bullet "A bracket and a colon", and the two sentences that named a footnote), and `README.md`, Known limits (the item "a link written by reference and a footnote show as typed", the entities a text escaped whole shows in code, the pointer under "Text posted before 0.5.2"), both in `71e8513`. `docs/upgrading.md` gained "A definition in text posted before 0.6.1 (0.6.1)" in the same commit. No script, skill, agent file, template or hook changed, and no config key, subcommand, allow rule or exit code was added.

**Version (gate step 11).** 0.6.1 in `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` and `REDLINE_VERSION`, kept on purpose (decision 9): the pull request bumped it once and no template or marker moved.

**Standards retrospective (gate step 12):** done on 2026-12-08. Seven edits, shown to the person in full and approved as drafted ("Apply all seven"): two in `workflow/agents.md`, two in `process/docs-gate.md`, one in `process/standards-retrospective.md`, two in `testing/tests.md`, in their own commit. `shape.md`, "Standards retrospective", lists each with what it came from. After them `node tests/loop-test.mjs` reads 2392 checks passed, 0 failed, and no standards heading changed.

**Reply drafts:** `redline/round-4-reply-R4-1.md` to `R4-5.md`. Nothing was posted.
