# Changelog

One heading per tagged version, newest first, and one line per merged pull request under it, written by the person at tag time from the merged PR titles since the previous tag (see "Releases" in `CONTRIBUTING.md`). Three groups: Features; Fixes; Setup and templates, the changes a rerun of `/redline:setup` carries into a repository (a plugin update alone does not).

## 0.6.2 (2026-12-16)

### Fixes

- #167 A posted text keeps its blocks: a drafted issue's found no longer draws the Where, Why and Proposed fix items into its own list; a one-line text that opens with a fence run is posted as its words, not as an empty code block; a review's summary keeps its lines, behind a quote; a text of several lines after Redline's words, and whatever follows a text that begins a paragraph, starts a paragraph of its own; a link reference or footnote definition in a free text no longer hides its line or links words elsewhere in the comment; and a reply whose first line lost its trailing space is still read as Redline's (#145, #151, #152). `main` carried 0.6.1 after this, and 0.6.1 was never tagged
- #168 The GitHub agent's own reads are the script's: whether a reply or a Finish comment is already posted, which inline comment is which finding, what a round's spec folder holds and which record files no commit holds are each a read subcommand of `redline-gh.sh`, and an answer that does not name what was asked stops the run under the read's own name; the reviewer and the shaper read the pull request's title and description themselves; the reads a run makes of its own posts take the marker alone; `/redline:redline-revise` maps a round's comments by GitHub's review id, and stops at launch for a round posted before 0.5.3; and the guard reads a long command without a pipe, which shellcheck 0.12.0 reports (#147, #169). `docs/upgrading.md`, "The GitHub agent's own reads (0.6.2, #147)", says what an older release still reads by the agent

## 0.6.0 (2026-12-07)

### Fixes

- #163 The gate reads every file name as it is and a renamed file under its old path and its new one, so a file whose name git quotes is no longer reported as unexpected and a file moved onto an allowed path no longer leaves its old path unchecked; an ask rule's reason holding a carriage return is refused as one holding a newline is, in the launch check, the guard and setup; and in a Redline checkout the guard refuses its own script and hook registration to every role, whichever copy of Redline the session loaded (#140, #164, #150, #66)

### Setup and templates

