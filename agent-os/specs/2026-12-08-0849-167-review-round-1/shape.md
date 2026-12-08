# PR #167 review round 1: two comments on the old layout, a trailing space the readers need, and the words after a one-line text that begins a paragraph — Shaping Notes

Shaped by Redline in unattended mode, for review round 1 of PR #167 (issues #145, #151, #152), from the round's four findings (`redline/round-1-review.json`, `redline/round-1-findings.json`). Line numbers are at `99b99af`, the head of the branch.

## Scope

The round's four findings, nothing more:

- **R1-1** (nit): `postedBlock`'s doc comment says a text of one line is "never quoted" and "quoted like any other", meaning two different quotes.
- **R1-2** (correctness, unconfirmed): after a text of several lines starts a paragraph of its own (the #145 spec, decision 15), the workflow's line can end in the space the round readers need (`Redline round 1: declined: `). The claim is that the GitHub agent's byte-for-byte copy could drop it.
- **R1-3** (nit): `issueDraft`'s comment still says only the later lines of Why and Proposed fix are indented.
- **R1-4** (correctness, confirmed, cause outside the diff): a one-line free text that begins a paragraph and opens a heading, a quote or a list takes in the workflow's next words. The pull request's spec, comment and docs claim that nothing in a one-line text can do so.

What is built: two comment fixes in `workflows/redline-loop.js`, and one in `tests/loop-test.mjs` that R1-3's sweep found. The shaper declined R1-2 and put R1-4 to the person. The person decided both on 2026-12-08: R1-4 takes "Own paragraph after it" (Task 4), and R1-2's decline is overruled to `fix`, the round readers taking a reply whose first line ends at the colon (Task 5). See Decisions. The plan approver's adjustment 1 had Task 5 planned as a sweep and its cases corrected; see "R1-2 sweep" and "Plan adjustments".

## Unattended answers

1. **Visuals.** None. The findings concern posted Markdown, and no role in a Redline run can render it. Decided by: redline
2. **Product context.** `agent-os/product/` holds `mission.md`, `roadmap.md` and `tech-stack.md`. None of the findings bears on them: each concerns a comment or the layout of a posted body inside the pull request's own scope. Decided by: redline
3. **References.** The code the findings name, their callers and tests, and the pull request's own spec (`agent-os/specs/2026-12-07-2034-145-151-152-rendering-batch/`). Each is listed in `references.md`. Decided by: redline
4. **Standards.** `workflow/agents.md`, `process/docs-gate.md`, `testing/tests.md`, `process/release.md` and `prompts/attribution.md`, as `standards.md` copies them. Decided by: redline
5. **Do the readers' code change in this pull request? (R1-2)** No, by the pull request's own record.
   - Its spec's shaping default: "`scripts/redline-gh.sh` changes in comments only ... No reader's code changes" (rendering batch `shape.md` line 54).
   - Its decision 10: "No reader's behaviour changes in this spec, so none of them shares a changed reader" (line 32).
   - The PR description: "No template, agent file, skill, guard or hook file is touched, and no reader's code changes."

   A reader-side guard for R1-2 would reverse that, which is why R1-2 has no cheap guard that is right either way (Decisions, R1-2). Decided by: redline
6. **What does the pull request say about the words after a one-line text that begins a paragraph? (R1-4)** Its shaping default: "After a one-line text that begins a paragraph, the workflow's next words stay on its line (`~~~ not now & never` then ` No issue was opened.`): nothing in a one-line text can take them" (rendering batch `shape.md` line 52; `plan.md` line 46). The comment above `postedSentence` (`workflows/redline-loop.js` lines 2032-2035) and `docs/running.md` line 275 ("after a text of one line it stays on the line") say the same.
   - The code agrees that the words stay on the line.
   - The reason given does not hold. `postedText` leaves a leading `#`, `>`, a bullet or `1.` as written (traced: `postedBlock` line 1834, `postedSentence` line 2060, `apart` reset at line 2063).
   - Table G measured that row with the two fence forms only (rendering batch `shape.md` lines 135 and 144).

   Correcting the words only would be a fix. Changing the layout reverses a shaping default the person approved with the plan, so R1-4 is put to the person (Decisions, R1-4). Decided by: redline

## Decisions

### R1-1: name the quote in each sentence of `postedBlock`'s comment — fix

- **Verified.** Line 1805 ends "A text of one line is never quoted: it never reaches the scan", which is about the quote `quoted()` builds for a text escaped whole. Line 1825 says "A text of one line is quoted like any other", which is about the summary's `quote` option. The code bears out both: line 1833 returns a one-line text before the scan, and with `quote` it returns `inQuote(unfenced(postedText(...)))`.
- **Fix.** Name the quote in each sentence (Task 2).
- **Instance or class: `instance`.** The word "quoted" takes two meanings only in this one comment. Searching `workflows/redline-loop.js`, `docs/*.md` and `README.md` for `never quoted` and `quoted like any` finds these two lines and no other. `docs/running.md` keeps the two apart already: the scan's "posted inside a blockquote" and "The summary's quote (#152)".
- **Proportionality.** A nit with no failure. The cost is two comment lines in a file the pull request changed.

Decided by: redline

### R1-2: the space that ends the workflow's line before a text of several lines — fix (the shaper's decline overruled by the person)

What follows down to "Reason, as posted" is the shaper's decline, kept as the record of what the person saw.

- **Second look: still unconfirmed.** The finding's own line names what would confirm it: one push-and-reply step with a decline reason of two lines, comparing line 1 of the reply file the GitHub agent writes with the composed body. What was tried:
  - **The composition.** `postedSentence(['declined: ', said(two lines)])` yields `declined: \n\n...`, since `own = after` (line 1836) and `laid(out, true)` (line 1837). The space is the workflow's, and the loop test pins it in the composed reply: `'Redline round 1: declined: \n\n' + opens['R1-1'] + ...` (`tests/loop-test.mjs` line 2995), and again in the `hostile` reply at line 5734.
  - **The readers.** `opening("reply")` and `whole_reply` (`scripts/redline-gh.sh` lines 321 and 364) need `^Redline round [0-9]+: `. `prior-findings` picks a reply with the same pattern (line 914). `classify` needs `declined: ` (line 895). Without the space the reply is posted unmarked, with only the stderr line (lines 1113-1114). A later run would read the finding as `none` and carry it forward (`CARRY`, `workflows/redline-loop.js` line 129).
  - **The copy.** The push-and-reply prompt tells the GitHub agent to write each file "byte for byte" (line 3092; `agents/redline-github.md` line 16). The shaper cannot run that agent, and the guard refuses `node` to the shaper, so the reviewer's script could not be run either.
  - **The record.** The 503 reply files under `agent-os/specs/*/redline/` hold no first line that ends in a space and none that ends in a bare colon. On `main` a round reply's first line ended in a space in two cases: when its text opened a fence (`const own = after && Boolean(fenceOpening(lines[0]))`, `main`'s line 1808), and when its text was escaped whole (`quoted()` laid with `after`, line 1810). None of the 503 holds a line opening a fence or a `> ` line, so no recorded reply was either case. So the record shows no copy either way.
  - **Open issues.** `redline-gh.sh issues-search` for "trailing space" and "postedSentence" found nothing.
- **Harm if true.** A declined or decided finding's reply would be posted unmarked, and a later run would raise the finding again. The reply stays on GitHub. Nothing is lost and no one is exposed: not security, privacy, data loss or money.
- **No cheap guard is right whether or not the claim holds.**
  - The writer cannot drop the space alone: `Redline round 1: declined:` matches no round reader.
  - A reader that also takes `:$` would change four patterns in `scripts/redline-gh.sh`. That is reader code, which the pull request's spec keeps unchanged by name (Unattended answer 5), and an older release's readers would still not take such a reply.
- **Disposition.** `decline` with `could not confirm`, per point 5 of the unattended section.
- **Reason, as posted:** could not confirm: needs a push-and-reply step for a decline reason of several lines whose written reply file ends line 1 without the space the workflow composed (the loop test pins that space at `tests/loop-test.mjs` line 2995, and the GitHub agent is told to write each body byte for byte).

The shaper's decline was Redline's (`decided by: redline`). The person overruled it after seeing the shaper's list:

- **Disposition:** `fix` (a disposition override of the decline). Task 5.
- **Notes:** The author overrules the decline and has the round readers in redline-gh.sh accept a round reply whose line ends at the colon, as the human pass's pattern already does (in opening, whole_reply, prior-findings' reply pick and its substitution, and classify's declined), pinned by gh-test cases over replies whose first line lost its trailing space and with no writer change, because since decision 15 every reply of several lines ends its first line in that space and a settled finding whose space an agent's copy drops would be posted unmarked and read as having no disposition; if an older release's reader still needs the space, docs/upgrading.md says so.
- **Date:** 2026-12-08

Decided by: @michaelfromtheoutfit

#### R1-2 sweep: every reader, header line and doc line that states a round reply's opening or a decline's `declined: `

Recorded at the plan approver's adjustment 1. The decision above is the person's and stays as it is; this records the cause the task closes, as the unattended section asks of every fix.

- **Correction to the decline record above.** "The writer cannot drop the space alone: `Redline round 1: declined:` matches no round reader" is wrong, measured: that first line keeps the space after the round's colon, so `opening("reply")`, `whole_reply` and the `prior-findings` pick all match it. Only `classify` misses it, reading `declined:\n...` as decided. The line is the shaper's, inside the person's entry, so it is corrected here and not rewritten there.
- **Instance or class: `sweep`.** The cause is a class: each reader of a round reply's opening states the pattern itself (`opening`, `whole_reply`, the `prior-findings` pick and its `sub`, `classify`), and each header line and doc line that describes them states it again, so a fix at one leaves the others reading or saying the space is needed. `where`: `scripts/redline-gh.sh`, where every reader lives.
- **How it was measured.**
  - The readers: each pattern, as written at `99b99af`, run with `jq -n` over `Redline round 1:`, `Redline round 1: declined:`, `Redline round 1:` with a carriage return, and `Redline round 1:x` for the first-line patterns; over `declined:\n\nthe filter`, `declined: the filter`, `declined:` and `declined:because` for `classify`. The new patterns were run over the same inputs and over whole bodies (`Redline round 1:\n\nTrack it`, a CRLF body, the `declined:` body), the `sub` with its lookahead included. Results: the current round patterns miss `Redline round 1:` and take `Redline round 1: declined:`; the current `classify` misses every `declined:` not followed by a space; the new patterns take every case but `Redline round 1:x` and `declined:because`, and the new `sub` leaves the text from the colon's line end. jq's `$` was run too: it matches the end of the string only, not a line end inside it.
  - The marker path (`marked`, `unmarked`, `mark`) and `redline_reply`: each calls `opening("reply")` or `whole_reply`, run as above.
  - `whole_issue`: its Why pattern run over `- **Why it is not fixed in #12:**` with and without the trailing text: it misses the bare line, and `defer` writes the issue's marker on line 1 of every issue it files (the gh-test case at `tests/gh-test.sh` line 1486 pins it), so the pattern reads only an issue filed before 0.5.3.
  - The header and doc lines: found by grep for `Redline round <n>: `, `Redline round N: `, `round [0-9]+: `, `"declined: "` and `declined: ` over `scripts/`, `docs/`, `agents/`, `skills/`, `templates/`, `workflows/`, `README.md` and `.claude/commands/`, and by reading each file's lines joined for the wrapped `"Redline round` / `N: "` (header 104-105, `docs/scripts.md` 114-115). Each hit was read against the readers as measured.
- **Result.** Nineteen members exposed, all closed by Task 5; nine hold. No member is left exposed.

| Member | Where | Found |
|---|---|---|
| `opening("reply")` | `scripts/redline-gh.sh` 321 | fixed (Task 5): misses `Redline round 1:` |
| `whole_reply` | `scripts/redline-gh.sh` 364 | fixed (Task 5): the same pattern |
| `mark`, `marked` and `unmarked`, through `opening` (`reply` at 1113, `review-comments` at 784, `prior-findings` at 922) | `scripts/redline-gh.sh` 331-346 | fixed (Task 5, by `opening`): such a reply is posted unmarked and its marker is not taken off |
| `redline_reply`, and `human-review`'s exclusion of a Redline reply | `scripts/redline-gh.sh` 365, 968-971 | fixed (Task 5, by `opening` and `whole_reply`) |
| `prior-findings`' reply pick | `scripts/redline-gh.sh` 914 | fixed (Task 5): such a finding reads `none` |
| Its `sub`, for a reply in a thread | `scripts/redline-gh.sh` 922 | fixed (Task 5): the prefix is left on the text |
| Its `sub`, for a reply posted as an issue comment (line 4 on) | `scripts/redline-gh.sh` 922 | fixed (Task 5): the same |
| `classify`'s declined | `scripts/redline-gh.sh` 895 | fixed (Task 5): `declined:\n...` reads decided |
| `classify`'s comment | `scripts/redline-gh.sh` 886 | fixed (Task 5) |
| Header, the reply's opening | `scripts/redline-gh.sh` 11-13 | fixed (Task 5): says `"Redline round <n>: "`, with the space |
| Header, `prior-findings`' reply | `scripts/redline-gh.sh` 104-105 | fixed (Task 5) |
| Header, `prior-findings`' declined | `scripts/redline-gh.sh` 115 | fixed (Task 5) |
| Header, `human-review`'s Redline reply | `scripts/redline-gh.sh` 134-135 | fixed (Task 5) |
| The header's copy, the reply's opening | `docs/scripts.md` 21-23 | fixed (Task 5) |
| The header's copy, `prior-findings`' reply | `docs/scripts.md` 114-115 | fixed (Task 5) |
| The header's copy, `prior-findings`' declined | `docs/scripts.md` 125 | fixed (Task 5) |
| The header's copy, `human-review`'s Redline reply | `docs/scripts.md` 144-145 | fixed (Task 5) |
| Where the reply's marker sits | `docs/running.md` 297 | fixed (Task 5) |
| Whose a reply with no marker is | `docs/running.md` 307 | fixed (Task 5) |
| The issue-comment reply's pick, by its marker and header lines | `scripts/redline-gh.sh` 915 | holds: it reads no round opening |
| `pass_in_thread` | `scripts/redline-gh.sh` 370 | holds: it reads `Redline human review N:` only |
| `whole_issue`'s Why and Proposed fix items | `scripts/redline-gh.sh` 380-382 | holds: every issue `defer` files carries its marker (`tests/gh-test.sh` 1486) |
| The GitHub agent's duplicate check | `agents/redline-github.md` 23 | holds: it already writes `Redline round <n>:`, with no space |
| A reply read from its own start (history) | `docs/upgrading.md` 81 | holds: what 0.5.2 changed, true as written |
| A comment with no colon after the round | `docs/upgrading.md` 99 | holds: no colon, untouched by the change |
| The writer's `declined: <reason>` and layout | `docs/running.md` 87, 275 | holds: the writer still writes the space |
| The writer's comment on `declined: ` | `workflows/redline-loop.js` 2290-2291 | holds: the writer still writes `declined: `, and the reader reads it |
| README Known limits, a reply's opening as a whole line | `README.md`, Known limits | holds: it names no pattern |

- **Proportionality.** Likelihood low (the finding stays unconfirmed: it needs the GitHub agent to drop a space at the end of a line), impact a settled finding raised again. The cost is five patterns and their comments in one file the pull request changed, their doc lines in three docs files, five cases and one fixture PR: in proportion, and the person decided the fix.

### R1-3: say what a Why or Proposed fix of several lines does inside its item — fix, by a sweep

- **Verified.** Lines 1969-1970 say "Why and Proposed fix sit inside their list items, so their later lines are indented two spaces". Since decision 15, `postedBlock(item.why.trim(), { item: true })` sets `own = after = true` (line 1836), and `laid(out, true)` writes `\n\n` and then every line indented two spaces. The loop test pins that layout: `- **Why it is not fixed in #114:** \n\n  Because ...` (`tests/loop-test.mjs` line 4055).
- **Fix.** Reword the sentence (Task 3).
- **Instance or class: `sweep`.** The cause is a class: comments written for the layout before decision 15 that the pull request did not reword. `workflow/agents.md` line 17 says a comment that restates a rule changes with it.
  - **How it was measured.** The sweep ran the way `process/docs-gate.md` line 25 asks: the words such a sentence uses (`later lines`, `first line stays on`, `first line on the workflow`, `opens a fence starts a paragraph`, `first line is prose`), over `workflows/redline-loop.js`, `tests/loop-test.mjs`, `tests/gh-test.sh`, `scripts/redline-gh.sh`, `docs/running.md`, `docs/upgrading.md`, `docs/scripts.md` and `README.md`, each file's lines joined. Each hit was read against the layout as pinned (`tests/loop-test.mjs` lines 2995, 4055 and 4056).
  - **Result.** It found one more stale comment, above the #101 filing cases in `tests/loop-test.mjs` (lines 4044-4047).
- **Proportionality.** A nit with no failure. The cost is a few comment lines in two files the pull request changed. No expectation is edited.

Decided by: redline

#### R1-3 sweep: comments and docs that describe the layout of a text after the workflow's words

| Member | Where | Says | Found |
|---|---|---|---|
| `issueDraft`'s comment | `workflows/redline-loop.js` 1969-1970 | "their later lines are indented two spaces" (implies the first line stays on the item's line) | fixed (Task 3) |
| The comment above the #101 filing cases | `tests/loop-test.mjs` 4044-4047 | "their later lines are indented two spaces, a first line that opens a fence starts a paragraph of its own" | fixed (Task 3) |
| `postedBlock`'s comment on `inline` and `item` | `workflows/redline-loop.js` 1807-1814 | a text of several lines starts a paragraph of its own; "the text's lines are indented two spaces" | holds |
| `postedSentence`'s comment on `item` | `workflows/redline-loop.js` 2036-2037 | "every line after its first is indented", meaning the sentence's first line, the item's own | holds |
| `earlierRoundsLines`' comment | `workflows/redline-loop.js` 6297 | a reposted reply's "later lines indented" (`inItem(part.read, 1)` keeps its first line) | holds |
| "The layout" | `docs/running.md` 275 | a text of several lines starts a paragraph of its own; "the text's lines are indented two spaces" | holds |
| Earlier rounds line | `docs/running.md` 280 | a reposted reply, "its later lines indented two spaces" | holds |
| The comment above the reply cases | `tests/loop-test.mjs` 2970-2975 | the new layout, "until then its first line stayed on the workflow's line" | holds |
| Case label | `tests/loop-test.mjs` 2823 | "a first line that opens a fence starts a paragraph of its own" (true, one case of the rule) | holds |
| Check label | `tests/loop-test.mjs` 2995 | "a reason of several lines whose first line is prose starts a paragraph of its own" | holds |
| Check label | `tests/loop-test.mjs` 4055 | "an item's later lines indented two (#101)" (true; its expectation pins every line indented) | holds |

