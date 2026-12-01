# References for PR #144 Review Round 4

Shaped by Redline in unattended mode. Line numbers are at `a6c4214`.

## Similar Implementations

### The notes registry in `workflows/redline-loop.js`

- **Location:**
  - `said`, `field`, `plainSentence` (1980-1985) and `postedSentence` (1999-2023);
  - `composedNotes`, `ownNotes` and `notesParts` (2025-2035); `decisionParts` and `decisionSentence` (2037-2048);
  - `withOwner` (2055-2059) and `leftDecision` (2077-2088);
  - `autopilotDecision` (2066-2075): its notes are not registered, and stay free text;
  - `replyBody` (2222-2262): the decided cases at 2241 and 2243, the left case at 2252;
  - `outcomesFor` (3864-3918): the left outcome at 3894, the decided one at 3899; `droppedOutcome` (3922-3924);
  - `outcomeParts` (3938-3964): the decided lines at 3950 and 3952, the Left to line at 3956; `outcomeShown` and `recordOutcome` (3968-3977);
  - `settleHeld` (from 4710): the two copies of a held outcome at 4724 and 4725, and the late replies built from them at 4738;
  - the autopilot's decisions (4957-4963) and `resolveWith`'s copy through `withOwner` (5066-5070);
  - the prompts that serialise the decisions: `planPrompt` (2892) and the reshape prompt (2970).
- **Relevance:** R4-2. Every reader of a decision's or an outcome's notes calls `notesParts`, which found the parts by the text; the three copies are where a composed object's identity changes.
- **Key patterns:** `reposted` (3746-3751) and `outcomeShown` (3968-3972) already keep what a post needs beside the thing it belongs to, keyed by finding id and never on the finding or in the record: the pattern the fix follows, keyed by the object.

### The readers in `scripts/redline-gh.sh`

- **Location:**
  - `FIRST_LINES` and `TITLE_LINES` (221-222);
  - `has-review` (612-623) and `last-round` (625-630);
  - `prior-findings`: `finding_lines` (664-666), `classify` (674-684), the reply's cut (703), the title's tail (689);
  - `human-review`: `answers` (741-743);
  - `last-human-review` (783-791);
  - `defer`'s lookup (947-954) and the draft's last line it reads (922).
- **The base:** `origin/main` `scripts/redline-gh.sh`: `has-review` and `last-round` (570-586), `finding_lines` (603-604), the title's tail (627), the reply's cut (636), `answers` (672), `last-human-review` (713-719), `defer`'s lookup (875-881).
- **Relevance:** R4-1. Each was run, base and head, on a post an older release could have made (`shape.md`, R4-1's table).

### `readBack` in `workflows/redline-loop.js`

- **Location:** `readBack` and its docblock (1679-1702); the base's `readBack` (`origin/main` 1603-1605).
- **Relevance:** R4-1's row for a title posted raw before 0.2.3, read off the code.

### `issueDraft` and `passOf`

- **Location:** `issueDraft` (1946-1959), whose last line names the pull request, the pass and the finding; `passOf` (555-577), whose name for a round is `round <N>` on a launch and on a revise pass alike, and whose `deferredFile` is the round's record of what was filed.
- **Relevance:** R4-1's `defer` row: when the lookup can meet an issue an older release opened.

### The tests the tasks extend

- **Location:** `tests/loop-test.mjs`:
  - `go` (480-483), which builds each scenario's script with `new Function`, so the module's maps are fresh per scenario;
  - `f` (392), `goAhead` (404), `replyFor` (595);
  - the posted-text block's replies and handoff (2837-2894): `rules`, `ruleP` and `cfg` (2873-2875), the R1-8 pins (2879-2883), the autopilot pins (2884-2894);
  - the statements block (5130-5169), with the checks on `docs/upgrading.md` at 5141 and 5150;
  - the left-finding block (5413-5849): its definitions (5423-5441), the dropped draft (5538-5543), the drafts held to the end (5556-5563), and the autopilot (5572-5575);
  - `rules: the autopilot reply` (1569).
- **Relevance:** each task adds its cases after these, in their form.

### The pull request's own spec

- **Location:** `agent-os/specs/2026-11-30-0735-88-multi-line-posted-text-newline-rule/shape.md`:
  - the Build defaults of Task 4 (115-117): a restatement is free text, and a sentence the workflow composes is posted from its parts, "kept beside the decision and never on it";
  - Table B (255-275), the readers by position.
- **Relevance:** Unattended answers 6 and 7 (R4-2), and R4-1's list of readers.

### Rounds 1 to 3 of this pull request

- **Location:** `agent-os/specs/2026-11-30-1327-144-review-round-1/` to `-round-3/`: `shape.md` and `plan.md`.
- **Relevance:**
  - R1-8 (round 1), R4-2's earlier instance, and R1-2, the reply change R4-1's list now names;
  - R2-2 (round 2), the measurement behind the list's first item;
  - the form this plan follows: a docs fix with a statements check that is red first, and a pin that already holds seen red under a mutation made in place.

### Docs the tasks touch or cite

- **Location:**
  - `docs/upgrading.md`, "Two Redline versions on one pull request (0.5.2, #88)" (71-81);
  - `docs/running.md`, "How the review is posted": "What the workflow writes itself is posted as written" (281) and "What each reader takes (#88)" (283-292);
  - `README.md`, Known limits: the restatement line (129), "Text posted before 0.5.2" (132) and the issue lookup (136).

### The reproductions

- **The reviewer's:** `/tmp/redlinerepro/reviewer-r4-ReproTest.php` is another repository's test (its PR 846), written before this round. The reviewer wrote none for this round.
- **The shaper's:** under `/tmp/redlinerepro/`, R4-1's measurement, each run with `jq` (and `grep` for the first-line readers):
  - `shaper-r4-144-reviews.json`: a round 1 review body whose summary holds a line break and then `Redline round 2 ...`, and a teammate's review;
  - `shaper-r4-144-comments.json`: a teammate's comment, a Redline reply whose free text holds a line `Redline human review 3 ...`, and a human review pass's reply that quotes an answers marker before its own;
  - `shaper-r4-144-answers-base.jq` and `-head.jq`: `answers`, as `origin/main` and the head define it;
  - `shaper-r4-144-issues.json` with `shaper-r4-144-lookup-base.jq` and `-head.jq`: an issue whose body ends with the draft's last line and then a line added by hand, and both lookups;
  - `shaper-r4-144-lines.json`, `shaper-r4-144-lines-052.json` with `shaper-r4-144-lines-base.jq` and `-head.jq`: finding lines whose path holds a backtick, as 0.5.1 and as 0.5.2 post them, and both patterns.