- The checks template is at v4 (#163). A rerun of `/redline:setup` writes one check for each command a gate step lists, each with its own name, and says so in one line when a command that holds `&&` stays one check; it keeps the `checker` mode `redline.json` holds and changes it only with `--checker`; and it writes a single prose step as singular (#142, #153, #154). `docs/upgrading.md`, "The checks template, v4 (0.6.0)", says what each repository's rerun changes

## 0.5.4 (2026-12-03)

### Fixes

- #144 Every free text Redline posts is made inert under one rule, with code kept as written: a description, a proposed fix, a reply's free text and a drafted issue's fields no longer link an account, open a tag or leave a fence open over the workflow's own lines; a one-line field keeps to its line; a value posted as code is wrapped in a run of backticks long enough to hold it; and every reader takes Redline's line from the place Redline writes it, so a line break in posted text cannot forge a round, a finding or a marker (#88, #101)
- #155 Redline's own reviews, replies, comments and issues are told by a hidden marker only its script writes, read at one position, so a teammate's text that opens with Redline's words is no longer read as Redline's; a post made before the marker is told by the workflow's whole lines (#146). Merged before its review and reverted by #156
- #156 Reverts #155. `main` carried 0.5.3 between the two, and 0.5.3 was never tagged
- #157 Lands #155's change again, reviewed, as 0.5.4: the summary for a bot's review is marked, an older review of a round after one that changed no code and an older issue for a finding with no file are read as Redline's, `pr-comments` leaves a review not yet submitted out, and six subcommands keep their temp files in a scratch folder (#146)

## 0.5.1 (2026-11-28)

### Features

- #127 Every option of a judgment call states what it ends in and the call names the one it recommends, so a pick decides the finding and nothing is asked of the resolve agent; every fix states its cause as one place, a sweep or an instance, and a fix linked to a finding already fixed may not say instance; a finding left to the person under a repository rule can be deferred by a pick or a typed `<id>: defer.`, and Redline files the draft; the shaper's and the reviewer's results refuse a key they do not name (#105, #75, #126)

### Fixes

- #137 A run records the version and the workflow file it started under: a relaunch or a resume under another version, from another copy at the same version, or of a run started before 0.5.1 is refused before any agent runs, with a line that names both versions and leads to a fresh run; a checkout loaded in place whose workflow changed relaunches from the launch's pinned copy on any repository; and a fresh launch warns when the installs a repository sees are at different versions, with the update command for each older one (#135)

### Setup and templates

- The unattended section of `shape-spec.md` is at template v7 (#127; v6 was never released). A rerun of `/redline:setup` merges the new section; a point a repository added right after point 10 conflicts with the sentence beside it, and `docs/upgrading.md` says how to resolve that hunk

## 0.4.5 (2026-11-23)

### Fixes

- #114 A finding the person or autopilot decided is read from its task as last planned, by every reader and after each reshape; a decision is held to its task after each reshape; and a path an agent returns is read once, the way the guard reads a write target (#106)
- #120 What a resumed step is told is chosen by a field its stop sets, never by an error's wording: a stop that is Redline's own check of what an agent returned says nothing needs fixing by hand, in the skill's report and in the rerun's prompt, and a resumed reshape is never told to rewrite its spec folder (#117, #116)

## 0.4.3 (2026-11-20)

### Fixes

- #112 A finding on a text file whose patch GitHub's files listing omits (over about 100 KiB) is placed inline with a thread: the hunks come from GitHub's whole-PR diff or, on a PR over 300 files, from the clone. A finding that still cannot be anchored sits in the review body under one line that says why, and a review GitHub refuses because a file's diff is too large is posted again with that file's findings in the body (#96)

## 0.4.2 (2026-11-18)

### Fixes

- #108 What an answer to a judgment call ends in (fix, defer or accept) is stated by the resolve agent and checked against the tasks and drafts it returned, never inferred from a deferred entry: a stray entry beside a fix opens no issue, a fix is always demanded by the check, and a statement the plan cannot support stops the round at resolve before anything is built or posted (#99)

## 0.4.1 (2026-11-18)

### Fixes

- #103 What a deferred item ships is read from the round's record, never from the words of its mitigation: no commit is demanded of a deferral, so a wording of "nothing ships" can no longer stop a round, and a commit of the finding's own decides what the reply says and whether the next round is bought (#100)

## 0.4.0 (2026-11-17)

### Features

- #94 The verifier states what is true and the shaper decides: every verified item is fixed, declined with a reason, or put to the person, each with its owner; the handoff is grouped by outcome, and the gate's printed result is sized for the workflow (#93, #68)
- #97 Defer means tracked: a verified item worth doing outside the pull request ends in a drafted issue that Redline files, shown to the person first on every dial but `autopilot`, with two launch settings for when drafts are raised and where they go; a deferral that ships nothing and a low-severity bug in the previous round's fixes no longer buy a round (#95)

### Fixes

- #91 A relaunch on the plugin's own repository runs the script the run launched with, and a run is never finished from a re-run round (#81)

### Setup and templates

- The unattended section of `shape-spec.md` is at template v5: the shaper decides every verified item (#94) and `defer` means worth doing elsewhere, always with a drafted issue (#97). A rerun of `/redline:setup` merges the new section
- The checks template is at v3: a passing check prints no output and the result is sized for the workflow (#94). A rerun regenerates `.claude/redline/checks.sh`
- `redline.json.example` gains `deferTo` (`github`, `spec` or `print`), where a deferred item's draft goes. A rerun keeps an existing `redline.json` as it is and lists the key under differs; the key absent means GitHub issues, so add it by hand only to pick another
- The `/redline` and `/redline-revise` alias hints name the two defer settings; a rerun offers the changed aliases

## 0.2.3 (2026-11-12)

### Features

- #86 The verifier judges the part of a candidate that an open issue does not cover as its own candidate, a refutation answers the candidate's own claim, and a guard the pull request removed is never disproportionate; every review and the handoff list the candidates set aside, each with the finder's summary and the verifier's reason (#85)

### Fixes

- #89 Text from the finder and the verifier is posted so that it cannot mention an account or break the review body: `&` and `<` are escaped and `&#8288;` follows each `@` outside code spans, and the set-aside block gains its own heading (#87)

## 0.2.1 (2026-11-09)

### Features

- #80 Two-reviewer rounds: the code-review skill as the finder on every round, Redline's reviewer as the verifier; done when a round confirms nothing new (#79)

### Fixes

- #83 A session that loads the plugin with `--plugin-dir` warns at launch that auto mode refuses the roles' file writes (#76)

### Setup and templates

- `redline.json.example` gains `models.coverage`, the coverage pass's model and effort. A rerun of `/redline:setup` keeps an existing `redline.json` as it is and lists the template's `models` under differs without writing them; the key absent means the pass is on at the first-round reviewer's model and effort, so add it by hand only to pick another
- The `/redline` alias's argument hint names `coverage off`; a rerun of `/redline:setup` offers the changed alias

## 0.1.0 (2026-11-03)

The first release: Redline as a single-plugin marketplace.

### Features

- Extracted from Chalkboard as a plugin, with the interrupt dial, finding scope and decision owners, saved launch settings and their docs (the commits before #5, 2026-10-20)
- #5 Set up this repository for Redline: Agent OS, the per-repo contract, and the guard's self-hosted case
- #34 Handle PRs over 100 files and number a fresh run after posted rounds (#33, #10)
- #37 Stop the run on a checker result the implementer cannot change (#9)
- #38 Revise from a human review: ingest a teammate's review comments as findings and fix them (#36)
- #41 Run a long gate in the background for the checker and the implementer (#40)
- #45 Resolve the threads Redline opened once their findings are settled, never a human's (#39)
- #46 Carry forward an earlier round's finding that has no disposition (#35)
- #47 CI: run the gate on every PR push, on Ubuntu and macOS, with stamp, version and clean-tree checks (#17)
- #51 Gate step 10, Docs: every spec names the README changes it needs (#13)
- #59 Resume a run that ended in error from the failed step (#10)
- #61 Check the shaper's spec folder and relaunch only from a typed `relaunch` (#57, #60)
- #65 Release process: semver in plugin.json, `redline--v` tags, update instructions, CHANGELOG (#16)

### Fixes

- #8 Port the shared output budget into this repo's checks.sh (#7 R1-13, R1-14, R2-1)
- #43 Normalize every GitHub agent's error field with errorText (#42)
- #48 ci: make the shellcheck job required, no longer advisory
- #56 Override a checker's structural misread when the JSON it returned is well-formed (#55)

### Setup and templates (rerun `/redline:setup` to carry them)

- #7 Add the gate stamp so a launch refuses a drifted checks.sh (#6, first half)
- #12 Add /redline:setup: generate checks.sh from checks.json and dogfood it here (#6)
- #52 Per-repository ask rules: things a person is always brought in for, declared in the repository (#49); unattended template v3
- #54 Harden the guard: refuse wildcard write targets, vet read-only git, drop the imitable allow-list rules (#53, #50); checks template v2, ten allow entries retired
- #62 Print the checks.sh header as a person types it and bootstrap hand-written gates in read-checks (#18)
- #63 Add /redline and /redline-revise short alias commands (#44)
- #64 Version the unattended section, warn at launch, and merge template body changes on a rerun (#15)
