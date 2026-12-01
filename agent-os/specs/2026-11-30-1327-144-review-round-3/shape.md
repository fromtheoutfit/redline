# PR #144 review round 3: what the docs say of a one-line fence, a writer's quoted fence, code after a heading and a resolved why, and a teammate's text that opens with Redline's words — Shaping Notes

Shaped by Redline in unattended mode, for review round 3 of PR #144 (issues #88 and #101), from the round's five findings (`redline/round-3-review.json`, `redline/round-3-findings.json`). Line numbers are at `8db301f`, the head of the branch.

## Scope

The round's five findings, nothing more. The reviewer found that the round 2 fixes hold at this head.

- **R3-2** (correctness): `has-review`, `last-round`, `human-review` and `last-human-review` take a teammate's review or comment whose first line opens with Redline's words as Redline's.
- **R3-3** (correctness): a one-line description or proposed fix that starts with a fence run is posted as an empty code block, while `docs/running.md` line 267 says a text of one line is posted as a one-line field is.
- **R3-1** (nit): Known limits says a fence in a writer's blockquote shows as lines of text, which is not so of a tilde fence.
- **R3-4** (nit): four spaces directly after a heading or a thematic break are escaped as prose, so GitHub shows them as code with entities, and the docs name only the case after a closing fence line.
- **R3-5** (nit): the handoff's Earlier rounds line posts a resolved why through the one-line rule, while `docs/running.md` line 263 lists it under the block rule.

## Unattended answers

Every question Steps 1 to 5 would put to a person, answered from the findings and the code, with the evidence opened for each.

1. **What is being built?** Four fixes and one deferral, with no call for the person:
   - R3-1, R3-3, R3-4 and R3-5: the docs are made to say what the rule does, as the pull request's spec chose it, and each case is pinned in `tests/loop-test.mjs`.
   - R3-2: deferred, with a Known limits line and a sentence in `docs/running.md` as its mitigation, and a drafted issue.

   Evidence: the findings JSON in the invoking prompt and `redline/round-3-findings.json`. No finding carries `sameClassAs`, a `knownAs` or an ask rule.