### R1-4: the workflow's words after a one-line free text that begins a paragraph — fix (Own paragraph after it)

- **Verified** (the trace is under Unattended answer 6).
  - `postedSentence` posts a free text that begins a paragraph by `postedBlock(text)` (line 2060). For one line that is `unfenced(postedText(line))` (line 1834), so `apart` turns false (line 2063) and the next string part goes on the same line.
  - The one sentence that reaches it is `draftCloseParts` (line 3984): `[' ', said(dropNotes), ' No issue was opened.']` after a restatement of several lines. It is reached by a finding left to the person under a rule, and by a human pass's decided outcome with a dropped draft.
  - The output for `#`, `>` and a bullet is the same on `main`. For the two fence forms the pull request changed it: on `main` the closing fence line put the words on a paragraph of their own.
- **Instance or class.** The cause is in one place: `postedSentence`'s `apart` rule. Every other free text that begins a line is followed by an empty line the workflow writes:
  - a description, by `''` and `Proposed fix:`;
  - a found, by `''` and `<!-- -->`;
  - the summary, by `''`.

  So option 1 below is one-place.
- **Proportionality.**
  - Likelihood: low. It needs a restatement of several lines, then a one-line drop reason that opens with `#`, `>`, a bullet and a space, or a number with `.` or `)`.
  - Impact: low. Every word is shown, but in a heading, a quote or a nested item.
  - Option 1 costs one line of code, its comment, one docs sentence, three loop pins and one new case.
