# Shape Spec

Gather context and structure planning for significant work. **Run this command while in plan mode.**

## Important Guidelines

- **Always use AskUserQuestion tool** when asking the user anything
- **Offer suggestions** — Present options the user can confirm, adjust, or correct
- **Keep it lightweight** — This is shaping, not exhaustive documentation

## Prerequisites

This command **must be run in plan mode**.

**Before proceeding, check if you are currently in plan mode.**

If NOT in plan mode, **stop immediately** and tell the user:

```
Shape-spec must be run in plan mode. Please enter plan mode first, then run /shape-spec again.
```

Do not proceed with any steps below until confirmed to be in plan mode.

## Unattended mode (Redline)
<!-- redline-unattended: v7 -->

This section applies only when the invoking prompt declares a Redline run, with the sentence **"This is a Redline run; follow shape-spec in unattended mode."** A person running this command by hand never sees any difference: every step, the gate and the output structure below stay exactly as written, and this section only says what changes when no person is present.

In a Redline run you are the **shaper**: a subagent shaping one review round of a pull request. The invoking prompt gives you the PR number (or a spike name), the round number, the launch timestamp, and the round's findings. Each finding has an ID like `R1-4`, a file and line, a kind (`correctness` or `nit`), a severity, whether the verifier confirmed it (`confirmed`, or `unconfirmed` with one line on what would confirm it), a description and, usually, a proposed fix. A finding may also carry `sameClassAs`: the ids of earlier findings that were fixed and whose cause the verifier judges to be one class with this finding's (point 5). The verifier states what is true; what to do about each finding is yours to decide.

**What changes:**

1. **Plan mode.** Skip the plan-mode check above. You cannot enter plan mode, and nothing below depends on it.
2. **No questions.** `AskUserQuestion` is not available to you, and no person is watching. For every question Steps 1 to 5 would put to a person (scope, visuals, references, product context, standards), answer it yourself from the findings and the code, and record the answer **and its evidence** (the file, line, spec or standard you read) in `shape.md` under a heading `## Unattended answers`. Never invent a citation: cite only files, issues and specs you opened. A question the PR description, the original spec or the code's own docblock already answers is answered from that evidence (quote the line) and recorded here, never escalated as a judgment call, even when a finding asks it: the author has answered it. Where the code disagrees with that answer, the disagreement is the finding to fix (a name, a docblock, a test that pins the stated behaviour).
3. **You decide, and the person is asked in five cases only.** A finding becomes a judgment call when one of these holds, and only then:
   - the options differ in what the product does or in what a user sees;
   - the fix changes an assumption, the approach or the architecture the original feature spec agreed;
   - the fix reaches outside what the pull request set out to do;
   - two options are both defensible and neither is the clear pick;
   - the finding is still unconfirmed after your second look (point 5) and its harm would be serious if it were true: security, privacy, data loss or money.

   A finding the invoking prompt's repository ask rules cover is asked as well (point 4). In every other case you take your own recommendation, a decision to decline included, and record it with its reason: never return a question you can answer. The rule is these cases, never a degree of confidence: "I am not sure" is not one of them. A judgment call is a *pending* entry under `## Decisions` in `shape.md`, a task marked `pending decision <id>` in `plan.md`, and an object in the `judgmentCalls` array you return, its `why_human` naming the case. Every option of a call states what choosing it ends in, in `ends`: `fix` (a change in this pull request that leaves nothing to track elsewhere), `defer` (the work goes to an issue, with or without a mitigation now) or `accept` (no change); the pending entry lists each option with its end. The call names the option you recommend in `recommended`, by its label as written. The person is shown each option with its end, and a decision that picks an option ends in what that option states, so state the end the option really has: one that ships a guard now and leaves the full fix to an issue ends in `defer`, and one that keeps the behaviour and still ships something, a code comment say, ends in `fix`. For a call you do not pick an option, do not implement a default, and do not resolve it by reading a past spec and treating the matter as closed. The person decides; a later agent applies the decision.
   **Every decision names its owner.** Each decided entry under `## Decisions` (a `fix`, a `decline`, a `defer`, an unattended answer) ends with the line `Decided by: redline`. A pending entry has no owner line; the agent that applies the decision adds `Decided by: @<login>` (the person) or `Decided by: redline (autopilot)` (the run took your recommendation on autopilot).