2. **Visuals?** None.
3. **Reference implementations?** The code each finding names, its callers and its tests (`references.md`).
   - The reviewer's reproduction for this round is `/tmp/redlinerepro/reviewer-r3-probe.mjs` with `reviewer-r3-cases.json`: it cuts `postedBlock` and its helpers out of `workflows/redline-loop.js` and runs the eight texts of R3-1, R3-3, R3-4 and R3-5. I read it. The shaper's guard refuses `node`, so I could not run it, and I traced each of its texts through the code by hand instead (Decisions).
   - `/tmp/redlinerepro/reviewer-r3-ReproTest.php` is a Pest test of another repository, written on 2026-11-30 before this run's round 3. It is unrelated.
   - Mine are under `/tmp/redlinerepro/shaper-r3-144-*` (R3-2's measurement).
4. **Product context?** `agent-os/product/mission.md` line 15: "The verifier states what is true; the shaper fixes what a careful author would fix without asking, defers what is worth doing outside this pull request, declines what is not worth doing with a reason a teammate can read". The sorting below follows it.
5. **Standards?** These apply (`standards.md`):
   - `scripts/bash-conventions` (line 44, readers by position);
   - `workflow/agents` (lines 12, 44, 48 and 49);
   - `testing/tests` (lines 10, 30, 36 and 37);
   - `process/docs-gate` (lines 5, 17 and 18);
   - `process/release`;
   - `process/standards-retrospective`;
   - `prompts/attribution`.
6. **R3-3: what does the pull request's spec say a one-line text that opens a fence becomes?** A fenced block, given its closing line. The spec (`agent-os/specs/2026-11-30-0735-88-multi-line-posted-text-newline-rule/`) says so three times:
   - `shape.md`, Build defaults of Task 3: "**A one-line text goes through the scan,** so one that opens a fence is given its closing line."
   - `plan.md`, As built, Task 3: "**A one-line text goes through the scan** where the plan gave it to `postedText`. Its bytes are the same for prose; a line that opens a fence is given its closing line."
   - `shape.md`, Build defaults of Task 4: "**A free text that begins a paragraph is read as a block from its first line.** This happens to a drop's reason after a restatement of several lines."

   Two pins hold it:
   - `tests/loop-test.mjs` 2744: `` '```php' `` is posted as `` '```php\n```' ``;
   - 5515-5518: a drop's reason `~~~ not now & never` is posted as `~~~ not now & never\n~~~`, and the comment there says "a run of tildes that begins it is a fence, which is given its closing line and takes nothing after it".

   The render is recorded too, in `plan.md`'s As built: "a one-line description that is a fence line, closed by the scan: nothing live", rendered as `<div><pre></pre></div>`. The code's own docblock agrees (`workflows/redline-loop.js` 1791-1794).

   So `docs/running.md` line 267 is the one statement that disagrees, and it is the finding to fix.
7. **R3-1: what does the spec say of a fence inside a writer's blockquote?** The scan reads it as prose. The spec chose the scan that does not track containers (decision 19, "the smaller rule, a scan that errs only toward escaping", with tracking list items left to its draft 3).
   - Decision 22 states the cost: "A fence inside a blockquote, which the scan reads as prose, is shown as lines of text." Its render is K19 in `plan.md`'s As built, a backtick fence: `> &#96;&#96;&#96;` shows as text.
   - The same corpus row at Task 3, before decision 22 wrote backticks as references, posted the line `` > ``` `` as written and rendered "inside code, its entities showing (the stated cost)" (`plan.md` 453-455).
   - `inert` writes a backtick as `&#96;` and leaves a tilde (`workflows/redline-loop.js` 1633). So a tilde fence there is posted as the backtick one was at Task 3.

   The README sentence generalises a measurement of backtick fences to every fence: the docs are the finding to fix.
8. **R3-4: what does the spec say of four spaces right after a heading?**
   - The spec's Evidence rendered the raw layout "indented 4 right after a heading" as code (`shape.md` 728-730), and "What the renders show" lists "code after a blank line, at the start of the text, after a heading, a closed fence or a table" (`shape.md` 436).
   - The as built chose the narrower scan: "**An indented block needs an empty line before it.** The plan's "or at the start" is dropped, and four spaces right after a closing fence line are prose, which GitHub shows as code with its entities" (`plan.md` 306).
   - Task 8 was told what Known limits has to name: "four spaces after a closing fence line" (`plan.md` 321). The heading row of the same Evidence was never read against that list.

   `process/docs-gate.md` line 17: "A cost a spec's renderer Evidence records (a link that breaks, an entity that shows) is named in README Known limits in the same PR, each Evidence row read against the costs list before the docs are written". The missing names are the finding to fix.
9. **R3-5: what does the spec say of a resolved why?** Table A in the spec's `shape.md`:
   - A19 "Reply in an earlier thread | resolved why; carried knownAs | ... | The why: Block";
   - A25 "Handoff | Earlier rounds: why and knownAs | verifier | Escaped | one line | One line".

   The as-built pin is `tests/loop-test.mjs` 2914, `- **R1-1** gone: resolved: It went away:&#10;&#10;- the &lt;b> line&#10;- and @&#8288;sam · decided by: redline`. `docs/running.md` itself lists "the `knownAs` and the why on Earlier rounds lines" among the one-line fields (246), and lists the same why under the block rule "after the title on the handoff ... line" (263). The code follows the spec, so line 263 is the finding to fix.
10. **R3-2: does any decision of the spec settle who wrote a body?** No. Decision 12 and Table B settle where a reader takes a line, not who posted it. Every reader in Table B was measured against free text Redline itself posts; none was run on a teammate's text (`shape.md` 255-275).
11. **What may no role here do?** No role in a Redline run can call GitHub's markdown endpoint (the shaper has `redline-gh.sh`'s read subcommands only), and the shaper and the implementer may run no interpreter. So nothing this round says about GitHub's renderer is new measurement:
    - what was rendered in the spec's Evidence or As built is cited as such;
    - what was traced from CommonMark is stated as expected (`process/docs-gate.md` line 18).