- **Why it is asked: `spec assumption`.** The fix reverses the shaping default the person approved with the pull request's plan (rendering batch `shape.md` line 52). The options also differ in what a reader of a reply or the handoff sees.
- **Options:**
  1. **Own paragraph after it.** Ends in: **fix.**
     - Change: in `postedSentence`, whatever follows a free text or a field placed at the start of a paragraph starts a paragraph of its own too, one line or many.
     - Effect: no heading, quote or list a one-line reason opens can take the closing sentence or the owner. A plain one-line drop reason after a restatement of several lines also gets its closing sentence on a paragraph of its own.
     - Cost: three loop pins change (`tests/loop-test.mjs` 5734, 5735, 5739), one case is added (`# not worth tracking`), the comment at 2026-2035 and "The layout" in `docs/running.md` follow, and the version stays 0.6.1.
  2. **Correct the claim, track the layout.** Ends in: **defer.**
     - Change: the comment above `postedSentence`, the test comment at 5723-5728 and `docs/running.md` 275 say that such a text which opens a heading, a quote or a list takes the words after it. A README Known limits line names it, and an issue is filed for the layout change.
     - Effect: behaviour unchanged.
  3. **Correct the claim only.** Ends in: **fix.**
     - Change: the same comment, test-comment, docs and Known limits edits, with no issue.
     - Effect: the case stays a known limit.
