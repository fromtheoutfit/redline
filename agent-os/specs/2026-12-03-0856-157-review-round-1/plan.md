# PR #157 review round 1: the whole-line tests read every shape the workflow writes, `pr-comments` leaves a pending review out, and `has-review` and `last-round` keep their temp files in a scratch folder

Spec folder: `agent-os/specs/2026-12-03-0856-157-review-round-1/`

Shaped by Redline in unattended mode, for review round 1 of PR #157 (issue #146), from the round's five findings (`redline/round-1-review.json`, `redline/round-1-findings.json`).

## Dispositions

- **`fix`**, one task each, in id order:
  - R1-1 (Task 2): the summary's login in the marker library;
  - R1-2 (Task 3): the fifth scope sentence in the unmarked review test;
  - R1-3 (Task 4): the unmarked issue test without the Where item;
  - R1-4 (Task 5): the scratch folder for `has-review`, `last-round`, `diff`, `files`, `threads` and `resolve-threads`, each measured first. This is the person's disposition override (`shape.md`, Decisions, R1-4). The shaper sorted R1-4 as `defer`, with the first two subcommands as its mitigation;
  - R1-5 (Task 6): `pr-comments` leaves a pending review out.
- No `defer`, no `decline`, no `ask`.

## Conventions

- **Commits** follow "Git rules for Redline agents" in `README.md`:
  - the `redline:` prefix;
  - one commit per finding;
  - files staged by name;
  - the spec folder in its own first commit, and the As built notes in the last.
- Every finding commit opens `redline: <id>` and ends `(#146)`. No commit subject holds a bare `@word`.
- **Line numbers** are at `37b1d3d`, the head of the branch. Each task also names its anchor by text, since earlier tasks move later lines.
- **Text in this plan that holds a backtick** is given in a fenced block, so what is quoted is exactly what is meant.
- **New text this plan drafts** (a doc sentence, a test case, a code comment) is written as given, word for word. A header line may be reflowed to the header's column width; its words stay as given.

## What this plan does not touch

- `hooks/hooks.json`, `scripts/redline-guard.sh`, `tests/guard-cases.tsv`.
- `workflows/`, `templates/`, `agents/`, `skills/`, `scripts/checks-template.sh`, every script but `scripts/redline-gh.sh`.
- `.claude/commands/`, `.claude/redline/checks.json`, `.claude/redline/checks.sh`, the gate's backticked text.
- `tests/loop-test.mjs` and every harness but `tests/gh-test.sh`: no workflow line changes, so no prompt moves.
- The version. It stays `0.5.3`: the pull request bumped it once, and a review round adds no bump.
- The pull request's own spec folder (`agent-os/specs/2026-12-02-1010-146-marker-on-redlines-own-posts/`). Its drafts' corrected wording is in this folder's `shape.md`, under For the person.
- `CHANGELOG.md` and the pull request's description.

## The plugin's own files

Tasks 2 to 6 change `scripts/redline-gh.sh`. Each task carries its Docs entry. No other file under `scripts/`, `workflows/`, `agents/`, `skills/`, `templates/`, `hooks/` or `.claude-plugin/` changes, and no task adds a config key, subcommand, allow rule or exit code.

## Task order matters in some files

Each task's anchors are as the tasks before it leave them.

- `scripts/redline-gh.sh`:
  - Task 2: `opening`, the summary's line (315), and the comment above `def opening` (307);
  - Task 3: the `has-review` header (57-59) and `whole_review` (347);
  - Task 4: the `defer` header (240-244) and `whole_issue` with its comment (366-371);
  - Task 5: the `diff` arm (734-739), the `files` arm (769-774), the `has-review` and `last-round` arms (797-816), the `threads` arm (963-967) and the `resolve-threads` arm (1215-1221);
  - Task 6: the `pr-comments` header (37-40), its comment (744-748) and its review select (752).
- `tests/gh-test.sh`:
  - Task 2: after the case `marker: the one-line summary carries its own on line 2` (1238), and after the case `whose comment, no marker: a pass that only a reply in a thread names is counted` (1412);
  - Task 3: after the case `whose review: last-round exits 2 on one too` (1348);
  - Task 4: the block comment (1417-1421) and the cases at 1437, 1440 and after 1442;
  - Task 5: the header comment (91-93), the shim's start (after `set -uo pipefail`, 299), the shim's GraphQL branch (before `case "$number" in`, 378), the shim's REST watch (432-438), and after the case `place and post-review: no temp file sits outside the scratch folder while the listing is read` (877);
  - Task 6: the PR 33 comment (1451-1456) and the case at 1460.
- `agent-os/standards/scripts/bash-conventions.md`: Task 4, line 44; Task 5, line 14. Gate step 12 appends to line 14 after both.
- `docs/scripts.md`: Tasks 3, 4 and 6 change the quoted header, each at the lines of its own header text.
- `docs/running.md`: Tasks 3 and 4, "A post with no marker" (304, 308).
- `docs/upgrading.md`: Tasks 4 and 6, "Two Redline versions on one pull request (0.5.3, #146)" (99, 101).

## Running the plan

- **Snapshot for the gate:** `/Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-12-03-0856-157-review-round-1/redline/snapshot.json`.
- Run every command below from the repository root. Each is a plain pipeline. The harnesses run only through `.claude/redline/checks.sh`.

