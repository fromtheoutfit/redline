Redline handoff

Redline ran 4 review rounds. The last was a final nit pass over the fix diff only, which found no correctness bugs in the nit fixes. The coverage pass reviewed the whole PR at the head of every round but the final nit pass; see [Known limits](https://github.com/fromtheoutfit/redline/blob/main/README.md#known-limits) in Redline's README.

Resolved 10 threads; 0 left open.

@marcamos, over to you for the human review.

### Rounds

- Round 1 (pr): 5 items: 4 fixed, 1 overruled by @michaelfromtheoutfit; 8 commits; spec `agent-os/specs/2026-12-03-0856-157-review-round-1`
- Round 2 (fix-diff): 3 items: 3 fixed; 6 commits; spec `agent-os/specs/2026-12-03-0856-157-review-round-2`
- Round 3 (fix-diff): 2 items: 2 fixed; 5 commits; spec `agent-os/specs/2026-12-03-0856-157-review-round-3`
- Round 4 (final-nit-pass): no new items; 0 commits; spec `agent-os/specs/2026-12-03-0856-157-review-round-4`

### Overruled by @michaelfromtheoutfit (1)

- **R1-4** has-review and last-round leave two temp files behind on an interrupt: The author has the scratch folder applied to `diff`, `files`, `threads` and `resolve-threads` in this round as well, each first measured to leave a temp file behind, because it is the same pattern in the same file that this round already applies to `has-review` and `last-round`, and it closes the standard's class without a separate issue. Applied in cd31565. · decided by: @michaelfromtheoutfit

### Fixed (9)

<details>
<summary>With the commits that fixed each</summary>

- **R1-1** A human review summary for a bot's review is posted with no marker and not counted: fixed in 5b29391 · decided by: redline
- **R1-2** An older review of a round after a no-code round is not read as Redline's: fixed in 9c12ff9 · decided by: redline
- **R1-3** An older issue for a finding with no file is not found by defer's lookup: fixed in 8bf58de · decided by: redline
- **R1-5** pr-comments prints a pending review that gh's own text leaves out: fixed in 7b5a966 · decided by: redline
- **R2-1** 0.5.3 was already merged with other code, so an install from that merge never moves to this one: fixed in e17e5e0 · decided by: redline
- **R2-2** Known limits leaves the reply posted as a PR comment out of the whole lines that make an unmarked post Redline's: fixed in ee93b33 · decided by: redline
- **R2-3** "0.5.2 on what 0.5.3 posts" leaves out that 0.5.2's pr-comments prints every marker: fixed in 504e714 · decided by: redline
- **R3-1** The marker between a reply's first two lines breaks a link or emphasis that spans them, not only the paragraph: fixed in 00b23bd · decided by: redline
- **R3-2** "last-human-review counts no pass from it" is false for a teammate's comment that opens as a summary: fixed in a5141b0 · decided by: redline

</details>

### Commits

- 87f0259 redline: save review round 1 spec for PR #157 (#146)
- 5b29391 redline: R1-1 read a summary's login as any run with no space, so a bot's review gets its marker and its pass (#146)
- 9c12ff9 redline: R1-2 take a round after one that changed no code by its scope sentence, as the workflow writes it (#146)
- 8bf58de redline: R1-3 take an older issue by its Why and Proposed fix items, since a draft for a finding with no file has no Where item (#146)
- cd31565 redline: R1-4 make the temp files of has-review, last-round, diff, files, threads and resolve-threads in a scratch folder their EXIT trap removes (#146)
- 7b5a966 redline: R1-5 leave a review not yet submitted out of pr-comments (#146)
- 1dbd537 redline: record the round 1 review lessons in the standards (#146)
- 5d5e9bc redline: record the as-built state of review round 1 for PR #157 (#146)
- c36e40c redline: save review round 2 spec for PR #157 (#146)
- e17e5e0 redline: R2-1 bump to 0.5.4, past the 0.5.3 that #155 merged and #156 reverted, so an install that took it moves (#146)
- ee93b33 redline: R2-2 name the reply posted as a PR comment among the whole lines that tell a post with no marker, in Known limits and the bash standard (#146)
- 504e714 redline: R2-3 say that 0.5.2's pr-comments shows its agents the marker 0.5.3 writes on a review, a comment and a reply posted as a PR comment (#146)
- f41736c redline: record the round 2 review lessons in the standards (#146)
- 7523c4c redline: record the as-built state of review round 2 for PR #157 (#146)
- 5c2fdef redline: save review round 3 spec for PR #157 (#146)
- 00b23bd redline: R3-1 say a link or emphasis across a reply's first line break is expected to show its marks as typed, in Known limits and docs/running.md (#146)
- a5141b0 redline: R3-2 name the two kinds whose whole lines are an opening alone, a summary's and a reply posted as a PR comment's, in docs/running.md and docs/upgrading.md (#146)
- 13cfb49 redline: record the round 3 review lessons in the standards (#146)
- 18b479a redline: record the as-built state of review round 3 for PR #157 (#146)