- **Recommended:** Own paragraph after it.
  - It closes the case by the writer's rule, as `workflow/agents.md` line 50 asks: "A layout the workflow writes around a free text holds by what the writer always writes, never by a test of the text".
  - No line of the reason is tested.
  - The cost is inside two files and one doc section the pull request already changed.
- **Decision.**
  - **Option chosen:** Own paragraph after it. Ends in: **fix.** Task 4.
  - **Notes:** The author has whatever follows a free text that begins a paragraph start a paragraph of its own, so a one-line reason that opens a heading, a quote or a list can no longer take Redline's closing words or the owner, which reverses the spec's shaping default at small cost and removes the case instead of documenting it.
  - **Date:** 2026-12-08

Decided by: @michaelfromtheoutfit

### As built: two deviations in Task 5

- **`classify`'s comment says "the end of the line", not "the line's end".** The comment sits inside the single-quoted jq program `prior-findings` runs, so the apostrophe of "line's" ended the quote and the script stopped parsing (`bash -n` and shellcheck failed at that line on the first green run). The meaning is the plan's; no proof grep reads that line. The header's four places, outside the jq program, keep "the line's end" as the plan wrote them.
- **`docs/upgrading.md`'s second measured line names the thread.** The red run's readers found R1-5's reply, posted as a PR comment under its finding's marker, with `Redline round 1:` left at the start of its text, where the draft said such a reply "is no reply of Redline's". The line now says that holds for a reply in a thread, and what an older release does with the PR comment, as the plan asks a measured line to be corrected to the red run.

