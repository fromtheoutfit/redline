Redline handoff

Redline ran 5 review rounds. The last was a final nit pass over the fix diff only, which found no correctness bugs in the nit fixes. The coverage pass reviewed the whole PR at the head of every round but the final nit pass; see [Known limits](https://github.com/fromtheoutfit/redline/blob/main/README.md#known-limits) in Redline's README.

Resolved 17 threads; 0 left open.

@marcamos, over to you for the human review.

### Rounds

- Round 1 (pr): 8 items: 5 fixed, 1 declined, 1 deferred, 1 put to @michaelfromtheoutfit; 9 commits; spec `agent-os/specs/2026-11-30-1327-144-review-round-1`
- Round 2 (fix-diff): 4 items: 3 fixed, 1 declined; 6 commits; spec `agent-os/specs/2026-11-30-1327-144-review-round-2`
- Round 3 (fix-diff): 5 items: 4 fixed, 1 deferred; 8 commits; spec `agent-os/specs/2026-11-30-1327-144-review-round-3`
- Round 4 (fix-diff): 2 items: 2 fixed; 5 commits; spec `agent-os/specs/2026-11-30-1327-144-review-round-4`
- Round 5 (final-nit-pass): no new items; 0 commits; spec `agent-os/specs/2026-11-30-1327-144-review-round-5`

### Put to @michaelfromtheoutfit (1)

- **R1-1** prior-findings still reads a forged finding line from an Already tracked or Resolved line proved by a marker quoted in a moved fence: The author settles this for the class: every review-body line above Not placed inline that opens with a bold id before a free text writes its title's middle dots as references, as a finding line already does, which today is the Resolved and Already tracked lines, and any other line the plan finds in that class gets the same argument and is named before its task, so a marker quoted in a moved fence proves nothing on any of them; this reopens decision 14 for those lines. Applied in 1cf07c7. · decided by: @michaelfromtheoutfit

### Declined by Redline (2)

To overrule one, reply in its thread (for one in the review body, which has no thread, submit a pull request review whose body names its id), then run `/redline:redline-revise 144 review @<login>` with the login of whoever replied, such as `review @michaelfromtheoutfit`.

- **R1-5** A multi-line free text can turn the workflow's words on its first line into a heading or a table header: declined: Not worth doing: it needs a free text whose second line is a bare run of `=` or `-`, or a table in its first paragraph, and none of this repository's recorded replies (none of which holds a line break) or multi-line proposed fixes holds one, so a display-only heading that nothing has produced does not earn a layout change GitHub's renderer would first have to confirm · decided by: redline
- **R2-4** prior-findings no longer reads a moved finding from a review body posted before place wrote markers: declined: not worth doing: no release ever posted such a body, since place has written the marker before every moved comment since b649acd (2026-10-24), which the first release, 0.1.0 (2026-11-03), already held, so it needs a pull request still open after a round a pre-release checkout posted more than five weeks ago (this repository's, #5, #7, #12 and #34, are merged), and docs/upgrading.md's list of what 0.5.2 reads differently covers what an older release posted, which stays true · decided by: redline

### Deferred (2)

- **R1-6** A drafted issue's found that ends in a list takes the Where, Why and Proposed fix items into it: deferred to #145 · decided by: redline
- **R3-2** The readers take a teammate's review or comment whose first line reads like Redline's as Redline's: deferred to #146; mitigated in be51917 · decided by: redline

### Fixed (14)

<details>
<summary>With the commits that fixed each</summary>

- **R1-2** A reply's disposition is misread when its free text holds `Redline round N: `: fixed in 13ec8eb · decided by: redline
- **R1-4** inCode keeps a line break in a value, so a file value can start a line the readers take: fixed in a8858d3 · decided by: redline
- **R1-7** postedSentence tests the trimmed free text but posts the untrimmed one, losing its code spans: fixed in d362df8 · decided by: redline
- **R1-8** A left finding's notes the workflow writes as a plain string post its own mention escaped: fixed in 500157c · decided by: redline
- **R1-3** The intake comment still says comment bodies and replies are posted raw: fixed in 7abbd72 · decided by: redline
- **R2-2** A pre-0.5.2 title or summary with a line break can still forge a finding line for an id that has its own comment: fixed in 0abd3c9 · decided by: redline
- **R2-3** prior-findings drops a path's own leading space as if it were inCode's padding: fixed in a9530fc · decided by: redline
- **R2-1** Known limits understate what a reposted description with an open fence does once its comment is moved into the review body: fixed in 87edb7a · decided by: redline
- **R3-3** A one-line description or proposed fix that starts with a fence run is posted as an empty code block, hiding its words: fixed in 51c0dda · decided by: redline
- **R3-1** Known limits say a fence in a writer's blockquote shows as text, but a tilde fence there still opens a code block: fixed in 83a3d58 · decided by: redline
- **R3-4** An indented block directly after an ATX heading or a thematic break is escaped as prose, so its code shows entities: fixed in dc174bc · decided by: redline
- **R3-5** The handoff's Earlier rounds line posts a resolved finding's why through the one-line rule, not the block rule the docs name: fixed in 1db1335 · decided by: redline
- **R4-1** The upgrade section says 0.5.2 reads older posts with three differences, but it lists only those about titles and finding lines: fixed in ad59101 · decided by: redline
- **R4-2** A restatement whose text equals a sentence the workflow registered is posted from the workflow's parts, with its login live: fixed in 7bfc001 · decided by: redline

</details>

### Commits

- 8850dde redline: save review round 1 spec for PR #144 (#88)
- 13ec8eb redline: R1-2 read a reply's text from its start in prior-findings, so a quoted round prefix keeps its disposition (#88)
- 7abbd72 redline: R1-3 say at intake that a comment body and a reply are escaped when posted and reposted as read (#88)
- a8858d3 redline: R1-4 write a line break in a value posted as code as a space, in inCode and in place (#88)
- d362df8 redline: R1-7 post the trimmed free text postedSentence tested, so a line break at its edge does not escape it whole (#88)
- 500157c redline: R1-8 compose a left finding's notes through ownNotes, so the workflow's mention of the person stays live (#88)
- 1cf07c7 redline: R1-1 write the middle dots of a Resolved and an Already tracked line as references, so a marker quoted in code proves no finding there (#88)
- b26104c redline: record the round 1 review lessons in the standards (#88)
- f031620 redline: record the as-built state of review round 1 for PR #144 (#88)
- 2b48517 redline: save review round 2 spec for PR #144 (#88)
- 87edb7a redline: R2-1 say how far a carried description's open fence reaches once its comment is moved into the review body (#88)
- 0abd3c9 redline: R2-2 say what is read of a title or a summary posted before 0.5.2 that holds a line break, and pin it (#88)
- a9530fc redline: R2-3 keep a path's own leading space in prior-findings, taking off only the padding both ends carry (#88)
- 7ff560c redline: record the round 2 review lessons in the standards (#88)
- 8db301f redline: record the as-built state of review round 2 for PR #144 (#88)
- ef15480 redline: save review round 3 spec for PR #144 (#88)
- 83a3d58 redline: R3-1 say a tilde fence in a writer's blockquote is expected to show as code, and pin both fence characters (#88)
- be51917 redline: R3-2 say in Known limits that a teammate's text opening with Redline's own words is read as Redline's (#88)
- 51c0dda redline: R3-3 say a one-line text the block rule reads whole that opens a fence is a fenced block shown empty, and pin it (#88)
- dc174bc redline: R3-4 say four spaces right after a heading or a thematic break show as code with their entities, and pin them (#88)
- 1db1335 redline: R3-5 say the Earlier rounds line posts a resolved why as part of a one-line field (#88)
- 00806a7 redline: record the round 3 review lessons in the standards (#88)
- a6c4214 redline: record the as-built state of review round 3 for PR #144 (#88)
- 99599f0 redline: save review round 4 spec for PR #144 (#88)
- ad59101 redline: R4-1 list every reader that reads an older release's post differently in the upgrade section, with no count (#88)
- 7bfc001 redline: R4-2 keep a composed sentence's parts beside the object that carries it, so a restatement in the same words is free text (#88)
- 3e807a3 redline: record the round 4 review lessons in the standards (#88)
- 9ce7e42 redline: record the as-built state of review round 4 for PR #144 (#88)
