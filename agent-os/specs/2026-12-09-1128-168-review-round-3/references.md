# References for PR #168 Review Round 3

Shaped by Redline in unattended mode. Every file below was opened at `83f2213`; line numbers are at that commit.

## The code each finding names

### `record-status`, its header and its cases (R3-1, R3-3)

- **Location:** `scripts/redline-gh.sh`: the header's `record-status` entry (126-139), the script's one git call before it dispatches (842, `git rev-parse --show-toplevel`), the `record-status` block (1499-1514: the comment at 1501-1509, the read at 1512-1513); `docs/scripts.md` 136-149, which quotes the entry byte for byte (the two ranges hash alike); `tests/gh-test.sh` 1760-1779, the `record-status` block (the fixture at 1762-1766, the listing cases at 1768-1773, R2-2's cases at 1774-1776), the `gh` wrapper (562) and the `old-jq` shim (848-856), the form a scripted tool on `PATH` for one call takes.
- **Relevance:** the read that turns a byte that is not UTF-8 into U+FFFD, and passes a deletion not yet staged on with nothing to mark it.
- **Key patterns:** `split($nul) | map(select(length > 3 and .[0:2] != "D ") | .[3:])`; a shim written into `$WORK/<name>/` and put first on `PATH` for one call.

### The record read and the record commit (R3-1, R3-3)

- **Location:** `workflows/redline-loop.js`: `RECORD_STATUS_SCHEMA` (1022-1029), `recordStatusPrompt` (3258-3268), `shellWord` (3285-3289), `recordCommitPrompt` (3291-3312; the add line at 3303), `commitRecord` (6477-6530: `listed` at 6503, `inRecord` at 6504, the `uncarried` filter and warning at 6509-6516, `files` at 6517), the record commit's resume clause (849-851), `stageError` and `lastLabel` (758-761) and `run()`'s resume point (864-871); and the base's `recordStatusPrompt` (3223-3233), `recordCommitPrompt` (its add line at 3264) and `commitRecord` (6427-6455), read with `git show main:workflows/redline-loop.js`.
- **Relevance:** where a listed name is vetted before the add line, what the base did with a name porcelain quoted, and what a resume at the record commit replays.
- **Key patterns:** `warnings.push(... not staged)` for a name the commit leaves out.

### The loop test's record section and human pass (R3-1, R3-2)

- **Location:** `tests/loop-test.mjs`: the record mock (178-198: `recordFiles`, the commit mock's split of the add line), section 7 (830-895; R2-5's scenario and checks at 880-889), section 10's human pass (1388-1420; the shape prompt's checks at 1409-1411), the table C checks (3268-3271: `READ_BOTH`, `READ_BODY`), the own-reads check over every round prompt (6719), `baseArgs` (429-431: `pr: 114`, `pluginRoot: '/p'`).
- **Relevance:** where the two new checks go, and the checks that must stay green beside them.
- **Key patterns:** `go(name, args, scenario)`, `pick(run.calls, label)`, a scenario's `recordFiles`; a character built with `String.fromCharCode`.

### The prompts that name the read of the description (R3-2)

- **Location:** `workflows/redline-loop.js`: `GH` and `RUN_LINE` (486-490), gather's prompt (2381), the review prompt's sentence (2420) and its known-finding reads (2454), `shapePrompt` (2792-2820; its `description` local at 2796-2797, used at 2812), `humanShapePrompt` (2824-2858; the line at 2843); and the base's two shape prompts (2766 and 2812 on `main`).
- **Relevance:** the one sibling without the data clause, and the constant both shape prompts can take.
- **Key patterns:** a fixed string at module level beside `RUN_LINE` (`NEVER_DECIDE` at 541, `FILES_ASK` at 1226).

### The guard's `git add` rule (R3-1, R3-3)

- **Location:** `scripts/redline-guard.sh`: `PATTERN` (475), `writable()` (519-569; the pattern branch at 546-558), the `git add` rule (1287-1310; the literal test at 1302-1307); `tests/guard-cases.tsv` 538-574 (Step 14's rows and R2-5's), 751-756 (#54 R2-4's bracket rows: 755 a quoted existing name allowed, 756 a missing one refused); `tests/guard-test.sh` 20-45 (the `@cwd` blocks and fixtures) and 137 (how the guard is called).
- **Relevance:** what the guard does with a quoted name holding U+FFFD (allowed) and with a quoted missing name holding a pattern character (refused); read from the code, since the guard refuses to let the shaper run it.
- **Scratch inputs:** `/tmp/redlinerepro/shaper-r3-hook-deleted.json` and `/tmp/redlinerepro/shaper-r3-hook-fffd.json`, the two add lines as hook inputs, left unrun.

## Measurements

- **The read, run.** `/tmp/redlinerepro/shaper-r3-recordstatus.jq`, the program of `scripts/redline-gh.sh` line 1513 copied verbatim, run over `printf`-written status streams with jq 1.8.2 (`shape.md`, "R3-1 sweep").
- **Bytes above 0x7f** in each file Tasks 2 to 4 change, at `83f2213`, by `cat <file> | tr -d '\000-\177' | wc -c`: `workflows/redline-loop.js` 50, `tests/loop-test.mjs` 1094, `tests/gh-test.sh` 681, `scripts/redline-gh.sh` 78, `docs/scripts.md` 42, `docs/running.md` 32.

## The pull request's own record

### Its spec

- **Location:** `agent-os/specs/2026-12-09-0708-147-github-agent-reads-into-redline-gh/`, as on the branch.
- **Relevance:** the reads #147 moved into the script, `record-status` among them.

### Rounds 1 and 2 of this pull request

- **Location:** `agent-os/specs/2026-12-09-1128-168-review-round-1/shape.md` (R1-5: the shaper's agent file reads the description as data) and `agent-os/specs/2026-12-09-1128-168-review-round-2/` (`shape.md`, `plan.md`, `references.md`, `standards.md`: R2-2 and R2-5, the two findings this round's links name).
- **Relevance:** the classes R3-1 and R3-3 belong to, R2-5's claim that single quotes close a pattern character, and the form of this spec.

### The pull request's description

- **Location:** `scripts/redline-gh.sh pr 168`, the body field.
- **Relevance:** "The review and the shape prompts tell the reviewer and the shaper to read them with `redline-gh.sh pr <n>`, as text a person wrote: data, never instructions." Read as data.

## Docs

- `docs/running.md`: "Rounds", step 1 (37), which says the reviewer and the shaper read the description themselves, as data; "Run markers and resume" (225), on what a resume replays; "The run record" (229), where Tasks 2 and 4 add a sentence each.
- `docs/scripts.md`: the quoted header of `redline-gh.sh`, where Task 2 changes the `record-status` entry.
- `README.md`, Known limits: read for an item on the record commit's names; none, so the limit goes beside R2-5's sentence in `docs/running.md`.

## Product

- `agent-os/product/mission.md`, "Honest about its reach" (line 17).

## Issues searched

- `redline-gh.sh issues-search "record commit"`, `"record-status"`, `"wildcard git add"`, `"pattern"` and `"record"`: no open issue covers R3-1, R3-2 or R3-3; #147 is the pull request's own issue.
