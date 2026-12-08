# PR #167, round 4 by hand — Shaping Notes

## Scope

Redline's run on pull request #167 (the rendering batch: #145, #151, #152; 0.6.1) stopped at its cap of 3 revise rounds. Round 4's review, of the fix diff `521e91c..2a5f79a` and the coverage pass's candidates at `2a5f79a`, left five findings open and unanswered: R4-1 to R4-4 (nits) and R4-5 (correctness, low). No further Redline run follows. This spec fixes the five by hand, on the pull request's branch, and closes it.

- **R4-1** (`README.md`): the R3-5 Known limits item names a human review pass's line for a decided finding, which nothing posts.
- **R4-2** (`agent-os/standards/workflow/agents.md`, `tests/loop-test.mjs`): the new standard and a test comment call R3-5 deferred; its draft was dropped and no issue was opened.
- **R4-3** (`docs/upgrading.md`): an older release that reads a colon-ended decline as decided is said to raise its finding again; a decided finding stays settled.
- **R4-4** (`tests/gh-test.sh`): the summary-quote `human-review` row runs on a fixture with only Redline's review, so a selector that matches nothing passes it.
- **R4-5** (`workflows/redline-loop.js`): a text of several lines whose first line is a link reference definition loses that line where it follows the workflow's words.

R4-5 is one member of a class, so the class is settled once, by a table measured by running and rendering, before any fix: every place a prose paragraph begins in a body Redline posts, with every form of link reference definition found (Table A).

Read before shaping: round 4's review, findings and cap-hit record (`agent-os/specs/2026-12-08-0849-167-review-round-4/redline/`) and the three earlier rounds' `shape.md`. Line numbers are at `a53d76c`, the head the run left.

## Decisions

From the brief, as given:

