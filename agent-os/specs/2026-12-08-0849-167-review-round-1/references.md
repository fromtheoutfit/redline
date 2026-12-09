# References for PR #167 Review Round 1

Shaped by Redline in unattended mode. Line numbers are at `99b99af`.

## Similar Implementations

### `postedBlock` and its comment

- **Location:** `workflows/redline-loop.js` 1776-1883
- **Relevance:** R1-1's two sentences (1805-1806, 1825). R1-2's composition: `own = after` (1836) and `laid` (1837). R1-4's one-line return (1833-1835).
- **Key patterns:** a text of one line returns before the scan. `inQuote` applies only under `quote`. `quoted()` is the escaped-whole quote.

### `issueDraft` and its comment

- **Location:** `workflows/redline-loop.js` 1964-1998
- **Relevance:** R1-3's sentence (1969-1970), and the Why and Proposed fix items built with `{ item: true }` (1992-1993).

### `postedSentence` and `draftCloseParts`

- **Location:** `workflows/redline-loop.js` 2012-2066 (`postedSentence`), 3984 (`draftCloseParts`), 4004-4013 (`outcomeParts`), 2288-2302 (`replyBody`)
- **Relevance:** R1-4's path: a one-line `said` part placed apart (2060), `apart` reset by `piece.includes('\n')` (2063), and the dropped draft's reason after a restatement (3984). It is R1-2's path too: `'declined: '` then a `said` of several lines (2292, 4006). The writer's comment at 2290-2291 is a member of R1-2's sweep that holds.

### The round readers

- **Location:** `scripts/redline-gh.sh` 321 (`opening("reply")`), 331-346 (`mark`, `marked`, `unmarked`), 364-365 (`whole_reply`, `redline_reply`), 370 (`pass_in_thread`), 380-382 (`whole_issue`), 784 (`review-comments`), 886-905 (`classify` and its comment), 914-922 (`prior-findings`' reply pick, the issue-comment pick and the `sub`), 957-971 (`human-review`'s exclusion of a Redline reply), 1107-1117 (`reply`, `posted_unmarked`)
- **Relevance:** R1-2's second look and its sweep. Each round pattern needs the space after `Redline round N:` (and `classify` the space after `declined:`), and an unmarked post only warns on stderr. At `99b99af` the reader code is `main`'s: the pull request changed comments only in this file (`git diff main 99b99af -- scripts/redline-gh.sh`).

### The header comment and its copy

- **Location:** `scripts/redline-gh.sh` 11-13 (the reply's opening), 104-105 and 115 (`prior-findings`), 134-135 (`human-review`); `docs/scripts.md` 21-23, 114-115, 125, 144-145 (the same, verbatim)
- **Relevance:** R1-2's sweep: every place the header states the round reply's opening or the decline's `"declined: "`.

### The docs that state the opening

- **Location:** `docs/running.md` 87 and 275 (the writer's `declined: `), 297 and 307 (the marker's place, and whose a reply with no marker is); `docs/upgrading.md` 81 and 99 (history), 139-141 (the 0.6.1 section the new one follows); `agents/redline-github.md` 23 (the GitHub agent's duplicate check, `Redline round <n>:`)
- **Relevance:** R1-2's sweep: 297 and 307 are fixed, the others hold.

### The push-and-reply prompt and the GitHub agent

- **Location:** `workflows/redline-loop.js` 3076-3097 (`pushReplyPrompt`: "byte for byte"), 1582-1595 (why the joiner is written as ASCII: nothing compares the agent's file with the composed text); `agents/redline-github.md` line 16
- **Relevance:** R1-2's claim rests on this copy.

### gh-test marker cases and the reply-by-position fixture

- **Location:** `tests/gh-test.sh` 1203-1245 (the marker cases: `gh reply 20 1001 <file>`, `posted_reply`, `UNMARKED`), 1060-1064 (PR 25's pins), 1486 (an issue `defer` files opens with its marker), 160-161 (the `cp` lines that copy fixtures into the pages); `tests/gh-fixtures/reviews-25.json`, `comments-25.json`, `issue-comments-25.json`
- **Relevance:** Task 5's posting cases sit beside the marker cases, and its fixture PR 37 is modelled on PR 25's, with a finding in the review body answered by an issue comment.

### Loop-test pins

- **Location:** `tests/loop-test.mjs` 2970-2996 (replies of several lines; 2995 pins `declined: \n\n`), 4043-4056 (#101 filing cases; 4055 pins the item layout), 5723-5739 (the `hostile` and `hostileTick` scenarios: the tilde and backtick forms, reply and handoff)
- **Relevance:** R1-2 (the composed space is pinned), R1-3 (the layout the comments must state, and the stale comment at 4044-4047), R1-4 (the three pins option 1 changes).

### The pull request's own spec

- **Location:** `agent-os/specs/2026-12-07-2034-145-151-152-rendering-batch/shape.md` lines 28 (decision 6), 32 (decision 10), 40 (decision 15), 51-54 (shaping defaults), 103-131 (Table F), 133-146 (Table G); `plan.md` line 46
- **Relevance:** Unattended answers 5 and 6. The shaping default R1-4 would reverse, and "No reader's code changes", which R1-2's reader guard would reverse.

### The docs

- **Location:** `docs/running.md` 259 (the tilde run in a text of one line), 275 ("The layout"), 277 ("The summary's quote"), 280 (Earlier rounds), 287 (`prior-findings`)
- **Relevance:** R1-1 (the two quotes are already named apart), R1-3's sweep, and R1-4's options.