12. **Version?** It stays `0.5.2`: the pull request bumped it once (`.claude-plugin/plugin.json` line 4 and `REDLINE_VERSION` line 24 read `0.5.2`, `origin/main` reads `0.5.1`). No template, allow entry or unattended-section body changes this round (gate step 11).
13. **Has any of this been raised before?**
    - `redline-gh.sh issues-search` for `author has-review`, `teammate Redline round`, `human-review reply`, `last-round`, `login reader`, `tilde fence`, `indented block`, `Earlier rounds` and `postedBlock` finds no open issue covering a finding. #88 is this pull request's own.
    - Rounds 1 and 2 of this pull request (`agent-os/specs/2026-11-30-1327-144-review-round-1/` and `-round-2/`) dispositioned R1-1 to R1-8 and R2-1 to R2-4, none of them these. R1-5's decline (a setext underline turning the workflow's words into a heading) is about a different line.
    - The round's own set-aside block collapsed one candidate into R3-3: "`docs/running.md:267` ... is not true for a one-line text that opens a fence".

Decided by: redline

## Decisions

### R3-1: a fence inside a writer's blockquote (fix)

**Confirmed by tracing.** The reviewer's text, `Intro:\n> ~~~\n> a <b> @x\n> ~~~\nafter`, through `postedBlock` (`workflows/redline-loop.js` 1800-1853):
- `fenceOpening` (1857-1860) takes a line only from its start, up to three spaces in, so no line opens a fence: each quoted line starts with `>`.
- All five lines are one prose run (1841-1844). No line holds a trigger, a delimiter row or an open backtick run, so `whole` is false (1849), and each line goes through `postedText` (1850).
- `inert` escapes `&`, `<` and `@` and writes a backtick as `&#96;`, and leaves a tilde (1633).

