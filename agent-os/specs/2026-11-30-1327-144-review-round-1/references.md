# References for PR #144 Review Round 1

Shaped by Redline in unattended mode. Line numbers are at `2e69cb9`.

## Similar Implementations

### The readers by position in `scripts/redline-gh.sh`

- **Location:** `scripts/redline-gh.sh`: `FIRST_LINES` and `TITLE_LINES` (218-219); `has-review` and `last-round` (608-627); `prior-findings` (628-700): `body_lines` (646-652), `finding_lines` (656-657), the proof by its own comment or marker (681-684), the reply's selection (685-689) and its text (692), `classify` (665-675).
- **Relevance:** R1-2's cut sits at 692, among readers that already take a line by its place; R1-1's call turns on the proof at 684.
- **Key patterns:** `TITLE_LINES` reads the fourth line of a body that opens `<!-- redline:` (an issue-comment reply sits behind its marker, its header and an empty line), which is how Task 2 reads a reply's text.

### `place` and `in_code`

- **Location:** `scripts/redline-gh.sh`: the header's `place` entry (110-121), `place_comments` (469-530), `in_code` and `block` (507-514).
- **Relevance:** R1-4's twin of `inCode`; the path line under each marker.
- **Key patterns:** the shared fixture `tests/gh-fixtures/code-spans.json` holds `place` and `inCode` to one rule (`tests/gh-test.sh` 985-988; `tests/loop-test.mjs` 2935-2938). Task 4's `code-line-breaks.json` is a second fixture of the same form.

### Composing posted text in `workflows/redline-loop.js`

- **Location:** the intake comment and `priorFindings` (143-152); `findingLine` (1432-1442); `reviewBody` with the Resolved and Already tracked lines (1462-1531, the two at 1516 and 1519); `personLine` (1539-1541); `postedText` (1596-1604); `inCode` and `longestRun` (1638-1658); `postedBlock` (1790-1843); `commentBody` (1884-1910); `issueDraft` (1936-1949); `said`, `field`, `asRead`, `plainSentence` (1970-1975); `postedSentence` (1989-2012); `ownNotes`, `notesParts`, `decisionParts`, `decisionSentence` (2016-2035); `leftDecision` (2066-2076); `replyEntry` (2098-2108); `replyBody` (2209-2246); the `left` outcome in `outcomes` (3881); `draftCloseParts` (3919); `outcomeParts` (3925-3952); the forced finding's recommendation (4441, 4449, 4522); `leftOpen` (5755); `leftToYou` (6008-6020); `earlierRoundsLines` (6232).
- **Relevance:** R1-3 (the intake comment), R1-4 (`inCode`), R1-7 (`postedSentence`), R1-8 (the left notes), R1-1's option 1 (`reviewBody`), R1-6 (`issueDraft`) and R1-5 (`postedBlock`'s layout).
- **Key patterns:** `leftDecision` and `droppedOutcome` (3910) build a sentence of the workflow's with `ownNotes`, so `notesParts` finds its parts when it is posted: Task 6 does the same for the left outcome's two fallbacks. `postedSentence`'s other two branches post the trimmed `text`: Task 5 does the same in the third.

### The tests the tasks extend

- **Location:** `tests/gh-test.sh`: the fixture copy line (154), the fake `gh`'s routes (421-470), the readers-by-position block (958-988). `tests/gh-fixtures/reviews-23.json`, `comments-23.json`, `issue-comments-23.json` (the #88 forms, review 72 quoting a marker in a fence), `code-spans.json`. `tests/loop-test.mjs`: the mock's shaper knobs (`recommendation`, `callOf`, `whyHuman`, 250-300) and post knob `moved` (87-95); the posted reply and handoff block (2836-2857); the round trip per mode (2607-2642, mode 16 at 2626); the posted value block (2925-2944); the rules' left findings (1516-1569, 5132-5290).
- **Relevance:** each task adds its cases beside these, in their form.

### The pull request's own spec

- **Location:** `agent-os/specs/2026-11-30-0735-88-multi-line-posted-text-newline-rule/shape.md`: decisions 12 to 18 and 22 to 24, the Build defaults of Task 4, Tables A, B and E, and Evidence, "This repository's run records".
- **Relevance:** the answers this round's sorting rests on (`shape.md`, Unattended answers).

### Docs the tasks touch

- **Location:** `docs/running.md`, "How the review is posted" (231-294): the one-line rule's middle dot (258), "A text of one line is posted as a one-line field is" (267), "What the workflow writes itself is posted as written" (281), "What each reader takes (#88)" (283-289). `docs/scripts.md`, `redline-gh.sh`'s quoted header (`place` at 120-131). `README.md`, Known limits (131, 134).

### The reviewer's reproductions

- **Location:** `/tmp/redlinerepro/reviewer-r1-prior.jq` (the script's `prior-findings` jq, identical to `scripts/redline-gh.sh` 641-699 but for comments, checked with `diff`), `reviewer-r1-c1-*` (R1-1), `reviewer-r1-c2-*` (R1-2), `reviewer-r1-c3-*` (R1-4), `reviewer-r1-empty.json`, and `reviewer-r1-c4.mjs` with `reviewer-r1-lib.mjs` (R1-7, not run: `node` is refused to the reviewer and the shaper).
- **Relevance:** the shaper re-ran the three jq reproductions and ran each fix's form through the same jq (`shape.md`, Decisions).
