# Scripts

Each block below is the script's own header, copied verbatim at version 0.1.1 (the comment lines after the shebang, as the file carries them). The header is the source: a change to a script changes its header first, and this file follows in the same commit. With the plugin installed, `claude plugin list` prints the directory it is read from (`Read from:`), and each script's header is the top of the file there. `redline-guard.sh`'s header is quoted in [guard.md](guard.md); the repository's generated `checks.sh` is described in [contract.md](contract.md).

Every script starts `set -euo pipefail`, writes progress to stderr and exits 2 on a usage error. What a subcommand prints is in its header: most print one JSON object, but `redline-gh.sh diff` prints a unified diff, `pr-comments` and `issues-search` print text, `redline-gate.sh stamp` prints the stamp line, and a subcommand whose exit code is the answer (`redline-gh.sh has-review`) says so. Who may run each one is the guard's table ([guard.md](guard.md)): a role runs only what its command groups name, and the skills run the rest by `${CLAUDE_PLUGIN_ROOT}/scripts/<name>`.

## `redline-gh.sh`

The only door to GitHub. The reviewer, the shaper and the plan approver run its read subcommands (the guard group `gh-read`); the GitHub agent runs every subcommand (`gh-all`), and a read that it alone runs (`replied`, `commented`, `spec-status`, `record-status`) is in no other group; `/redline:redline` runs `pr`, `files`, `login`, `last-round` and `prior-findings` in its precheck, and `/redline:redline-revise` runs `has-review` and `posted-review` for a Redline round, which is why `posted-review` is in `gh-read` though no role but the GitHub agent is told to run it (#169). `tests/gh-test.sh` pins the read subcommands, `post-review`, `reply`, `comment`, `resolve-threads` and `defer` against a fake `gh` that serves `tests/gh-fixtures/`; for `post-review` the fake takes PR 20's review or refuses it with the 422 bodies GitHub gave the #96 measurement, so the cases pin every review the script sends after a refusal. `defer` is the one subcommand that opens an issue (#95): it files a deferred finding's drafted issue from a file, keeps a record of what it filed beside the draft, and is safe to repeat. Every review, reply, comment and issue it posts carries one hidden line that only this script writes, `<!-- redline:<kind> -->`, directly under the workflow's opening line (#146): the header's second paragraph says which first line opens which kind, and a file that opens with none of them is posted as written, with one line on stderr.

```text
#
# Redline's one door to GitHub. Every body comes from a file, never inline text.
# Authenticated as whoever ran `gh auth login`. Any gh failure prints gh's own
# error to stderr and exits non-zero; nothing here retries a call that failed.
# post-review alone posts again, a different review, in the two cases its entry names.
#
# Every review, reply, comment and issue this script posts carries one hidden line that only it
# writes (#146): <!-- redline:<kind> -->, directly under the workflow's opening line. The kind is
# read off the file's own first line. "Redline round <n>", whole, opens a review (post-review);
# "Redline round <n>:" or "Redline human review <n>:", followed by a space or the line's end, a
# reply in a thread (reply); "Redline handoff", "Redline stopped at the round cap" and "Redline
# human review <n> · review by @<login>: " the handoff, the cap-hit comment and the summary
# (comment): each carries its marker
# on line 2 (review, reply, handoff, cap, summary). A finding's marker <!-- redline:<id> -->, its
# header **<id>** · and an empty third line open a reply posted as a PR comment (comment), which
# carries <!-- redline:reply --> in place of that empty line, so the reply stays line 4. An issue
# (defer) carries <!-- redline:issue --> on line 1. A file that opens with none of them is posted
# as written, with one line on stderr; a body that already holds its marker on that line is not
# marked twice. An inline comment carries none: it is Redline's when its review is.
#
# Read-only:
#   pr <n>                         PR facts as JSON
#   diff <n>                       the PR diff, built from the per-file patches of the paginated
#                                  files endpoint (GitHub's whole-PR diff refuses a PR over 300
#                                  files): a diff --git header per file, then its patch; a file
#                                  whose patch GitHub omits (binary, or over its size limit) gets
#                                  the header and one "(no patch: ...)" line
#   pr-comments <n>                issue comments and reviews on the PR, as text: for each, in
#                                  time order, the lines "author:", "association:", "edited:"
#                                  and "status:" (a tab, then the value), a "--" line, the body
#                                  and a "--" line. It is printed from gh's JSON in the layout
#                                  `gh pr view --comments` prints, so that each body's marker
#                                  can be taken off at the one line this script writes it on
#                                  (#146): the second of a review, the handoff, the cap-hit
#                                  comment and the summary, the third of a reply posted as a PR
#                                  comment. A marker on any other line, or of a kind the script
#                                  does not post there, is printed as it is. As gh does, it
#                                  leaves out a hidden comment and a review with no body that
#                                  only commented. It also leaves out a review not yet
#                                  submitted (PENDING), which only its author's account sees,
#                                  whether or not gh's own text does (not measured; #157, R1-5);
#                                  an author is the login gh's JSON gives (gh's own text names
#                                  the Copilot reviewer "Copilot (AI)")
#   issues-search <query>          open issues matching the query
#   review-comments <n>            every inline review comment on the PR as JSON:
#                                  [{id, path, line, side, body, in_reply_to_id, pull_request_review_id}].
#                                  A reply's body is printed without the marker this script wrote
#                                  on its second line (#146), as the file it was posted from
#                                  read; a marker on any other line is printed as it is
#   has-review <n> <round>         exit 0 if a review that is Redline's has "Redline round <round>"
#                                  as its first line, 1 if none, 2 on error. A review is
#                                  Redline's (#146) when that first line is the round alone and
#                                  <!-- redline:review --> is its second. One with no marker, as
#                                  a release before 0.5.3 posted it, is Redline's when the first
#                                  line is the round alone and the review holds what the
#                                  workflow wrote with it: a root inline comment of its own
#                                  opening **R<round>-<k>** · , or its own marker
#                                  <!-- redline:R<round>-<k> --> on a line below "### Not placed
#                                  inline", or an empty second line and the scope sentence on
#                                  the third ("Reviewed the whole pull request", "Reviewed the
#                                  fix diff from round", "Reviewed only the fix diff from round",
#                                  "Final nit pass: reviewed only", "Round <n> changed no code;
#                                  reviewed the coverage pass's candidates"). A review that only
#                                  opens with the words, whoever posted it, is not one, and a
#                                  marker on any other line, or quoted in a fenced block, proves
#                                  nothing
#   last-round <n>                 the highest round among the reviews that are Redline's, as
#                                  has-review tells one, as a JSON number, 0 when none; exit 2
#                                  on a gh error
#   posted-review <n> <round>      the round's review as post-review printed it, for a post that
#                                  has-review skipped (#147): {review_id, html_url, comments:
#                                  [{id, finding, path, line, side, body}], moved: [{id}]}. The
#                                  review is the one that carries the review's marker at its
#                                  position (#146) and whose first line is the round (the oldest,
#                                  should two be). A review with no marker, a teammate's or a
#                                  round posted before 0.5.3, is never one, whatever lines it
#                                  holds, though has-review takes it for the round. Its
#                                  comments are its own root inline comments that open
#                                  **R<round>-<k>** · , by GitHub's review id, so a teammate's
#                                  comment that opens the same way, in a review of theirs or as a
#                                  reply in a thread, is not one; finding is the id a body opens
#                                  with, and a line that opens the same way later in a body names
#                                  nothing; a null line (an outdated comment) is original_line,
#                                  the line the comment was posted on, so line is always a number
#                                  (#168, R4-1). moved lists each finding the body lists, as
#                                  prior-findings reads its lines, that has no such comment and
#                                  whose marker sits below "### Not placed inline"; a marker
#                                  quoted there for an id the body does not list is free text.
#                                  Exit 1, with one line on stderr, when the pull request holds
#                                  no such review; 2 on a gh error
#   replied <n> <comment-id> <file>
#                                  whether the pass already replied in the thread of an inline
#                                  comment (#147): {comment, id}, id being the newest reply under
#                                  the comment that carries the reply's marker at its position
#                                  (#146) and whose first line opens with the title <file>'s
#                                  first line opens with ("Redline round <n>:" or "Redline human
#                                  review <n>:", followed by a space or the line's end), 0 when
#                                  none. The arguments are reply's, so the read and the post name
#                                  the same thread and the same file. A later line that opens
#                                  that way and another pass's reply are not one. A reply with no
#                                  marker, a teammate's included, is never one, whatever lines it
#                                  holds. Exit 2 on a gh error, or when the file opens with no
#                                  pass's title
#   commented <n> <file>           whether <file> is already posted as a PR comment (#147):
#                                  {posted: true|false}. The kind is read off the file's opening,
#                                  as comment reads it, and only a comment that carries that
#                                  kind's marker at its position counts (#146). A reply posted as
#                                  a PR comment is one with the file's first line (the finding's
#                                  marker), its second (the header) and, opening its fourth, the
#                                  pass's title the file's fourth line opens with, whatever the
#                                  text after it; a later pass's reply to the same finding has
#                                  another title. A handoff, a cap-hit comment and a summary are
#                                  one whose text is the file's, the marker taken off, each line
#                                  read without the carriage return GitHub's line ends leave on
#                                  it, and the line ends at the end aside: an earlier run's
#                                  handoff opens as this run's does. A comment with no marker, a
#                                  teammate's included, is never one. Exit 2 on a gh error, or
#                                  when the file opens as none of them, or as a reply posted as a
#                                  PR comment whose fourth line opens with no pass's title
#   spec-status <folder>          what a round's spec folder holds, read from the working tree (no
#                                  GitHub call; #57, #147): {folder, plan, shape, decisions,
#                                  standards, references}. folder is the argument as given, so
#                                  the workflow can tell an answer to its question from one that
#                                  was never filled in; plan, shape, standards and references
#                                  are true when the folder holds a file of that name with the
#                                  .md ending that is not empty, and decisions when a line of
#                                  its shape.md starts "## Decisions". A file of the same name in
#                                  a folder under it is not the folder's. A relative folder is
#                                  read from the repository's root. Exit 0 whatever it finds: a
#                                  false is the answer
#   record-status <path>...       the files under the given paths that no commit holds, read from
#                                  the working tree (no GitHub call; #147): {paths, files}. paths
#                                  are the arguments as given, so the workflow can tell an answer
#                                  to its question from one that was never filled in; files are
#                                  the untracked, changed and deleted files git status lists
#                                  under them, each a path from the repository's root. They are
#                                  read with -z, so a name git would print in quotes is listed as
#                                  it is, and nothing is cut out of a line by its shape. A
#                                  deletion already staged (a git rm, or the old name of a staged
#                                  git mv) is not listed: git add cannot name a path neither the
#                                  index nor the tree holds, and a commit takes it as staged
#                                  (#168, R2-2). A name that is not valid UTF-8 is listed with
#                                  U+FFFD in place of each byte jq cannot read, so it names no
#                                  file; the record commit leaves it out (#168, R3-1). A path
#                                  that holds nothing uncommitted, or is not there, gives no
#                                  file. Exit 2 when git fails
#   prior-findings <n>             every finding Redline's posted rounds list, with its disposition,
#                                  for the next run's known-finding check (#35): [{id, round,
#                                  review_id, category, severity, confidence, file, line, title,
#                                  comment_id, body, reply, carried_from, carried_to, disposition}],
#                                  by round then number, [] when no Redline review exists (a
#                                  review is Redline's as has-review tells one, #146). A
#                                  finding is a review body line "- **R<n>-<k>** · <category> ·
#                                  <severity> · <confidence> · `<file>:<line>` · <title>", under
#                                  whatever heading (an "Already tracked" line has no such fields
#                                  and is not one, nor is a scope-declined line, whose id is not
#                                  bold, #93), read from where the workflow writes one (#88):
#                                  after the body's first heading line ("### ...", so a summary
#                                  posted from 0.5.2 on is never one: until 0.6.1 it is one line,
#                                  before that heading or, when it opens "### ", that heading
#                                  itself, the lists then read from the line after it, #167, R3-1,
#                                  and from 0.6.1 a blockquote, every line of it after "> ", #152;
#                                  one posted before 0.5.2 can hold such a line, #144, R2-2) and above
#                                  the first "### Not placed inline" line after that, and only with
#                                  its own comment, a root
#                                  inline comment of that review opening **<id>** · , or its
#                                  marker <!-- redline:<id> --> on a line of its own below "###
#                                  Not placed inline". A line of that shape anywhere else, or with
#                                  neither, is free text. `<file>:<line>` is in one backtick each
#                                  side or, for a path that holds a backtick, in the longer run
#                                  the workflow writes: one backtick more than the longest run in
#                                  it, with a space each side when it begins or ends with one.
#                                  <confidence> is confirmed or unconfirmed, and likely
#                                  or unsure in a review posted before #93. " · needs a decision",
#                                  " · first reported as R<n>-<k>" (carried_from) and a repository
#                                  ask rule's tail (#49), " · left to <person> under rule <id>" or,
#                                  before #93, " · yours under rule <id>", are stripped from the
#                                  title; <person> is @<login>, or "the person running Redline"
#                                  when the run had no login ("the author" in a final nit pass
#                                  after a human review pass with none). comment_id and body
#                                  are the root inline comment opening **<id>** · , 0 and "" for a
#                                  finding in the review body. reply is the newest "Redline round
#                                  N:" reply in that thread, the colon followed by a space or the
#                                  line's end, that is Redline's (#146: it carries
#                                  <!-- redline:reply --> on its second line or, with no marker,
#                                  holds the owner every reply ends with, "· decided by: "; a
#                                  teammate's reply that opens with the same words is not one),
#                                  else the issue comment opening
#                                  <!-- redline:<id> --> whose next line is **<id>** · ... · from
#                                  the Redline round <n> review body, as {id, body} with the text
#                                  after the prefix and without the reply's marker, or null. disposition reads the reply's first
#                                  words: "fixed in" fixed, "deferred" (since #95: "deferred to
#                                  #<n>", "deferred; the issue draft is at") or, before it,
#                                  "mitigated" deferred, "declined:" and a space or the line's end
#                                  declined (Redline's own decision not to act, #93; a reply that
#                                  only mentions a decline is decided), "not acted on in this
#                                  run." dropped, "not changed in this round." not-changed,
#                                  "carried forward as R<n>-<k>;" carried (carried_to), "left to
#                                  <person> under repository rule" or, before #93, "left to the
#                                  author" left (a finding a repository ask rule left to the
#                                  person, #49), "resolved; first reported as" fixed (a later
#                                  run's reviewer found the code no longer has it, #80, R4-3), any
#                                  other reply decided, no reply none; a finding a later round's
#                                  line names as first reported is carried (carried_to that id)
#                                  whatever its thread says. Exit 2 on a gh error
#   human-review <n> <selector>    a teammate's review comments as one list, for a revise pass over
#                                  a human review (#36). <selector> is a review id, @login or
#                                  latest. Prints {selector, reviews: [{id, user, state, body,
#                                  submitted_at}], body: {review_id, user, text} | null, comments:
#                                  [{id, thread_id, review_id, user, path, line, side, body,
#                                  in_reply_to_id, created_at}]}. A comment is left out when it
#                                  belongs to a review that is Redline's (as has-review tells
#                                  one, #146), is a Redline reply (it opens "Redline round N:"
#                                  or "Redline human review N:", followed by a space or the line's
#                                  end, and carries <!-- redline:reply -->
#                                  on its second line or, with no marker, holds the owner every
#                                  reply ends with, "· decided by: "; #146),
#                                  or is already answered by a Redline reply in its thread
#                                  (thread_id is in_reply_to_id, else the comment's own id): a
#                                  reply whose last line is <!-- redline:answers <ids> --> (empty
#                                  lines after it aside) answers only the comments it names, and
#                                  one without that line answers every comment before it; the
#                                  marker anywhere else in a reply is free text (#88), and so is
#                                  one in a comment that is not a Redline reply: a teammate's
#                                  review, comment or reply that opens with Redline's words is
#                                  theirs, and is kept (#146). An id keeps
#                                  that review's open comments
#                                  and its body when not empty and not answered (an issue comment
#                                  opening <!-- redline:H<n>-<k> --> whose next line is
#                                  **H<n>-<k>** · from review <id> by @<login> answers that
#                                  review's body); @login keeps every open comment by that login
#                                  (matched in any case, as GitHub matches logins), replies inside
#                                  Redline threads included, and the body of their newest review
#                                  that has one not answered (one body per pass); latest is the
#                                  newest review that is not Redline's and not by the gh user (the
#                                  author running Redline) with an open comment or an unanswered
#                                  body, then as its id. Comments are ordered by path, line, id; a
#                                  null line (an outdated comment) is original_line.
#                                  Exit 2 on a gh error or a selector of another shape
#   last-human-review <n>          the highest "Redline human review N" among the PR's review
#                                  comments and issue comments as a JSON number, 0 when none;
#                                  exit 2 on a gh error. It is read off the first line of a
#                                  reply in a thread that is Redline's (as human-review tells
#                                  one) and of the summary ("Redline human review N · review by
#                                  @<login>: "), and off the fourth line of a reply posted as an
#                                  issue comment (behind its finding's marker, its header and an
#                                  empty line or, since #146, <!-- redline:reply -->); any other
#                                  line can be free text (#88), and so can a comment that only
#                                  opens with the words (#146)
#   files <n>                      the PR's changed file paths as a JSON array, every page of the
#                                  files endpoint (gh pr view --json files stops at 100)
#   login                          the gh login Redline posts as
#   place <n> <json-file>          the post-review file as it would be posted: comments off the
#                                  hunks of their file moved into the body under "Not placed
#                                  inline", each behind a marker <!-- redline:<finding> --> (the
#                                  id read from the comment body's leading **R1-2**) and a line
#                                  naming its `<path>:<line>` as code, in the run of backticks
#                                  the workflow writes a value in (one more than the longest run
#                                  in the path, a space each side when the path begins with a
#                                  backtick, #88; a line break in it written as a space, #144,
#                                  R1-4), with a
#                                  `moved` list [{id, path, line, side}]. A file's hunks are its
#                                  patch in the files listing or, when GitHub omits that from a
#                                  text file (a patch over about 100 KiB), the file's section of
#                                  the whole-PR diff, read once and only when a comment names such
#                                  a file on a PR of 300 files or fewer, or else, when this clone
#                                  holds the base and the head commit (their shas read in one
#                                  call) and their merge base, a local git diff of that merge
#                                  base against the head for that path (#96). The moved comments
#                                  are grouped under one line per cause: the file is not in the
#                                  pull request, the line is not in its diff, the file is binary,
#                                  it was renamed with nothing changed, or its patch could not be
#                                  had. A file GitHub takes no comment on is known only to
#                                  post-review, which learns it by posting. Nothing is posted,
#                                  and the body is the placement alone: post-review adds the
#                                  review's marker after it (#146)
#   threads <n>                    every review thread on the PR (GraphQL reviewThreads, every
#                                  page) as JSON [{id, resolved, path, line, comments: [{id, user}]}]:
#                                  id is the thread's node id (what resolveReviewThread takes),
#                                  each comment's id its review-comment id (what `reply` takes),
#                                  threads in path, line, first-comment order; exit 2 on a gh error
#
# Needs gh 2.48.0 or newer (gh api --slurp); an older gh stops every subcommand that lists the
# PR's files with one line naming the installed version, exit 2.
#
# Writes (GitHub agent only):
#   post-review <n> <json-file>    {body, comments:[{path,line,side,body}]} posted with event COMMENT
#                                  after `place` (a comment GitHub could not anchor would fail the
#                                  whole post with a 422 that names no line), the body with
#                                  <!-- redline:review --> on its second line (#146); prints
#                                  {review_id, html_url, comments:[{id,finding,path,line,side,body}],
#                                  moved}, finding being the id each comment's body opens with, so
#                                  no reader maps a comment to its finding (#147). The comments
#                                  are read back after the post, as posted-review prints them: a
#                                  null line (a comment a push outdated in between) is
#                                  original_line, the line it was posted on (#168, R4-1).
#                                  A refused post posts nothing, and two refusals are answered
#                                  with a different review, never the same one again (#96). A
#                                  refusal is a 422 by the status in GitHub's body or, when the
#                                  body has none, by the "(HTTP 422)" gh prints (#112, R1-10). A 422
#                                  naming "Diff entry <path> diff is too large", for a file whose
#                                  hunks did not come from the listing: GitHub takes no comment on
#                                  that file (its limit, measured between 290 KB and 1.25 MB of
#                                  diff), so its comments move into the body under that cause, once
#                                  per such file. Any other 422 while a comment sits on such a
#                                  file: all of those move into the body under GitHub's message
#                                  and the review is posted from the listing's patches only, once.
#                                  Each says so in one line on stderr, and the exit is still 0.
#                                  A 422 with no such comment, or after the second case, is the
#                                  failure it always was: GitHub's reason on stderr, exit 1.
#                                  Comments the placement cannot read (its jq fails on one), or
#                                  a step of the placement that fails, stop it before anything
#                                  is posted: one line on stderr naming the review file, exit 2
#   reply <n> <comment-id> <file>  reply in an inline comment's thread, with <!-- redline:reply -->
#                                  on its second line (#146); prints {id, html_url}
#   comment <n> <file>             issue comment on the PR, with its kind's marker (#146):
#                                  <!-- redline:handoff -->, <!-- redline:cap --> or
#                                  <!-- redline:summary --> on the second line of the handoff,
#                                  the cap-hit comment and the summary, <!-- redline:reply --> on
#                                  the third of a reply posted as a PR comment
#   request-review <n> <user>      add a reviewer
#   defer <issue|draft> <finding> <draft-file> <record-file>
#                                  file a deferred finding's drafted issue, safe to repeat (#95).
#                                  The draft's first line is "# <title>", its second is empty and
#                                  the rest is the body, so no title crosses the command line. The
#                                  record is a JSON object of the round's filed drafts, by finding
#                                  id. issue: a finding the record holds as an issue is printed
#                                  again and nothing is called; else an issue whose body ends with
#                                  the draft's last line (the pull request, round and finding it
#                                  came from, text only that issue has; it is the body's last
#                                  line, empty lines aside, since a line above it can be free
#                                  text, #88) and that is Redline's (#146: its first line is
#                                  <!-- redline:issue --> or, in one filed before 0.5.3, it holds
#                                  the Why and Proposed fix items of a draft at line starts,
#                                  "- **Why it is not fixed in #<n>:** " and "- **Proposed fix:**
#                                  "; the Where item is not read, since a draft has one only for
#                                  a finding with a file, #157, R1-3) is looked up, recorded and
#                                  printed; else the issue is opened, its body <!-- redline:issue
#                                  --> and then the draft's (#146), and recorded as {where:
#                                  "issue", number, url, path}. Each entry is merged into the
#                                  record as the file stands when it is written, so an entry
#                                  another defer recorded meanwhile is kept. draft: the path is
#                                  recorded as {where: "draft", path} and GitHub is not called.
#                                  Prints {finding, where, number, url, path, reused}: path is the
#                                  draft's, relative to its repository; number 0 and url "" for a
#                                  draft; reused true when the issue was already there. A failed
#                                  lookup or create exits 1 and writes no record; so does a record
#                                  that cannot be read, written or moved into place, or is no JSON
#                                  object, when the entry is written, which names the entry it
#                                  could not record, the issue opened by then included
#   update <n> <title|-> <file> [<copy>]
#                                  edit the PR title and body, with backup and read-back;
#                                  "-" keeps the current title. Backup dir: $REDLINE_BACKUP_DIR
#                                  (default $TMPDIR/redline-backups). <copy> also gets the backup,
#                                  unless it already exists (a re-run keeps the first, older body)
#   resolve-threads <n> <id>...    resolve the review threads the ids name, where every id is a
#                                  review comment Redline posted (a finding's inline comment and
#                                  the replies in its thread, this run's or, for an earlier round's
#                                  finding this run carried forward, that round's). A thread is resolved only
#                                  when it is open and every comment in it is in the list, so a
#                                  thread a teammate opened or commented in, wherever the comment
#                                  sits, is never resolved whatever ids are given; one
#                                  resolveReviewThread mutation per thread (#39). Prints
#                                  {resolved: [{id, thread}], skipped: [{id, reason}]}: id is the
#                                  thread's first comment (the finding's), thread its node id,
#                                  reason one of "already resolved", "opened by comment <id>, not
#                                  Redline's", "last comment <id> is not Redline's",
#                                  "comment <id> is not Redline's", "no thread holds comment <id>".
#                                  Nothing retries: exit 1 on a failed
#                                  mutation after the ones already sent, 2 on usage or a failed read
```

## `redline-prefs.sh`

The saved launch settings and the run markers in `.claude/redline.local.json`. Only `/redline:redline` runs it; the guard refuses it to every role. `tests/prefs-test.sh` pins the merge rules, every `run check` refusal and every `run drift` answer.

```text
#
# redline-prefs.sh: the saved launch preferences of /redline:redline, one file per person per
# repository at <repoRoot>/.claude/redline.local.json (ignored by git; the guard refuses it for
# every Redline role). It holds six settings: interrupt (the dial), revise (the revise model id),
# maxRounds, scope, and the two for deferred items (#95): deferAt (when their drafted issues are
# raised with the person: round or end) and deferTo (where a draft goes: github, spec or print).
# The skill calls this script so the merge rules live in one tested place.
#
#   redline-prefs.sh resolve <repoRoot> [--interrupt <word>] [--revise <model>] [--max-rounds <n>] [--scope <word>]
#                                       [--defer-at <word>] [--defer-to <word>]
#       Merge: command line over the saved file over the defaults (guided, claude-opus-5-5,
#       redline.json's maxRounds or 3, all, round, redline.json's deferTo or github). Prints JSON:
#       the saved file (null when absent), the defaults, what redline.json supplies of them
#       (repository: {maxRounds, deferTo}, null for a key it does not set), the effective settings,
#       where each came from (command line, saved or default), the fields that apply to the run
#       (review only: the dial and the scope; autopilot: every field but deferAt, since it files
#       each draft in its round and asks nothing), which fields the skill must ask for, whether to
#       show the one-question confirm (a saved file exists), and the confirm's summary line.
#       ask, with no saved file, is every field that applies and is not on the command line. With
#       a saved file the confirm covers the first four, so ask holds only deferAt and deferTo, each
#       when it applies and neither the command line nor the file gives it: a file saved before
#       these two existed, or by runs they did not apply to, is asked for them once. The summary
#       names the first four, then each deferral setting that applies and is not asked. A deferTo
#       in redline.json that is not one of the three words is refused (exit 2): it says where an
#       issue is opened, so it is never guessed.
#   redline-prefs.sh save <repoRoot> --interrupt <word> --revise <model> --max-rounds <n> --scope <word>
#                                    --defer-at <word> --defer-to <word>
#       Write what the run uses as the new saved set, except that autopilot and review only are
#       per-run verbs: the file keeps its previous interrupt (or none). A deferral setting that
#       did not apply to the run (both under review only, deferAt under autopilot) is not written
#       either: the file keeps its previous value, or none, so the next run it applies to is
#       asked. Every other key of the file (the run markers under runs) is kept. Prints the
#       file's JSON.
#
# The same file holds, under runs, one marker per PR for a run that stopped (a hand-off, the
# review dial, an error, a run the harness stopped), so the next /redline:redline <pr> can offer
# to resume it, from the session that launched it (#10):
#
#   redline-prefs.sh run save <repoRoot> <pr> --run-id <id> [--session <id>] [--record <file>]
#       Write the marker from the harness's own record of the run:
#       <config>/projects/*/<session>/workflows/<runId>.json, <config> being the directory
#       CLAUDE_CONFIG_DIR names when it is set and holds the record, else ~/.claude (#137, R1-2), or
#       --record; the entry's record is the file it read, whose args and result it copies. The
#       session is --session, else CLAUDE_CODE_SESSION_ID (set in every Bash tool subprocess). kind
#       is error, handoff or reviewed from the result's status, or stopped when the record has no
#       result; any other status leaves no marker (exit 2). An error whose resumeFrom is null cannot
#       be resumed: exit 1 with the folders to commit or remove, and no marker. specFolders are the
#       result's, plus the start snapshot's folder, from the result's snapshotStart or, without
#       one (a stopped run has no result), from args.snapshotPath. ownCheck is the result's:
#       true when the stop was the workflow's own check of what an agent returned, which needs
#       no hand fix (#116), false for any other stop and for a result that holds none. Prints
#       the entry:
#       {pr, kind, runId, session, record, head, branch, stage, label, attempt, error, ownCheck,
#       round, handoffKind, specFolders, args}.
#   redline-prefs.sh run read <repoRoot> <pr>
#       Prints the entry, or null. Exit 0 either way.
#   redline-prefs.sh run check <repoRoot> <pr> --plugin <dir> [--session <id>]
#       Whether the run can be resumed from here, as {ok, reason, line, marker, head, hand, untracked}:
#       the first failing reason wins, in this order: none (no marker), session (another session
#       launched it; the line gives claude --resume <id>), version (#135: the version the marker's
#       args.launch records is not the one in --plugin's .claude-plugin/plugin.json, the copy this
#       session loaded, or the marker holds no args.launch, written by a build before 0.5.1; the line
#       names both versions, says nothing on GitHub is lost and to start fresh; a marker with no
#       launch is named from args.pluginRoot's manifest when that root is an installed release,
#       under plugins/cache/, else as a build before 0.5.1), copy (#137, R2-3: the copy check run
#       drift makes, below, so a resume is refused before any question; the line is the same, and
#       nothing needs fixing by hand), branch (not the run's branch),
#       head-moved (HEAD is not the marker's and not on top of it, the marker's kind is not error
#       and HEAD moved at all, or the commits on top touch a path outside .claude/), plugin (the repository is --plugin's directory and HEAD moved: a
#       plugin fix changes what runs, so start fresh), untracked (an untracked or modified path
#       outside the run's spec folders: the listed ones, and every folder the run's launch stamp
#       names for this PR). Every path in hand and in untracked is as it is named (#137, R4-1: git
#       lists them with -z, so a name it would quote, or one holding " -> ", is read whole), and a
#       rename, committed or staged, is its old path and its new path (#164: git is asked with
#       --no-renames, so a hand commit or a staged move that takes a file from outside .claude/ or
#       the run's folders is refused by the path it took it from, and hand lists a renamed file as
#       the gate does, by both names). Hand commits are accepted only on an error marker, since only an error
#       resume carries them into the workflow. hand lists the commits and paths on top of the marker's
#       head, plus the hand list the marker's own label already carries in its args.resume,
#       which the workflow excuses. Exit 0 ok, 1 refused, 2 with no --plugin or a --plugin whose
#       manifest holds no version.
#   redline-prefs.sh run drift <repoRoot> <pr> --plugin <dir>
#       Which script a relaunch runs, and which agent files changed since the run launched (#81,
#       #135), as {self, launch, scriptPath, workflow, agents, drift, line}, on every repository.
#       self is true when the repository is --plugin's directory. First the version: when the
#       marker's args.launch records another version than --plugin's manifest, or none, launch is
#       refuse and line is run check's version line. Then the copy (#137, R1-3): when
#       args.pluginRoot is another directory than --plugin by real path (a checkout and a release,
#       or two checkouts, at one version, or a launch copy that is gone), launch is refuse,
#       whatever their agent files hold (#137, R3-2): a relaunch keeps args.pluginRoot, every
#       agent's prompt names that copy's scripts, and the guard the session's copy registers runs
#       only its own copy's, so the rest of the run would stop at its first script call, under
#       another build's agents besides; line names both copies, and run check refuses the same
#       copy as its copy reason (#137, R2-3). A marker with no args.pluginRoot skips this. Then
#       the script: the live file is --plugin's workflows/redline-loop.js, since a checkout loaded
#       in place can change while it reviews any repository, and the pin is the script path in the
#       marker's record: the copy the
#       harness persisted when the run was launched by name, which holds what the launch ran (in a
#       live session, the copy it loaded, even after the file on disk changed). launch is name
#       while the live file equals the pin (relaunch as before), scriptPath when it differs
#       (relaunch from the pin, given as scriptPath), and, when the record's path is the live file
#       itself (a launch by the scriptPath fallback leaves no pin), name while the live file's git
#       blob id is args.launch.workflow and refuse when it is not; line then names the file and
#       says to finish with a fresh run. agents, on the plugin's own repository only (empty
#       anywhere else), lists every agent file (#137, R2-1: a *.md file under agents/ whose path
#       has no part that starts with a dot, so a .DS_Store or an editor's backup there is none)
#       that differs from the launch commit (args.startSha), uncommitted and untracked ones
#       included, each as it is named (#137, R3-4: git lists them with -z, so a name it would
#       quote is read whole); the run goes on, and line is the sentence the skill says. drift is
#       what the skill passes as args.drift ({workflow, pinned, agents}), null when the workflow
#       file is as launched and drift's agents is empty. drift's agents is agents at a hand-off or
#       a reviewed stop; on an error or stopped marker it is the list the marker's own args.drift
#       passed ([] when none), since that resume can rerun Finish from a step after the handoff
#       comment posted, and the comment, the one prompt that names the list, must not change
#       (#91, R1-1).
#       Exit 0, 1 refused, 2 with no --plugin or a --plugin whose manifest holds no version, no
#       marker, or, on the plugin's own repository, no start commit.
#   redline-prefs.sh run clear <repoRoot> <pr>
#       Removes the entry. Prints {cleared: true|false}.
#
# Interrupt words: autopilot | guided | plan | review | review only (also review-only). Scope
# words: all | correctness. Defer-at words: round | end. Defer-to words: github | spec | print.
# Exit 2 on a bad argument. Needs jq, and git for the run markers.
```

## `redline-gate.sh`

The gate stamp. `/redline:setup` runs `extract` and `stamp`; `/redline:redline` runs `check` first in its precheck, which the guard approves for the main session by real path. No role may run it. `tests/gate-test.sh` pins the parser and the stamp on one synthetic `shape-spec.md` per gate shape seen so far, and its last case checks this repository's own stamp.

```text
#
# redline-gate.sh: the gate stamp. A repository's .claude/redline/checks.sh is a transcription of
# the Verification Gate in its .claude/commands/agent-os/shape-spec.md; when a step is added to the
# gate later, checks.sh goes on passing without it. The stamp is one comment line in checks.sh
# that records a hash of the gate, and a launch refuses to start when the gate no longer matches it.
#
#   redline-gate.sh extract <shape-spec.md>
#       Find the gate and print one JSON object: the heading and its line, whether it sits inside a
#       fenced block, the numbered steps (number, line, title, the backticked spans and fenced
#       blocks each holds), the default step range, the exact list of hashed items, and sha256.
#   redline-gate.sh stamp <shape-spec.md> [<checks.sh>] [--steps <m>-<n>]
#       Print the stamp line. With <checks.sh>, also write it: the first "# redline-gate:" line is
#       replaced in place (the template's TODO placeholder included); when there is none, the line
#       is inserted as the last line of the header comment. --steps is the command-step range for the
#       reader; it defaults to the "(gate steps M to N" parenthetical of the file's unattended section.
#   redline-gate.sh check <repoRoot>
#       Read the stamp from <repoRoot>/.claude/redline/checks.sh, recompute the hash of the file it
#       names and compare. Prints {ok, reason, stamp: {path, steps, sha256} | null,
#       actual: {heading, line, steps, sha256} | null}.
#
# The gate is the one heading whose text contains "verification gate" (any case) and whose section
# holds a numbered list. When more than one qualifies, every subcommand exits 1 naming each heading
# line, and check's reason is "two gates". A section runs to the next heading of the same or a higher level, or, when
# the heading sits inside a fenced block (a gate written into the plan template), to that fence's
# close. The hash covers every backticked span and every fenced block in the section, nested lines
# included, in document order, each with runs of whitespace collapsed; the items are joined with
# newlines and hashed with sha256. Prose outside backticks never changes it. A code span that
# continues on a second line is not recognised.
#
# The stamp line:  # redline-gate: <repo-relative shape-spec path> steps <m>-<n> sha256:<64 hex>
#
# Exit codes: extract 0, or 1 when the file has no gate or two qualifying sections; stamp 0, 1 when
# the file has no gate or two qualifying sections, 2 on a bad or missing --steps; check 0 on a
# match, 1 when the gate moved, the stamp is missing or the placeholder, the stamped path does not
# exist, or it holds two qualifying sections (a failed check, with one line on stderr), 2 when
# <repoRoot> has no .claude/redline/checks.sh. A bad invocation exits 2. Needs python3 and jq.
```

## `redline-setup.sh`

The scriptable parts of `/redline:setup`. The setup skill runs the writing subcommands behind the permission prompt, which is the person's confirmation; `version <repoRoot>`, which writes nothing, is approved for the main session by real path and runs at every launch. No role may run it. `tests/setup-test.sh` pins every subcommand on the fixtures under `tests/setup-fixtures/`, and its last cases regenerate this repository's own `checks.sh` from its `checks.json` and compare.

```text
#
# redline-setup.sh: the scriptable parts of /redline:setup, the skill that walks a repository through
# Redline's contract. The skill does the talking; this script does every edit that can be tested:
# the settings.json merge, the .gitignore line, the alias command files, the unattended section of
# shape-spec.md, redline.json from the baseline time, and checks.sh generated from the repository's
# .claude/redline/checks.json.
# checks.json is the source of truth: a change to the gate is an edit to the JSON and a regenerate,
# never a hand edit of checks.sh.
#
#   redline-setup.sh settings <repoRoot> [--allow <entry>]... [--remove-stale] [--dry-run]
#       Merge templates/settings.allow.json into <repoRoot>/.claude/settings.json without dropping
#       a key or changing a value already there: a top-level key the file lacks is appended, and
#       under a top-level object both have, each entry the file lacks is appended while each entry
#       it has is kept whole. permissions.allow is the existing entries, then the template's not
#       yet present, then each --allow not yet present. Every kept value that differs from the
#       template's is listed under conflicts. An allow entry an earlier template added and this one
#       no longer carries (templates/settings.retired.json, #50) is listed under stale and kept;
#       --remove-stale drops those entries instead and lists them under removed. Compared as JSON,
#       so a file the plugin CLI reordered is left alone. Keeps CRLF. Prints
#       {file, existed, changed, written, added, removed, stale, keysAdded, conflicts}.
#   redline-setup.sh gitignore <repoRoot> [--dry-run]
#       Add .claude/redline.local.json after .claude/settings.local.json, else after the last
#       .claude/ entry, else at the end; keeps CRLF. Prints {file, existed, changed, written, line,
#       after, at}.
#   redline-setup.sh command <repoRoot> <redline|redline-revise> [--force] [--dry-run]
#       Write the short alias command file <repoRoot>/.claude/commands/<name>.md verbatim from
#       templates/command-<name>.md (#44): a one-line project command that invokes the namespaced
#       skill with $ARGUMENTS. The template is the file, so a rerun compares bytes: status is absent
#       (written), unchanged, differs (the file carries the "<!-- redline-alias:" marker line but
#       not the template's bytes: exits 1 with the unified diff under diff, and --force rewrites it)
#       or foreign (no marker line: a person's own command of that name, never written, --force or
#       not). Prints {file, name, template, existed, status, changed, written, diff}.
#   redline-setup.sh unattended <shape-spec.md> --gate-steps <m>-<n> --prose-steps <text>
#           --retro-step <n> (--pr-body-standard <name> | --no-pr-body)
#           [--force] [--merge [--pick <n>=ours|theirs]... | --keep] [--dry-run]
#       Insert templates/shape-spec-unattended.md's section after the plan-mode check under
#       Prerequisites with the fill-ins applied; its first line inside the section is the template's
#       version marker, <!-- redline-unattended: vN --> (#15). When the section is present, compare
#       its marker with the template's first, then read its fill-ins back. Marker equal: equal
#       fill-ins is up to date; different exits 1 with {differs}, and --force patches those phrases
#       in place without re-pasting the body. Marker older, or none: exits 1 with the three-way
#       view, and nothing is written without --merge or --keep. The base is the frozen body under
#       templates/history/ at the section's version (exit 2 when that file is missing), or, with no
#       marker, the candidate (every frozen body and the current template) with the fewest lines
#       differing from the section, the newest on a tie, reported as guessed: a section whose hand
#       deletions are exactly a version's additions is guessed older and the merge would restore
#       them, so read templateDiff before --merge. Every side carries the wanted fill-ins before
#       the merge (fill-in phrases never conflict); a hunk changed only in the section (a hand
#       edit or deletion) is kept, changed only in the template is taken, a hunk of one length on every
#       side whose lines line up (each anchored line at its own offset) is merged line by line, and a line
#       changed in both differently is a conflict (in any other hunk changed in both, the whole hunk is), numbered under conflicts [{n, base, ours, theirs}] and shown diff3-style in
#       merged, which is never written: --merge writes the merged section with the wanted fill-ins
#       and the current marker when there is no conflict (it implies --force), and with conflicts
#       needs one --pick <n>=ours|theirs per conflict, else exits 1 unchanged; --keep writes the
#       current marker alone and keeps the body as it stands (the warning then stops; fill-ins
#       must match, or --force with it); --force alone writes nothing on a mismatch. A newer marker
#       than the template's exits 1 and is never merged down. templateDiff is the unified diff from
#       the base to the template, handEdits from the base to the section. A wanted --pr-body-standard
#       over a section that hand-wrote its own point 11 inserts the template's beside it. Keeps a
#       BOM and CRLF. Prints {file, present, changed, written, fillins, found, differs, insertedAt,
#       version, base, guessed, templateDiff, handEdits, merged, conflicts}.
#   redline-setup.sh unattended --version <shape-spec.md>
#       Compare the section's version marker with the template's. Prints {template, file, match,
#       newer} as version does; exits 1 on a mismatch, a missing marker or a missing section, and
#       the stderr line says which: run /redline:setup for an older or missing one, update the
#       plugin for a newer one.
#   redline-setup.sh config --reviewer <handle> --baseline-seconds <n> [<repoRoot>] [--checker full|git-only]
#           [--ask-rules <file>] [--force] [--dry-run]
#       redline.json from templates/redline.json.example. On a fresh file checker is --checker's
#       mode, else the one the baseline alone gives: git-only when it is over 300 s, else full.
#       checkerStallMs is the baseline times 1.7, rounded up to five minutes, never below 300000, in
#       either mode. With a root, writes <repoRoot>/.claude/redline.json. An existing file is the
#       record of the checker's mode (#153): a rerun keeps the checker it holds, whoever wrote it,
#       and only --checker changes it. So over an existing file it updates only checkerStallMs in
#       place, and checker when --checker names another mode (each listed under updated), and
#       keeps every other value, reviewer included, as the person's: each that differs from the
#       template's is listed under differs and left alone. When the kept checker is not the one the
#       baseline alone gives, kept is {checker: {have, derived}} and one stderr line says so and
#       names the flag; the exit code stays 0. A file whose checker holds neither mode gets the
#       baseline's. Exits 1 when checker or checkerStallMs cannot be updated in place, a file with
#       no checker included, since the update in place never adds a key. On that exit kept is
#       reported as above, and when it holds checker the stderr line names --force --checker
#       <the kept mode>, which rewrites the file and keeps the mode; --force alone writes the
#       baseline's.
#       --force rewrites the whole file from the template, the checker included.
#       --ask-rules <file> (#49) is the repository's ask rules as a JSON list of {id, when, reason}
#       (id [a-z][a-z0-9-]*, unique; when exactly one of {paths: [globs]} or {prose: "<sentence>"};
#       reason one line, with no carriage return or newline inside it; a pattern holds no ! or [): a
#       fresh file carries it as askRules; an existing file whose askRules differ is rewritten with
#       the list (listed under updated.askRules), one whose list is equal is left alone. Without the
#       flag an existing askRules is kept, and never listed under differs; --force without the flag
#       drops it. askRules in the output is the file's list after the call (null when it has none).
#       A bad list exits 2 naming the rule.
#       Prints {config, file, existed, changed, written, updated, kept, differs, askRules}.
#   redline-setup.sh suggest-ask-rules <repoRoot>
#       The ask rules the repository's stack suggests (#49), read off composer.json: craftcms/cms
#       suggests config/project/** (Craft project config is applied through the control panel),
#       laravel/framework suggests database/migrations/*. Prints {suggestions: [{id, when, reason,
#       because}]}, [] with no composer.json or no known dependency; exits 2 on a composer.json
#       that is not JSON. Writes nothing.
#   redline-setup.sh checks <checks.json> <checks.sh> [--dry-run]
#       Generate checks.sh from the JSON and scripts/checks-template.sh: a header naming the gate,
#       the checks (each command as a person types it, a source step unescaped; each var as
#       ENV=<name>   doc (default value)) and the baseline, the template version line, the stamp
#       (an existing one is kept, else the TODO placeholder), the template's functions verbatim,
#       and one run_check per entry of steps, in the gate's order. Entries may share a gate step
#       number, one check per command the step lists (#142): they keep the file's order within the
#       step, the formatter first. A command is never cut here: for each check whose command holds
#       && it prints one stderr line saying the command stays one check and, for a step whose parts
#       are separate commands, how to get one check per command (list each on its own in the gate
#       step, rerun setup); the formatter and the Octane suite are one command each, so their line
#       says their parts cannot be checks of their own. It lists the name under joined; the line
#       changes nothing in checks.sh. Deterministic; nothing is written when the bytes are
#       unchanged. With --dry-run, nothing is written, not even the target's directory.
#       Prints {file, written, changed, stampKept, checks, joined, templateVersion}.
#   redline-setup.sh read-checks <checks.sh>
#       Read the run_check lines, guards, variables, ALWAYS_ALLOWED (or the allowed list a
#       hand-written git block hard-codes after 'agent-os/specs/' 'agent-os/standards/') and header
#       back (the gate file with or without the generated "steps m to n"; a var's doc with or
#       without its "(default ...)"), and print them with a best-effort checks.json under "input"
#       (the bootstrap for a hand-written checks.sh).
#   redline-setup.sh version <checks.sh>
#       Compare the file's "# redline-template:" line with the template's. Prints {template, file,
#       match, newer}; exits 1 on a mismatch or a missing line, and the stderr line says which: run
#       /redline:setup for an older or missing line, update the plugin for a newer one.
#   redline-setup.sh version <repoRoot>
#       The whole contract in one read-only call, the one /redline:redline's precheck makes (#15):
#       <repoRoot>/.claude/redline/checks.sh as above, the unattended section of
#       <repoRoot>/.claude/commands/agent-os/shape-spec.md as unattended --version, and
#       <repoRoot>/.claude/settings.json against templates/settings.allow.json and
#       settings.retired.json (missing: the template's entries the file lacks; stale: the retired
#       ones it carries; the repository's own entries are never listed; no file is every entry
#       missing), and whether <repoRoot> is this plugin and loads in place (#16): a root whose
#       .claude-plugin/plugin.json names the same plugin as this script's own manifest is self-hosted,
#       and since the skill runs this script by CLAUDE_PLUGIN_ROOT, this script's own root is the
#       copy the session loaded; a self-hosted root at another real path is the released copy
#       reviewing a checkout, and the line says to start the session with claude --plugin-dir.
#       plugin also carries the loaded copy's own version (its plugin.json) and workflow, the git blob
#       id of its workflows/redline-loop.js (hashed in <repoRoot> with --no-filters, as
#       redline-prefs.sh run drift hashes it, so the same id wherever the file sits), which the skill
#       records as args.launch (#135). The workflow compares that version with its own
#       REDLINE_VERSION, so a loaded copy that cannot launch is stopped here, exit 2, with one line
#       naming the file and the value (#137, R4-2): its plugin.json holds no version string, its
#       workflows/redline-loop.js holds no REDLINE_VERSION line, or the two disagree. Only a
#       checkout loaded in place can be in that state.
#       installs lists the installs of this plugin a session in <repoRoot> sees, from claude plugin
#       list --json (#135): user, and project or local ones for <repoRoot>, of the id of the one
#       whose installPath is this script's root, as {scope, version, running}; [] when no seen
#       install is this script's root (a checkout loaded in place), or the CLI is missing, fails,
#       or prints anything but one list, or one this script cannot read (#137, R1-4); a version or
#       a path that is not a string is read as its text, so a list reads alike under jq 1.7 and 1.8.
#       When their versions differ, the stderr line names each, says what a switch does (a run
#       that switches stops at its next relaunch, except onto an install older than 0.5.1, which
#       has no version check and reruns recorded steps: each such install that is not this
#       session's is named, #137, R4-3), and gives the update command for each one behind the newest
#       (claude plugin update <id> --scope <scope>, run from <repoRoot> for a project or local
#       one), then a restart or /reload-plugins.
#       Prints {checks, unattended, settings: {missing, stale}, plugin: {self, inPlace, pluginRoot,
#       version, workflow}, installs: [{scope, version, running}]} (inPlace null unless self), one
#       stderr line per warning, and exits 1 when any part warns; 2 when checks.sh or shape-spec.md is missing,
#       settings.json is not JSON or has a byte-order mark,
#       <repoRoot>/.claude-plugin/plugin.json is not JSON, or the loaded copy's own version places
#       are missing or disagree, as above. Its stderr line says which.
#
# Environment: REDLINE_TEMPLATE overrides scripts/checks-template.sh, REDLINE_UNATTENDED_TEMPLATE
# templates/shape-spec-unattended.md, whose history/ directory sits beside it, and REDLINE_CLAUDE the
# claude CLI that version <repoRoot> reads the installs from (tests).
#
# checks.json: {"repo": "<phrase after 'Redline gate for'>", "gateFile": ".claude/commands/agent-os/shape-spec.md",
#   "selfHosted": false, "alwaysAllowed": ["openapi.json"],
#   "vars": [{"name": "migrate_db", "env": "REDLINE_MIGRATE_DB", "default": "app_redline_migrate", "doc": "..."}],
#   "formatter": {"step": 1, "name": "fix", "cmd": "composer fix", "title": "Fix"} | null,
#   "octane": {"step": 7, "cmd": "composer test:octane"} | null,
#   "baseline": {"seconds": 412, "date": "2026-10-20", "note": "..."} | null,
#   "steps": [{"step": 2, "name": "check", "recorded": 0, "cmd": "composer check", "title": "Check"},
#             {"step": 3, "name": "tests", "recorded": 0, "cmd": "composer test", "title": "Tests"},
#             {"step": 3, "name": "browser", "recorded": 0, "cmd": "composer browsertest", "title": "Tests"},
#             {"step": 6, "name": "env", "recorded": 0, "kind": "base-diff", "source": "...$env_base..."}]}
# An entry of steps is one check; a gate step that lists several commands has one entry per command,
# each with the step's number and a name of its own. "cmd" is the exact string bash -c runs (quoted
# for you); "source" is emitted verbatim inside double quotes for a step that must expand a shell
# variable. "kind": "base-diff" wraps the step in the template's base_ref guard. Every text field is
# a single line; a var's default holds none of " $ ` \ }, and an alwaysAllowed entry no '.
#
# Exit codes: 0; 1 when a compared file differs without --force (for config, when checker or
# checkerStallMs cannot be updated in place), a template anchor is missing, the version line or the
# section marker is missing, older or newer, or a merge has a conflict without its --pick; 2 on a bad
# invocation, a file that is not JSON, a settings file with a BOM, a bad checks.json, or a section
# whose frozen template is missing (every reason on stderr). Needs python3 and jq.
```

## `redline-background.sh`

A long gate in the background. The checker and the implementer run `start` and `wait` (the guard group `checks`, beside the repository's `checks.sh`) when the recorded baseline is over 480 seconds or unknown; see "Long gates" in [contract.md](contract.md). `tests/background-test.sh` pins both against a stub `checks.sh`.

```text
#
# redline-background.sh: runs the repository's .claude/redline/checks.sh in the background for a
# Redline role, and hands its result back in waits that fit the Bash tool. A gate longer than the
# tool's 600 s foreground cap cannot run in the foreground; a subagent's background task lives only
# while the agent keeps working; and a long foreground sleep is blocked. So the role runs `start`
# with run_in_background (the harness keeps it alive while the role waits, and stops it when the
# role ends), then runs `wait` until it exits other than 3. The workflow gives both commands,
# verbatim, when the recorded baseline is over 480 s or unknown (#40).
#
#   redline-background.sh start <label> [--baseline | --git-only] [<snapshot>]
#       Runs <toplevel>/.claude/redline/checks.sh, for the repository holding the current
#       directory, with the arguments after <label> and this environment (so REDLINE_OCTANE=1
#       reaches it). Only that script runs; start takes no command. Removes the label's earlier
#       files, writes <label>.started (epoch seconds) and <label>.pid, then keeps checks.sh's
#       stdout in <label>.json, its stderr in <label>.err and, last, its exit code in <label>.exit.
#       Prints {"label", "exit"} and exits with checks.sh's exit code.
#   redline-background.sh wait <label> [--limit <seconds>] [--slice <seconds>]
#       Waits for the run under <label> for at most --slice seconds (default 240: under the Bash
#       tool's 600 s cap and the 300 s floor setup gives the checker's stall window, so no one
#       call is long enough to trip either). When the run has finished, prints its stderr to
#       stderr and its stdout to stdout, as checks.sh printed them, and exits with checks.sh's
#       exit code when that is 0, 1 or 2. --limit bounds the whole run, counted from <label>.started: the workflow passes
#       the checker's stall window, which the repeated waits would otherwise keep from firing.
#       A finished result is read once: the wait that returns it removes the label's files, so a
#       later wait under the label waits for the next start's pid and a returned result is never
#       returned again (#41, R1-2). A run stopped before any wait read it leaves a pid and no exit
#       code; a wait sent before the next start clears them exits 5.
#
# Files live under ${TMPDIR:-/tmp}/redline-background/. A label is letters, digits, dots,
# underscores and hyphens, starting with a letter or digit; the workflow builds it from the launch
# stamp, the PR and the agent's label (2026-10-26-1304-790-baseline).
#
# Environment:
#   TMPDIR                    where the files live; start and wait must see the same one
#   REDLINE_BACKGROUND_POLL   seconds between wait's checks (default 1; the test sets 0.2)
#
# Exit codes of wait, which are an answer:
#   0, 1, 2  checks.sh's own: 0 the gate passed, 1 it failed, 2 a usage error (its reason on
#            stderr, no JSON). wait's own usage errors also exit 2, with a "redline-background:"
#            line on stderr.
#   3        still running after --slice seconds: run the same wait again
#   4        the run has gone on longer than --limit seconds
#   5        no result will come: the run ended without recording one (stopped or killed), no
#            run under the label started, or checks.sh exited with a code other than 0, 1 or 2
#            (a command failing under its set -e, a signal), named on stderr (#41, R1-3)
# start exits with checks.sh's exit code, or 2 for its own usage errors (a bad label, no git
# repository, no executable .claude/redline/checks.sh). Needs jq.
```

## `checks-template.sh`

What every repository's `checks.sh` is generated from, by `redline-setup.sh checks` with the repository's `checks.json`; its `# redline-template: checks-template.sh vN` line is the version a generated file carries. A change below its header is a template change (a minor bump, see [upgrading.md](upgrading.md)). `tests/setup-test.sh` pins the generator against it.