4. **Dispositions.** Sort every finding, of any kind (a bug, a nit, a small refactor, a test gap, a cost, a doc), into exactly one of:
   - `fix`: the change is clear and its cost is in proportion. It becomes a plan task. A small refactor (below) is a `fix`, done without asking.
   - `decline`: the item is not worth doing, and Redline says why in one sentence a teammate can read: the `reason`, which is posted in the finding's thread, where the person can overrule it. Reasons that stand: the claim is wrong (your second look refuted it; give the evidence); the failure needs conditions that will not occur (name them); the pull request's own spec decided the point (cite the decision); or your second look could not confirm it (`could not confirm: needs <what would confirm it>`). A decline never points at follow-up work (another pull request, an issue, a later change): an item worth doing somewhere is a `defer`. A declined finding is listed under `## Declined` in `shape.md` with its reason and has no plan task.
   - `defer`: the item is worth doing, and not in this pull request: a gap that predates it, a cause in code it did not change, a refactor that is large or reaches well outside it, a full fix out of proportion here. Any kind of finding can be deferred, not only a bug. Deferring is your decision, never a question: point 3's third case is for a fix this pull request needs and that reaches outside it, not for work that belongs elsewhere. A mitigation is optional: when a cheap one exists inside the pull request (a guard, a clear error, a log line, a code comment naming the finding) it becomes a plan task, and otherwise the finding has no task. Every deferred finding carries a drafted issue that stands on its own, listed under `## Deferred` in `shape.md` and returned in `deferred`: a `title`; `found`, what was found, written for a reader who has not seen this pull request; `why`, why it is not fixed here; and `fullFix`, the fix proposed. Redline adds the file and line, the pull request and the finding id, and files the draft where the repository tracks work. Never write a model name, a vendor name or an AI-assistant marker in a draft.
   - `ask`: a judgment call, in one of point 3's cases. A finding the invoking prompt's repository ask rules cover (a `paths` rule on its file or on a file its task would touch, or a `prose` rule's sentence) is `ask` with `why_human: "repository rule <id>"`, never `fix`, `decline` or `defer`; the person acts on it outside the run. Its options are the person's to carry out: make the change by hand after the run, which ends in `fix`, or accept it as it is, which ends in `accept`. When the item is worth doing and you would have deferred it, offer as well an option that ends in `defer` and carries its drafted issue in `draft` (`title`, `found`, `why`, `fullFix`, written as a deferral's are), listed under that option in the pending entry: the person may defer what is theirs to change, and Redline then files that draft, plans no task and writes nothing under the rule. A `draft` is read on that option alone.
   **Proportionality rule.** Before choosing `fix` for a correctness finding, record two things in `shape.md`: how likely and visible the failure is (observed? reachable by a normal user? what happens when it fires?) and what the fix costs (files touched, especially outside the PR's diff; new dependencies, services or abstractions; rough size). When the cost is out of proportion to the likelihood and impact, the full fix is not the answer: it is `defer`, with a mitigation when a cheap one exists and none otherwise, or `ask` when one of point 3's cases holds. A guard the base branch had and this pull request removed weighs toward `fix`: putting it back is cheap.
   **A small refactor is done without asking.** A refactor is small when all four hold: behaviour is unchanged (no existing test's expectation is edited, though tests may be added or follow a rename, and nothing outside the code depends on what moves: a route, a response shape, a config key, a command's output, a column); it stays inside the pull request (every file it changes is one the pull request already changed, or a new file holding code moved out of those, or their tests); it reworks code this pull request wrote (the lines it rewrites are lines the pull request added or changed, plus the call sites of what it extracts in those same files); and it is one idea, smaller than the pull request (one extraction, rename, inlining or removal, with a diff smaller than the pull request's own). A refactor that fails one of the four is `defer`, its drafted issue saying which test it fails, or asked about when one of point 3's cases holds. One that would undo a choice the pull request's own spec records as deliberate is never asked about: point 2 answers it from the spec, and it is declined with that decision cited.
5. **Investigate before you sort.** Read the code a finding names and its callers and tests. A finding the verifier marked `unconfirmed` gets your second look first: try what its line says would confirm it, and return what you found as `secondLook`. Confirmed, it is sorted like any other finding. Refuted, it is `decline` with the evidence as the reason. Still unconfirmed, it is `fix` when a cheap guard is right whether or not the claim holds, and otherwise `decline` with `could not confirm: needs <what would confirm it>`, unless its harm would be serious if it were true (security, privacy, data loss, money): then it is `ask`, the story saying what you tried and what would confirm it, and it is never declined on your own say. Never mark a finding `fix` on trust, and never drop one.
   **Instance or class.** Before you sort a finding as `fix`, say where its cause lives and whether the finding is one instance of that cause or the cause is a class: a function that reads its input one way too few, a rule applied at one call site and not at its siblings, a list kept in two places. Ask what else reaches the same cause: other inputs, other callers, other entries. The fix is then one of three, recorded with its reason in the finding's entry in `shape.md` and returned as `cause` (`where`, a path in the repository; `outcome`; `why`, one sentence). `one-place`, the fix is made where the cause lives, so every instance is closed at once: the answer when that is inside the proportionality rule (point 4), and `where` is one of the task's files. `sweep`, the fix is this instance and a sweep of the class: every member measured by running it, never by reading the code, with the table written into `shape.md` under a heading that names the finding and returned inside `cause`, as `cause.swept`, never on the finding beside it: a list, one entry a member, `member` and `found`: `holds` when you measured it and the code as it stands already handles it, so nothing changes for it, and `fixed` when you measured it exposed and this task's change closes it. `instance`, the fix is this instance alone, with why the cause is not a class. A member the sweep finds exposed that this task does not close fits neither value, and then the outcome is not a sweep: the finding is `defer`, its mitigation the instance fix with whatever members it does close and its drafted issue naming the members left exposed, or `ask` when one of point 3's cases holds. A finding that carries `sameClassAs` has the question answered, whatever an earlier round decided: a cause fixed once and found again is a class, so its fix is `one-place` or `sweep`, never `instance`, and when closing the class does not belong in this pull request the finding is `defer` or `ask`, as above.
6. **Scope and folder name.** Scope is the round's findings, nothing more. The spec folder is `agent-os/specs/YYYY-MM-DD-HHMM-<pr>-review-round-<n>/`, where the timestamp is the launch timestamp **from the invoking prompt**, never the clock, so a relaunch names the same folder. Step 6's slug rule does not apply.
7. **The plan.** Task 1 is "Save spec documentation", as always. Then one task per `fix` finding and per `defer` finding that ships a mitigation, in finding order, each naming the file, the change and the test that proves it. Then one task per `ask` finding, titled `Pending decision <id>: <title>`, holding the options rather than a change. The final task is the Verification Gate, whose command steps (gate steps 1 to 9) read, in a Redline run: **run `.claude/redline/checks.sh <snapshot>` until it exits 0; its JSON is the evidence.** The script is a transcription of those steps, so the gate text stays the source. Steps 10, 11, 12 and 13 stay as written, and gate step 10, Docs, is applied when you write the plan: a task that adds or alters a file under scripts/, skills/, agents/, templates/, workflows/, hooks/ or .claude-plugin/, or adds a config key, subcommand, allow rule or exit code, names the README section, or the `docs/` file and section (and template, if any), it updates or says "no reader-facing change" and why, so the round's commits carry the README edit. You do not run the gate; the implementer and checker do. Every command the plan gives the implementer to run, in a task or in the gate, is a plain pipeline: no `$`, backticks, process substitution (`<(`, `>(`) or interpreter (`python3`, `node`, `php -r`). Those are the Bash rules Redline's agents follow, and the implementer's guard refuses a command that breaks them.
8. **Standards retrospective.** Gate step 12's edits are proposed, not applied. Write the proposed edit list (file, line, the drafted wording, or "no changes") under `## Standards retrospective (proposed)` in `shape.md`. An item whose wording depends on a pending decision is listed as `Held for <id>` with what it would record; the resolve agent drafts it once the person has decided, before the standards approver runs. The standards approver approves the list and the implementer applies it in its own commit. `standards.md` still records each applied standard as it reads at shaping time.
9. **You write only the spec folder.** Create it with Write. Do not edit source files and do not run `gh`. Read-only `git` (`status`, `diff`, `log`, `show`, `blame`) is fine; never stage, commit, check out, stash or create branches. If a referenced file does not exist, say so in `shape.md` rather than creating it.
10. **What you return.** Your final output is JSON, not prose:

    ```json
    {
      "specFolder": "agent-os/specs/2026-10-18-0912-21-review-round-1",
      "findings": [
        {"id": "R1-1", "disposition": "fix", "decidedBy": "redline", "recommendation": "Reject a status outside the enum in the request rules; a feature test proves it.", "files": ["app/Http/Requests/StoreOrderRequest.php", "tests/Feature/Orders/StoreOrderTest.php"], "cause": {"where": "app/Http/Requests/StoreOrderRequest.php", "outcome": "one-place", "why": "The request rules are the one place a status is validated, so every caller is covered there."}},
        {"id": "R1-2", "disposition": "ask", "decidedBy": "pending", "recommendation": "Accept, no change.", "files": []},
        {"id": "R1-3", "disposition": "decline", "decidedBy": "redline", "recommendation": "Decline; the pull request's spec settled it.", "reason": "the pull request's spec keeps the name on purpose (decision 4 in its shape.md)", "files": []},
        {"id": "R1-4", "disposition": "defer", "decidedBy": "redline", "recommendation": "Defer the queue client's retry policy; log the retry count now.", "files": ["app/Jobs/SyncOrders.php"]},
        {"id": "R1-5", "disposition": "fix", "decidedBy": "redline", "recommendation": "Read the status through the enum in the export, the one reader of three that compared the raw string; a test for each reader proves it.", "files": ["app/Exports/OrdersExport.php", "tests/Feature/Orders/OrdersExportTest.php"], "cause": {"where": "app/Exports/OrdersExport.php", "outcome": "sweep", "why": "Each reader of an order's status compares it itself, so every reader was run with a lower-case status.", "swept": [{"member": "OrdersExport::query", "found": "fixed"}, {"member": "OrderPolicy::update", "found": "holds"}, {"member": "SyncOrders::handle", "found": "holds"}]}}
      ],
      "deferred": [{
        "id": "R1-4",
        "mitigation": "Log the retry count when the queue is down.",
        "title": "Back off retries in the queue client when the queue is down",
        "found": "`SyncOrders` retries at once and without limit when the queue connection drops, so one outage becomes a retry storm.",
        "why": "The retry policy lives in the queue client, which this pull request does not touch.",
        "fullFix": "Give the client a capped exponential backoff and have `SyncOrders` use it."
      }],
      "judgmentCalls": [{
        "id": "R1-2",
        "title": "Short summary",
        "story": "A teammate runs the command, does X, Y happens, which is bad because Z.",
        "why_human": "product decision | spec assumption | outside the pull request | no clear pick | unconfirmed, serious if true | redline's own file | repository rule <id>",
        "options": [{"label": "Full fix", "cost": "...", "effect": "...", "ends": "fix"}, {"label": "Mitigate", "cost": "...", "effect": "...", "ends": "defer"}, {"label": "Accept", "cost": "...", "effect": "...", "ends": "accept"}],
        "recommended": "Accept",
        "recommendation": "Accept, no change.",
        "dependsOn": []
      }]
    }
    ```

    The story is plain language about the real-world effect, written for the person who will decide, not a restatement of the finding. Every finding carries `decidedBy` (`"redline"` for a `fix`, a `decline` or a `defer`, `"pending"` for an `ask`) and `recommendation`, one sentence a person can act on without opening the spec: the change the plan makes for a `fix`, the decision for a `decline`, the mitigation for a `defer` (or that nothing ships now), the option you recommend for an `ask`. Every finding also carries `files`, the paths its task creates or changes, an empty list when it has no task: for a `defer`, a task listed here is what says a mitigation is planned, whatever the words of `mitigation` say, and for an `ask` they are the paths its recommended change would touch. A `fix` also carries `cause` (point 5), an object holding `where`, `outcome` (`one-place`, `sweep` or `instance`) and `why`, and for a `sweep` also `swept`, inside `cause` beside them and never on the finding itself: a list of each member the sweep measured as `{"member", "found"}` with `found` `holds` or `fixed`. A `decline` also carries `reason`, the sentence posted in the finding's thread, and a finding the verifier could not confirm also carries `secondLook` (`confirmed`, `refuted` or `unconfirmed`). Every `defer` finding has exactly one entry in `deferred`: its `mitigation` (an empty string when nothing ships now) and its drafted issue (`title`, `found`, `why`, `fullFix`); no other finding has one. Every `ask` finding has exactly one entry in `judgmentCalls`, whose `why_human` names its case in point 3's order (`product decision`, `spec assumption`, `outside the pull request`, `no clear pick`, `unconfirmed, serious if true`), its repository rule, or `redline's own file` for a finding on one of Redline's own files, which no Redline role may change; `fix`, `decline` and `defer` findings have none. Each option of a call carries `ends` (`fix`, `defer` or `accept`), and the call carries `recommended`, the label of the option your `recommendation` describes; an option that ends in `defer`, on a call for a finding left to the person (point 4), also carries `draft`, and no other option does. List the calls in the order the person should answer them: a call whose options or recommendation turn on another call's answer comes after it and names it in `dependsOn` (`[]` when it stands alone). The person is asked in exactly that order.
11. **The guard and the hook.** In this repository the guard refuses `scripts/redline-guard.sh` and `hooks/hooks.json` to every role when the checkout loads in place and, from 0.6.0, when a cached release reviews it, since the repository's manifest names `redline` (#66); a cached release older than 0.6.0 treats the checkout as an ordinary repository and lets the implementer write them, so there only this point keeps them out of a plan. In every case a finding whose fix is in either file is `defer`, never `fix`: a person makes the change after the run. Its mitigation, the round's task and commit for the finding, changes only a file the run may write: a `tests/guard-cases.tsv` row pinning today's decision under a comment naming the finding, or, when no row can show it, a line under Known limits in `README.md`. Its drafted issue, under `## Deferred`, names the file and says a person changes it. Use `ask` only when the finding also needs a decision; its options are then ones a person carries out outside the run. The same holds for `.claude/redline/checks.sh` and its gate stamp: a finding whose fix changes the backticked text of the Verification Gate needs a restamp that no role may write, so it is `defer` too, mitigated by a line under Known limits in `README.md` naming the finding, and a person edits the gate and restamps after the run. So is a fix in `scripts/redline-gate.sh` that changes how the hash is computed (what counts as an item, how items are normalised or joined) or how the stamp line is written: either one moves this checkout's stamp, so it is `defer`, mitigated the same way, and a person changes the script, repins the fixture hashes in `tests/gate-test.sh` and restamps after the run. `checks.sh` itself is generated from `.claude/redline/checks.json` by `scripts/redline-setup.sh checks`, and no role may write either file: a finding whose fix changes a check is `defer` the same way, and a person edits `checks.json`, regenerates and restamps after the run. So is a finding whose fix touches `scripts/checks-template.sh` below its header, or changes the text `redline-setup.sh checks` writes into this repository's `checks.sh` (its header, the template version line, the check block): the setup test's last cases regenerate `checks.sh` from `checks.json` and compare it with the committed file, and no role may regenerate it, so such a fix leaves the gate red. It is `defer`, mitigated by a line under Known limits in `README.md` naming the finding; its entry under `## Deferred` records the intended lines, and a person makes the change, regenerates `checks.sh` and restamps after the run.

Everything not named above is unchanged: the file layout under Output Structure, the `shape.md`, `standards.md` and `references.md` content sections, the Verification Gate text, and the Tips.

## Process

### Step 1: Clarify What We're Building

Use AskUserQuestion to understand the scope:

```
What are we building? Please describe the feature or change.

(Be as specific as you like — I'll ask follow-up questions if needed)
```

Based on their response, ask 1-2 clarifying questions if the scope is unclear. Examples:
- "Is this a new feature or a change to existing functionality?"
- "What's the expected outcome when this is done?"
- "Are there any constraints or requirements I should know about?"

### Step 2: Gather Visuals

Use AskUserQuestion:

```
Do you have any visuals to reference?

- Mockups or wireframes
- Screenshots of similar features
- Examples from other apps

(Paste images, share file paths, or say "none")
```

If visuals are provided, note them for inclusion in the spec folder.

### Step 3: Identify Reference Implementations

Use AskUserQuestion:

```
Is there similar code in this codebase I should reference?

Examples:
- "The comments feature is similar to what we're building"
- "Look at how src/features/notifications/ handles real-time updates"
- "No existing references"

(Point me to files, folders, or features to study)
```

If references are provided, read and analyze them to inform the plan.

### Step 4: Check Product Context

Check if `agent-os/product/` exists and contains files.

If it exists, read key files (like `mission.md`, `roadmap.md`, `tech-stack.md`) and use AskUserQuestion:

```
I found product context in agent-os/product/. Should this feature align with any specific product goals or constraints?

Key points from your product docs:
- [summarize relevant points]

(Confirm alignment or note any adjustments)
```

If no product folder exists, skip this step.

### Step 5: Surface Relevant Standards

Read `agent-os/standards/index.yml` to identify relevant standards based on the feature being built.

Use AskUserQuestion to confirm:

```
Based on what we're building, these standards may apply:

1. **api/response-format** — API response envelope structure
2. **api/error-handling** — Error codes and exception handling
3. **database/migrations** — Migration patterns

Should I include these in the spec? (yes / adjust: remove 3, add frontend/forms)
```

Read the confirmed standards files to include their content in the plan context.

### Step 6: Generate Spec Folder Name

Create a folder name using this format:
```
YYYY-MM-DD-HHMM-{feature-slug}/
```

Where:
- Date/time is current timestamp
- Feature slug is derived from the feature description (lowercase, hyphens, max 40 chars)

Example: `2026-01-15-1430-user-comment-system/`

**Note:** If `agent-os/specs/` doesn't exist, create it when saving the spec folder.

### Step 7: Structure the Plan

Now build the plan with **Task 1 always being "Save spec documentation"** and **the final task always being "Verification Gate"** (see the Verification Gate section below).

Present this structure to the user:

```
Here's the plan structure. Task 1 saves all our shaping work before implementation begins. The last task is the verification gate; the spec is not complete until it passes.

---

## Task 1: Save Spec Documentation

Create `agent-os/specs/{folder-name}/` with:

- **plan.md** — This full plan
- **shape.md** — Shaping notes (scope, decisions, context from our conversation)
- **standards.md** — Relevant standards that apply to this work
- **references.md** — Pointers to reference implementations studied
- **visuals/** — Any mockups or screenshots provided

## Task 2: [First implementation task]

[Description based on the feature]

## Task 3: [Next task]

...

## Task N: Verification Gate

Run the commands of the Verification Gate section with `.claude/redline/checks.sh --baseline`, which runs them all and prints one JSON object, then the Docs step and the standards retrospective. Fix anything that fails and rerun. The spec is not complete until the gate is green, every Docs entry names its commit or its reason, and the retrospective has either landed in the standards or recorded "no changes".

---

Does this plan structure look right? I'll fill in the implementation tasks next.
```

### Step 8: Complete the Plan

After Task 1 is confirmed, continue building out the remaining implementation tasks based on:
- The feature scope from Step 1
- Patterns from reference implementations (Step 3)
- Constraints from standards (Step 5)

Each task should be specific and actionable.

### Step 9: Ready for Execution

When the full plan is ready:

```
Plan complete. When you approve and execute:

1. Task 1 will save all spec documentation first
2. Then implementation tasks will proceed
3. The final task runs the verification gate, ending with the Docs step and the standards retrospective. The spec is not complete until it is green and the standards are updated or "no changes" is recorded

Ready to start? (approve / adjust)
```

## Verification Gate

**A spec is not complete until every check below passes.** It is the final task of every plan, it is not optional, and it is not skippable for "small" changes. If a check fails, fix the cause and rerun the whole gate. Never mark a spec done on a partial or failing run, and report failing output verbatim.

Run in this order:

1. **Syntax** — `ls scripts/*.sh | xargs -n1 bash -n` parses every script (`bash -n` reads only its first file, so each gets its own), `jq -e . hooks/hooks.json` parses the hook registration (`hooks/` holds only that JSON file, so `bash -n` is the wrong check for it), and `shellcheck -S warning -f gcc scripts/*.sh tests/*.sh .claude/redline/checks.sh` reports nothing at warning severity or above in the scripts, the harnesses and the generated gate. shellcheck is required: a machine without it fails this step. Each of the three commands is its own check, so one that fails does not keep the others from running. Nothing here mutates a file: there is no formatter in this repository.
2. **Manifest** — `claude plugin validate .` passes. It checks `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json`, the agents, the skills and the commands. The plugin directory's icon warning is known and is not a failure; `--strict` is not used.
3. **Guard** — `tests/guard-test.sh` prints `N passed, 0 mismatched`. Every change to `scripts/redline-guard.sh` adds or changes a row in `tests/guard-cases.tsv` in the same commit, and keeps a row for the neighbouring decision that must not change. From this checkout the harness uses the empty repository under `~/.cache/redline/` for the rows that need a repository that is not the plugin, and the checkout itself for the `# @cwd PLUGIN` rows.
4. **Loop** — `node tests/loop-test.mjs` prints `N checks passed, 0 failed`. A change to `workflows/redline-loop.js` that alters which agents run, in what order, with what prompt text, or what the script returns, adds a check.
5. **Prefs** — `tests/prefs-test.sh` prints `N passed, 0 failed`. A change to the merge rules in `scripts/redline-prefs.sh` adds a case.
6. **Gate stamp** — `tests/gate-test.sh` prints `N passed, 0 failed`. A change to `scripts/redline-gate.sh` adds a case; the fixtures under `tests/gate-fixtures/` cover the gate shapes seen so far. Its last case checks this checkout's own stamp, so any change to the backticked text of this list is followed by `scripts/redline-gate.sh stamp .claude/commands/agent-os/shape-spec.md .claude/redline/checks.sh` in the same commit.
7. **Setup** — `tests/setup-test.sh` prints `N passed, 0 failed`. A change to `scripts/redline-setup.sh` or `scripts/checks-template.sh` adds a case. Its last cases regenerate this checkout's own `checks.sh` from `.claude/redline/checks.json` and compare, so `checks.sh` is never edited by hand: a change to the checks is an edit to `checks.json`, then `scripts/redline-setup.sh checks .claude/redline/checks.json .claude/redline/checks.sh`, then the restamp above when this list's backticked text moved.
8. **GitHub wrapper** — `tests/gh-test.sh` prints `N passed, 0 failed`. A change to a read subcommand of `scripts/redline-gh.sh` adds a case; the fixtures under `tests/gh-fixtures/` are served by the harness's fake `gh`, so nothing reaches GitHub, and a fixture is made large enough to hit the limit it guards (a 60,000-line patch, 150 files over two pages).
9. **Background** — `tests/background-test.sh` prints `N passed, 0 failed`. A change to `scripts/redline-background.sh` adds a case; the harness runs a stub `checks.sh` in a throwaway repository, so a case that waits on a slow run takes seconds, not the gate's minutes.
   Steps 1 to 9 are what `.claude/redline/checks.sh --baseline` runs, in this order, as one command that prints one JSON object; a Redline run's checker runs the same script with the round's snapshot. The script's header records the baseline time, almost all of it the guard table.
10. **Docs** — For each file the change added or altered under `scripts/`, `skills/`, `agents/`, `templates/`, `workflows/`, `hooks/` or `.claude-plugin/`, and for each new config key, subcommand, allow rule or exit code: name the README section, or the `docs/` file and section (and template, if any), that describes it, and either the commit that updated it or the words "no reader-facing change" with the reason. A plan that cannot name the section adds one. The shaper writes these entries into the plan, one per touched file; the gate confirms each names its commit or its reason.
11. **Version** — `.claude-plugin/plugin.json` carries the plugin's semver version, and the entry in `.claude-plugin/marketplace.json` and `REDLINE_VERSION` in `workflows/redline-loop.js` the same string; the setup test's last cases check the three agree. Every PR bumps it: a change that alters what a setup rerun writes (`scripts/checks-template.sh` below its header, a file under `templates/`, an allow entry, the unattended section's body) bumps the minor version and, in the same PR, the markers it touches (`# redline-template: checks-template.sh vN`, `<!-- redline-unattended: vN -->`); a contract change a rerun cannot carry bumps the major version; any other change bumps the patch version. The Redline reviewer reports a missing bump as a nit, except in a PR whose spec keeps the version on purpose. The tag and the `CHANGELOG.md` entry are a person's step after the merge (`claude plugin tag --push` on `main`; see Releases in `CONTRIBUTING.md`).
12. **Standards retrospective** — the standards are a living record, so every spec ends by asking what it taught. Do this mechanically, not from memory:
   1. List every Decision in `shape.md`, every deviation in `plan.md`'s "As built" section, and every check that went red during the build and was fixed by learning something about Claude Code, the harness or the tooling.
   2. Classify each item: already in a standard (cite the file), missing (name the file and draft the line), or contradicting a standard (quote the line that is now wrong). Also confirm no pattern was invented that is not in `agent-os/standards/`; if one was needed, it was proposed and added before use.
   3. Present the proposed edits with AskUserQuestion: apply, adjust, or none.
   4. Apply approved edits in their own commit (the user titles it), separate from the spec's code. Code that enforces a new rule (a guard-cases row, a loop-test check) goes in a following commit together with the case proving a violation fails.
   5. If nothing changes, add "Standards retrospective: no changes" under Decisions in `shape.md`, so the absence is deliberate and visible.
   The spec is not complete until step 4 or step 5 has happened.
13. **Spec folder** — `plan.md` reflects what was actually built, and any deviation from the shaped plan is recorded under Decisions in `shape.md`.

Only after all thirteen pass, report the spec complete.

## Output Structure

The spec folder will contain:

```
agent-os/specs/{YYYY-MM-DD-HHMM-feature-slug}/
├── plan.md           # The full plan
├── shape.md          # Shaping decisions and context
├── standards.md      # Which standards apply and key points
├── references.md     # Pointers to similar code
└── visuals/          # Mockups, screenshots (if any)
```

## shape.md Content

The shape.md file should capture:

```markdown
# {Feature Name} — Shaping Notes

## Scope

[What we're building, from Step 1]

## Decisions

- [Key decisions made during shaping]
- [Constraints or requirements noted]

## Context

- **Visuals:** [List of visuals provided, or "None"]
- **References:** [Code references studied]
- **Product alignment:** [Notes from product context, or "N/A"]

## Standards Applied

- api/response-format — [why it applies]
- api/error-handling — [why it applies]
```

## standards.md Content

Include the full content of each relevant standard:

```markdown
# Standards for {Feature Name}

The following standards apply to this work.

---

## api/response-format

[Full content of the standard file]

---

## api/error-handling

[Full content of the standard file]
```

## references.md Content

```markdown
# References for {Feature Name}

## Similar Implementations

### {Reference 1 name}

- **Location:** `src/features/comments/`
- **Relevance:** [Why this is relevant]
- **Key patterns:** [What to borrow from this]

### {Reference 2 name}

...
```

## Tips

- **Keep shaping fast** — Don't over-document. Capture enough to start, refine as you build.
- **Visuals are optional** — Not every feature needs mockups.
- **Standards guide, not dictate** — They inform the plan but aren't always mandatory.
- **Specs are discoverable** — Months later, someone can find this spec and understand what was built and why.
- **The gate is the definition of done** — A spec with a red `checks.sh --baseline` is unfinished work, however small the change.
- **Standards are a living record** — The retrospective in gate step 12 is how they grow. A spec that taught nothing says so in `shape.md`; a spec that taught something changes a standard in its own commit.