Decided by: redline

## Declined

None. The shaper declined R1-2, and the person overruled the decline to `fix` (Decisions, R1-2; Task 5).

## Deferred

None.

## Plan adjustments

The plan approver bounced the plan once (adjustment 1 of at most 2), with four adjustments, all to Task 5. Each is applied; none needed a decision in one of the cases a person is asked, since each corrects the plan of the fix the person chose and changes nothing about what it does.

1. **Header lines 11-13 and their copy.** The header's statement of a reply's opening (`"Redline round <n>: " or "Redline human review <n>:" a reply in a thread`, the approver's lines 10-11; at `99b99af` the sentence runs over 11-13) and its verbatim copy at `docs/scripts.md` 21-23 are now the first place in Change 1's header list, with the new lines written out, and the proof greps that the old wording is gone from both files and the new one is in each.
2. **The sweep table.** R1-2's cause is recorded as `sweep` under "R1-2 sweep" above, with every member the approver named and the ones the sweep found besides (the marker path, `redline_reply`, the issue-comment route, `pass_in_thread`, `whole_issue`, `docs/upgrading.md` 99, the writer's lines, README Known limits). The decision entry itself is the person's and is unchanged; the sweep and a correction of the decline record sit under it.
3. **The stated expectations.** Measured with jq at shaping, the approver's reading holds: `Redline round 1: declined:` keeps the space after the round's colon, so today it is posted marked and its reply is found, read as decided. Task 5 now has the bare `Redline round 1:` as the posting case that goes red, the `declined:` case as a neighbour already marked, and "Running the plan" says each task names which of its cases are red and which are neighbours. The `docs/upgrading.md` draft says an older release reads R1-1 as decided where 0.6.1 reads declined, R1-2 and R1-3 as having no reply, and posts only the bare `Redline round 1:` body unmarked, with the stderr line. Because the readers' code at `99b99af` is `main`'s (the pull request changed comments only in `scripts/redline-gh.sh`), the red run is that measurement, and As built records it.
4. **The subcommand.** The posting cases post through `gh reply 20 1001 <file>`, read the posted body with `posted_reply` and stderr with `grep -c` on `"$UNMARKED"`, as the marker cases at `tests/gh-test.sh` 1203-1245 do. There is no `post-reply`.