**Red before green.** Each task adds its cases first and sees them fail on a gate run, then makes the change and sees them pass.
- The red run is `.claude/redline/checks.sh /Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-12-03-0856-157-review-round-1/redline/snapshot.json`, which prints the failing case names. The count recorded is the harness's own summary line, read off the run.
- A task's green run may be the next task's red run, with the task committed before it. As built says so.
- A case that holds before its change cannot be red first (`testing/tests.md` line 36). Two are written here: Task 2's two-login neighbour and Task 3's not-empty second line. Each is seen red under a mutation (below).

**Mutations.** After Task 6's commit, two mutations in one gate run, made in place in `scripts/redline-gh.sh` with the Edit tool and put back after the run (`testing/tests.md` line 37):
- **M1** (Task 2's neighbour): in `opening`, the summary's pattern `review by @[^ ]*: ` becomes `review by @.*: `. It must turn red `marker: a login is one run with no space: a first line naming two is no summary (#157, R1-1)`.
- **M2** (Task 3's neighbour): in `whole_review`, the clause `($l[1] // "-") == "" and ` is taken out. It must turn red `whose review, no marker: that scope sentence under a second line that is not empty is no round (#157, R1-2)` and `whose review, no marker: the scope sentence under a second line that is not empty does not`.
- The two touch different lines and different cases, so they share one run. After putting both back, `git diff --stat scripts/redline-gh.sh` prints nothing. As built lists each mutation, the cases it was meant to turn red, and that run's failing names.

**Existing checks.** Two existing expectations change, both in Task 4: the lookup cases at 1437 and 1440, as `shape.md` says under R1-3. Any other existing check that goes red outside a mutation run is a fault in the task.

**shellcheck.** `scripts/redline-gh.sh` and `tests/gh-test.sh` change, so the gate task runs CI's shellcheck command (`scripts/bash-conventions.md` line 47).

---

## Task 1: Save spec documentation

Commit the spec folder as it stands (`plan.md`, `shape.md`, `standards.md`, `references.md`; never anything under `redline/`) on its own: `redline: save review round 1 spec for PR #157 (#146)`.

**Files:** `agent-os/specs/2026-12-03-0856-157-review-round-1/plan.md`, `agent-os/specs/2026-12-03-0856-157-review-round-1/shape.md`, `agent-os/specs/2026-12-03-0856-157-review-round-1/standards.md`, `agent-os/specs/2026-12-03-0856-157-review-round-1/references.md`

## Task 2: R1-1 — read a summary's login as any run with no space

**Files:** `scripts/redline-gh.sh`, `tests/gh-test.sh`

### 1. Red

**In the writer block** of `tests/gh-test.sh` ("# the marker: what each writer posts (#146)"), after the case `marker: the one-line summary carries its own on line 2` (1238):

```bash
printf '%s\n' 'Redline human review 1 · review by @coderabbitai[bot]: fixed H1-1 in 1 commit (pushed).' > "$MK/summary-bot.md"
gh comment 20 "$MK/summary-bot.md" >/dev/null 2>"$WORK/err"
BOTSUM="$(posted_comment)"
is "marker: a summary for a bot's review, whose login ends in [bot], carries its own on line 2 (#157, R1-1)" "$BOTSUM $(cat "$WORK/err")" '"Redline human review 1 · review by @coderabbitai[bot]: fixed H1-1 in 1 commit (pushed).\n<!-- redline:summary -->\n" '
printf '%s\n' 'Redline human review 1 · review by @: fixed H1-1 in 1 commit (pushed).' > "$MK/summary-nobody.md"
gh comment 20 "$MK/summary-nobody.md" >/dev/null 2>"$WORK/err"
is "marker: so does one whose reviewer had no login (#157, R1-1)" "$(posted_comment) $(cat "$WORK/err")" '"Redline human review 1 · review by @: fixed H1-1 in 1 commit (pushed).\n<!-- redline:summary -->\n" '
printf '%s\n' 'Redline human review 4 · review by @marcamos and @sam: two reviewers.' > "$MK/summary-two.md"
gh comment 20 "$MK/summary-two.md" >/dev/null 2>"$WORK/err"
is "marker: a login is one run with no space: a first line naming two is no summary (#157, R1-1)" "$(posted_comment) $(grep -c "$UNMARKED" "$WORK/err")" '"Redline human review 4 · review by @marcamos and @sam: two reviewers.\n" 1'
```

These are cases (a), (b) and (c). (c) holds before the change and is pinned by M1.

**In the human-review block** ("# whose a review, a comment and a reply are: human-review and last-human-review (#146)"), after the case `whose comment, no marker: a pass that only a reply in a thread names is counted` (1412):

```bash
# PRs 34 and 35 (#157, R1-1): a human review pass over a bot's review that left no reply on the pull
# request, so its summary alone names the pass: on 34 as the script posted it (BOTSUM, from the
# writer's case above), on 35 as a release before 0.5.3 posted it, with no marker.
echo '[]' > "$PAGES/comments-34.json"; echo '[]' > "$PAGES/comments-35.json"
jq -n --argjson b "$BOTSUM" '[{id: 70, user: {login: "author"}, body: $b}]' > "$PAGES/issue-comments-34.json"
jq -n --rawfile b "$MK/summary-bot.md" '[{id: 71, user: {login: "author"}, body: ($b | rtrimstr("\n"))}]' > "$PAGES/issue-comments-35.json"
is "whose comment: a pass only its summary names, for a bot's review, is counted from the summary the script posted (#157, R1-1)" "$(gh last-human-review 34)" "1"
is "whose comment, no marker: and from that summary as a release before 0.5.3 posted it (#157, R1-1)" "$(gh last-human-review 35)" "1"
```

These are cases (d) and (e).

**Expected red:** (a), (b), (d) and (e).

### 2. The change

**`scripts/redline-gh.sh`**, the marker library:

- In `opening` (315), the summary's test:

  ```
             elif ($a | test("^Redline human review [0-9]+ · review by @[^ ]*: ")) then "summary"
  ```

- The comment above `def opening($where):` (307) becomes:

  ```
  # The kind a body's lines open as where $where posts them, or null. A summary's login is any run
  # with no space: every login the script prints for a review, a bot's name[bot] and none included
  # (#157, R1-1).
  ```

The header is unchanged: it names the summary's opening as `review by @<login>: `, which now holds for every login.

### 3. Docs

- **`scripts/redline-gh.sh`**: `docs/running.md`, "How the review is posted", "A post with no marker" (307) and "The marker" (297). No reader-facing change: the first names the summary's opening as `review by @<login>: ` for any login, and the second says the summary carries its marker on line 2, both of which the change makes the script hold to for every login; the header that `docs/scripts.md` quotes does not change.
- A search of `README.md`, `docs/`, `skills/`, `agents/` and `agent-os/standards/` for `review by @` finds no sentence that names a form of login.

Commit: `redline: R1-1 read a summary's login as any run with no space, so a bot's review gets its marker and its pass (#146)`.

## Task 3: R1-2 — take a round after one that changed no code by its scope sentence

**Files:** `scripts/redline-gh.sh`, `docs/scripts.md`, `docs/running.md`, `tests/gh-test.sh`

### 1. Red

**In the has-review block** of `tests/gh-test.sh` ("# whose a review is: has-review and last-round (#146)"), after the case `whose review: last-round exits 2 on one too` (1348):

```bash
# PR 36 (#157, R1-2): rounds a release from 0.4.0 to 0.5.2 posted, with no marker: round 1, then
# round 2, after round 1 changed no code, whose scope sentence says so and which placed no finding.
# Beside them, a teammate's review that opens "Redline round 3" with that sentence under a second
# line that is not empty.
jq -n '[
    {id: 960, user: {login: "author"}, state: "COMMENTED", submitted_at: "2026-11-20T10:00:00Z", body: "Redline round 1\n\nReviewed the whole pull request.\n\nNo findings."},
    {id: 961, user: {login: "author"}, state: "COMMENTED", submitted_at: "2026-11-20T11:00:00Z", body: "Redline round 2\n\nRound 1 changed no code; reviewed the coverage pass'"'"'s candidates over the whole pull request at bbbbbbb.\n\nThe coverage pass returned 2 candidates; neither is a finding of this round.\n\nNothing new.\n\nNo findings."},
    {id: 962, user: {login: "marcamos"}, state: "COMMENTED", submitted_at: "2026-11-20T12:00:00Z", body: "Redline round 3\nMy own line.\nRound 2 changed no code; reviewed the coverage pass'"'"'s candidates over the whole pull request at ccccccc.\n\nNo findings."}
]' > "$PAGES/reviews-36.json"
echo '[]' > "$PAGES/comments-36.json"; echo '[]' > "$PAGES/issue-comments-36.json"
is "whose review, no marker: a round after one that changed no code is Redline's by its scope sentence (#157, R1-2)" "$(rounds 36 1 2)" "00"
is "whose review, no marker: last-round counts it (#157, R1-2)" "$(gh last-round 36)" "2"
is "whose review, no marker: human-review takes neither round for a teammate's review, for the account that posted them (#157, R1-2)" "$(gh human-review 36 @author | jq -c '[.body, [.reviews[].id]]')" '[null,[]]'
is "whose review, no marker: that scope sentence under a second line that is not empty is no round (#157, R1-2)" "$(rounds 36 3)" "1"
```

These are cases (a) to (d). (d) holds before the change and is pinned by M2.

**Expected red:** (a), `01`; (b), `1`; (c), review 961's body.

### 2. The change

**`scripts/redline-gh.sh`**:

- `whole_review` (347): the scope alternatives gain the fifth sentence, last:

  ```
          (($l[1] // "-") == "" and (($l[2] // "") | test("^(Reviewed the whole pull request|Reviewed the fix diff from round |Reviewed only the fix diff from round |Final nit pass: reviewed only |Round [0-9]+ changed no code; reviewed the coverage pass's candidates )")))
  ```

- The `has-review` header (57-59), its list of scope sentences:

  ```
  #                                  the third ("Reviewed the whole pull request", "Reviewed the
  #                                  fix diff from round", "Reviewed only the fix diff from round",
  #                                  "Final nit pass: reviewed only", "Round <n> changed no code;
  #                                  reviewed the coverage pass's candidates"). A review that only
  #                                  opens with the words, whoever posted it, is not one, and a
  #                                  marker on any other line, or quoted in a fenced block, proves
  #                                  nothing
  ```

**`docs/scripts.md`**: the same header lines, quoted verbatim.

**`docs/running.md`**, "How the review is posted", "A post with no marker" (304): the list in the review item becomes

```
(`Reviewed the whole pull request`, `Reviewed the fix diff from round`, `Reviewed only the fix diff from round`, `Final nit pass: reviewed only`, `Round N changed no code; reviewed the coverage pass's candidates`);
```

A search of `README.md`, `docs/`, `skills/`, `agents/` and `agent-os/standards/` for `Final nit pass: reviewed only` finds no other list of the sentences.

### 3. Docs

- **`scripts/redline-gh.sh`**: `docs/scripts.md` (the header, quoted) and `docs/running.md`, "How the review is posted", "A post with no marker", both updated in this commit.

Commit: `redline: R1-2 take a round after one that changed no code by its scope sentence, as the workflow writes it (#146)`.

## Task 4: R1-3 — take an older issue by its Why and Proposed fix items

**Files:** `scripts/redline-gh.sh`, `docs/scripts.md`, `docs/running.md`, `docs/upgrading.md`, `README.md`, `agent-os/standards/scripts/bash-conventions.md`, `tests/gh-test.sh`

### 1. Red

**In the lookup block** of `tests/gh-test.sh` ("# whose an issue is: defer's lookup (#146)"):

- The block comment (1417-1421): `it holds the three items every draft has` becomes `it holds the Why and Proposed fix items every draft has (the Where item, which a draft has only for a finding with a file, is not read; #157, R1-3)`.
- The case at 1437 becomes:

  ```bash
  is "whose issue, no marker: without the Where item, which a draft has only for a finding with a file, it is the filed one (#157, R1-3)" "$(looked "The job retries at once."$'\n\n'"$(sed -n '2p;3p' <<<"$THREE")"$'\n\n'"$LAST")" "$TAKEN"
  ```

- The case at 1440 becomes:

  ```bash
  is "whose issue, no marker: the Where item is not read, so one after other words does not stop it (#157, R1-3)" "$(looked "The job retries at once."$'\n\n'"$(sed '1s/^/See /' <<<"$THREE")"$'\n\n'"$LAST")" "$TAKEN"
  ```

- After the case `whose issue, no marker: the Proposed fix item after other words` (1442):

  ````bash
  is "whose issue, no marker: a draft for a finding with no file, whose Why opens with a block, is the filed one (#157, R1-3)" "$(looked "The job retries at once."$'\n\n- **Why it is not fixed in #94:** \n\n  ```\n  retry()\n  ```\n- **Proposed fix:** Back off.\n\n'"$LAST")" "$TAKEN"
  ````

These are cases (a), (b) and (c). The cases at 1438, 1439, 1441 and 1442 (no Why, no Proposed fix, each after other words) are kept as they are and still expect the issue opened.

**Expected red:** (a), (b) and (c), each `[123,false] list create `.

### 2. The change

**`scripts/redline-gh.sh`**:

- `whole_issue` and its comment (366-371) become:

  ```
  # Whose an issue is (#146): one that opens with the issue's marker, or, with no marker, one that
  # holds the Why and Proposed fix items every drafted issue has, each at the start of a line, which
  # is what tells an issue filed before the marker existed. The Where item is not read: a draft has
  # one only for a finding with a file (#157, R1-3).
  def whole_issue:
      ((.body // "") | split("\n") | map(bare)) as $l
      | any($l[]; test("^- \\*\\*Why it is not fixed in #[0-9]+:\\*\\* ")) and any($l[]; startswith("- **Proposed fix:** "));
  ```

- The `defer` header (240-244):

  ```
  #                                  text, #88) and that is Redline's (#146: its first line is
  #                                  <!-- redline:issue --> or, in one filed before 0.5.3, it holds
  #                                  the Why and Proposed fix items of a draft at line starts,
  #                                  "- **Why it is not fixed in #<n>:** " and "- **Proposed fix:**
  #                                  "; the Where item is not read, since a draft has one only for
  #                                  a finding with a file, #157, R1-3) is looked up, recorded and
  ```

**`docs/scripts.md`**: the same header lines, quoted verbatim.

**`docs/running.md`**, "How the review is posted", "A post with no marker" (308): the issue item becomes

```
  - an issue: it ends with the draft's last line and holds the `Why it is not fixed` and `Proposed fix` items, each at the start of a line (a draft has a `Where` item only for a finding with a file, so that one is not read).
```

**`docs/upgrading.md`**, "Two Redline versions on one pull request (0.5.3, #146)" (99): the item becomes

```
- `defer` does not take an unmarked issue that ends with the draft's last line but lacks the `Why it is not fixed` and `Proposed fix` items. Every issue Redline filed on the two repositories holds them. The `Where` item is not read, since a draft has one only for a finding with a file.
```

**`README.md`**, Known limits, "A post with no marker that holds Redline's whole lines" (137): `an issue's last line with its three items` becomes `an issue's last line with its Why and Proposed fix items`.

**`agent-os/standards/scripts/bash-conventions.md`** line 44, a sentence that states what the code does (`process/standards-retrospective.md` line 11): `an issue's last line with its three items` becomes `an issue's last line with its Why and Proposed fix items`. Read the line back whole.

A search of `README.md`, `docs/`, `skills/`, `agents/`, `agent-os/standards/`, `scripts/` and `tests/gh-test.sh` for `three items` then finds none that names an issue's items (the #146 spec's own folder is history and is not searched).

### 3. Docs

- **`scripts/redline-gh.sh`**: `docs/scripts.md` (the header, quoted), `docs/running.md`, "How the review is posted", "A post with no marker", `docs/upgrading.md`, "Two Redline versions on one pull request (0.5.3, #146)", and `README.md`, Known limits, all updated in this commit.

Commit: `redline: R1-3 take an older issue by its Why and Proposed fix items, since a draft for a finding with no file has no Where item (#146)`.

## Task 5: R1-4 — make the temp files of `has-review`, `last-round`, `diff`, `files`, `threads` and `resolve-threads` in a scratch folder

The finding is `fix`, by the person's disposition override (`shape.md`, Decisions, R1-4). This task is the shaper's mitigation (`has-review` and `last-round`) and its drafted issue's proposed fix (`diff`, `files`, `threads` and `resolve-threads`), in one commit. Each of the six is measured first: the red run below is that measurement, and As built records its counts.

**Files:** `scripts/redline-gh.sh`, `tests/gh-test.sh`, `agent-os/standards/testing/tests.md`, `agent-os/standards/scripts/bash-conventions.md`

### 1. Red

**`tests/gh-test.sh`**, the fake `gh`:

- After `set -uo pipefail` (299), at the shim's start, one function that the watch's two places call:

  ```bash
  # GH_FAKE_TMP_WATCH=<dir>: how many of redline-gh.sh's temp files sit directly in <dir> while a
  # read is in flight, which is what an interrupt then would leave (#112, R2-3), logged on a files
  # read, a reviews read and a review-threads query (#157, R1-4).
  tmp_watch() {
      [[ -n "${GH_FAKE_TMP_WATCH:-}" ]] || return 0
      local f n=0
      for f in "$GH_FAKE_TMP_WATCH"/redline-gh.*; do [[ -f "$f" ]] && n=$((n + 1)); done
      printf '%s\n' "$n" >> "$PAGES/tmp-watch.log"
  }
  ```

- In the GraphQL branch, after the mutation's `fi` and before `case "$number" in` (378), so a query logs and a mutation does not:

  ```bash
      tmp_watch
  ```

- The REST watch (432-438), its comment and its block, becomes one line, which logs on a reviews read as well as a files read:

  ```bash
  case "$endpoint" in */files|*/reviews) tmp_watch ;; esac
  ```

  `place` and `post-review` read no reviews and send no GraphQL query, so the existing watch case keeps its two entries. A review that `post-review` posts is answered before this line and never reaches it.

**`tests/gh-test.sh`**, the cases:

- The header comment (91-93) becomes:

  ```bash
  # With GH_FAKE_TMP_WATCH=<dir>, a files read, a reviews read or a review-threads query logs to
  # $PAGES/tmp-watch.log how many of the script's temp files sit directly in <dir> while it is in
  # flight, which is what an interrupt then would leave behind (#112, R2-3; #157, R1-4).
  ```

- After the case `place and post-review: no temp file sits outside the scratch folder while the listing is read` (877):

  ```bash
  # has-review and last-round (#157, R1-4): redline_rounds' two temp files are made in the scratch
  # folder too, so none sits directly in the temp directory while the reviews are read.
  : > "$PAGES/tmp-watch.log"
  GH_FAKE_TMP_WATCH="$WORK/tmp-watch" TMPDIR="$WORK/tmp-watch" gh has-review 7 2 >/dev/null 2>&1
  GH_FAKE_TMP_WATCH="$WORK/tmp-watch" TMPDIR="$WORK/tmp-watch" gh last-round 7 >/dev/null 2>&1
  is "has-review and last-round: no temp file sits outside the scratch folder while the reviews are read (#157, R1-4)" "$(tr '\n' ' ' < "$PAGES/tmp-watch.log")" "0 0 "
  # diff, files, threads and resolve-threads (#157, R1-4): the temp file of pr_files and of
  # review_threads is made in the scratch folder too, so none sits directly in the temp directory
  # while the files are read or the threads are queried. resolve-threads is given a root without
  # its reply, a thread it skips, so it sends no mutation.
  : > "$PAGES/tmp-watch.log"
  GH_FAKE_TMP_WATCH="$WORK/tmp-watch" TMPDIR="$WORK/tmp-watch" gh diff 7 >/dev/null 2>&1
  GH_FAKE_TMP_WATCH="$WORK/tmp-watch" TMPDIR="$WORK/tmp-watch" gh files 7 >/dev/null 2>&1
  GH_FAKE_TMP_WATCH="$WORK/tmp-watch" TMPDIR="$WORK/tmp-watch" gh threads 13 >/dev/null 2>&1
  GH_FAKE_TMP_WATCH="$WORK/tmp-watch" TMPDIR="$WORK/tmp-watch" gh resolve-threads 13 1301 >/dev/null 2>&1
  is "diff, files, threads and resolve-threads: no temp file sits outside the scratch folder while the files are read or the threads are queried (#157, R1-4)" "$(tr '\n' ' ' < "$PAGES/tmp-watch.log")" "0 0 0 0 "
  ```

  These are cases (a) and (b). `$WORK/tmp-watch` is the folder the case at 873 makes. Each of the six subcommands makes one watched read: a reviews read for `has-review` and `last-round` (their comments read is not watched), a files read for `diff` and `files`, and one GraphQL query for `threads` and `resolve-threads`.

**Expected red, the measurement:** (a), `2 2 `; (b), `1 1 1 1 `. Each count is that subcommand's temp files, sitting directly in the temp directory while its gh call is in flight, so an interrupt then leaves them behind:
- `redline_rounds`' `reviews` and `comments`;
- `pr_files`' `err`;
- `review_threads`' `pages`.

As built records the two lines, read off the red run. A count other than these is recorded and explained before the change is made.

### 2. The change

**`scripts/redline-gh.sh`**, six arms. In each, before the arm's first call that makes a temp file and after its usage checks, so a usage error makes no folder: a two-line comment (below, per arm), then the three lines `place` has (788-790):

```bash
        scratch="$(mktemp -d "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        trap 'rm -rf "$scratch"' EXIT
        TMPDIR="$scratch"
```

- **`diff`** (734-739) and **`files`** (769-774), before `all="$(pr_files "$1")"`, with the comment:

  ```bash
          # pr_files' temp file is made in one folder the EXIT trap removes, so an interrupt while
          # the files are read leaves none behind (#157, R1-4).
  ```

- **`has-review`** (797-809), after the existing comment (`# The round is the first line of a review that is Redline's (#146) ...`), and **`last-round`** (811-816), each before `rounds="$(redline_rounds "$1")" || exit 2`, with the comment:

  ```bash
          # redline_rounds' temp files are made in one folder the EXIT trap removes, so an interrupt
          # while the lists are read leaves none behind (#157, R1-4).
  ```

- **`threads`** (963-967), before `review_threads "$1" || exit 2`, and **`resolve-threads`** (1215-1221), after the line `for id in "$@"; do need_int "$id" "comment id"; done` and before `threads="$(review_threads "$pr_n")" || exit 2`, with the comment:

  ```bash
          # review_threads' temp file is made in one folder the EXIT trap removes, so an interrupt
          # while the threads are read leaves none behind (#157, R1-4).
  ```

No other line of the script changes. None of the six arms sets another trap, so no `EXIT` trap is replaced.

**`agent-os/standards/testing/tests.md`** line 22, a sentence that states what the harness does (`process/standards-retrospective.md` line 11). The clause

```
with `GH_FAKE_TMP_WATCH=<dir>` it logs, on each files read,
```

becomes

```
with `GH_FAKE_TMP_WATCH=<dir>` it logs, on each files read, reviews read and review-threads query,
```

and the citation after that clause, `(#112, R2-3)`, becomes `(#112, R2-3; #157, R1-4)`. Read the line back whole.

**`agent-os/standards/scripts/bash-conventions.md`** line 14, a sentence that states what the code does (`process/standards-retrospective.md` line 11). The parenthesis

```
(`place` and `post-review` point `TMPDIR` at it)
```

becomes

```
(`place`, `post-review`, `diff`, `files`, `threads`, `resolve-threads`, `has-review` and `last-round` point `TMPDIR` at it)
```

Read the line back whole. The retrospective's item 2 (`shape.md`) appends to the end of the same line, in its own commit after this one.

A search of `README.md`, `docs/`, `skills/`, `agents/` and `agent-os/standards/` for `GH_FAKE_TMP_WATCH` and for `TMPDIR` finds no other sentence that names which subcommands use the folder or which reads the watch logs on.

### 3. Docs

- **`scripts/redline-gh.sh`**: `docs/scripts.md`, the `redline-gh.sh` header. No reader-facing change: the header promises nothing of where the six subcommands keep their temp files, and what each prints and exits with is unchanged.

Commit: `redline: R1-4 make the temp files of has-review, last-round, diff, files, threads and resolve-threads in a scratch folder their EXIT trap removes (#146)`.

## Task 6: R1-5 — leave a review not yet submitted out of `pr-comments`

**Files:** `scripts/redline-gh.sh`, `docs/scripts.md`, `docs/upgrading.md`, `tests/gh-fixtures/pr-view-33.json`, `tests/gh-test.sh`

### 1. Red

**`tests/gh-fixtures/pr-view-33.json`**: two reviews appended to `reviews`, in the keys the others use:

```json
{"author": {"login": "author"}, "authorAssociation": "MEMBER", "body": "", "submittedAt": null, "includesCreatedEdit": false, "state": "PENDING"},
{"author": {"login": "author"}, "authorAssociation": "MEMBER", "body": "Draft, not submitted: the cache key still looks wrong.", "submittedAt": null, "includesCreatedEdit": false, "state": "PENDING"}
```

`tests/gh-fixtures/pr-comments-33.json`, the expected text, is not changed.

**`tests/gh-test.sh`**:

- The PR 33 comment (1451-1456): after `pins the layout and the lines` add `, and two reviews not yet submitted, which are left out (#157, R1-5)`.
- The case at 1460 is renamed, its expectation unchanged:

  ```bash
  is "pr-comments: the layout, in time order: four header lines, the body between two -- lines; a review with no body is left out unless it approves, asks for changes or was dismissed, a review not yet submitted is left out, and a hidden comment is left out" "$out" "$(jq -r . "$FIX/pr-comments-33.json")"
  ```

This is case (a). The cases at 1461 and 1462 count markers in the output and in the teammate's bodies; the pending reviews hold none, so neither moves.

**Expected red:** (a): the output gains two `status:	pending` blocks first.

### 2. The change

**`scripts/redline-gh.sh`**:

- The review select (752):

  ```
               (.reviews[] | select(.state != "PENDING" and ((.body // "") != "" or .state != "COMMENTED")) | . + {kind: "review", at: .submittedAt, posted: ["review"]})]
  ```

- The comment above it (744-748) gains a last sentence: `A review not yet submitted is left out: only its author's account sees it, whatever gh's own text does with it (#157, R1-5).`
- The `pr-comments` header (37-40):

  ```
  #                                  does not post there, is printed as it is. As gh does, it
  #                                  leaves out a hidden comment and a review with no body that
  #                                  only commented. It also leaves out a review not yet
  #                                  submitted (PENDING), which only its author's account sees,
  #                                  whether or not gh's own text does (not measured; #157, R1-5);
  #                                  an author is the login gh's JSON gives (gh's own text names
  #                                  the Copilot reviewer "Copilot (AI)")
  ```

**`docs/scripts.md`**: the same header lines, quoted verbatim.

**`docs/upgrading.md`**, "Two Redline versions on one pull request (0.5.3, #146)" (101): the `pr-comments` item gains a last sentence: `It leaves out a review not yet submitted, which only its author's account sees; how gh's own text prints one was not measured.`

A search of `README.md`, `docs/`, `skills/`, `agents/` and `agent-os/standards/` for `hidden comment` finds no other description of what `pr-comments` leaves out (`testing/tests.md` line 57 names the states measured, and its proposed clause is the retrospective's item 3).

### 3. Docs

- **`scripts/redline-gh.sh`**: `docs/scripts.md` (the header, quoted) and `docs/upgrading.md`, "Two Redline versions on one pull request (0.5.3, #146)", both updated in this commit. The behaviour is stated as Redline's own choice, and gh's as not measured (`process/docs-gate.md` line 18).

Commit: `redline: R1-5 leave a review not yet submitted out of pr-comments (#146)`.

## Task 7: Verification Gate

Gate steps 1 to 9: run `.claude/redline/checks.sh /Users/michaelwitwicki/Code/Claude/redline/agent-os/specs/2026-12-03-0856-157-review-round-1/redline/snapshot.json` until it exits 0; its JSON is the evidence.

Then CI's shellcheck, since two `.sh` files changed (`scripts/bash-conventions.md` line 47): `shellcheck -S warning -f gcc scripts/*.sh tests/*.sh .claude/redline/checks.sh` prints nothing.

The mutation run (M1, M2, under Running the plan) is made after Task 6's commit and before the final gate run.

Steps 10, 11, 12 and 13 stay as written:

- **10. Docs.** One entry per task that changes `scripts/redline-gh.sh`, in Tasks 2 to 6:
  - Task 2: `docs/running.md`, "How the review is posted", "A post with no marker" and "The marker", with "no reader-facing change" and its reason;
  - Task 3: `docs/scripts.md` and `docs/running.md`, "A post with no marker";
  - Task 4: `docs/scripts.md`, `docs/running.md`, "A post with no marker", `docs/upgrading.md`, "Two Redline versions on one pull request (0.5.3, #146)", and `README.md`, Known limits;
  - Task 5: `docs/scripts.md`, with "no reader-facing change" and its reason;
  - Task 6: `docs/scripts.md` and `docs/upgrading.md`, "Two Redline versions on one pull request (0.5.3, #146)".

  No task adds a config key, subcommand, allow rule or exit code. The mutations are put back, and As built records the `git diff --stat scripts/redline-gh.sh` that printed nothing.
- **11. Version.** `0.5.3` in `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` and `REDLINE_VERSION`, unchanged: the pull request bumped it, and no template body changes this round.
- **12. Standards retrospective.** The list under "Standards retrospective (proposed)" in `shape.md`, as the standards approver approves it.
  - It is applied after the finding commits, in its own commit: `redline: record the round 1 review lessons in the standards (#146)`.
  - Its files: `agent-os/standards/scripts/bash-conventions.md`, `agent-os/standards/testing/tests.md`.
  - Each edited line is read back in whole.
- **13. Spec folder.** `plan.md` gains an As built section in the last commit: `redline: record the as-built state of review round 1 for PR #157 (#146)`. It records:
  - each task's commit;
  - its red and green counts, read off the gate's summary lines;
  - the mutation run, with the cases each mutation turned red, and the `git diff --stat scripts/redline-gh.sh` after it;
  - the shellcheck run;
  - the two existing cases Task 4 changed, and any other existing check that followed a task, and why.

  Any deviation is recorded under Decisions in `shape.md`. Its files: `agent-os/specs/2026-12-03-0856-157-review-round-1/plan.md`, `agent-os/specs/2026-12-03-0856-157-review-round-1/shape.md`.

---

## As built

Built by Redline's implementer on the head branch, from `37b1d3d`. Each count below is the gh harness's own summary line, read off that gate run (`.claude/redline/checks.sh` with this folder's `redline/snapshot.json`); every other check of every run exited 0, and no run listed an unexpected file.

### Commits

| Task | Commit | Subject |
|---|---|---|
| 1 | `87f0259` | `redline: save review round 1 spec for PR #157 (#146)` |
| 2 (R1-1) | `5b29391` | `redline: R1-1 read a summary's login as any run with no space, so a bot's review gets its marker and its pass (#146)` |
| 3 (R1-2) | `9c12ff9` | `redline: R1-2 take a round after one that changed no code by its scope sentence, as the workflow writes it (#146)` |
| 4 (R1-3) | `8bf58de` | `redline: R1-3 take an older issue by its Why and Proposed fix items, since a draft for a finding with no file has no Where item (#146)` |
| 5 (R1-4) | `cd31565` | `redline: R1-4 make the temp files of has-review, last-round, diff, files, threads and resolve-threads in a scratch folder their EXIT trap removes (#146)` |
| 6 (R1-5) | `7b5a966` | `redline: R1-5 leave a review not yet submitted out of pr-comments (#146)` |
| 7, step 12 | `1dbd537` | `redline: record the round 1 review lessons in the standards (#146)` |
| 7, step 13 | this commit | `redline: record the as-built state of review round 1 for PR #157 (#146)` |

### Red and green

Each task's green run is the next task's red run, with the task committed before it (Running the plan).

| Run | Tree | Summary line | What failed |
|---|---|---|---|
| 1 | `87f0259` + Task 2's cases | `430 passed, 4 failed` | Task 2 red: (a) and (b), each posted with no marker and the stderr line; (d) and (e), each `0` |
| 2 | `5b29391` + Task 3's cases | `435 passed, 3 failed` | Task 2 green; Task 3 red: (a) `01`, (b) `1`, (c) review 961's body and `[961]` |
| 3 | `9c12ff9` + Task 4's cases | `436 passed, 3 failed` | Task 3 green, (d) included; Task 4 red: (a), (b) and (c), each `[123,false] list create ` |
| 4 | `8bf58de` + Task 5's cases | `439 passed, 2 failed` | Task 4 green; Task 5 red: (a) and (b), whose `got:` lines sit outside the 200 lines the gate keeps (deviation 1) |
| 5 | as run 4, `bad()` also printing to stderr | `439 passed, 2 failed` | Task 5's measurement: (a) `2 2 `, (b) `1 1 1 1 ` |
| 6 | `cd31565` + Task 6's fixture and case | `440 passed, 1 failed` | Task 5 green; Task 6 red: (a), the output opens with two `status:	pending` blocks, one with an empty body and one with the draft's text |
| 7 | `7b5a966` + M1 and M2 | `436 passed, 5 failed` | the mutation run, below; Task 6's case green |
| 8 | `1dbd537` | `441 passed, 0 failed` | none: every check exits 0, `git.unexpected_files` and `git.uncommitted` empty |

**Task 5's measurement** (run 5) is the count the plan expected for each of the six subcommands: `has-review` 2 and `last-round` 2 (`redline_rounds`' `reviews` and `comments`), `diff` 1 and `files` 1 (`pr_files`' `err`), `threads` 1 and `resolve-threads` 1 (`review_threads`' `pages`), each sitting directly in the temp directory while its gh call was in flight. After the change both cases read all zeros (runs 6 to 8).

### Mutation run (run 7)

Made in place in `scripts/redline-gh.sh` with the Edit tool, after Task 6's commit, in one gate run:

- **M1**, in `opening`, `review by @[^ ]*: ` made `review by @.*: `. Meant to turn red: `marker: a login is one run with no space: a first line naming two is no summary (#157, R1-1)`. It did: the two-login line was posted with the summary's marker and no stderr line.
- **M2**, in `whole_review`, the clause `($l[1] // "-") == "" and ` taken out. Meant to turn red: `whose review, no marker: that scope sentence under a second line that is not empty is no round (#157, R1-2)` and `whose review, no marker: the scope sentence under a second line that is not empty does not`. Both did (each got `0`). Two more went red with them, each reading the same review: `whose review: last-round over them` (PR 30, got `8`, round 8 being the review with a second line that is not empty) and `whose review, no marker: last-round counts it (#157, R1-2)` (PR 36, got `3`, the teammate's round 3).

The run's five failing names are those five. Both lines were put back with the Edit tool, and `git diff --stat scripts/redline-gh.sh` then printed nothing.

### shellcheck

Not run: the guard refuses `shellcheck` to the implementer (`'shellcheck' is not on the implementer's allowlist`), so CI's command, `shellcheck -S warning -f gcc scripts/*.sh tests/*.sh .claude/redline/checks.sh`, is left to CI or the person before the push (deviation 2).

### Existing checks that changed

- Task 4: the lookup cases at 1437 and 1440 are reworded and expect the issue taken (`[88,true] list `), as `shape.md` says under R1-3; the cases for no Why, no Proposed fix and each after other words are kept and still expect it opened.
- Task 5: the fake `gh`'s REST watch is the one line the plan gives, and the existing case `place and post-review: no temp file sits outside the scratch folder while the listing is read` stayed `0 0 ` in every run.
- Task 6: the layout case is renamed, its expectation unchanged.

No other existing check followed a task.

### Docs (gate step 10)

As planned: Task 2 no reader-facing change; Task 3 `docs/scripts.md` and `docs/running.md` in `9c12ff9`; Task 4 `docs/scripts.md`, `docs/running.md`, `docs/upgrading.md` and `README.md` in `8bf58de`; Task 5 no reader-facing change; Task 6 `docs/scripts.md` and `docs/upgrading.md` in `7b5a966`. The three headers `docs/scripts.md` quotes (`pr-comments`, `has-review`, `defer`) were compared with the script's after Task 6 and match line for line. The standards sentences that state what the code does moved in the code's commit: `scripts/bash-conventions.md` line 44 in `8bf58de`, its line 14 and `testing/tests.md` line 22 in `cd31565`. The version stays `0.5.3`.

### Deviations

1. **Task 5's red `got:` lines were read off a second run.** The gate keeps the last 200 lines of a check's output, and Task 5's two cases sit before them; the guard refuses running `tests/gh-test.sh` directly. So for one gate run (run 5) the harness's `bad()` also printed its two lines to stderr, which the gate keeps apart, and was put back before Task 5's commit (`git diff tests/gh-test.sh` then held no `bad()` line). The script was the same as in run 4.
2. **shellcheck was not run**, as above.
3. **Two comment blocks in `tests/gh-test.sh` were reflowed** to the file's column width after the plan's words went in (the lookup block's comment, Task 4, and the PR 33 comment, Task 6); their words are as given.
4. **The search for `three items` still finds two case names** in `tests/gh-test.sh`: `the lookup takes the issue the script filed, by its marker: the draft here holds one of the three items` and `an issue that holds the three items and ends with the draft's last line is the filed one`. Each names the `THREE` fixture's items (Where, Why, Proposed fix), not the rule, and still holds as stated, so neither was changed; the plan names no change to them.
5. **The two pending reviews in `tests/gh-fixtures/pr-view-33.json`** are written in the file's own indented layout, with the plan's keys and values.