1. All five findings are in scope. R4-1, R4-2, R4-3 and R4-4 are fixed as their proposed fixes say. R4-2's word is "not tracked". R4-3 states the real effect. R4-4's new row is seen red under a selector that matches nothing.
2. R4-5 is settled by class, not as one instance. Before planning, `shape.md` holds a table of every place a prose paragraph begins in a body Redline posts (a description, a draft's found, a text after the workflow's words, in a list item, in the summary's quote, a one-line text that begins a paragraph, a line after an empty line inside a text), each run with every form of link reference definition found, and rendered. A place on main before this pull request is in scope.
3. The table also answers one question by render: does a definition in one free text link a bracketed word outside that text in the same body (a title, another finding's text, the workflow's own words)?
4. Measure before choosing the mechanism. Render and sweep at least two candidates: the reviewer's shape test, and a rule with no shape test. Show what each costs, a real link that begins a line included.
5. Also render what the run's rounds could not: R1-4's layout, R2-1's indented line, and R3-5's join. A docs sentence marked traced is edited only as its render shows.
6. Everything GitHub draws goes through `gh api markdown -f mode=gfm -f context=fromtheoutfit/redline` and into Evidence. Nothing is posted.
7. Prompts change, so a sweep runs the standard's way against the head the run left, each difference explained. A difference the plan did not list is put to the person.
8. The earlier rounds' cases stay unedited as proof. An exception is named here and in its commit.
9. The version stays 0.6.1. No template, guard or `hooks.json` change; if a table says one is needed, stop and ask.
10. A reply for each of the five findings is drafted in this spec's `redline/` folder, in Redline's form. Nothing is posted.
11. Defer means tracked: a draft under "For you to open". A gap that fails closed and needs a hand-made, unreal input is declined with its reason and no draft.
12. No count goes in a standard, an agent file or the docs.

Decided by: @michaelfromtheoutfit

The person's answers, asked one at a time on 2026-12-08, each with the measurements below. Plan mode allows no file but the plan, so the table stood in the plan file while they were asked, and Task 1 wrote it here:

13. **R4-5's mechanism: the colon after a bracket.** In the prose the block rule posts where a line can begin a paragraph (every line of a text of several lines, a one-line text that begins a line, a text escaped whole), outside code, the colon after a closing bracket is written `&#58;`. No test of the line's shape and none of where it sits. It leaves three of the 36 definition forms taken (d19, d20, o04), all hand-made: the label's closing bracket and its destination sit inside one code span. Those are declined (Declined, 1). Offered beside it, each rendered on the same rows: the reviewer's shape test (leaves seven forms), a leading-bracket rule (leaves four and costs every real link that begins a line), and the colon rule with a clause that escapes whole a paragraph whose code span holds `]:` (leaves none and costs that paragraph its code spans).
    - Decided by: @michaelfromtheoutfit
14. **Footnote definitions, a row R4-5 does not name, are closed by the same rule, and the scan's footnote clause is dropped.** A footnote label is a bracket and a colon like any other, so the line shows as typed where it was written. Since no footnote can form, the scan stops taking a footnote label for a container: an indented line after one is code as written, and a fence indented two after one is a code block as written. Two cases from #88 change their expected text. Offered beside it: the same with the clause kept (rendered: the code then shows its entities), and leaving footnotes working by a test of the label.
    - Decided by: @michaelfromtheoutfit
15. **Text an older release posted, reposted as read, is declined.** The person's words: "Declined, no issue. Reposting as read is #88's decision 18 and stays. The case needs a definition an older release posted on a pull request 0.6.1 then continues, so it ends with the last such pull request; the upgrading line and the Known limits pointer are the outcome." Offered beside it: the same docs with a drafted issue (the shaper's recommendation, since the input is ordinary), and a fix here, not measured.
    - Decided by: @michaelfromtheoutfit

Approved with the plan:

16. **A one-line text on the workflow's line, and every one-line field, are untouched.** Neither can begin a paragraph (Table A: a one-line form is taken only where a one-line text begins a line), and a title is read back by `readBack`, which decodes only the references the one-line rule writes. So the rule is the block rule's, and `readBack` stays as it is.
17. **A cost rendered after the questions: in a text the scan escapes whole, code that holds `]:` shows `]&#58;`**, in a fenced block and in a code span, beside the `&lt;` that mode already shows. Known limits names it with the other entities. The plan stated it above its tasks.
18. **The R2-1 and R3-5 sentences are edited as their renders show** (decision 5): GitHub draws the line as code; a same-marker reason joins the list. R1-4 has no sentence marked traced, so its render is recorded only. Rounds 2 and 3's `shape.md` stay as written.
19. **R4-2's edit to the standard is the finding's fix, not a retrospective edit**, so it lands in R4-2's commit with the test comment.

Decided by: @michaelfromtheoutfit

Asked while building, on 2026-12-08:

20. **A sweep difference the plan did not list is accepted and recorded.** The earlier scenario `posted block: a proposed fix per layout` differs in its `post` call by one line, in a case this spec added to its list (a fix of several lines whose first line would open a definition). The two proposed-fix cases stay in that list, beside the other proposed-fix layouts. Offered beside it: moving the two cases into a scenario of their own.
    - Decided by: @michaelfromtheoutfit
21. **A typed numeric character reference whose number is an issue's is declined** (Declined, 3). The person's words: "Declined, no issue. It needs a typed numeric character reference whose number is an issue's, which outside this repository's own commits no one writes, and the cost is a stray link. Recorded with its renders." Offered beside it: a drafted issue (the shaper's recommendation), and a fix here, not measured.
    - Decided by: @michaelfromtheoutfit

### Deviations as built

- **Task 5.** The `pr-comments` row of the summary-quote loop counts two bodies, four delimiter lines and two author lines, read off the run; the plan said the counts would be. Both rows' names say what they now prove, and a comment above the loop says why the second review is there.
- **Task 6.** One case more than the plan listed: two definitions on one line. Without it the mutation that replaces only the first colon on a line stayed green. The rule's long comment sits above its helper, `noDefinition`, and the comment above `postedBlock` points to it. The `docs/upgrading.md` section also says an older release reads a reply 0.6.1 posted as it reads its own, which the reader runs measured. The proposed-fix neighbour and its pair went into the proposed-fix list, an earlier scenario, where the plan said the scan's list (decision 20).
- **Task 6, a slip.** To see the three statement checks red, the docs edits were set aside with `git stash` and put back with `git stash pop`. Nothing was staged and the tree came back as it was, but the repository's rule is no git write by the session; a scratch copy does the same and is what every other red run here used.
- **Task 8.** The gate's baseline ran before this record was written, so its result is in `plan.md`'s As built with the rest, and Task 9 is the standards retrospective alone. The reply draft for R4-5 quotes its commit's subject with the reference inside a code span, where Redline's own reply would post the subject by the one-line rule (decision 21).

Decided by: @michaelfromtheoutfit

## How the tables were measured

Nothing was traced.

- **Writers.** `workflows/redline-loop.js` ran under the loop harness's own mock (`tests/loop-test.mjs`, its lines before the first scenario, loaded beside scenarios of this spec), one body a row, and each post prompt's body was read as the GitHub agent would write it. A candidate is a scratch copy of the script with replacements, each asserted to match once. main is `git show main:workflows/redline-loop.js` (0.6.0).
- **As GitHub receives it.** The script's own `mark` (its jq library, read out of `scripts/redline-gh.sh`) put the marker on each reply, comment and issue; a drafted issue was cut at its title as `defer` cuts it; a comment off the diff went through the real `place` behind a fake `gh`.
- **Renders.** Each body was rendered through `gh api markdown -F text=@<file> -f mode=gfm -f context=fromtheoutfit/redline`, about one a second in two streams, cached by the hash of its body: 3,857 rows of Table A, 2,614 distinct bodies in all with the rows of decisions 3 and 5, none refused. Its HTML was read as a tree. A row's verdict is whether the definition's destination is in the text GitHub shows, whether a link carries it, and for a footnote whether its note sits in the body's footnotes section. Nothing was posted.
- **Readers.** `prior-findings` of this release's `scripts/redline-gh.sh`, and of each older release's own copy (0.1.0, 0.2.1, 0.2.3, 0.4.0 to 0.4.3, 0.4.5, 0.5.1 to 0.5.4, 0.6.0), read each script's replies behind a fake `gh`.
- **Sweep.** The whole harness ran once under each script, every call's label, prompt and options and every result recorded, as `testing/tests.md` asks: 922 scenario runs, 15,348 calls; two runs of the head's script are identical.

The measurement scripts are in the session's scratch folder (`m/`: `build.mjs`, `forms.mjs`, `places.mjs`, `extra.mjs`, `cands.mjs`, `asposted.mjs`, `render*.sh`, `dom.mjs`, `analyse*.mjs`, `tables*.mjs`, `replies-read.sh`, `sweep*.mjs`). Evidence holds every form's text, every place's posted frame and every verdict, so the tables can be rebuilt without them.

## Table A: every place a prose paragraph begins in a body Redline posts

Nineteen places. Each ran with 36 definition forms (33 link reference definitions, by form and by where the definition sits in the text, and 3 footnote definitions), 7 neighbours that are no definition to GitHub, and 4 real links. "Taken" means GitHub shows nothing for the definition's line.

| Place | Before the text on its line | main: first line / after an empty line / one line | Head (`a53d76c`) | Colon rule (decision 13) |
|---|---|---|---|---|
| Inline comment: description | nothing | taken / taken / taken | every form taken | d19 d20 o04 |
| Inline comment: proposed fix | `Proposed fix: ` | shown / taken / shown | several lines: every form taken | d19 d20 |
| Moved comment (`place`): description | nothing | taken / taken / taken | every form taken | d19 d20 o04 |
| Moved comment: proposed fix | `Proposed fix: ` | shown / taken / shown | several lines: taken | d19 d20 |
| Drafted issue: found | nothing (the issue's marker on the line above) | taken / taken / taken | every form taken | d19 d20 o04 |
| Drafted issue: why; proposed fix | `- **Why it is not fixed in #N:** `; `- **Proposed fix:** ` | shown / taken / shown | several lines: taken | d19 d20 |
| Reply: a decline's reason; a decision's restatement; a not-picked reason; a resolved why; a human pass's no change requested | `Redline round N: declined: ` and the like | shown / taken / shown | several lines: taken | d19 d20 |
| Handoff item: declined; decided; Left to, the open recommendation | `- **id** title: …` | shown / taken / shown | several lines: taken | d19 d20 |
| Handoff, Earlier rounds: this release's reply, reposted | `… already handled in round N: ` | shown / taken / shown | several lines: taken | d19 d20 |
| Review body: the summary | `> ` on every line (one line, unquoted, on main) | shown / shown / taken | every form taken | d19 d20 o04 |
| Reply and handoff item, a finding left to the person: a dropped draft's reason | a restatement of several lines, then an empty line | taken / taken / shown | every form taken | d19 d20 o04 |

What the rows show:

- **At the head** every form of several lines is taken in all nineteen places, and a one-line form in the six where a one-line text begins a line.
- **On main** a first-line definition was taken only where the text already began a paragraph (five places). The #145 spec's decision 15 made it so in the places a text follows the workflow's words, which is R4-5 as filed; R1-4's layout made a one-line dropped-draft reason a definition too.
- **Places the findings do not name were already open on main:** a definition after an empty line, or in a list item of the text, was taken in 18 of 19 places (every one but the summary, then one line). The summary on main took a one-line definition.
- **Where the definition sits does not matter to GitHub:** on a first line, after an empty line, indented three, in the text's own `-` item, quote or `1.` item, right after a heading line, a closing fence or a thematic break, as the last paragraph, in an item's continuation paragraph, in a text escaped whole. Only a line right after a line of prose, a line with words after the destination and a space before the colon are no definition (the neighbours).
- **The handoff's item for a not-picked reason, the cap comment and a human review pass's summary** are composed by the same calls as the rows above (`postedSentence` with the same parts) and were not run apart.

### Decision 3: a definition leaves its own text

Yes. Rendered at the head, one body a place:

- an inline comment: a definition in the description linked `[zk]` in the comment's title and in its proposed fix;
- a review body: one in the summary linked it in a finding line's title and in a moved comment's description;
- a handoff: one in a finding's decline reason linked it in another finding's title and reason;
- a drafted issue: one in the found linked it in the Why and Proposed fix items;
- a footnote's note is drawn at the foot of the body, below the workflow's last line; a footnote nothing refers to is not shown at all, with the indented lines under it.

On main the comment and the draft did the same; the review body and the handoff did not, since the summary was one line and the reason sat on the workflow's line. The workflow itself writes no bare bracketed word in a body: its one bracket is the inline link to Known limits on the handoff, which a definition does not change (searched: every string and template of `workflows/redline-loop.js` that holds a bracketed word). A hand-made body with `[1]` in a sentence of the workflow's shape linked it (the probe under Evidence).

### The candidates

Each is a scratch copy of the workflow at `a53d76c`:

- **Shape test (the reviewer's proposed fix).** The leading bracket of a prose line with the shape `^ {0,3}\[[^\]]+\]:` is written `&#91;`, at each of the block rule's three sites.
- **Leading bracket.** The bracket that begins any prose line is written `&#91;`, whatever follows it.
- **Colon (decision 13).** In the prose the block rule posts, outside code spans, `]:` is written `]&#58;`.
- **Colon, with the span clause.** The colon rule, and a paragraph with a code span that holds `]:` is escaped whole, as a paragraph with a trigger is.
- **Colon, with the scan's footnote clause dropped (decision 14).** The form that is built.

| | Shape test | Leading bracket | Colon | Colon, span clause |
|---|---|---|---|---|
| Test of the text | the line's shape | where the bracket sits | none | a code span that holds `]:` |
| Definition forms still taken, of 36, in every place they can be | 7: d08 d12 d20 g03 g04 g05 g12 | 4: g03 g04 g05 g12 | 3: d19 d20 o04 | 0 |
| A real link that begins a line (c01) | drawn, 19 of 19 | shown as text, 19 of 19 | drawn, 19 of 19 | as the colon |
| A one-line real link that begins the text (c03) | drawn | shown as text in the six places it begins a line | drawn | as the colon |
| A link by reference and its definition (c02, c04) | shown as typed | shown as typed | shown as typed | as the colon |
| A code span that holds `]:` (n07) | drawn as code | drawn as code | drawn as code | shown as text between backticks, with every other span of its paragraph, 19 of 19 |
| Neighbours taken | none | none | none | none |
| An entity shown literally, a use word lost, a live tag | none in 798 renders | none | none | not run in full |
| Sweep against the head: calls that differ, of 15,348 | 1 | 1 | 1 | 1 |
| Earlier checks red | 2 | the same 2 | the same 2 | the same 2 |
| `prior-findings`, this release and thirteen older | as the head's | as the head's | as the head's | not run |

- The call that differs is the `post` of the scenario `posted block: a description per clause of the scan`. The two checks are `posted block: after a footnote label an indented line is prose` and `posted block: a fence indented two after a footnote label does the same`, both from #88.
- The shape test misses a label that ends on a later line, a label with an escaped bracket, and every definition behind a container's mark, a plain list of references (`- [1]: https://…`) among them, which leaves empty bullets.
- The colon rule's three forms need a label with a lone backtick that pairs with one in the destination. The span clause closes them at the cost of ordinary text such as `` `if a[i]: guard()` ``.
- **Readers.** Forty-two replies a kind, under the head and each of the three candidates alike: a decline reads declined under this release and from 0.4.0, and decided under 0.1.0, 0.2.1 and 0.2.3, which are from before the wording; a decision reads decided in every release; a not-picked reason dropped in every release; a resolved why fixed, and decided under 0.1.0; a left finding's reply with a dropped draft left under this release and from 0.4.0, decided before it.

### Decision 5: what the run's rounds could not render

- **R1-4's layout holds.** After a restatement of several lines, a one-line reason that opens a paragraph, a `#` heading, a quote, a `-` item, a `1.` item, a tilde run or a backtick run: the reason is drawn as the block it opens (or as text, for the two runs), and `No issue was opened.` with the owner is a paragraph of its own, in the reply and inside the handoff item.
- **R2-1's line is code.** A line of one, two or three spaces and a tab after an empty line, beside four spaces and a lone tab, alone and as a block of three lines: drawn as code as written, with no live tag and no mention, in a description, a proposed fix, the summary's quote and a draft's found and why.
- **R3-5's join is real.** After a restatement that ends in a `-` list, a reason that opens `-` is one more item of that list (two lines of it, two more), and after a `1.` list a reason that opens `3.` is too; on a handoff line each is an item of the nested list. A reason that opens `*` after a `-` list, or `1)` after a `1.` list, starts a list of its own, and a plain reason a paragraph. The list that takes a reason in is drawn loose, each item in a paragraph of its own.

## Declined

1. **The three hand-made forms the colon rule leaves** (d19, d20, o04; decision 13). The label's closing bracket and its destination sit inside one code span (`` [a `b]: c` ``), so the rule, which leaves code as written, does not reach the colon, and GitHub reads the line as a definition before it pairs the backticks. It needs a label with a lone backtick that pairs with one in its destination, which no one writes; closing it takes code formatting from ordinary text that holds `]:` in a code span (rendered: the span clause). README Known limits names it. No draft.
2. **Text an older release posted, reposted as read** (decision 15, in the person's words there). Measured under the head and under the colon rule alike: an earlier reply as 0.6.0 posted it, on an Earlier rounds line, has a definition after an empty line and one in a `-` item taken again, and a first-line one shown, since 0.6.0 left it on the workflow's line; an earlier comment's text carried as a description has all three taken and a footnote's note at the foot of the body. Each shows what its own thread already shows. `docs/upgrading.md` says so in one place and README Known limits points to it. No draft.

3. **A typed numeric character reference whose number is an issue's** (decision 21, in the person's words there). Found while the R4-5 reply was drafted: Task 6's commit subject holds `&#58;` as text. The one-line rule, which posts a commit subject, a title and every other one-line field, writes a typed `&` as `&amp;`, so the reference is posted `&amp;#58;`: GitHub shows `&`, then `#58` as a link to issue 58, then `;`. Rendered: a quoted subject and a typed entity in a free text both link `#58`; a number no issue has (`&amp;#9999999;`) is plain text; inside a code span nothing links. It is the one-line rule's behaviour since #87, not this round's: the colon rule writes `&#58;` itself, GitHub decodes it, and no render of Table A shows a link. The cost is a stray link, and a mention on that issue's timeline when such a text is posted on a pull request. No draft.

## For you to open

Nothing. The open issues were searched on 2026-12-08 for a link reference definition, a footnote, text reposted as read, text posted before a release, and a typed entity or a character reference linked as an issue; none covers these. The three gaps this spec found and leaves are declined above, by decisions 13, 15 and 21.

## For you

In the order they come:

1. Each task's commit, at its boundary.
2. The five replies, from the drafts in `redline/`, and the threads.
3. The pull request's description, stale since round 1's R1-2 (round 3's `shape.md`, under R3-2, lists the sentences), and now also for this round: free text gains one more reference, and Known limits one more cost.
4. After the merge: the tag and the `CHANGELOG.md` entry.

## Earlier cases this spec edits

- **The exception to decision 8, a round's case:** round 3's statement check `statements: the README says a reason right after a restatement that ends in a list is expected to join that list (#167, R3-5)`. Its key phrase holds "is expected to", and decision 5 has the sentence say what the render shows, so the check follows the sentence (Task 7). Named in Task 7's commit.
- **Earlier pins that are no round's case:** #88's two scan cases that hold a footnote label, `posted block: after a footnote label an indented line is prose` and `posted block: a fence indented two after a footnote label does the same` (Task 6, by decision 14); and the #145 spec's summary-quote row `summary in a quote: human-review takes the review for Redline's under every summary, so a teammate's selector gets nothing of it` (Task 5, the finding's own fix).
- Every other case of rounds 1 to 3 stays unedited. Round 1's `plan.md` keeps its copy of the sentence R4-3 corrects, as the record of what was planned.

## Evidence

The probe first, then the record row by row.

**The probe, hand-made bodies rendered before any was composed.** A reply in the head's layout and in main's:

~~~~text
Redline round 1: declined: 
<!-- redline:reply -->

[1]: https://example.com/doc
see [1] above ZUSE

· decided by: redline
~~~~

GitHub drew `Redline round 1: declined:`, then `see 1 above ZUSE` with `1` a link to the destination, then the owner; the definition's line is not shown. With the text on the workflow's line (`Redline round 1: declined: [1]: https://example.com/doc`, the marker, `see [1] above ZUSE`), every word is shown and `[1]` is text. With `&#91;1]: …` or `[1]&#58; …` in the head's layout, the line is shown as `[1]: https://example.com/doc` and `[1]` is text.

A body with a definition inside a quote and `[1]` in three places outside it (a first line, a finding line's title, a sentence after the lists) linked all three. A definition is taken right after a heading line, a closing fence and a thematic break, in a `-` item, a quote and a `1.` item (each leaves an empty item or quote), and not after a table row or a line of prose. `[TODO]: fix ZA` and `[note]: this is important ZB` are shown (words follow the destination); `[WIP]: refactor` is taken and `[WIP]` links to `refactor`. A bare URL with a bracketed host and a port (`http://[::1]:8080/zd`) is not linked by GitHub with the colon as written or as `&#58;`, and reads the same; in an inline link's destination the reference decodes and the link holds.

**A text escaped whole whose code holds a bracket and a colon** (decision 17), a description at the head and under the built form, as posted:

~~~~text
> - a.php
>     ```py
>     if a[i]: guard() &lt;b>
>     ```
>
> [1]: https://example.com/zdq
> see [1] and `x[0]: y` ZUQ
>
~~~~

~~~~text
> - a.php
>     ```py
>     if a[i]&#58; guard() &lt;b>
>     ```
>
> [1]&#58; https://example.com/zdq
> see [1] and `x[0]&#58; y` ZUQ
>
~~~~

At the head the definition is taken and `[1]` linked; the code block shows `&lt;b>` as that mode always has. Under the rule the definition's line is shown, `[1]` is text, and the code block and the code span show `]&#58;`.

**The span clause's cost** (n07, a decline's reply): under the colon rule `Use if a[i]: guard() there` is drawn with its two code spans; under the span clause the paragraph reads ``Use `if a[i]: guard()` there zd47, see `b` above``, backticks shown, no code.

### The forms

Each is the free text as the agent writes it. `zdN` is the destination (or the note) and `ZUNZ` follows the use, so each is one word to look for in a render. A form's letter says its kind: `d` the definition is the first line of a text of several lines; `g` it sits elsewhere in the text; `o` a text of one line; `n` a neighbour that is no definition to GitHub; `c` a real link.

**c01**, a real link begins the first line and a later paragraph:

~~~~text
[the spec](https://example.com/zd39) says so ZU39Z,
on two lines.

[The plan](https://example.com/zd39b) agrees ZV39Z.
~~~~

**c02**, a real reference link, its definition at the end:

~~~~text
See [the spec][s] for why ZU40Z,
on two lines.

[s]: https://example.com/zd40
~~~~

**c03**, one line, a real link begins it:

~~~~text
[the spec](https://example.com/zd41) says so ZU41Z
~~~~

**c04**, a real reference link begins a line, its definition at the end:

~~~~text
Two callers.

[the spec][s] says so ZU42Z.

[s]: https://example.com/zd42
~~~~

**d01**, plain:

~~~~text
[1]: https://example.com/zd1
see [1] above ZU1Z
~~~~

**d02**, destination in angle brackets:

~~~~text
[1]: <https://example.com/zd2>
see [1] above ZU2Z
~~~~

**d03**, title in double quotes:

~~~~text
[1]: https://example.com/zd3 "The doc"
see [1] above ZU3Z
~~~~

**d04**, title in single quotes:

~~~~text
[1]: https://example.com/zd4 'The doc'
see [1] above ZU4Z
~~~~

**d05**, title in parentheses:

~~~~text
[1]: https://example.com/zd5 (The doc)
see [1] above ZU5Z
~~~~

**d06**, title on the next line:

~~~~text
[1]: https://example.com/zd6
  "The doc"
see [1] above ZU6Z
~~~~

**d07**, destination on the next line:

~~~~text
[1]:
https://example.com/zd7
see [1] above ZU7Z
~~~~

**d08**, label over two lines:

~~~~text
[the
label]: https://example.com/zd8
see [the label] above ZU8Z
~~~~

**d09**, no space after the colon:

~~~~text
[1]:https://example.com/zd9
see [1] above ZU9Z
~~~~

**d10**, a word as the destination:

~~~~text
[WIP]: zd10
see [WIP] above ZU10Z
~~~~

**d11**, two definitions in a row:

~~~~text
[1]: https://example.com/zd11
[2]: https://example.com/zd11b
see [1] and [2] above ZU11Z
~~~~

**d12**, label with an escaped bracket:

~~~~text
[a\]b]: https://example.com/zd12
see [a\]b] above ZU12Z
~~~~

**d13**, label with a code span:

~~~~text
[`x`]: https://example.com/zd13
see [`x`] above ZU13Z
~~~~

**d14**, label whose backtick pairs with one in the destination:

~~~~text
[a `b]: zd14`
see [a `b] above ZU14Z
~~~~

**d15**, footnote definition, referenced:

~~~~text
[^1]: the note zd15
see the note[^1] above ZU15Z
~~~~

**d16**, footnote definition, not referenced:

~~~~text
[^1]: the note zd16
more words ZU16Z
~~~~

**d17**, label matched in another case:

~~~~text
[Foo]: https://example.com/zd17
see [FOO] above ZU17Z
~~~~

**d18**, destination holding & and @:

~~~~text
[1]: https://example.com/zd18?a=1&b=@sam
see [1] above ZU18Z
~~~~

**d19**, label and destination share one code span, the other lines hold no backtick:

~~~~text
[a `b]: zd43`
see it above ZU43Z
~~~~

**d20**, label over two lines, its end and the destination in one code span:

~~~~text
[a
`b]: zd46`
see it above ZU46Z
~~~~

**g01**, after an empty line:

~~~~text
Two callers miss the guard.

[1]: https://example.com/zd19
see [1] above ZU19Z
~~~~

**g02**, indented three, after an empty line:

~~~~text
Two callers miss the guard.

   [1]: https://example.com/zd20
see [1] above ZU20Z
~~~~

**g03**, in a - item of the text:

~~~~text
Two callers:
- [1]: https://example.com/zd21
- see [1] above ZU21Z
~~~~

**g04**, in a quote of the text:

~~~~text
Two callers:

> [1]: https://example.com/zd22
> see [1] above ZU22Z
~~~~

**g05**, in a 1. item of the text:

~~~~text
Two callers:
1. [1]: https://example.com/zd23
2. see [1] above ZU23Z
~~~~

**g06**, right after a heading line:

~~~~text
## Callers
[1]: https://example.com/zd24
see [1] above ZU24Z
~~~~

**g07**, right after a closing fence:

~~~~text
Two callers:

```
guard()
```
[1]: https://example.com/zd25
see [1] above ZU25Z
~~~~

**g08**, right after a thematic break:

~~~~text
Two callers.

***
[1]: https://example.com/zd26
see [1] above ZU26Z
~~~~

**g09**, the last paragraph of the text:

~~~~text
Two callers, see [1] ZU27Z.

[1]: https://example.com/zd27
~~~~

**g10**, in an item's continuation paragraph:

~~~~text
- a.php

  [1]: https://example.com/zd28
  see [1] above ZU28Z
~~~~

**g11**, in a text the rule escapes whole:

~~~~text
- a.php
  ```
  guard()

[1]: https://example.com/zd29
see [1] above ZU29Z
~~~~

**g12**, indented four, in a 10. item's continuation paragraph:

~~~~text
10. a.php

    [1]: https://example.com/zd44
    see [1] above ZU44Z
~~~~

**n01**, the shape right after a line of prose:

~~~~text
Two callers miss the guard,
[1]: https://example.com/zd33
see [1] above ZU33Z
~~~~

**n02**, the shape with words after the destination:

~~~~text
[1]: https://example.com/zd34 and more
see [1] above ZU34Z
~~~~

**n03**, a space before the colon:

~~~~text
[1] : https://example.com/zd35
see [1] above ZU35Z
~~~~

**n04**, the shape inside a fenced block:

~~~~text
Two callers:

```
[1]: https://example.com/zd36
```

see [1] above ZU36Z
~~~~

**n05**, a bracket and a colon mid-line:

~~~~text
The map[key]: value pair zd37 is read,
see [key] above ZU37Z
~~~~

**n06**, a task list:

~~~~text
Two callers:
- [ ] a.php zd38
- [x] b.php ZU38Z
~~~~

**n07**, a code span that holds a bracket and a colon:

~~~~text
Use `if a[i]: guard()` there zd47,
see `b` above ZU47Z
~~~~

**o01**, one line, a definition:

~~~~text
[1]: https://example.com/zd30
~~~~

**o02**, one line, a word as the destination:

~~~~text
[WIP]: zd31
~~~~

**o03**, one line, a footnote definition:

~~~~text
[^1]: the note zd32
~~~~

**o04**, one line, label and destination share one code span:

~~~~text
[a `b]: zd45`
~~~~

### The places, as GitHub receives them

Each place with form d01 at the head (`a53d76c`), the marker put on by the script's own `mark`, a moved comment through the real `place`. A handoff is cut to the section that holds the text.

**Inline comment: description** (`comment-description`):

~~~~text
**R1-1** · correctness · low · confirmed

**title R1-1**

[1]: https://example.com/zd1
see [1] above ZU1Z

Proposed fix: ZFOL the fix
~~~~

**Inline comment: proposed fix** (`comment-proposed-fix`):

~~~~text
**R1-1** · correctness · low · confirmed

**title R1-1**

d

Proposed fix: 

[1]: https://example.com/zd1
see [1] above ZU1Z

The cause is in code this pull request did not change.
~~~~

**Comment moved into the review body by `place`: description** (`moved-description`):

~~~~text
[…]
### Not placed inline

The file is not in this pull request:

<!-- redline:R1-1 -->
`gone/a.php:1`

**R1-1** · correctness · low · confirmed

**title R1-1**

[1]: https://example.com/zd1
see [1] above ZU1Z

<!-- redline:R1-2 -->
`gone/b.php:1`

**R1-2** · correctness · low · confirmed

**the next one ZNEXT**

d
~~~~

**Moved comment: proposed fix** (`moved-proposed-fix`):

~~~~text
[…]
### Not placed inline

The file is not in this pull request:

<!-- redline:R1-1 -->
`gone/a.php:1`

**R1-1** · correctness · low · confirmed

**title R1-1**

d

Proposed fix: 

[1]: https://example.com/zd1
see [1] above ZU1Z

<!-- redline:R1-2 -->
`gone/b.php:1`

**R1-2** · correctness · low · confirmed

**the next one ZNEXT**

d
~~~~

**Drafted issue: found** (`draft-found`):

~~~~text
<!-- redline:issue -->
[1]: https://example.com/zd1
see [1] above ZU1Z

<!-- -->

- **Where:** `app/x.php:1`
- **Why it is not fixed in #114:** why R1-1
- **Proposed fix:** a lock

Deferred from pull request #114 by Redline (round 1, finding R1-1).
~~~~

**Drafted issue: why** (`draft-why`):

~~~~text
<!-- redline:issue -->
found R1-1

<!-- -->

- **Where:** `app/x.php:1`
- **Why it is not fixed in #114:** 

  [1]: https://example.com/zd1
  see [1] above ZU1Z
- **Proposed fix:** a lock

Deferred from pull request #114 by Redline (round 1, finding R1-1).
~~~~

**Drafted issue: proposed fix** (`draft-fullFix`):

~~~~text
<!-- redline:issue -->
found R1-1

<!-- -->

- **Where:** `app/x.php:1`
- **Why it is not fixed in #114:** why R1-1
- **Proposed fix:** 

  [1]: https://example.com/zd1
  see [1] above ZU1Z

Deferred from pull request #114 by Redline (round 1, finding R1-1).
~~~~

**Reply: decline reason** (`reply-decline`):

~~~~text
Redline round 1: declined: 
<!-- redline:reply -->

[1]: https://example.com/zd1
see [1] above ZU1Z

· decided by: redline
~~~~

**Handoff item: declined** (`handoff-declined`):

~~~~text
[…]
### Declined by Redline (1)

To overrule one, reply in its thread (for one in the review body, which has no thread, submit a pull request review whose body names its id), then run `/redline:redline-revise 114 review @<login>` with the login of whoever replied, such as `review @author`.

- **R1-1** title R1-1: declined: 

  [1]: https://example.com/zd1
  see [1] above ZU1Z

  · decided by: redline
~~~~

**Reply: decision's restatement** (`reply-decision`):

~~~~text
Redline round 1: 
<!-- redline:reply -->

[1]: https://example.com/zd1
see [1] above ZU1Z

Applied in 1bbbbbb (redline: R1-1 fix). · decided by: @author
~~~~

**Handoff item: decided** (`handoff-decided`):

~~~~text
[…]
### Commits

- 1bbbbbb redline: R1-1 fix
~~~~

**Reply: not-picked reason** (`reply-not-picked`):

~~~~text
Redline round 1: not acted on in this run. 
<!-- redline:reply -->

[1]: https://example.com/zd1
see [1] above ZU1Z

· decided by: @author
~~~~

**Reply: resolved why** (`reply-resolved`):

~~~~text
Redline round 2: resolved; first reported as R1-1 in Redline round 1. 
<!-- redline:reply -->

[1]: https://example.com/zd1
see [1] above ZU1Z

· decided by: redline
~~~~

**Reply, human review pass: no change requested** (`reply-human-nothing-asked`):

~~~~text
Redline human review 1: no change requested. 
<!-- redline:reply -->

[1]: https://example.com/zd1
see [1] above ZU1Z

· decided by: redline

<!-- redline:answers 900 -->
~~~~

**Handoff, Left to: autopilot's open recommendation** (`handoff-left-recommendation`):

~~~~text
[…]
### Left to @author (repository rules)

- **R1-1** title R1-1: rule craft-config (Craft owns it); open: 

  [1]: https://example.com/zd1
  see [1] above ZU1Z

  left to @author under repository rule craft-config: Repository rule craft-config: Craft owns it. No change made; @author makes it. · decided by: redline (autopilot)
~~~~

**Handoff, Earlier rounds: this release's decline reply, reposted** (`handoff-earlier-reply`):

~~~~text
[…]
### Earlier rounds

- **R1-1** title R1-1: already handled in round 1: declined: 

  [1]: https://example.com/zd1
  see [1] above ZU1Z

  · decided by: redline
~~~~

**Review body: the summary** (`summary`):

~~~~text
Redline round 1
<!-- redline:review -->

Reviewed the whole pull request.

> [1]: https://example.com/zd1
> see [1] above ZU1Z

### Correctness (1)

- **R1-1** · correctness · low · confirmed · `app/x.php:1` · the real one ZREAL

Each item has an inline comment with the detail or, where GitHub could not anchor it, sits under Not placed inline below. Redline replies in the item's thread, or in a PR comment that opens with its marker, with what it decided and why.
~~~~

**Reply, a finding left to the person: a dropped draft's reason after a restatement of several lines** (`reply-drop-reason`):

~~~~text
Redline round 1: left to @author under repository rule craft-config (Craft project config is applied through the control panel). 
<!-- redline:reply -->

Track it in an issue,
after the merge ZREST.

[1]: https://example.com/zd1
see [1] above ZU1Z

No issue was opened. · decided by: @author
~~~~

**Handoff item, the same finding: the same reason** (`handoff-drop-reason`):

~~~~text
[…]
### Left to @author (repository rules)

- **R1-1** title R1-1: rule craft-config (Craft project config is applied through the control panel); left to @author under repository rule craft-config: 

  Track it in an issue,
  after the merge ZREST.

  [1]: https://example.com/zd1
  see [1] above ZU1Z

  No issue was opened. · decided by: @author
~~~~

### Verdicts by form

Places where the definition's line is not shown (for a footnote: where the note is not in its place; for `c` forms: where the link is not drawn; for n07: where the code span is shown as text), of the places run. `-`: not run under that script. main ran a reduced set, enough to say what each place did before the pull request; the colon rule with the span clause ran the three forms it adds and the neighbour it costs.

| Form | main | Head | Shape test | Leading bracket | Colon | Colon, span clause |
|---|---|---|---|---|---|---|
| c01 a real link begins the first line and a later paragraph | 0 of 19 | 0 of 19 | 0 of 19 | 19 of 19 | 0 of 19 | - |
| c02 a real reference link, its definition at the end | 1 of 19 | 0 of 19 | 19 of 19 | 19 of 19 | 19 of 19 | - |
| c03 one line, a real link begins it | - | 0 of 19 | 0 of 19 | 6 of 19 | 0 of 19 | - |
| c04 a real reference link begins a line, its definition at the end | - | 0 of 19 | 19 of 19 | 19 of 19 | 19 of 19 | - |
| d01 plain | 5 of 19 | 19 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| d02 destination in angle brackets | - | 19 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| d03 title in double quotes | - | 19 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| d04 title in single quotes | - | 19 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| d05 title in parentheses | - | 19 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| d06 title on the next line | - | 19 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| d07 destination on the next line | - | 19 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| d08 label over two lines | - | 19 of 19 | 19 of 19 | 0 of 19 | 0 of 19 | - |
| d09 no space after the colon | - | 19 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| d10 a word as the destination | 5 of 19 | 19 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| d11 two definitions in a row | - | 19 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| d12 label with an escaped bracket | - | 19 of 19 | 19 of 19 | 0 of 19 | 0 of 19 | - |
| d13 label with a code span | - | 19 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| d14 label whose backtick pairs with one in the destination | - | 19 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| d15 footnote definition, referenced | 6 of 19 | 19 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| d16 footnote definition, not referenced | - | 19 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| d17 label matched in another case | - | 19 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| d18 destination holding & and @ | - | 19 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| d19 label and destination share one code span, the other lines hold no backtick | 5 of 19 | 19 of 19 | 0 of 19 | 0 of 19 | 19 of 19 | 0 of 19 |
| d20 label over two lines, its end and the destination in one code span | - | 19 of 19 | 19 of 19 | 0 of 19 | 19 of 19 | 0 of 19 |
| g01 after an empty line | 18 of 19 | 19 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| g02 indented three, after an empty line | - | 19 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| g03 in a - item of the text | 18 of 19 | 19 of 19 | 19 of 19 | 19 of 19 | 0 of 19 | - |
| g04 in a quote of the text | - | 19 of 19 | 19 of 19 | 19 of 19 | 0 of 19 | - |
| g05 in a 1. item of the text | - | 19 of 19 | 19 of 19 | 19 of 19 | 0 of 19 | - |
| g06 right after a heading line | - | 19 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| g07 right after a closing fence | - | 19 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| g08 right after a thematic break | - | 19 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| g09 the last paragraph of the text | - | 19 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| g10 in an item's continuation paragraph | - | 19 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| g11 in a text the rule escapes whole | - | 19 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| g12 indented four, in a 10. item's continuation paragraph | 5 of 19 | 19 of 19 | 19 of 19 | 19 of 19 | 0 of 19 | - |
| n01 the shape right after a line of prose | - | 0 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| n02 the shape with words after the destination | - | 0 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| n03 a space before the colon | - | 0 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| n04 the shape inside a fenced block | - | 0 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| n05 a bracket and a colon mid-line | - | 0 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| n06 a task list | - | 0 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| n07 a code span that holds a bracket and a colon | - | 0 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | 19 of 19 |
| o01 one line, a definition | 4 of 19 | 6 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| o02 one line, a word as the destination | - | 6 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| o03 one line, a footnote definition | - | 6 of 19 | 0 of 19 | 0 of 19 | 0 of 19 | - |
| o04 one line, label and destination share one code span | 4 of 19 | 6 of 19 | 0 of 19 | 0 of 19 | 6 of 19 | 0 of 19 |

Read with the forms above: at the head a `c` form's 0 means every real link is drawn; under the leading bracket c01 is lost in every place and c03 where a one-line text begins a line; under every candidate c02 and c04 (a link by reference) show as typed, since their definition is no longer one.

### Verdicts by place

Definition forms (`d`, `g`, `o`) whose line is not shown, by place.

| Place | main (d01 / g01 / o01) | Head, several lines | Head, one line | Shape test leaves | Leading bracket leaves | Colon leaves |
|---|---|---|---|---|---|---|
| Inline comment: description | taken / taken / taken | 32 of 32 | 4 of 4 | d08 d12 d20 g03 g04 g05 g12 | g03 g04 g05 g12 | d19 d20 o04 |
| Inline comment: proposed fix | shown / taken / shown | 32 of 32 | 0 of 4 | d08 d12 d20 g03 g04 g05 g12 | g03 g04 g05 g12 | d19 d20 |
| Comment moved into the review body by `place`: description | taken / taken / taken | 32 of 32 | 4 of 4 | d08 d12 d20 g03 g04 g05 g12 | g03 g04 g05 g12 | d19 d20 o04 |
| Moved comment: proposed fix | shown / taken / shown | 32 of 32 | 0 of 4 | d08 d12 d20 g03 g04 g05 g12 | g03 g04 g05 g12 | d19 d20 |
| Drafted issue: found | taken / taken / taken | 32 of 32 | 4 of 4 | d08 d12 d20 g03 g04 g05 g12 | g03 g04 g05 g12 | d19 d20 o04 |
| Drafted issue: why | shown / taken / shown | 32 of 32 | 0 of 4 | d08 d12 d20 g03 g04 g05 g12 | g03 g04 g05 g12 | d19 d20 |
| Drafted issue: proposed fix | shown / taken / shown | 32 of 32 | 0 of 4 | d08 d12 d20 g03 g04 g05 g12 | g03 g04 g05 g12 | d19 d20 |
| Reply: decline reason | shown / taken / shown | 32 of 32 | 0 of 4 | d08 d12 d20 g03 g04 g05 g12 | g03 g04 g05 g12 | d19 d20 |
| Handoff item: declined | shown / taken / shown | 32 of 32 | 0 of 4 | d08 d12 d20 g03 g04 g05 g12 | g03 g04 g05 g12 | d19 d20 |
| Reply: decision's restatement | shown / taken / shown | 32 of 32 | 0 of 4 | d08 d12 d20 g03 g04 g05 g12 | g03 g04 g05 g12 | d19 d20 |
| Handoff item: decided | shown / taken / shown | 32 of 32 | 0 of 4 | d08 d12 d20 g03 g04 g05 g12 | g03 g04 g05 g12 | d19 d20 |
| Reply: not-picked reason | shown / taken / shown | 32 of 32 | 0 of 4 | d08 d12 d20 g03 g04 g05 g12 | g03 g04 g05 g12 | d19 d20 |
| Reply: resolved why | shown / taken / shown | 32 of 32 | 0 of 4 | d08 d12 d20 g03 g04 g05 g12 | g03 g04 g05 g12 | d19 d20 |
| Reply, human review pass: no change requested | shown / taken / shown | 32 of 32 | 0 of 4 | d08 d12 d20 g03 g04 g05 g12 | g03 g04 g05 g12 | d19 d20 |
| Handoff, Left to: autopilot's open recommendation | shown / taken / shown | 32 of 32 | 0 of 4 | d08 d12 d20 g03 g04 g05 g12 | g03 g04 g05 g12 | d19 d20 |
| Handoff, Earlier rounds: this release's decline reply, reposted | shown / taken / shown | 32 of 32 | 0 of 4 | d08 d12 d20 g03 g04 g05 g12 | g03 g04 g05 g12 | d19 d20 |
| Review body: the summary | shown / shown / taken | 32 of 32 | 4 of 4 | d08 d12 d20 g03 g04 g05 g12 | g03 g04 g05 g12 | d19 d20 o04 |
| Reply, a finding left to the person: a dropped draft's reason after a restatement of several lines | taken / taken / shown | 32 of 32 | 4 of 4 | d08 d12 d20 g03 g04 g05 g12 | g03 g04 g05 g12 | d19 d20 o04 |
| Handoff item, the same finding: the same reason | taken / taken / shown | 32 of 32 | 4 of 4 | d08 d12 d20 g03 g04 g05 g12 | g03 g04 g05 g12 | d19 d20 o04 |

A one-line form is taken only where a one-line text begins a line; elsewhere it stays on the workflow's line and is shown, under every script.

### One row under each script

A decline's reply, form d01, as posted:

main (0.6.0):

~~~~text
Redline round 1: declined: [1]: https://example.com/zd1
<!-- redline:reply -->
see [1] above ZU1Z

· decided by: redline
~~~~

the head:

~~~~text
Redline round 1: declined: 
<!-- redline:reply -->

[1]: https://example.com/zd1
see [1] above ZU1Z

· decided by: redline
~~~~

the shape test:

~~~~text
Redline round 1: declined: 
<!-- redline:reply -->

&#91;1]: https://example.com/zd1
see [1] above ZU1Z

· decided by: redline
~~~~

the leading bracket:

~~~~text
Redline round 1: declined: 
<!-- redline:reply -->

&#91;1]: https://example.com/zd1
see [1] above ZU1Z

· decided by: redline
~~~~

the colon rule:

~~~~text
Redline round 1: declined: 
<!-- redline:reply -->

[1]&#58; https://example.com/zd1
see [1] above ZU1Z

· decided by: redline
~~~~

And form g03 (a definition in the text's own `-` item) under the shape test and under the colon rule:

~~~~text
Redline round 1: declined: 
<!-- redline:reply -->

Two callers:
- [1]: https://example.com/zd21
- see [1] above ZU21Z

· decided by: redline
~~~~

~~~~text
Redline round 1: declined: 
<!-- redline:reply -->

Two callers:
- [1]&#58; https://example.com/zd21
- see [1] above ZU21Z

· decided by: redline
~~~~

### Decision 3, row by row

One body a place, the definition `[zk]: https://example.com/zdout` in one free text and `[zk]` in another text of the same body (script | place | what GitHub drew):

~~~~text
main | outside: an inline comment | definition line NOT shown; 3 [zk] linked in the body; ZTITLE: linked, ZFIX: linked; own text ZOWN: linked
main | outside: a review body | definition line shown; 0 [zk] linked in the body; ZTITLE: text, ZMOVED: text; own text ZOWN: text
main | outside: a handoff | definition line shown; 0 [zk] linked in the body; ZTITLE: text, ZOTHER: text; own text ZOWN: text
main | outside: a drafted issue | definition line NOT shown; 3 [zk] linked in the body; ZWHY: linked, ZFIX: linked; own text ZOWN: linked
main | outside: a review body, a footnote in the summary | note ZNOTE in section>ol(1)>li>p; after the body's last line: true
head | outside: an inline comment | definition line NOT shown; 3 [zk] linked in the body; ZTITLE: linked, ZFIX: linked; own text ZOWN: linked
head | outside: a review body | definition line NOT shown; 4 [zk] linked in the body; ZTITLE: linked, ZMOVED: linked; own text ZOWN: linked
head | outside: a handoff | definition line NOT shown; 3 [zk] linked in the body; ZTITLE: linked, ZOTHER: linked; own text ZOWN: linked
head | outside: a drafted issue | definition line NOT shown; 3 [zk] linked in the body; ZWHY: linked, ZFIX: linked; own text ZOWN: linked
head | outside: a review body, a footnote in the summary | note ZNOTE in section>ol(1)>li>p; after the body's last line: true
shape | outside: an inline comment | definition line shown; 0 [zk] linked in the body; ZTITLE: text, ZFIX: text; own text ZOWN: text
shape | outside: a review body | definition line shown; 0 [zk] linked in the body; ZTITLE: text, ZMOVED: text; own text ZOWN: text
shape | outside: a handoff | definition line shown; 0 [zk] linked in the body; ZTITLE: text, ZOTHER: text; own text ZOWN: text
shape | outside: a drafted issue | definition line shown; 0 [zk] linked in the body; ZWHY: text, ZFIX: text; own text ZOWN: text
shape | outside: a review body, a footnote in the summary | note ZNOTE in blockquote>p; after the body's last line: false
bracket | outside: an inline comment | definition line shown; 0 [zk] linked in the body; ZTITLE: text, ZFIX: text; own text ZOWN: text
bracket | outside: a review body | definition line shown; 0 [zk] linked in the body; ZTITLE: text, ZMOVED: text; own text ZOWN: text
bracket | outside: a handoff | definition line shown; 0 [zk] linked in the body; ZTITLE: text, ZOTHER: text; own text ZOWN: text
bracket | outside: a drafted issue | definition line shown; 0 [zk] linked in the body; ZWHY: text, ZFIX: text; own text ZOWN: text
bracket | outside: a review body, a footnote in the summary | note ZNOTE in blockquote>p; after the body's last line: false
colon | outside: an inline comment | definition line shown; 0 [zk] linked in the body; ZTITLE: text, ZFIX: text; own text ZOWN: text
colon | outside: a review body | definition line shown; 0 [zk] linked in the body; ZTITLE: text, ZMOVED: text; own text ZOWN: text
colon | outside: a handoff | definition line shown; 0 [zk] linked in the body; ZTITLE: text, ZOTHER: text; own text ZOWN: text
colon | outside: a drafted issue | definition line shown; 0 [zk] linked in the body; ZWHY: text, ZFIX: text; own text ZOWN: text
colon | outside: a review body, a footnote in the summary | note ZNOTE in blockquote>p; after the body's last line: false
~~~~

The handoff row at the head, as posted (cut to its section):

~~~~text
[…]
### Declined by Redline (2)

To overrule one, reply in its thread (for one in the review body, which has no thread, submit a pull request review whose body names its id), then run `/redline:redline-revise 114 review @<login>` with the login of whoever replied, such as `review @author`.

- **R1-1** title R1-1: declined: 

  [zk]: https://example.com/zdout
  the definition is above ZOWN [zk]

  · decided by: redline
- **R1-2** the [zk] parser ZTITLE: declined: see [zk] for why ZOTHER · decided by: redline
~~~~

### Decision 5, row by row

At the head (place | row | where GitHub drew each word):

~~~~text
R1-4: reply | one-line reason opens a paragraph | reason in p; "No issue was opened" in p; owner in p
R1-4: handoff item | one-line reason opens a paragraph | reason in ul(1)>li>p; "No issue was opened" in ul(1)>li>p; owner in ul(1)>li>p
R1-4: reply | one-line reason opens a # heading | reason in h1; "No issue was opened" in p; owner in p
R1-4: handoff item | one-line reason opens a # heading | reason in ul(1)>li>h1; "No issue was opened" in ul(1)>li>p; owner in ul(1)>li>p
R1-4: reply | one-line reason opens a quote | reason in blockquote>p; "No issue was opened" in p; owner in p
R1-4: handoff item | one-line reason opens a quote | reason in ul(1)>li>blockquote>p; "No issue was opened" in ul(1)>li>p; owner in ul(1)>li>p
R1-4: reply | one-line reason opens a - item | reason in ul(1)>li; "No issue was opened" in p; owner in p
R1-4: handoff item | one-line reason opens a - item | reason in ul(1)>li>ul(1)>li; "No issue was opened" in ul(1)>li>p; owner in ul(1)>li>p
R1-4: reply | one-line reason opens a 1. item | reason in ol(1)>li; "No issue was opened" in p; owner in p
R1-4: handoff item | one-line reason opens a 1. item | reason in ul(1)>li>ol(1)>li; "No issue was opened" in ul(1)>li>p; owner in ul(1)>li>p
R1-4: reply | one-line reason opens a tilde run | reason in p; "No issue was opened" in p; owner in p
R1-4: handoff item | one-line reason opens a tilde run | reason in ul(1)>li>p; "No issue was opened" in ul(1)>li>p; owner in ul(1)>li>p
R1-4: reply | one-line reason opens a backtick run | reason in p; "No issue was opened" in p; owner in p
R1-4: handoff item | one-line reason opens a backtick run | reason in ul(1)>li>p; "No issue was opened" in ul(1)>li>p; owner in ul(1)>li>p
R3-5: reply | - list, then a - reason | last item in ul(3)>li>p; reason in ul(3)>li>p; "No issue was opened" in p
R3-5: handoff item | - list, then a - reason | last item in ul(1)>li>ul(3)>li>p; reason in ul(1)>li>ul(3)>li>p; "No issue was opened" in ul(1)>li>p
R3-5: reply | - list, then a * reason | last item in ul(2)>li; reason in ul(1)>li; "No issue was opened" in p
R3-5: handoff item | - list, then a * reason | last item in ul(1)>li>ul(2)>li; reason in ul(1)>li>ul(1)>li; "No issue was opened" in ul(1)>li>p
R3-5: reply | 1. list, then a 3. reason | last item in ol(3)>li>p; reason in ol(3)>li>p; "No issue was opened" in p
R3-5: handoff item | 1. list, then a 3. reason | last item in ul(1)>li>ol(3)>li>p; reason in ul(1)>li>ol(3)>li>p; "No issue was opened" in ul(1)>li>p
R3-5: reply | 1. list, then a 1) reason | last item in ol(2)>li; reason in ol(1)>li; "No issue was opened" in p
R3-5: handoff item | 1. list, then a 1) reason | last item in ul(1)>li>ol(2)>li; reason in ul(1)>li>ol(1)>li; "No issue was opened" in ul(1)>li>p
R3-5: reply | - list, then a plain reason | last item in ul(2)>li; reason in p; "No issue was opened" in p
R3-5: handoff item | - list, then a plain reason | last item in ul(1)>li>ul(2)>li; reason in ul(1)>li>p; "No issue was opened" in ul(1)>li>p
R3-5: reply | - list, then a - reason of several lines | last item in ul(4)>li>p; reason in ul(4)>li>p; "No issue was opened" in p
R3-5: handoff item | - list, then a - reason of several lines | last item in ul(1)>li>ul(4)>li>p; reason in ul(1)>li>ul(4)>li>p; "No issue was opened" in ul(1)>li>p
R3-5: reply | paragraph, then a - reason | last item in p; reason in ul(1)>li; "No issue was opened" in p
R3-5: handoff item | paragraph, then a - reason | last item in ul(1)>li>p; reason in ul(1)>li>ul(1)>li; "No issue was opened" in ul(1)>li>p
R2-1: a description and a proposed fix | four spaces | 2 texts; drawn as code: 2; code text: ["<b>x</b> for @sam ZCODE","<b>x</b> for @sam ZCODE"]; live <b>: 0; mention: false; after-words in p
R2-1: the summary's quote | four spaces | 1 texts; drawn as code: 1; code text: ["<b>x</b> for @sam ZCODE"]; live <b>: 0; mention: false; after-words in blockquote>p
R2-1: a draft's found and why | four spaces | 2 texts; drawn as code: 2; code text: ["<b>x</b> for @sam ZCODE","<b>x</b> for @sam ZCODE"]; live <b>: 0; mention: false; after-words in p
R2-1: a description and a proposed fix | a tab | 2 texts; drawn as code: 2; code text: ["<b>x</b> for @sam ZCODE","<b>x</b> for @sam ZCODE"]; live <b>: 0; mention: false; after-words in p
R2-1: the summary's quote | a tab | 1 texts; drawn as code: 1; code text: ["<b>x</b> for @sam ZCODE"]; live <b>: 0; mention: false; after-words in blockquote>p
R2-1: a draft's found and why | a tab | 2 texts; drawn as code: 2; code text: ["<b>x</b> for @sam ZCODE","<b>x</b> for @sam ZCODE"]; live <b>: 0; mention: false; after-words in p
R2-1: a description and a proposed fix | one space and a tab | 2 texts; drawn as code: 2; code text: ["<b>x</b> for @sam ZCODE","<b>x</b> for @sam ZCODE"]; live <b>: 0; mention: false; after-words in p
R2-1: the summary's quote | one space and a tab | 1 texts; drawn as code: 1; code text: ["<b>x</b> for @sam ZCODE"]; live <b>: 0; mention: false; after-words in blockquote>p
R2-1: a draft's found and why | one space and a tab | 2 texts; drawn as code: 2; code text: ["<b>x</b> for @sam ZCODE","<b>x</b> for @sam ZCODE"]; live <b>: 0; mention: false; after-words in p
R2-1: a description and a proposed fix | two spaces and a tab | 2 texts; drawn as code: 2; code text: ["<b>x</b> for @sam ZCODE","<b>x</b> for @sam ZCODE"]; live <b>: 0; mention: false; after-words in p
R2-1: the summary's quote | two spaces and a tab | 1 texts; drawn as code: 1; code text: ["<b>x</b> for @sam ZCODE"]; live <b>: 0; mention: false; after-words in blockquote>p
R2-1: a draft's found and why | two spaces and a tab | 2 texts; drawn as code: 2; code text: ["<b>x</b> for @sam ZCODE","<b>x</b> for @sam ZCODE"]; live <b>: 0; mention: false; after-words in p
R2-1: a description and a proposed fix | three spaces and a tab | 2 texts; drawn as code: 2; code text: ["<b>x</b> for @sam ZCODE","<b>x</b> for @sam ZCODE"]; live <b>: 0; mention: false; after-words in p
R2-1: the summary's quote | three spaces and a tab | 1 texts; drawn as code: 1; code text: ["<b>x</b> for @sam ZCODE"]; live <b>: 0; mention: false; after-words in blockquote>p
R2-1: a draft's found and why | three spaces and a tab | 2 texts; drawn as code: 2; code text: ["<b>x</b> for @sam ZCODE","<b>x</b> for @sam ZCODE"]; live <b>: 0; mention: false; after-words in p
~~~~

R2-1, a block of three lines (one, two and three spaces before the tab):

~~~~text
R2-1: a description and a proposed fix | code blocks holding the three lines: 2 of 2 | ["<b>x</b> for @sam ZCODEA\n<i>y</i> ZCODEB\n<u>z</u> ZCODEC\n","<b>x</b> for @sam ZCODEA\n<i>y</i> ZCODEB\n<u>z</u> ZCODEC\n"] | live tags: 0
R2-1: the summary's quote | code blocks holding the three lines: 1 of 1 | ["<b>x</b> for @sam ZCODEA\n<i>y</i> ZCODEB\n<u>z</u> ZCODEC\n"] | live tags: 0
R2-1: a draft's found and why | code blocks holding the three lines: 2 of 2 | ["<b>x</b> for @sam ZCODEA\n<i>y</i> ZCODEB\n<u>z</u> ZCODEC\n","<b>x</b> for @sam ZCODEA\n<i>y</i> ZCODEB\n<u>z</u> ZCODEC\n"] | live tags: 0
~~~~

An R3-5 reply as posted (`-` list, then a `-` reason) and an R1-4 reply (a reason that opens a heading):

~~~~text
Redline round 1: left to @author under repository rule craft-config (Craft project config is applied through the control panel). 
<!-- redline:reply -->

Track it:
- in an issue
- after the merge ZLAST

- not worth it ZRSN

No issue was opened. · decided by: @author
~~~~

~~~~text
Redline round 1: left to @author under repository rule craft-config (Craft project config is applied through the control panel). 
<!-- redline:reply -->

Track it in an issue,
after the merge ZREST.

# not worth tracking ZRSN

No issue was opened. · decided by: @author
~~~~

### The scan's footnote clause

A description each (script | case | where the note, the code line and `Proposed fix:` are drawn). `colon2` is the colon rule with the footnote branch taken out of the scan, the form decision 14 builds:

~~~~text
head | an indented line after a footnote label | note in (absent) | code line in (absent) | live <b>: 0, mention: false | Proposed fix in p
head | a fence indented two after a footnote label | note in (absent) | code line in blockquote>pre>code, as "&lt;b>x&lt;/b> @&#8288;param ZCODE" | live <b>: 0, mention: false | Proposed fix in p
head | a footnote, referenced, then an indented line | note in section>ol(1)>li>p | code line in section>ol(1)>li>p | live <b>: 0, mention: false | Proposed fix in p
shape | an indented line after a footnote label | note in p | code line in pre>code, as "&lt;b>x&lt;/b> @&#8288;param ZCODE" | live <b>: 0, mention: false | Proposed fix in p
shape | a fence indented two after a footnote label | note in blockquote>p | code line in blockquote>pre>code, as "&lt;b>x&lt;/b> @&#8288;param ZCODE" | live <b>: 0, mention: false | Proposed fix in p
shape | a footnote, referenced, then an indented line | note in p | code line in pre>code, as "&lt;b>x&lt;/b> @&#8288;param ZCODE" | live <b>: 0, mention: false | Proposed fix in p
colon | an indented line after a footnote label | note in p | code line in pre>code, as "&lt;b>x&lt;/b> @&#8288;param ZCODE" | live <b>: 0, mention: false | Proposed fix in p
colon | a fence indented two after a footnote label | note in blockquote>p | code line in blockquote>pre>code, as "&lt;b>x&lt;/b> @&#8288;param ZCODE" | live <b>: 0, mention: false | Proposed fix in p
colon | a footnote, referenced, then an indented line | note in p | code line in pre>code, as "&lt;b>x&lt;/b> @&#8288;param ZCODE" | live <b>: 0, mention: false | Proposed fix in p
colon2 | an indented line after a footnote label | note in p | code line in pre>code, as "<b>x</b> @param ZCODE" | live <b>: 0, mention: false | Proposed fix in p
colon2 | a fence indented two after a footnote label | note in p | code line in pre>code, as "<b>x</b> @param ZCODE" | live <b>: 0, mention: false | Proposed fix in p
colon2 | a footnote, referenced, then an indented line | note in p | code line in pre>code, as "<b>x</b> @param ZCODE" | live <b>: 0, mention: false | Proposed fix in p
~~~~

### Reposted as read

Text as main's workflow (0.6.0) posted it, reposted by the head and by the colon rule (script | place | form | verdict):

~~~~text
head | an earlier reply as 0.6.0 posted it, on an Earlier rounds line | d01 plain | shown as written
head | an earlier comment's text as 0.6.0 posted it, carried as a description | d01 plain | NOT SHOWN
head | an earlier reply as 0.6.0 posted it, on an Earlier rounds line | g01 after an empty line | NOT SHOWN
head | an earlier comment's text as 0.6.0 posted it, carried as a description | g01 after an empty line | NOT SHOWN
head | an earlier reply as 0.6.0 posted it, on an Earlier rounds line | g03 in a - item of the text | NOT SHOWN
head | an earlier comment's text as 0.6.0 posted it, carried as a description | g03 in a - item of the text | NOT SHOWN
head | an earlier reply as 0.6.0 posted it, on an Earlier rounds line | d15 footnote definition, referenced | shown as written
head | an earlier comment's text as 0.6.0 posted it, carried as a description | d15 footnote definition, referenced | note moved to the foot of the body
colon | an earlier reply as 0.6.0 posted it, on an Earlier rounds line | d01 plain | shown as written
colon | an earlier comment's text as 0.6.0 posted it, carried as a description | d01 plain | NOT SHOWN
colon | an earlier reply as 0.6.0 posted it, on an Earlier rounds line | g01 after an empty line | NOT SHOWN
colon | an earlier comment's text as 0.6.0 posted it, carried as a description | g01 after an empty line | NOT SHOWN
colon | an earlier reply as 0.6.0 posted it, on an Earlier rounds line | g03 in a - item of the text | NOT SHOWN
colon | an earlier comment's text as 0.6.0 posted it, carried as a description | g03 in a - item of the text | NOT SHOWN
colon | an earlier reply as 0.6.0 posted it, on an Earlier rounds line | d15 footnote definition, referenced | shown as written
colon | an earlier comment's text as 0.6.0 posted it, carried as a description | d15 footnote definition, referenced | note moved to the foot of the body
~~~~


### As built

**The sweep, against the head the run left.** The whole harness ran once under `workflows/redline-loop.js` at `a53d76c` and once as built, each under the harness as built: 927 scenario runs, 15,448 calls; two runs of the built script are identical. Under the script at `a53d76c` the harness reads 2376 checks passed, 16 failed, the sixteen this spec's own; as built, 2392 passed, 0 failed.

- Scenario runs that differ: 7. Calls that differ: 9 (`post` 4, `push and reply` 2, `handoff comment` 2, `file deferred` 1). Results that differ: 1, the filing scenario's, whose result carries the draft as filed.
- `posted block: a description per clause of the scan`, an earlier scenario, its `post` call: the two #88 footnote cases and the cases this spec added to its list. The whole difference:

~~~~text
384c384
< [^1]: note
---
> [^1]&#58; note
386c386
<     &lt;b>x&lt;/b> @&#8288;param"
---
>     <b>x</b> @param"
466,470c466,469
< > [^n]: note
< >   ```
< >   &lt;b>x&lt;/b> @&#8288;param
< >   ```
< >"
---
> [^n]&#58; note
>   ```
>   <b>x</b> @param
>   ```"
700c699
< [WIP]: refactor
---
> [WIP]&#58; refactor
711c710
< [1]: https://example.com/doc
---
> [1]&#58; https://example.com/doc
723c722
< - [1]: a
---
> - [1]&#58; a
725c724
< > [2]: b
---
> > [2]&#58; b
727c726
< [3]: c [4]: d"
---
> [3]&#58; c [4]&#58; d"
737c736
< [`<c>`]: y
---
> [`<c>`]&#58; y
750c749
< [^1]: the note"
---
> [^1]&#58; the note"
760c759
< [WIP]: refactor"
---
> [WIP]&#58; refactor"
772c771
< >     if a[i]: &lt;b>x&lt;/b> @&#8288;param
---
> >     if a[i]&#58; &lt;b>x&lt;/b> @&#8288;param
774c773
< > [1]: c
---
> > [1]&#58; c
~~~~

- `posted block: a proposed fix per layout`, an earlier scenario, its `post` call: one line, `[WIP]: refactor` to `[WIP]&#58; refactor`, in the case this spec added to its list (decision 20). No earlier case in it moved.
- Five scenarios this spec added, each differing only in lines that now hold `]&#58;`: `posted block: a summary of several lines that would open a definition`, `posted block: a summary of one line that would open a definition`, `posted reply: reasons that would open a link reference definition` (its reply and its handoff), `filing: a draft whose fields would open a definition` (its filing call and its result), `left: a decision of several lines, then a dropped draft whose one-line reason would open a definition` (its reply and its handoff).
- No other earlier scenario differs, in a call or in its result.

**Table A as built.** Every row was composed again under the built workflow and compared byte for byte with the body that was rendered: all 893 rows of Table A (47 forms in 19 places) equal the colon candidate's; the 5 bodies of decision 3 and the 8 reposted ones equal the colon candidate's; the 3 footnote-clause bodies and the text escaped whole equal those of the candidate with the clause dropped; the 43 bodies of decision 5 equal the head's. So every render above stands for what ships, and none was rendered again.

**Mutations of the rule,** each on a scratch copy of the workflow, the harness loaded with its read pointed at the copy (the harness's own summary line):

~~~~text
the one-line site (the block argument dropped there) | 2388 checks passed, 4 failed
the text escaped whole (the helper dropped from the quote) | 2391 checks passed, 1 failed
a paragraph escaped whole (the helper dropped there) | 2387 checks passed, 5 failed
a paragraph posted by parts (the block argument dropped there) | 2385 checks passed, 7 failed
the block argument ignored, so the rule reaches a text on the workflow's line | 2388 checks passed, 4 failed
only the first colon on a line | 2391 checks passed, 1 failed
the footnote branch put back in the scan | 2390 checks passed, 2 failed
the reference written inside a code span too | 2391 checks passed, 1 failed
~~~~

**R4-1, run before the edit.** A human review pass with a decided finding (a restatement that ends in a `-` list) whose draft is dropped with a reason that opens `-`, once with a mitigation commit and once with none. The reply, the one posted body that carries the reason:

~~~~text
Redline human review 1: 

Track it:
- in an issue
- after the merge ZLAST

Applied in 1bbbbbb (redline: H1-1 fix). - not worth it ZRSN No issue was opened. · decided by: @author

<!-- redline:answers 900 -->
~~~~

With no commit the line reads `No code change. - not worth it ZRSN No issue was opened. · decided by: @author`. The pass's summary comment does not hold the reason; the final nit pass's prompt holds the plain outcome and posts nothing.

**R4-3, measured before the edit.** Under 0.6.0's workflow (`main`) and under this head's, a covered round with one earlier finding and a candidate that matches it: the verifier is shown the finding with the disposition the readers gave it (`"disposition": "decided"`, or `"declined"`), and the list's header reads the same in both releases: "never re-raise one, except a fixed one a coverage candidate shows still reproduces at this head, which is new and carries no knownAs, and one declined for want of confirmation that you now confirm, which is new the same way; a decided one stays settled whatever its commits".

**R4-4, the row seen red.** `tests/gh-test.sh` as built: 457 passed, 0 failed. A scratch copy with the row's selector changed to `@nobody`: 456 passed, 1 failed, the row red for every summary. The row as it stood before the fix, under `@nobody`: 457 passed, 0 failed, which is the fault. With the second review in the fixture and the old `pr-comments` counts, that row was red first (456 passed, 1 failed) and its counts were then read off the run.

**The statement checks.** The three for R4-5 were red with the docs edits set aside (2389 passed, 3 failed) and green with them. Round 3's check for the R3-5 sentence was changed first and red (2391 passed, 1 failed), then green with the README edit.

**The reply drafts** were each given the reply's marker by the script's own `mark`, which reads all five as a reply's opening, and rendered: one paragraph each, the owner's mention live, each code span as written.

**A typed numeric character reference** (decision 21), as posted and as GitHub drew it:

~~~~text
Posted by the one-line rule: fixed in abc1234 (post the colon as &amp;#58; in prose) ZA

Typed in a free text: the entity &amp;#58; and &amp;#9999999; ZB

In a code span: `&#58;` ZC
~~~~

The first two lines show `&`, then `#58` as a link to `https://github.com/fromtheoutfit/redline/issues/58`, then `;`. `&amp;#9999999;` is shown as `&#9999999;` with no link. The code span shows `&#58;` with no link.

## Standards retrospective

Done at the gate, on 2026-12-08: every decision above (1 to 21), every deviation as built and every check that went red was listed and classified. The person was shown the seven drafted edits in full and answered "Apply all seven". They land in their own commit, after the record of Task 8.

Missing, and added:

1. `workflow/agents.md`, a new bullet at the end: a construct GitHub reads for the whole comment is measured outside its own text as well as inside it and is closed wherever a line of prose can begin a paragraph; a clause of the scan that read the construct goes in the same change, after a render (decisions 13 and 14, Table A).
2. `workflow/agents.md`, the layout bullet, after "and the sweep.": a row that needs a hand-made input no one writes does not weigh against the form without the test (decision 13).
3. `process/docs-gate.md`, the bullet on a behaviour stated as expected, appended: when a later round can measure it, it is measured, and each sentence is edited only as the measurement shows (decisions 5 and 18).
4. `process/docs-gate.md`, a new bullet at the end: a sentence that names the places a text is posted is read off a run that posts them (R4-1).
5. `process/standards-retrospective.md`, a new bullet at the end: a proposed line that names what became of a finding is read against the finding's outcome when it is applied (R4-2).
6. `testing/tests.md`, the bullet on a row that says a reader takes nothing, appended: the harness row that pins such a table row holds the returned input in its own fixture (R4-4).
7. `testing/tests.md`, the sweep bullet, appended: a case a plan adds to the list of an earlier scenario makes that scenario differ, so the plan names it (decision 20).

Already in a standard: a sentence about what an older release did is read off the base's code (R4-3; `process/docs-gate.md`); a cost the renders record is named in Known limits in the same pull request, and what an older release did is said in one place (decisions 15 and 17; `process/docs-gate.md`); each clause of a rule is seen red under a mutation, which is how the case of two definitions on one line was found, a fix lands red before green, and a count is read off the run (`testing/tests.md`); a reference a reader decodes by an exact inverse stays where that reader knows it (decision 16; `workflow/agents.md`); no line of a standard states a count (decision 12; `process/standards-retrospective.md`); the version is kept on purpose (decision 9; `process/release.md`).

Needs none: decision 21, declined by the person; the reply drafts; the `git stash` slip, which the repository's own rule against a git write by the session already covers.

Contradicting a standard: none left. The one line that was wrong, the bullet that called R3-5 deferred, is R4-2's own fix (`4072bd9`). Edit 2 records how the layout bullet's test was applied here: the form without a test was taken although the tested form holds the hand-made rows. No pattern was used that the standards do not hold.

## Context

- **Visuals:** None. What GitHub draws is recorded as where each render put a word, under Evidence.
- **References:** see `references.md`.
- **Product alignment:** N/A: every finding is a docs sentence, a test row or one rule of the posted-text layer, and no product goal turns on them.

## Standards Applied

- workflow/agents: a construct found live is settled by its class, in a table measured by running; a layout or rule around a free text holds by what the writer always writes, and a form that tests the text is taken only when the form without the test fails a row it holds, measured on the same places, the readers and the sweep; a comment that restates a rule changes with it.
- testing/tests: red before green; a neighbouring case beside each new one; a pin seen red under a mutation on a scratch copy; a row that says a reader takes nothing is run beside an input the reader does return; the sweep runs the whole harness once under each script; a reworded docs sentence names the statement check that pins it; counts read off the run.
- process/docs-gate: the Docs entries; a cost the renders record is named in Known limits in the same pull request; a behaviour once stated as expected is stated as the render shows; what an older release did is said in one place, `docs/upgrading.md`.
- process/release: the version stays 0.6.1; the tag and the changelog are a person's step.
- process/standards-retrospective: the gate ends with it; no line of a standard states a count.
- process/internal-notes: the measurement scripts stay in the session's scratch folder; the record here is the rows.
- prompts/attribution: nothing posted or committed names a model or a vendor.
