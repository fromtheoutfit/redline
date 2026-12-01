# Tell Redline's own review bodies and replies apart from a teammate's text that opens with the same words

`scripts/redline-gh.sh` decides which reviews and comments on a pull request are Redline's by their first line alone, whoever posted them. `has-review` and `last-round` take any review whose body opens `Redline round <N>`. `human-review` takes as Redline's any such review, and any inline comment or reply that opens `Redline round <N>` or `Redline human review <N>`. `last-human-review` takes any comment that opens `Redline human review <N>`. So a teammate's text that begins with those words is read as Redline's. This was measured by running the script's own programs on a small fixture:

- A teammate's review whose body opens `Redline round 2 flagged the wrong line, but ...`, submitted before Redline posted round 2, made `has-review <pr> 2` match. The GitHub agent then skips posting round 2 as already posted, and the round's findings get no threads.
- The same review made `last-round` print 2 where 1 was right, so a later launch numbers its first round past it.
- In a human review pass, that review's body and the inline comment under it were left out.
- A teammate's reply in a Redline thread that opens `Redline round 1 said fixed, but ...` was taken for a Redline reply and left out. It carries no answers marker, so it also answered the teammate's earlier comment in the same thread, which was left out too.
- A comment that opens `Redline human review 4` made `last-human-review` print 4 where 0 was right.

Nothing is posted wrongly and nobody is notified. What is lost is a round's review or a teammate's request, and nothing shows it.

- **Where:** `scripts/redline-gh.sh:618`
- **Why it is not fixed in #144:** Every release has read these lines this way. Before 0.5.2 the readers took the words from any line of any body. Pull request #144 narrowed that to the first line, where Redline writes them, but did not change who counts as Redline. Telling Redline's text from a person's needs a choice of what proves a body is Redline's, which that pull request did not take up. Redline posts from the account of whoever runs it, so an author check cannot tell the runner's own hand-written review from Redline's. And Redline may be run on one pull request from more than one account, so an author check would also stop counting a round an earlier run posted.
- **Proposed fix:** Have Redline write a hidden marker, one only it writes, into its review bodies and replies: for example `<!-- redline:review <N> -->` on the line after a review body's `Redline round <N>`, and the same kind of line in a reply. Have `has-review`, `last-round`, `human-review` and `last-human-review` take a body as Redline's only when it carries the marker. A body posted before the marker existed is read by its first line, as today. Say in `docs/upgrading.md` what an older release makes of a body that carries the marker. Add `tests/gh-test.sh` cases for a teammate's review, inline comment and reply that open with Redline's words, beside Redline's own of each kind. Update the script's header, `docs/scripts.md` and `docs/running.md` ("What each reader takes"), and remove the Known limits item this pull request adds.

Deferred from pull request #144 by Redline (round 3, finding R3-2).