Besides the four: a fifth finding is added to fixture PR 37, R1-5 in the review body with its reply as an issue comment, since the sweep found the `sub` at 922 serves that route too and no case would pin it.

## Standards retrospective (proposed)

Listed from the decisions above:

- **R1-1:** no change. It is the wording of one comment, and no rule was missing.
- **R1-2 (overruled to fix):** add to `workflow/agents.md` line 10, at its end, this drafted wording:

  > ; and a fix the person decides (a decline overruled to fix, an option chosen) is given its `cause` by the shaper that plans its task, with its sweep table when the cause is a class, as a fix the shaper sorts is, and each case the plan says goes red is run against the code as it stands before the plan says so: #167's R1-2 was overruled to fix and planned with no table, so the plan named the readers and two header entries and missed the header's own statement of the reply's opening and its verbatim copy in `docs/scripts.md`, and it called a decline whose first line ends at `declined:` unmarked today, where the round's colon keeps its space and it is marked, until the plan approver's adjustment (#167, R1-2)

  The rest holds: `process/docs-gate.md` already asks that the whole lines a reader meets in more than one place are checked against the code when any copy is written, which Task 5 does for `docs/running.md`'s two lines, and that a form an older release's reader does not decode gets its `docs/upgrading.md` section, which Task 5 writes.