```text
#
# Redline gate template. The normal path is /redline:setup, which writes the repository's
# .claude/redline/checks.json and generates checks.sh from it and this file
# (<plugin>/scripts/redline-setup.sh checks); checks.sh is then regenerated, never hand-edited.
# The fallback is a hand copy: copy it to <repo>/.claude/redline/checks.sh, make it executable,
# and replace each TODO with the runnable part of the repository's own gate (the
# Verification Gate in .claude/commands/agent-os/shape-spec.md, or whatever file it
# points to). Nothing in it should be new policy. The git block and the output contract
# below are Redline's and stay as they are: the workflow reads them.
#
# Every TODO check fails until it is replaced, so an unedited copy never passes the gate.
#
# Usage:
#   checks.sh <snapshot.json>              full run: commands + git block
#   checks.sh --baseline [snapshot.json]   commands only, git block is null
#   checks.sh --git-only <snapshot.json>   git block only, checks is []
#   checks.sh --verdict [--baseline | --git-only] [snapshot.json]
#                                          no run: the verdict of the run kept for this commit
#
# Environment:
#   REDLINE_OCTANE=1   set by the workflow when the approved plan touches app/Providers/,
#                      bootstrap/ or config/octane.php; run a long-lived-process suite
#                      here if the repository has one, else ignore it
#   TMPDIR             a run keeps its full result under it, in redline-checks/; a --verdict
#                      call must see the same one
#
# Snapshot: {"pr", "start_sha", "round_sha", "base_ref", "files": [...], "plan_paths": [...]}.
# Allowed changes are files + plan_paths + agent-os/specs/ + agent-os/standards/ +
# ALWAYS_ALLOWED; anything else that changed since start_sha is unexpected. git.commits lists
# round_sha..HEAD, the round's own commits, or start_sha..HEAD when the snapshot has no round_sha.
#
# Exit 0 when every non-recorded check passed and git.unexpected_files and
# git.uncommitted are both empty, else 1. Usage errors exit 2, and so does a --verdict with no
# kept result for this commit, mode and snapshot. See the Redline README for the output contract.
#
# stdout is sized for the workflow and stays small whatever the pull request's size or the run's
# length. The full result is kept in a file outside the working tree, named under "kept" in the
# result; the comments in the script give the sizes and the file's place.
#
# The last line of this header is the gate stamp: a hash of the gate's backticked text, written
# by <plugin>/scripts/redline-gate.sh stamp. A launch recomputes it from the gate and refuses to
# run when the two differ, so a gate step added later cannot go unnoticed. After bringing this
# file up to date with a changed gate, restamp it:
# <plugin>/scripts/redline-gate.sh stamp .claude/commands/agent-os/shape-spec.md .claude/redline/checks.sh
# The line above the stamp names the template version this file was made from; a launch warns
# when the plugin's template is newer.
# redline-template: checks-template.sh v4
# redline-gate: TODO  stamp it: <plugin>/scripts/redline-gate.sh stamp .claude/commands/agent-os/shape-spec.md .claude/redline/checks.sh
```

See also: [contract.md](contract.md) for `checks.sh`, [guard.md](guard.md) for who runs what, [running.md](running.md) for where each script is called in a run.
