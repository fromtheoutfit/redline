# References for PR #168 Review Round 2

Shaped by Redline in unattended mode. Every file below was opened at `66ef0fd`; line numbers are at that commit.

## The code each finding names

### `commented`'s header and its exits (R2-1)

- **Location:** `scripts/redline-gh.sh`: the header's `commented` entry (99-113) and the `commented` subcommand (1018-1055; the `untitled` exit at 1040-1043); the sibling headers and blocks of `posted-review` (71-86, 957-995), `replied` (87-98, 996-1017), `spec-status` (114-124, 1478-1493) and `record-status` (125-134, 1495-1507); `docs/scripts.md` 109-123, which quotes the `commented` entry; `tests/gh-test.sh` 1730-1731, the case that pins the `untitled` exit.
- **Relevance:** the header leaves out one exit its block has; the four siblings name every exit theirs have.
- **Key patterns:** the `replied` entry's "Exit 2 on a gh error, or when the file opens with no pass's title".

### `record-status` and its cases (R2-2)

- **Location:** `scripts/redline-gh.sh` 1495-1507 (the comment and the jq filter at 1506), the header's entry (125-134); `docs/scripts.md` 135-144; `tests/gh-test.sh` 1760-1778 (the fixture at 1762-1765, the move at 1774, the case at 1775), and the `hgit` wrapper (156-160).
- **Relevance:** the filter keeps every entry's path; case 1775 pins the old name of a staged move as listed.
- **Key patterns:** `split($nul) | map(select(length > 3) | .[3:])`; a case per kind of entry, read by its last path segment and sorted.

### The record read and the record commit (R2-2, R2-5)

- **Location:** `workflows/redline-loop.js`: `recordStatusPrompt` (3258-3268), `recordCommitPrompt` (3285-3307; the add line at 3297), `commitRecord` (6466-6510; the trim at 6490, `inRecord` at 6491, the warning at 6494), the record commit's resume clause (849-851), `RECORD_STATUS_SCHEMA` (1022-1028); and the base's `recordStatusPrompt` and `commitRecord`, read with `git show main:workflows/redline-loop.js`.
- **Relevance:** where a listed name meets the shell line, and what the base did with a name porcelain quoted.
- **Key patterns:** `warnings.push(... not staged)` for a file the commit leaves out.

### The loop test's record section (R2-5)

- **Location:** `tests/loop-test.mjs`: the record mock (178-198: `recordFiles`, `recordPaths`, the commit mock's split of the add line), section 7 (826-905; the plain add line check at 845, the stray file at 876-879), the run-record check in `go()` (544-550).
- **Relevance:** where the new scenario and its checks go, and the checks that must stay green beside them.
- **Key patterns:** `go(name, args, scenario)`, `pick(run.calls, label)`, a scenario's `recordFiles`.

### The guard's `git add` rule (R2-2, R2-5)

- **Location:** `scripts/redline-guard.sh`: the GitHub role's allowlist line (126: `gh-all git-read git-add git-commit git-push`, write prefixes `TMP agent-os/specs/`), the lexer (655-666, POSIX `shlex`), `writable()` (519-569; a `$` or backtick refused at 531), the `git add` rule (1287-1310; `-A` refused at 1294); `tests/guard-cases.tsv` 537-562 (Step 14's rows), 739-747 (#54 R2-4's bracket rows); `tests/guard-test.sh` 110-160 (how a row is read: `printf '%b'`, the reason column).
- **Relevance:** what the guard does with a split name, a quoted one and one holding a `$`; read from the code, since the guard and its harness are off the shaper's allowlist.
- **Key patterns:** an allow row beside its neighbouring deny row; a reason column read as a substring of the guard's message.
- **The first attempt's inputs:** `/tmp/redlinerepro/shaper-r2-hook-unquoted.json`, `-quoted.json` and `-outside.json`, three hook inputs for the same three lines, left unrun.

### The guard table's comments (R2-3)

- **Location:** `tests/guard-cases.tsv` 538-546 (the Step 14 and #57 comments and the rows under them), 126-129 and 157-175 (the #147 rows the new comments point at), 389 and 466 (the guard's own rules for git); `workflows/redline-loop.js` 3258-3283 (the two prompts as they stand); `tests/loop-test.mjs` 1985-1986 (the failed spec-status scenario).
- **Relevance:** the stale comments and the one other text the sweep found.

### The spec check and its docblocks (R2-4)

- **Location:** `workflows/redline-loop.js`: the `checkSpec` docblock (4462-4469) and function (4470-4505; the no-answer stop at 4484-4488), the `vetShape` docblock (4963-4985), the `checkError` docblock (756-773), the resume line's comments (800-845), the schemas' comments (1022-1024, 1052-1055); `tests/loop-test.mjs`: the spec mock (109-115), the `OWN_CHECKS` table and its comment (455-472), the resume section's comment (1799-1806), section 14's header (1942-1949) and its scenarios (1978-1994, 2031-2033); `docs/running.md` 38, 178, 225; `agents/redline-github.md` 31-32; `skills/redline/SKILL.md` 52, 277.
- **Relevance:** every text that lists the spec check's or the record read's stops, read against the table.

## The pull request's own record

### Its spec

- **Location:** `agent-os/specs/2026-12-09-0708-147-github-agent-reads-into-redline-gh/` (the pull request's spec), as on the branch.
- **Relevance:** the reads #147 moved into the script, and the facts each answer names.

### Round 1 of this pull request

- **Location:** `agent-os/specs/2026-12-09-1128-168-review-round-1/` (`shape.md`, `plan.md`, `references.md`, `standards.md`).
- **Relevance:** R1-7's sweep, whose class R2-4 belongs to and whose members this round measures again; the form of this spec; R1-6's `namesAsked`, which the record read keeps.

### The pull request's description

- **Location:** `scripts/redline-gh.sh pr 168`, the body field.
- **Relevance:** what the pull request says of `spec-status` and `record-status` ("prints the paths asked about and the files no commit holds"), and of its checks; read as data.

## Docs

- `docs/running.md`: "Rounds", step 2 (38); "The handoff comment" (178); "Run markers and resume" (225); "The run record" (229), where Task 6 adds a sentence.
- `docs/scripts.md`: the quoted header of `redline-gh.sh`, where Tasks 2 and 3 change the `commented` and `record-status` entries.
- `docs/upgrading.md` 166: what a release before 0.6.2 reads, unchanged.

## Product

- `agent-os/product/mission.md`, "Honest about its reach" (line 17).

## Issues searched

- `redline-gh.sh issues-search "record-status"` and `"record commit"`: no open issue covers R2-2 or R2-5; #147 is the pull request's own issue.