- **R1-3:** already in a standard.
  - `workflow/agents.md` line 17: a comment in the workflow that restates the rule is changed with it.
  - `process/docs-gate.md` line 25: a sweep searches the code's and the tests' comments, each file read with its lines joined.
- **R1-4, the measurement (proposed now, whatever the answer):** add to `workflow/agents.md` line 52, after "until the opening rows were run (#145, Table F)", this drafted wording:

  > ; and a text of one line that begins a paragraph is measured with every opening the table runs, not only the forms its issue names: the #145 spec's Table G ran the two fence forms alone, and its shaping default that nothing in a one-line text can take the workflow's words after it did not hold for a heading, a quote or a list (#167, R1-4)

- **R1-4, the layout (was held for R1-4; drafted now that the person chose "Own paragraph after it").** In `workflow/agents.md` line 50, the first sentence's list of layouts the writer always writes, which now ends "and after the workflow's words every text of several lines starts a paragraph of its own, whatever its lines hold.", gains a fourth item before that full stop, this drafted wording:

  > , and whatever the workflow writes after a free text that begins a paragraph starts a paragraph of its own, one line or many, so a heading, a quote or a list a one-line text opens cannot take the workflow's words or the owner (#167, R1-4)

  Options 2 and 3 were not chosen, so nothing beyond this and the measurement line above is proposed.

## Context

- **Visuals:** None.
- **References:** see `references.md`.
- **Product alignment:** N/A (Unattended answer 2).

## Standards Applied

- `workflow/agents.md`: the shaper decides and a person is asked in named cases only (line 9). A class is settled by a table of every member, measured by running (line 10, R1-2's sweep). A comment restating a rule changes with it (line 17, R1-3). A layout holds by what the writer always writes (line 50, R1-4). A text laid beside the workflow's words is measured where it opens and where it ends (line 52, R1-4).
- `process/docs-gate.md`: the Docs entries (lines 5, 10, 16; line 16 is why `docs/scripts.md` changes with the header in Task 5's commit), and a sweep reads comments and docs with their lines joined (line 25, R1-2 and R1-3).
- `testing/tests.md`: a change to a tested surface adds a case, with a row beside it for the neighbouring decision that must not change (line 30). Red before green (line 36). Both apply to R1-4's option 1, which the person chose (Task 4), and to R1-2's reader change, which the person's override made a fix (Task 5); the comment fixes add no case.
- `process/release.md`: the version stays 0.6.1. The pull request bumped it, and a review round adds none. Task 5 changes reader code in `scripts/redline-gh.sh`, below no template header, so it is a patch-level change inside the same unreleased version.
- `prompts/attribution.md`: commits and the spec carry Redline's label only.
