# Map a round's inline comments to its findings by review id in /redline:redline-revise

`/redline:redline-revise <pr> round <N>` builds its map of findings to threads (`revise.commentIds`, step 3 of `skills/redline-revise/SKILL.md`) by running `redline-gh.sh review-comments <pr>` and taking every top-level inline comment on the pull request whose body starts with `**R<N>-<k>**`, whoever posted it and in whichever review. A teammate's top-level inline comment that opens with one of that round's finding ids (one that quotes `**R1-2** · ...` to discuss it outside its thread, say) is mapped to that finding, so the pass can post the finding's reply in the teammate's thread and leave Redline's own thread unanswered. A full run stopped reading by shape in 0.6.2: `redline-gh.sh posted-review <pr> <round>` prints the round's own review and its root comments by GitHub's review id, each with its finding.

<!-- -->

- **Where:** `skills/redline-revise/SKILL.md:24`
- **Why it is not fixed in #168:** The read is the revise skill's, run by the session that launches the pass, and #168 moved only the GitHub agent's own reads into the script: its spec scopes the class to that agent's prompts and agent file, and its description says no skill file is touched. The skill file is not in #168's diff.
- **Proposed fix:** In step 3 of `skills/redline-revise/SKILL.md`, after `has-review` exits 0, run `redline-gh.sh posted-review <pr> <N>` in place of `review-comments` and build `revise.commentIds` from each printed comment's `finding` and `id`; an exit 1 or 2 stops the launch with its stderr line. `tests/guard-cases.tsv` already pins `posted-review` as inert in a session with no role, so no guard change is needed. Reword the docs that describe step 3, and take out the Known limits item #168 added for it.

Deferred from pull request #168 by Redline (round 1, finding R1-2).