So the post is `Intro:\n> ~~~\n> a &lt;b> @&#8288;x\n> ~~~\nafter`. GitHub reads a fence inside a blockquote (the spec's Evidence, "Fences GitHub reads as code: ... inside a list item or a blockquote too"), so the writer's code is expected to show `a &lt;b> @&#8288;x`, entities and all. The same holds for a tilde run on a list item's marker line, `Steps:\n- ~~~\n  a <b>`, where no indented fence line follows to send the text to the doubt clause. With a backtick fence, the line is `> &#96;&#96;&#96;`, as K19 rendered: lines of text.

Nothing goes live: the block ends where the quote or the item ends, and the cost is the one decision 19 and `workflow/agents.md` line 49 accept, an entity shown in code.

**Why the docs, not the code.** The spec answers it (Unattended answer 7): the scan reads a container's lines as prose, and errs toward escaping. The reviewer's code alternative, writing a tilde run after a quote or list marker as `&#126;`, is not taken:
- It is a new rendered construct, a reference at the start of a quote's or an item's content, and `workflow/agents.md` line 48 asks that such a rule come from a measurement of that surface. No role here can make one.
- It begins the container tracking the spec left to its draft 3.

The README is reworded to say which fence shows how, with the tilde case stated as expected.

**Instance or class: one-place.** README.md line 123 is the one statement of how a writer's quoted fence is shown: a search of `README.md`, `docs/`, `workflows/redline-loop.js`, `scripts/redline-gh.sh`, `agents/`, `skills/`, `CONTRIBUTING.md`, `agent-os/standards/`, `agent-os/product/` and `templates/` for "lines of text" finds it alone. Rewording it closes both cases, the quote and the list item's marker line.

**Pins.** Three cases in the block table of `tests/loop-test.mjs`: a tilde fence in a quote, a backtick fence in a quote (the neighbour), and a tilde fence on a list item's marker line. Each holds before the change, since the code does not change. Each is seen red under a mutation of `inert` (`plan.md`, Task 2). A statements check pins the README's new words and is red first.

Decided by: redline

### R3-2: a teammate's text that opens with Redline's own words (defer)

**Confirmed by measurement.** I ran the script's own programs on a fixture of my own, `/tmp/redlinerepro/shaper-r3-144-reviews.json` with `shaper-r3-144-comments.json` and `shaper-r3-144-comments-b.json`:
- `FIRST_LINES` (`scripts/redline-gh.sh` 221) piped to `has-review`'s grep (619) matched `Redline round 2 flagged the wrong line, but the rest reads well.`, a teammate's review, before any round 2. `has-review <pr> 2` would exit 0, and the GitHub agent then posts nothing and reports `already posted` (`agents/redline-github.md` line 22; `workflows/redline-loop.js` 2630).
- `last-round`'s pipeline (628-629) printed 2 where 1 was right. The skill starts a launch's first round after it (`skills/redline/SKILL.md` line 100).
- `last-human-review`'s pipeline (789-790) on the comments printed 4 where 0 was right.
- `human-review`'s jq (`/tmp/redlinerepro/shaper-r3-144-human.jq`: a `diff -w` against lines 737-773 shows only the two comment lines and the closing `end`), for `@teammate`:
  - the teammate's reply `Redline round 1 said fixed, but ...` is taken as a Redline reply and left out;
  - having no answers marker, it answers the teammate's earlier comment in the same thread, which is left out too;
  - the review whose body opens `Redline round 2` is left out of the human reviews, with comment 201 under it;
  - selecting that review by id returns nothing.

**Not new with this pull request.** The base read every line of every review body (`origin/main` `scripts/redline-gh.sh` 574-575 and 583-584), and `human-review`'s `redline_review` and `redline_reply` are the same definitions there (600 and 670-671). This pull request narrowed the reading to the first line, the place Redline writes the words, and kept the readers blind to the author.

**Proportionality.**
- **Likelihood:** low, but plausible in a team that uses Redline. It needs a teammate's review body, inline comment or reply whose first line opens with the exact words and a number, as in `Redline round 1 said fixed, but ...`. For `has-review`, the review must come before Redline posts that round.
- **Impact:**
  - a round's review not posted, so its findings get no threads;
  - a later launch numbered past a round that does not exist;
  - in a human review pass, a teammate's review or reply, and the comments before the reply in its thread, silently not taken.

  Nothing is posted wrongly and nobody is notified.
- **Cost of the full fix:** four readers, the fake `gh`'s answer for the account, fixtures and cases in `tests/gh-test.sh`, the header and `docs/scripts.md`, `docs/running.md`, and `docs/upgrading.md` for bodies posted before it.
  - It also needs a choice of what proves a body is Redline's. The reviewer's author check cannot tell the person's own hand-written text from Redline's, since Redline posts from the account of whoever runs it.
  - It would also stop counting a round an earlier run posted from another account: Redline runs on a teammate's pull request too, as the person running it (`workflow/agents.md` line 12).
  - A marker only Redline writes avoids both and needs a rule for every body posted before it.

**Why defer.** The item is worth doing: a teammate's reply in a Redline thread that begins by naming a round is a natural thing to write, and losing it from a human review pass is silent. It does not belong in this pull request:
- the gap predates it;
- this pull request set out to make the readers take a line from its place, which they now do (decision 12);
- the full fix is out of proportion here and turns on a choice of proof this pull request never shaped.

So it is deferred with a drafted issue (Deferred, below).

**Mitigation:** a Known limits item in `README.md`, a sentence in `docs/running.md`, "What each reader takes", and a statements check (`plan.md`, Task 3). It tells a teammate what is read and to open such a text with other words.

Decided by: redline

### R3-3: a text of one line that opens a fence (fix)

**Confirmed by tracing.** The reviewer's description, `~~~ is the separator the parser misses <b>`, posted from `commentBody` (1902):
- `fenceOpening` matches (1858). A tilde fence's info string may hold anything.
- No closing line follows (1824-1828), so the line is pushed as written and `~~~` is added (1831).

The comment holds `~~~ is the separator the parser misses <b>\n~~~`.

The proposed fix `` ```js use the guard `` (1904, `inline`) sets `own` (1806), so it is posted as `Proposed fix: ` and then a paragraph that holds the fenced block, with the closing line added. The same happens to:
- a one-line drafted issue field (1950, 1953-1954);
- a free text of a reply or a handoff line that begins a paragraph after a text of several lines (2017, `apart`).

A one-line free text on the workflow's line in a reply goes through `postedText` (2017), as the reviewer says.

GitHub reads the words after the run as the block's info string and shows none of them. The spec rendered:
- "a one-line description that is a fence line, closed by the scan" as `<div><pre></pre></div>`;
- `~~~ note` as `<pre lang="note"><code>`;
- `` ```@param `` as `<pre lang="@param">`.

Nothing goes live (`plan.md` of the spec, As built).

**Why the docs, not the code.** The spec answers it (Unattended answer 6): a one-line text that opens a fence is a fenced block, given its closing line, chosen at Task 3 and again at Task 4, and pinned by two checks. The reviewer's code fix, `unfenced(postedText(text))` for a text of one line, would undo those build defaults and move both pins. A change that undoes a choice the pull request's spec records is answered from the spec and not taken (rule 4 of the shaper's instructions). The docs are made to state the exception, and Known limits names its cost, the words not shown (`process/docs-gate.md` line 17).

**Proportionality.**
- **Likelihood:** very low. It needs a description, a proposed fix, a drafted issue's field or a paragraph-starting free text whose only line opens with three or more backticks or tildes, then words. The spec's count of this repository's run records found no fenced block in any description or proposed fix.
- **Impact:** display only. The inline comment shows its title and an empty code block, and the words are kept in the round's findings file.
- **Cost:** two sentences, two pins of the documented form and a statements check.

In proportion.

**Instance or class: one-place.** "How the review is posted" in `docs/running.md` is the one place the docs say what the block rule does with a text of one line. Line 267 is its only statement of it: the search above finds "text of one line" there and in two code comments, 1791-1794 and 1987-1992, which already say a one-line text that opens a fence is read as one. Rewording 267 to name every caller that reads such a text whole closes every instance: the description, the proposed fix, a drafted issue's fields and a paragraph-starting free text. Known limits gains the cost line beside it.

**Pins.** Two cases: a one-line description that opens a tilde fence with words after the run, and a one-line proposed fix that opens a backtick fence with words. Each holds before the change, and each is seen red under the reviewer's proposed code as the mutation (`plan.md`, Task 4). A statements check pins the new words and is red first.

Decided by: redline

### R3-4: four spaces right after a heading or a thematic break (fix)

**Confirmed by tracing.** `# Steps\n    run(<b>, @x)` through `postedBlock`:
- Neither line opens a fence, and the second follows no empty line, so both are one prose run (1841-1844).
- `whole` is false (1849), and each line goes through `postedText` (1850).

The post is `# Steps\n    run(&lt;b>, @&#8288;x)`. The spec's Evidence rendered the same layout as a heading and then an indented code block (Unattended answer 8), so the code shows its entities. The same holds after:
- a thematic break that follows an empty line (`p\n\n---\n    x`: `---` holds no pipe, so it is no delimiter row, 1870);
- a heading's underline (`Steps\n===\n    x`).

Nothing goes live.

**Why the docs, not the code.** The as built chose "An indented block needs an empty line before it" and named the one case it saw, a closing fence line. Decision 19 and `workflow/agents.md` line 49 accept an entity shown in code. The reviewer's code alternative, accepting a heading or a thematic break as the line before, is not taken:
- the prose run would have to end at a heading line;
- a thematic break written `* * *` or `- - -` reads as a list marker to `LIST_OR_NOTE` (1802), so it would need a form of its own;
- each form is a new claim that code stays as written, and needs a render no role here can make (`workflow/agents.md` line 48).

The docs name the class instead, as `process/docs-gate.md` line 17 asks.

**Instance or class: one-place.** The class is a line that leaves no paragraph open, directly followed by lines of four spaces: a closing fence line, a heading of either form, and a thematic break. Known limits in `README.md` is where a cost is named, and it named one member of the class. Naming the class there, with `docs/running.md`'s definition of an indented block (269) beside it, closes every member at once.

**Pins.** Three cases in the block table: an ATX heading, a heading's underline and a thematic break, each followed by four spaces. Each holds before the change, and each is seen red under a mutation that posts a prose line of four spaces as written (`plan.md`, Task 5). A statements check pins the new words and is red first.

Decided by: redline

### R3-5: a resolved why on the Earlier rounds line (fix)

**Confirmed by reading and by the existing pin.**
- `earlierRoundsLines` puts the why in `words` (6262) and posts ``field(`${p.title}: ${words}`)`` (6268), which `postedSentence` sends through `postedText` (2012).
- `resolvedReplies` (4571) posts it with `said(r.why)` in the earlier thread.
- `tests/loop-test.mjs` 2914 pins the handoff line as one line with `&#10;`.

**Why the docs, not the code.** The spec answers it (Unattended answer 9). Table A's A25 makes the Earlier rounds why a one-line field, and A19 makes the reply's why a block. The reviewer's code alternative would undo A25 and move the pin at 2914, so it is not taken. `docs/running.md` line 263 is narrowed: the resolved why goes through the block rule in its reply alone, and on the Earlier rounds line through the one-line rule with the title, as line 246 already says.

**Instance or class: one-place.** The two lists in "How the review is posted", the one-line fields (239-251) and the texts under the block rule (261-265), were compared entry by entry. The resolved why is the one text both name. Every other entry of line 263 that sits on a handoff or cap-comment line is posted as a block there, by Table A's A22 ("outcome after the title ... Block, in its item"). So narrowing line 263 closes it. The standard that states the same list, `workflow/agents.md` line 44, has the same wording: it is item 1 of the proposed retrospective below.

**Pins.** A statements check over `docs/running.md`, red first. The behaviour is already pinned at 2914.

Decided by: redline

### Build deviations

Recorded by the round 3 implementer. Each is in `plan.md`, As built. None changes a finding's disposition or a check's expectation.

- **Green runs.** Tasks 2 to 6 were each committed before a green run of their own, as the plan allows: each task's green is the next task's red run, and Task 6's green is Task 4's mutation run and the gate run after the standards commit.
- **Mutations run apart.** The mutations of Tasks 2, 4 and 5 were made one at a time, each put back before the next, with `git diff --stat workflows/redline-loop.js` printing nothing after each.
- **No count for Task 2's mutation run.** The gate's kept result holds the last 200 lines of the loop harness's output, and the harness prints its summary line before the FAIL list, so under that mutation the line fell outside. The run is recorded by the FAIL names the tail holds, which take in every new case of Tasks 2, 4 and 5.

## Declined

None.

## Deferred

### R3-2: tell Redline's own review bodies and replies apart from a teammate's text that opens with the same words

- **Mitigation:** a Known limits item in `README.md` and a sentence in `docs/running.md`, "What each reader takes", saying a teammate's review, comment or reply that opens with Redline's own words is read as Redline's, and to open such a text with other words (`plan.md`, Task 3).
- **Title:** Tell Redline's own review bodies and replies apart from a teammate's text that opens with the same words
- **Found:** `scripts/redline-gh.sh` decides which reviews and comments on a pull request are Redline's by their first line alone, whoever posted them. `has-review` and `last-round` take any review whose body opens `Redline round <N>`. `human-review` takes any such review, and any inline comment or reply that opens `Redline round <N>` or `Redline human review <N>`, as Redline's. `last-human-review` takes any comment that opens `Redline human review <N>`. So a teammate's text that begins with those words is read as Redline's. Measured with the script's own programs on a small fixture:
  - a teammate's review whose body opens `Redline round 2 flagged the wrong line, but ...`, submitted before Redline posted round 2, made `has-review <pr> 2` match. The GitHub agent then skips posting round 2 as already posted, and the round's findings get no threads.
  - the same review made `last-round` print 2 where 1 was right, so a later launch numbers its first round past it.
  - in a human review pass, the review's body and the inline comment under it were left out.
  - a teammate's reply in a Redline thread that opens `Redline round 1 said fixed, but ...` was taken for a Redline reply. It was left out, and, carrying no answers marker, it answered the teammate's earlier comment in the same thread, which was left out too.
  - a comment opening `Redline human review 4` made `last-human-review` print 4 where 0 was right.

  Nothing is posted wrongly and nobody is notified; what is lost is a round's review or a teammate's request, with no sign.
- **Why:** Every release has read these lines this way. Before 0.5.2 the readers took the words from any line of any body. Pull request #144 narrowed that to the first line, where Redline writes them, but did not change who counts as Redline. Telling Redline's text from a person's needs a choice of what proves a body is Redline's, which that pull request did not shape:
  - Redline posts from the account of whoever runs it, so an author check cannot tell the runner's own hand-written review from Redline's;
  - Redline may be run on one pull request from more than one account, so an author check would also stop counting a round an earlier run posted.
- **Full fix:** Write a hidden marker that only Redline writes into its review bodies and replies, for example `<!-- redline:review <N> -->` on the line after a review body's `Redline round <N>`, and the same kind of line in a reply.
  - Have `has-review`, `last-round`, `human-review` and `last-human-review` take a body as Redline's only when it carries the marker, and read a body posted before the marker existed by its first line as today. Say in `docs/upgrading.md` what an older release makes of a body that carries the marker.
  - Add `tests/gh-test.sh` cases for a teammate's review, inline comment and reply that open with Redline's words, beside Redline's own of each kind.
  - Update the script's header, `docs/scripts.md` and `docs/running.md`, "What each reader takes", and remove the Known limits item.

## Context

- **Visuals:** None.
- **References:** `references.md`.
- **Product alignment:** `agent-os/product/mission.md`, Solution, "Every verified item is decided, and the real decisions stay with people" (Unattended answer 4).

## Standards Applied

- `scripts/bash-conventions`, line 44: readers by position. R3-2's deferral records what the rule does not prove, who posted a body.
- `workflow/agents`:
  - line 12: Redline runs as the person running it, on a teammate's pull request too, which is why an author check is no proof (R3-2);
  - line 44: the two lists of the posted-text rule, which R3-5 corrects in the docs and the retrospective proposes to correct in the standard;
  - line 48: a rule for a rendered surface comes from a measurement, which is why the code alternatives of R3-1 and R3-4 are not taken;
  - line 49: the scan errs only toward escaping, and the cost is an entity shown in code.
- `testing/tests`:
  - line 10: one case per clause of the block scan, each fence form taken and refused;
  - line 30: a case per change, and its neighbour;
  - line 36: a pin that holds before is seen red under a mutation;
  - line 37: a Redline round makes the mutation in place, and `git diff` on the file prints nothing after.
- `process/docs-gate`:
  - line 5: no file under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/` changes, so the plan has no Docs entry;
  - line 17: a cost a spec's renderer Evidence records is named in Known limits (R3-3, R3-4);
  - line 18: what was not measured is stated as expected (R3-1, R3-4).
- `process/release`: the version stays `0.5.2`.
- `process/standards-retrospective`: the proposed list below.
  - A search of `agent-os/standards/` for "lines of text", "text of one line", "follow an empty line", "closing fence line" and "why an earlier finding" finds no sentence the tasks make false.
  - `workflow/agents.md` line 44 already disagrees with the code (item 1).
- `prompts/attribution`: commits open `redline:`, and nothing carries a model or vendor name.

## Standards retrospective (proposed)

Classified from this file's Decisions. No drafted line states a count.

1. **R3-5: contradicting a standard.** `agent-os/standards/workflow/agents.md` line 44.
   - It lists "the why in a reply and after the title on a handoff line" among the texts that go through `postedBlock`. The same line lists "a title and a why on the handoff's lines" among the one-line fields.
   - The why after a title on a handoff line is the Earlier rounds line's, which Table A's A25 makes a one-line field.
   - Replace "the reason, the restatement or the why in a reply and after the title on a handoff line" with: "the reason or the restatement in a reply and after the title on a handoff line, and the why in a reply alone, since a why on an Earlier rounds line shares the title's one-line field (#144, R3-5)".
   - Read the whole line back after the edit: its parentheses close as before.
2. **R3-1, R3-3 and R3-4: missing.** `agent-os/standards/process/docs-gate.md` line 17. The line ends "and Known limits named only the bare URL until #89, R3-1". Append:

   "; and the rows of the rule's own as-built corpus are read against it as well, and against every build default and decision that says what the rule does with a kind of input, each for every form the rule treats apart: Known limits named neither a one-line description that is a fence line, which two build defaults of #88 make a fenced block and its corpus rendered as an empty code block while `docs/running.md` said a text of one line is posted as a one-line field is, nor lines of four spaces right after a heading, which the raw renders showed as code and the scan escapes as prose, and it said a fence in a writer's blockquote shows as lines of text, true of a backtick fence, whose run the rule writes as references, and not of a tilde fence, which it leaves as written, until #144, R3-1, R3-3 and R3-4"
3. **R3-2: no change.** Deferred. `scripts/bash-conventions.md` line 44 states where a reader takes a line, which holds. What proves who posted a body is the drafted issue's to settle, and the standard gains that rule when the issue is built.
