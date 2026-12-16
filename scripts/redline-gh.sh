#!/usr/bin/env bash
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

set -euo pipefail

# The two GraphQL documents, fixed strings parameterised by -F variables only (owner, name, number,
# endCursor; threadId), never built from an argument. --paginate follows pageInfo through $endCursor.
THREADS_QUERY='query($owner: String!, $name: String!, $number: Int!, $endCursor: String) { repository(owner: $owner, name: $name) { pullRequest(number: $number) { reviewThreads(first: 100, after: $endCursor) { pageInfo { hasNextPage endCursor } nodes { id isResolved path line comments(first: 100) { nodes { databaseId author { login } } } } } } } }'
RESOLVE_MUTATION='mutation($threadId: ID!) { resolveReviewThread(input: {threadId: $threadId}) { thread { id isResolved } } }'

# The marker (#146): the one hidden line this script writes on what it posts, and reads back at
# the one position it writes it. jq, put before the program of every subcommand that posts, reads
# or prints a body, so nothing else here spells a marker of these kinds:
#   mark($where)  a body as it is posted from $where ("review", "reply", "comment" or "issue"):
#                 {kind, body}, kind null and the body as written when it opens with none of the
#                 workflow's first lines for that place
#   marked        the kind a body is marked as, or null: its opening is the workflow's for a kind
#                 and that kind's marker is on the kind's own line. A marker of another kind
#                 there, or the marker on any other line, proves nothing
#   unmarked($kinds)  the body with that one line taken out (the empty line put back in a reply
#                 posted as a PR comment), as the file it was posted from read, when it is marked
#                 as one of $kinds, the kinds the script posts where the body was read from. Any
#                 other marker in it stays as it is, and so does a marker of a kind the script
#                 never posts there
# A kind's line is the second (index 1), the third for a reply posted as a PR comment
# ("body-reply", whose marker is the reply's) and the first for an issue. A line is tested without
# the carriage return GitHub's line ends leave on it, and written back with whatever it held.
read -r -d '' MARKS <<'JQ' || true
def marker($kind): "<!-- redline:" + (if $kind == "body-reply" then "reply" else $kind end) + " -->";
def bare: sub("\r$"; "");
def slot($kind): if $kind == "issue" then 0 elif $kind == "body-reply" then 2 else 1 end;
# The kind a body's lines open as where $where posts them, or null. A summary's login is any run
# with no space: every login the script prints for a review, a bot's name[bot] and none included
# (#157, R1-1).
def opening($where):
    ((.[0] // "") | bare) as $a | ((.[1] // "") | bare) as $b | ((.[2] // "") | bare) as $c
    | if $where == "review" then (if ($a | test("^Redline round [0-9]+$")) then "review" else null end)
      elif $where == "reply" then (if ($a | test("^Redline (round [0-9]+:( |$)|human review [0-9]+:( |$))")) then "reply" else null end)
      elif $where == "comment" then
          (if $a == "Redline handoff" then "handoff"
           elif $a == "Redline stopped at the round cap" then "cap"
           elif ($a | test("^Redline human review [0-9]+ · review by @[^ ]*: ")) then "summary"
           elif (([$a | capture("^<!-- redline:(?<id>[RH][0-9]+-[0-9]+) -->$") | .id] | first) as $id
                 | $id != null and ($b | startswith("**" + $id + "** · ")) and ($c == "" or $c == marker("body-reply"))) then "body-reply"
           else null end)
      elif $where == "issue" then "issue"
      else null end;
def mark($where):
    . as $body | split("\n") as $l | ($l | opening($where)) as $kind
    | if $kind == null then {kind: null, body: $body}
      elif (($l[slot($kind)] // "") | bare) == marker($kind) then {kind: $kind, body: $body}
      elif $kind == "body-reply" then {kind: $kind, body: ($l[0:2] + [marker($kind)] + $l[3:] | join("\n"))}
      else {kind: $kind, body: ($l[0:slot($kind)] + [marker($kind)] + $l[slot($kind):] | join("\n"))} end;
def marked:
    ((. // "") | split("\n")) as $l
    | [("review", "reply", "comment", "issue") as $where | ($l | opening($where)) as $kind
       | select($kind != null and (($l[slot($kind)] // "") | bare) == marker($kind)) | $kind] | first;
def unmarked($kinds):
    . as $body | marked as $kind
    | if $kind == null or ($kinds | index($kind)) == null then $body
      else ($body | split("\n")) as $l
        | (if $kind == "body-reply" then $l[0:2] + [(if ($l[2] | endswith("\r")) then "\r" else "" end)] + $l[3:]
           else $l[0:slot($kind)] + $l[slot($kind) + 1:] end) | join("\n") end;
# Whose a review is (#146). review_round: the round a review's first line names when that line is
# the round alone, else null. whole_review($comments): a review with no marker that holds the
# workflow's whole lines, which is what tells one posted before the marker existed: the first line,
# and its own root inline comment, its own marker below "### Not placed inline", or an empty second
# line and the scope sentence on the third. redline_review($comments): the marker, or whole lines.
# $comments is the pull request's inline comments.
def review_round: [((.body // "") | split("\n")[0] // "" | bare) | capture("^Redline round (?<n>[0-9]+)$") | .n | tonumber] | first;
def whole_review($comments):
    . as $review | ((.body // "") | split("\n") | map(bare)) as $l | review_round as $n
    | $n != null and (
        (($l[1] // "-") == "" and (($l[2] // "") | test("^(Reviewed the whole pull request|Reviewed the fix diff from round |Reviewed only the fix diff from round |Final nit pass: reviewed only |Round [0-9]+ changed no code; reviewed the coverage pass's candidates )")))
        or (($l | index("### Not placed inline")) as $at | $at != null and any($l[$at + 1:][]; test("^<!-- redline:R\($n)-[0-9]+ -->$")))
        or any($comments[]; .in_reply_to_id == null and .pull_request_review_id == $review.id and ((.body // "") | test("^\\*\\*R\($n)-[0-9]+\\*\\* · "))));
def redline_review($comments): ((.body // "") | marked) == "review" or whole_review($comments);
# Whose a reply in a thread is (#146): one that carries the reply's marker, or, with no marker,
# one that opens with a pass's title and its colon and holds the owner the workflow ends every
# reply with ("· decided by: "), which is what tells a reply posted before the marker existed.
def whole_reply: (.body // "") as $body | ($body | split("\n")[0] // "" | bare | test("^Redline (round [0-9]+:( |$)|human review [0-9]+:( |$))")) and ($body | contains("· decided by: "));
def redline_reply: ((.body // "") | marked) == "reply" or whole_reply;
# The human review pass a post names (#146), or null. A reply in a thread names it on its first
# line, when the reply is Redline's. A PR comment names it on its first line when that line is the
# summary's, and on its fourth when it opens as a reply posted as a PR comment does: its finding's
# marker, its header, and an empty line or the reply's marker.
def pass_in_thread: if redline_reply then ([(.body // "") | split("\n")[0] // "" | bare | capture("^Redline human review (?<n>[0-9]+):") | .n | tonumber] | first) else null end;
def pass_in_comment:
    ((.body // "") | split("\n") | map(bare)) as $l | ($l | opening("comment")) as $kind
    | if $kind == "summary" then ($l[0] | capture("^Redline human review (?<n>[0-9]+) ") | .n | tonumber)
      elif $kind == "body-reply" then ([($l[3] // "") | capture("^Redline human review (?<n>[0-9]+):") | .n | tonumber] | first)
      else null end;
# Whose an issue is (#146): one that opens with the issue's marker, or, with no marker, one that
# holds the Why and Proposed fix items every drafted issue has, each at the start of a line, which
# is what tells an issue filed before the marker existed. The Where item is not read: a draft has
# one only for a finding with a file (#157, R1-3).
def whole_issue:
    ((.body // "") | split("\n") | map(bare)) as $l
    | any($l[]; test("^- \\*\\*Why it is not fixed in #[0-9]+:\\*\\* ")) and any($l[]; startswith("- **Proposed fix:** "));
def redline_issue: ((.body // "") | marked) == "issue" or whole_issue;
# The finding an inline comment is (#147): the id its body opens with, where the workflow writes
# it (commentBody), or "". It is the capture place reads a moved comment's id by. A line that
# opens the same way later in a body names nothing.
def finding_id: ((. // "") | capture("^\\*\\*(?<id>R[0-9]+-[0-9]+)\\*\\*") | .id) // "";
# A posted inline comment as post-review and posted-review print one (#147), so the two cannot
# differ: its id, the finding its body opens with, and where it sits. GitHub gives an outdated
# comment, one whose line a later push took out of the diff, a null line and keeps the line it
# was posted on in original_line; that one is printed, as human-review prints it, since the
# workflow takes a number there and refuses the whole answer for a null (#168, R4-1).
def posted_comment: {id, finding: (.body | finding_id), path, line: (.line // .original_line), side, body};
# The pass a reply's line opens with, colon included (#147): "Redline round <n>:" or "Redline
# human review <n>:", followed by a space or the line's end, as opening("reply") reads a reply's
# first line; null for any other line. The line is given bare.
def pass_title: [capture("^(?<t>Redline (round|human review) [0-9]+:)( |$)") | .t] | first;
JQ

# The lines of a review body (#88), shared by the two subcommands that read a round's findings
# off one: prior-findings, and posted-review (#147). jq, put after the marker library.
read -r -d '' LINES <<'JQ' || true
# The lines of a review body by where the workflow writes them (reviewBody in the workflow;
# #88): `listed` are the lines after the first heading and above the first "### Not
# placed inline" after it, where the finding lists are, and `moved` the lines below
# that one, where place puts each moved comment behind its marker. A summary posted
# from 0.5.2 on has no line listed, whatever it reads: until 0.6.1 it is one line,
# before the first heading or, when it opens "### ", that heading itself, so the
# lists are read from the line after it (#167, R3-1), and from 0.6.1 a blockquote
# whose every line begins with ">" (#152). One posted before 0.5.2 can hold a heading
# line, and its lines after that one are listed (#144, R2-2).
def body_lines: ((.body // "") | split("\n") | map(sub("\r$"; ""))) as $l
    | ($l | map(startswith("### ")) | index(true)) as $from
    | if $from == null then {listed: [], moved: []} else
        ([range($from + 1; $l | length) | select($l[.] == "### Not placed inline")] | first) as $cut
        | {listed: $l[$from + 1:($cut // ($l | length))], moved: (if $cut == null then [] else $l[$cut + 1:] end)}
      end;
# The finding lines among them, whatever heading they sit under. The path is in one
# backtick each side, or in the longer run the workflow writes for one that holds a
# backtick, with a space each side when it begins or ends with one. The two spaces are
# taken off only together: the value ends in its line number, so a span that ends in a
# space was padded at both ends, and the leading space of a path is kept (#144, R2-3).
def finding_lines: [.[]
    | capture("^- \\*\\*(?<id>R[0-9]+-[0-9]+)\\*\\* · (?<category>correctness|nit) · (?<severity>high|medium|low) · (?<confidence>confirmed|unconfirmed|likely|unsure) · (?<run>`+)(?<span>.+?)\\k<run> · (?<tail>.*)$")
    | . + (.span | if startswith(" ") and endswith(" ") then .[1:-1] else . end | capture("^(?<file>.+):(?<line>[0-9]+)$"))];
JQ

usage() { sed -n '2,/^$/p' "$0" >&2; exit 2; }

# posted_unmarked <file>: the one line for a body this script posts as written, because it opens
# with none of the workflow's first lines for the subcommand that posts it (#146).
posted_unmarked() {
    echo "redline-gh.sh: $1 opens with none of Redline's first lines; posted without a marker" >&2
}

need_file() {
    if [[ ! -f "$1" ]]; then
        echo "redline-gh.sh: $2 must be a file path, got: $1" >&2
        exit 2
    fi
}

need_int() {
    if ! [[ "$1" =~ ^[0-9]+$ ]]; then
        echo "redline-gh.sh: $2 must be a number, got: $1" >&2
        exit 2
    fi
}

# The temp files `defer` makes, removed on every way out (#97, R1-3): the issue body, and the
# record's next version beside it until it is moved into place. One EXIT trap names both, since a
# later `trap ... EXIT` replaces an earlier one.
defer_body='' defer_tmp=''
defer_cleanup() {
    if [[ -n "$defer_body" ]]; then rm -f "$defer_body"; fi
    if [[ -n "$defer_tmp" ]]; then rm -f "$defer_tmp"; fi
}

# defer_lost <record file> <finding> <entry> <what is wrong>: a write of the record that failed
# after the lookup or the create on GitHub, so the issue opened by then may be in no record: one
# line naming the entry it could not record, never a tool's own message alone, and exit 1 (#97,
# R1-3, R2-1).
defer_lost() {
    echo "redline-gh.sh: $1 $4 when $2's entry is written; not recorded: $3" >&2
    exit 1
}

# defer_record <record file> <finding> <entry>: the record with the finding's entry set, merged
# into the record as the file stands now, not as `defer` read it before the lookup and the create
# on GitHub, so an entry another defer recorded in between is kept (#97, R1-2); written beside
# itself and moved into place, so a reader never sees half a file. Every step that can fail exits
# through defer_lost, which names the entry (#97, R2-1).
defer_record() {
    local current='{}'
    if ! mkdir -p "$(dirname "$1")" || ! defer_tmp="$(mktemp "$(dirname "$1")/.redline-deferred.XXXXXX")"; then
        defer_lost "$1" "$2" "$3" "cannot be written"
    fi
    if [[ -f "$1" ]]; then
        if ! current="$(cat "$1")"; then
            defer_lost "$1" "$2" "$3" "cannot be read"
        fi
    fi
    if ! jq -e --arg id "$2" --argjson e "$3" 'if type == "object" then . + {($id): $e} else error("not an object") end' <<<"$current" > "$defer_tmp" 2>/dev/null; then
        defer_lost "$1" "$2" "$3" "is no JSON object"
    fi
    if ! mv "$defer_tmp" "$1"; then
        defer_lost "$1" "$2" "$3" "cannot be moved into place"
    fi
    defer_tmp=''
}

# defer_print <finding> <entry> <reused>: what `defer` prints for one finding.
defer_print() {
    jq -n --arg id "$1" --argjson e "$2" --argjson reused "$3" \
        '{finding: $id, where: $e.where, number: ($e.number // 0), url: ($e.url // ""), path: $e.path, reused: $reused}'
}

# Every file of the PR as one JSON array, every page of the files endpoint: each item carries
# filename, status, previous_filename and, unless GitHub omits it (binary, or over its per-file
# limit), patch. The whole-PR diff endpoint refuses a PR over 300 files, so every file list comes
# from here, and every anchor but those of a file whose patch is omitted (recover_hunks, #96). An
# older gh without --slurp stops with one line, exit 2.
pr_files() {
    local err pages
    err="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
    if ! pages="$(gh api --paginate --slurp "repos/{owner}/{repo}/pulls/$1/files" 2>"$err")"; then
        if grep -q 'unknown flag: --slurp' "$err"; then
            echo "redline-gh.sh: $(gh --version | head -1) does not know --slurp; Redline needs gh 2.48.0 or newer" >&2
            rm -f "$err"
            exit 2
        fi
        cat "$err" >&2
        rm -f "$err"
        exit 1
    fi
    rm -f "$err"
    jq '[.[][]]' <<<"$pages"
}

# The PR diff built from the per-file patches: the header git would write (previous_filename on
# the a/ side of a rename, /dev/null for an added or removed file), then the patch verbatim, or
# one line saying why there is none: "(no patch: renamed, no text changes)" for a rename GitHub
# counts no changed lines in (`changes` 0), and "(no patch: binary or too large for GitHub)" for
# everything else, a rename that changed included. Takes the pr_files JSON on stdin.
synthesize_diff() {
    jq -r '.[]
        | (if .status == "renamed" and .previous_filename != null then .previous_filename else .filename end) as $a
        | "diff --git a/\($a) b/\(.filename)",
          (if .status == "added" then "--- /dev/null" else "--- a/\($a)" end),
          (if .status == "removed" then "+++ /dev/null" else "+++ b/\(.filename)" end),
          (if .patch != null then .patch
           elif .status == "renamed" and (.changes // 0) == 0 then "(no patch: renamed, no text changes)"
           else "(no patch: binary or too large for GitHub)" end)'
}

# The files a comment of the review names whose patch the listing omits though their text changed
# (`changes` above 0; a binary file and a rename with nothing changed have `changes` 0 and no
# hunks to find), one per line as "path<TAB>previous path", the second empty unless renamed (#96).
# Takes the pr_files JSON on stdin; $1 is the review file.
wanted_files() {
    jq -r --slurpfile review "$1" '
        ([$review[0].comments[].path] | unique) as $named
        | .[] | select(.patch == null and (.changes // 0) > 0)
        | select(.filename as $f | $named | index($f) != null)
        | [.filename, (if .status == "renamed" then (.previous_filename // "") else "" end)] | join("\t")'
}

# diff_sections <wanted> <diff>: the hunks of the files <wanted> lists (a path per line, before the
# first tab) as a unified diff holds them, in the stream diff_positions reads: one line
# "@@@redline-file<TAB>path", then that file's hunks. A section's path is read from its "+++ b/"
# line, or "--- a/" for a removed file, while still in the section's header, so a hunk line that
# looks like one is never taken for it; a section without hunks (a binary file) prints nothing.
# <wanted> is never empty: recover_hunks returns before this when it is.
# A hunk line is the diff's bytes as they are, a NUL included where awk keeps one (GNU awk and
# mawk do; macOS's awk drops it), so every reader of the stream reads it as text, grep with -a:
# grep takes a file holding a NUL for binary and prints no marker (#112, R2-1).
diff_sections() {
    awk -F'\t' '
        NR == FNR { want[$1] = 1; next }
        /^diff --git / { header = 1; emit = 0; path = ""; old = ""; next }
        header && /^--- a\// { old = substr($0, 7); sub(/\t$/, "", old); next }
        header && /^\+\+\+ b\// { path = substr($0, 7); sub(/\t$/, "", path); next }
        header && /^\+\+\+ \/dev\/null/ { path = old; next }
        header && /^@@ / { header = 0; if (path in want) { emit = 1; print "@@@redline-file\t" path } }
        emit && !header { print }
    ' "$1" "$2"
}

# recover_hunks <pr> <pr_files JSON> <review file> <out>: the hunks of the wanted files, from a
# source other than the listing, written to <out> in the stream diff_positions reads (#96). GitHub
# omits a patch over about 100 KiB from the listing and still takes a comment on the file's lines.
# With no wanted file nothing is called and <out> is empty. Otherwise, in order:
# 1. The whole-PR diff: the pull request's own endpoint under the diff media type, one call
#    however many files are wanted, made only when the listing counts 300 files or fewer (past
#    that GitHub refuses it). These are GitHub's own hunks.
# 2. For a file still without hunks (a PR over 300 files, a refused call, a section the diff does
#    not hold): this clone. One call reads the base and head shas; when both commits and their
#    merge base are here (a shallow clone can hold the two tips and not their common ancestor),
#    `git diff` of that merge base against the head for that path, and for a rename its previous
#    path, gives the hunks, measured byte-identical to GitHub's whole diff. Its flags are pinned
#    (algorithm, context, prefixes, rename detection, no external diff, no textconv, no order
#    file: git ends a diff whose diff.orderFile it cannot read, and a relative one is read
#    against the repository root, #112, R4-4, and every file read as text: the listing counts
#    the file's changed lines, while git's own binary test follows attributes and
#    core.bigFileThreshold, #112, R2-2), and it runs with GIT_DIFF_OPTS unset, which git lets
#    override -U (#112, R1-4), and with GIT_ATTR_SOURCE unset, which ends the diff when it
#    names a tree this repository does not hold (#112, round 4), so the user's git
#    configuration and environment cannot move a hunk: every diff.* and core.* key, attribute
#    source and variable git 2.54 documents was set against this call, and the round 4 spec of
#    #112 holds the table. The paths are literal, never patterns, with every other global
#    pathspec setting unset (GIT_GLOB_PATHSPECS, GIT_NOGLOB_PATHSPECS, GIT_ICASE_PATHSPECS): git
#    refuses --literal-pathspecs beside glob or icase and exits, which left every such file
#    without hunks (#112, R3-1).
#    A diff header quotes a path that holds a byte outside ASCII ("b/lib/\345\220\215.txt"), which
#    step 1 does not match, so such a file is found here, where git is told not to quote it. A
#    path git quotes regardless (a tab, a newline, a quote or a backslash in it) is found by
#    neither and stays without hunks.
# Neither source failing is an error: the file stays without hunks, and place_comments says why
# its comments are in the body.
recover_hunks() {
    local wanted whole count found missing shas base head fork one path prev
    : > "$4"
    wanted="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
    wanted_files "$3" <<<"$2" > "$wanted"
    if [[ ! -s "$wanted" ]]; then
        rm -f "$wanted"
        return 0
    fi
    count="$(jq 'length' <<<"$2")"
    if [[ "$count" -le 300 ]]; then
        whole="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        if gh api "repos/{owner}/{repo}/pulls/$1" -H "Accept: application/vnd.github.diff" > "$whole" 2>/dev/null; then
            diff_sections "$wanted" "$whole" >> "$4"
        fi
        rm -f "$whole"
    fi
    found="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
    missing="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
    { grep -a $'^@@@redline-file\t' "$4" || true; } | cut -f2 > "$found"
    awk -F'\t' -v found="$found" 'BEGIN { while ((getline line < found) > 0) have[line] = 1 } !($1 in have)' "$wanted" > "$missing"
    if [[ -s "$missing" ]] && shas="$(gh api "repos/{owner}/{repo}/pulls/$1" --jq '.base.sha, .head.sha' 2>/dev/null)"; then
        base="$(sed -n 1p <<<"$shas")"
        head="$(sed -n 2p <<<"$shas")"
        if [[ "$base" =~ ^[0-9a-f]{40,64}$ && "$head" =~ ^[0-9a-f]{40,64}$ ]] \
            && git cat-file -e "$base^{commit}" 2>/dev/null && git cat-file -e "$head^{commit}" 2>/dev/null \
            && fork="$(git merge-base "$base" "$head" 2>/dev/null)"; then
            one="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
            while IFS=$'\t' read -r path prev; do
                if env -u GIT_DIFF_OPTS -u GIT_GLOB_PATHSPECS -u GIT_NOGLOB_PATHSPECS -u GIT_ICASE_PATHSPECS -u GIT_ATTR_SOURCE \
                    git --literal-pathspecs -c core.quotepath=off diff --diff-algorithm=myers -U3 --inter-hunk-context=0 --indent-heuristic -M -O/dev/null \
                    --no-color --no-ext-diff --no-textconv --text --src-prefix=a/ --dst-prefix=b/ \
                    "$fork" "$head" -- "$path" ${prev:+"$prev"} > "$one" 2>/dev/null; then
                    diff_sections "$missing" "$one" >> "$4"
                fi
            done < "$missing"
            rm -f "$one"
        fi
    fi
    rm -f "$wanted" "$found" "$missing"
}

# Every position an inline comment may sit on: the added, removed and context lines of each
# file's patch, one per line as "path<TAB>side<TAB>line". GitHub resolves a comment on `line` of
# `side` (RIGHT: the new file, LEFT: the old) only inside a hunk; a context line is on both sides.
# Takes the pr_files JSON on stdin and, as $1, the hunks recover_hunks found for the files the
# listing gives no patch for; a file with neither has no position.
diff_positions() {
    { jq -r '.[] | select(.patch != null) | "@@@redline-file\t\(.filename)", .patch'; cat "$1"; } | awk '
        /^@@@redline-file\t/ { path = substr($0, 17); inhunk = 0; next }
        /^@@ / {
            split($2, old, ","); split($3, new, ",")
            oldline = substr(old[1], 2) + 0; newline = substr(new[1], 2) + 0
            inhunk = 1; next
        }
        !inhunk { next }
        /^\\ No newline/ { next }
        /^\+/ { print path "\tRIGHT\t" newline; newline++; next }
        /^-/ { print path "\tLEFT\t" oldline; oldline++; next }
        { print path "\tRIGHT\t" newline; print path "\tLEFT\t" oldline; newline++; oldline++ }
    '
}

# The review file with every comment GitHub could not anchor moved into the body: prints
# {body, comments, moved}. `side` defaults to RIGHT, as post-review sends it. A moved comment
# sits behind <!-- redline:<id> --> (its id from the leading **R1-2** of its body), so a later
# round can reply to it with an issue comment that quotes the marker. $1 is the pr_files JSON, $2
# the review file, $3 the hunks recover_hunks found. The rest is post-review's, after a refusal:
# $4 a file listing the paths GitHub took no comment on, $5 1 to place from the listing's patches
# only, and $6 GitHub's message for the refusal that caused that.
# The moved comments are grouped by why they could not be anchored, each group under one line
# that says so, in this order, the comments of a group in the review's order (#96): the file is
# not in the pull request; the line is outside the file's hunks; the file is binary (no patch and
# `changes` 0 in the listing); it was renamed with nothing changed (the same, status renamed); no
# source gave its patch (the listing, the whole diff, the clone). Two more follow a refused post:
# GitHub took no comment on the file ($4), listed before the missing patch; and, last, the file's
# hunks came from a source and GitHub refused the review that used them ($5). `moved` keeps the
# review's order.
# Returns non-zero when a step fails, with nothing more printed than the step's own message: a
# caller that captures the output reads the status too, since a step that fails can leave the
# last one a well-formed placement to print (an empty kinds file reads as every file absent,
# #112, R4-5).
place_comments() {
    # The positions go through a file: on a PR of hundreds of files the list is megabytes, past
    # what --argjson may carry on the command line ("Argument list too long"). So does the kind
    # of each file, which grows with the listing.
    local positions kinds recovered status=0 large="${4:-/dev/null}" only="${5:-0}" message="${6:-}"
    positions="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
    kinds="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
    recovered="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
    diff_positions "$3" <<<"$1" | jq -R -s 'split("\n") | map(select(length > 0))' > "$positions" \
        || { rm -f "$positions" "$kinds" "$recovered"; return 1; }
    { grep -a $'^@@@redline-file\t' "$3" || true; } | cut -f2 > "$recovered" \
        || { rm -f "$positions" "$kinds" "$recovered"; return 1; }
    jq --rawfile recovered "$recovered" --rawfile large "$large" --arg only "$only" '
        def set: split("\n") | map(select(length > 0) | {key: ., value: true}) | from_entries;
        ($recovered | set) as $found
        | ($large | set) as $refused
        | map({key: .filename, value: (
            if .patch != null then "hunks"
            elif (.changes // 0) == 0 then (if .status == "renamed" then "renamed" else "binary" end)
            elif $refused[.filename] == true then "toolarge"
            elif $found[.filename] == true then (if $only == "1" then "refused" else "hunks" end)
            else "nopatch" end)}) | from_entries' <<<"$1" > "$kinds" \
        || { rm -f "$positions" "$kinds" "$recovered"; return 1; }
    jq --slurpfile positions "$positions" --slurpfile kinds "$kinds" \
        --arg absent "The file is not in this pull request:" \
        --arg offhunk "The line is not in the pull request's diff:" \
        --arg binary "The file is binary and has no hunks:" \
        --arg renamed "The file was renamed with no text changes and has no hunks:" \
        --arg toolarge "GitHub takes no comment on a diff this large:" \
        --arg nopatch "The file's patch could not be had from GitHub's listing, its whole diff or this clone:" \
        --arg refused "GitHub refused a review that placed comments through its whole diff or this clone ($message), so these comments, on files its listing gives no patch for, are here:" '
        ($positions[0] | map({key: ., value: true}) | from_entries) as $ok
        | $kinds[0] as $kind
        | [["absent", $absent], ["offhunk", $offhunk], ["binary", $binary], ["renamed", $renamed], ["toolarge", $toolarge], ["nopatch", $nopatch], ["refused", $refused]] as $causes
        | def key: .path + "\t" + (.side // "RIGHT") + "\t" + (.line | tostring);
        def id: (.body | capture("^\\*\\*(?<id>R[0-9]+-[0-9]+)\\*\\*") | .id) // "";
        def placed: $kind[(.path // "")] == "hunks" and $ok[key] == true;
        def cause: ($kind[(.path // "")] // "absent") as $k | if $k == "hunks" then "offhunk" else $k end;
        # A path and its line as code, as inCode in the workflow writes a value (#88): a run of
        # backticks one longer than the longest run in it, with a space each side when it begins
        # with a backtick, so a path that holds one stays one code span. It never ends with one:
        # it ends in the line number. A line break in the path is written as a space, as inCode
        # writes one, so the path line stays one line (#144, R1-4).
        def in_code: gsub("\r\n?|\n"; " ") | ([match("`+"; "g").length] | max // 0) as $longest
            | (if startswith("`") then " " else "" end) as $pad
            | ("`" * ($longest + 1)) + $pad + . + $pad + ("`" * ($longest + 1));
        def block: (if id == "" then "" else "<!-- redline:" + id + " -->\n" end) + (.path + ":" + (.line | tostring) | in_code) + "\n\n" + .body;
        (.comments | map(select(placed))) as $placed
        | (.comments | map(select(placed | not))) as $moved
        | {
            body: (if ($moved | length) == 0 then .body
                   else .body + "\n\n### Not placed inline\n\n" + ([$causes[] | . as $c | ($moved | map(select(cause == $c[0]))) | select(length > 0) | $c[1] + "\n\n" + (map(block) | join("\n\n"))] | join("\n\n")) end),
            comments: ($placed | map(.side = (.side // "RIGHT"))),
            moved: ($moved | map({id: id, path, line, side: (.side // "RIGHT")}))
          }' "$2" || status=$?
    rm -f "$positions" "$kinds" "$recovered"
    return "$status"
}

# Every review thread of PR $1 as the `threads` list: the pages slurped into a temp file (a PR of
# hundreds of threads is megabytes), one jq pass. Returns 1 when gh fails, with gh's own error.
review_threads() {
    local pages
    pages="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
    if ! gh api graphql --paginate --slurp -F owner='{owner}' -F name='{repo}' -F number="$1" -f query="$THREADS_QUERY" > "$pages"; then
        rm -f "$pages"
        return 1
    fi
    jq '[.[].data.repository.pullRequest.reviewThreads.nodes[]
         | {id, resolved: .isResolved, path, line, comments: [.comments.nodes[] | {id: .databaseId, user: (.author.login // "")}]}]
        | sort_by(.path, (.line // 0), .comments[0].id)' "$pages"
    rm -f "$pages"
}

# redline_rounds <pr>: the round of every review on the pull request that is Redline's (#146), as
# a JSON array of numbers. The reviews and the inline comments reach jq through files, since both
# grow with the pull request. Returns 2 when gh fails, with gh's own error.
redline_rounds() {
    local reviews comments status=0
    reviews="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
    comments="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
    if gh api --paginate --slurp "repos/{owner}/{repo}/pulls/$1/reviews" | jq '[.[][]]' > "$reviews" \
        && gh api --paginate --slurp "repos/{owner}/{repo}/pulls/$1/comments" | jq '[.[][]]' > "$comments"; then
        jq -cn --slurpfile reviews "$reviews" --slurpfile comments "$comments" \
            "$MARKS"'$comments[0] as $c | [$reviews[0][] | select(redline_review($c)) | review_round]' || status=2
    else
        status=2
    fi
    rm -f "$reviews" "$comments"
    return "$status"
}

cd "$(git rev-parse --show-toplevel)"

cmd="${1:-}"
[[ -n "$cmd" ]] || usage
shift

case "$cmd" in
    pr)
        [[ $# -eq 1 ]] || usage
        need_int "$1" "pr number"
        gh pr view "$1" --json number,title,body,state,baseRefName,headRefName,headRefOid,url
        ;;

    diff)
        [[ $# -eq 1 ]] || usage
        need_int "$1" "pr number"
        # pr_files' temp file is made in one folder the EXIT trap removes, so an interrupt while
        # the files are read leaves none behind (#157, R1-4).
        scratch="$(mktemp -d "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        trap 'rm -rf "$scratch"' EXIT
        TMPDIR="$scratch"
        all="$(pr_files "$1")"
        synthesize_diff <<<"$all"
        ;;

    pr-comments)
        [[ $# -eq 1 ]] || usage
        need_int "$1" "pr number"
        # Printed here, from gh's JSON, in the layout `gh pr view --comments` prints (#146): in
        # gh's own text a body's lines cannot be told from the lines around it (a "--" line or a
        # header line can sit inside a body), and the marker comes off one line of a body only.
        # Measured byte-identical to gh's text on 46 pull requests; a review by the Copilot
        # reviewer is the one difference found, where gh prints a display name for the login.
        # A review not yet submitted is left out: only its author's account sees it, whatever
        # gh's own text does with it (#157, R1-5).
        gh pr view "$1" --json comments,reviews | jq -r "$MARKS"'
            def status: if .kind == "comment" then "none" else (.state | ascii_downcase | gsub("_"; " ")) end;
            [(.comments[] | select(.isMinimized | not) | . + {kind: "comment", at: .createdAt, posted: ["handoff", "cap", "summary", "body-reply"]}),
             (.reviews[] | select(.state != "PENDING" and ((.body // "") != "" or .state != "COMMENTED")) | . + {kind: "review", at: .submittedAt, posted: ["review"]})]
            | sort_by(.at)
            | .[] | .posted as $posted | "author:\t\(.author.login // "")\nassociation:\t\(.authorAssociation | ascii_downcase)\nedited:\t\(.includesCreatedEdit)\nstatus:\t\(status)\n--\n\(.body | unmarked($posted))\n--"'
        ;;

    issues-search)
        [[ $# -eq 1 ]] || usage
        gh issue list --state open --search "$1"
        ;;

    review-comments)
        [[ $# -eq 1 ]] || usage
        need_int "$1" "pr number"
        gh api --paginate --slurp "repos/{owner}/{repo}/pulls/$1/comments" \
            | jq "$MARKS"'[.[][] | {id, path, line, side, body: (.body | unmarked(["reply"])), in_reply_to_id, pull_request_review_id}]'
        ;;

    files)
        [[ $# -eq 1 ]] || usage
        need_int "$1" "pr number"
        # pr_files' temp file is made in one folder the EXIT trap removes, so an interrupt while
        # the files are read leaves none behind (#157, R1-4).
        scratch="$(mktemp -d "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        trap 'rm -rf "$scratch"' EXIT
        TMPDIR="$scratch"
        all="$(pr_files "$1")"
        jq '[.[].filename]' <<<"$all"
        ;;

    login)
        [[ $# -eq 0 ]] || usage
        gh api user --jq .login
        ;;

    place)
        [[ $# -eq 2 ]] || usage
        need_int "$1" "pr number"
        need_file "$2" "review json"
        # Every temp file of this subcommand, the ones pr_files, recover_hunks and place_comments
        # make included, is made in one folder the EXIT trap removes, made before the listing is
        # read, so a run that fails or is interrupted leaves none behind (#112, R1-2, R2-3).
        scratch="$(mktemp -d "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        trap 'rm -rf "$scratch"' EXIT
        TMPDIR="$scratch"
        all="$(pr_files "$1")"
        hunks="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        recover_hunks "$1" "$all" "$2" "$hunks"
        place_comments "$all" "$2" "$hunks"
        ;;

    has-review)
        [[ $# -eq 2 ]] || usage
        need_int "$1" "pr number"
        need_int "$2" "round"
        # The round is the first line of a review that is Redline's (#146), where the workflow
        # writes it (#88). A later line can be free text, and so can a first line that only
        # opens with the words.
        # redline_rounds' temp files are made in one folder the EXIT trap removes, so an interrupt
        # while the lists are read leaves none behind (#157, R1-4).
        scratch="$(mktemp -d "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        trap 'rm -rf "$scratch"' EXIT
        TMPDIR="$scratch"
        rounds="$(redline_rounds "$1")" || exit 2
        if jq -e --arg round "$2" 'index($round | tonumber) != null' <<<"$rounds" >/dev/null; then
            exit 0
        fi
        exit 1
        ;;

    last-round)
        [[ $# -eq 1 ]] || usage
        need_int "$1" "pr number"
        # redline_rounds' temp files are made in one folder the EXIT trap removes, so an interrupt
        # while the lists are read leaves none behind (#157, R1-4).
        scratch="$(mktemp -d "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        trap 'rm -rf "$scratch"' EXIT
        TMPDIR="$scratch"
        rounds="$(redline_rounds "$1")" || exit 2
        jq 'max // 0' <<<"$rounds"
        ;;

    posted-review)
        [[ $# -eq 2 ]] || usage
        need_int "$1" "pr number"
        need_int "$2" "round"
        # The round's review as post-review printed it (#147), for a post that has-review skipped:
        # the review carries the review's marker at its position (#146), its comments are its own
        # root inline comments, by GitHub's review id, each with the finding its body opens with,
        # and a moved finding is one the body lists that has no such comment and whose marker
        # sits below "### Not placed inline", as prior-findings reads one (#88). Nothing is taken
        # by its shape from another review, a reply or a later line. Only the marker tells the
        # review, as in replied and commented: a run reads back only what it posted, and a run
        # never crosses a version. has-review also takes a review with no marker that holds the
        # workflow's whole lines, so for such a review it exits 0 and this read exits 1: the
        # comments of a teammate's review written as a round are never handed on as the round's
        # findings (#168, round 4).
        # The temp files are made in one folder the EXIT trap removes, so an interrupt while the
        # lists are read leaves none behind (#157, R1-4).
        scratch="$(mktemp -d "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        trap 'rm -rf "$scratch"' EXIT
        TMPDIR="$scratch"
        reviews_file="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        comments_file="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        gh api --paginate --slurp "repos/{owner}/{repo}/pulls/$1/reviews" | jq '[.[][]]' > "$reviews_file" || exit 2
        gh api --paginate --slurp "repos/{owner}/{repo}/pulls/$1/comments" | jq '[.[][]]' > "$comments_file" || exit 2
        posted="$(jq -n --slurpfile reviews "$reviews_file" --slurpfile comments "$comments_file" --argjson round "$2" "$MARKS$LINES"'
            $comments[0] as $all
            | ([$reviews[0][] | select(((.body // "") | marked) == "review" and review_round == $round)] | sort_by(.id) | first) as $r
            | if $r == null then empty else
                ($r | body_lines) as $b
                | [$all[] | select(.in_reply_to_id == null and .pull_request_review_id == $r.id and ((.body // "") | test("^\\*\\*R\($round)-[0-9]+\\*\\* · ")))] as $own
                | {review_id: $r.id, html_url: ($r.html_url // ""),
                   comments: ($own | map(posted_comment)),
                   moved: [($b.listed | finding_lines)[] | .id as $id
                           | select(($own | any(.body | startswith("**" + $id + "** · "))) | not)
                           | select($b.moved | index("<!-- redline:" + $id + " -->") != null)
                           | {id: $id}]}
              end')" || exit 2
        if [[ -z "$posted" ]]; then
            echo "redline-gh.sh: no Redline round $2 review on pull request $1 carries the review's marker (a round posted before 0.5.3, or written by hand, has none)" >&2
            exit 1
        fi
        printf '%s\n' "$posted"
        ;;

    replied)
        [[ $# -eq 3 ]] || usage
        need_int "$1" "pr number"
        need_int "$2" "comment id"
        need_file "$3" "reply file"
        # Whether the pass already replied in the thread (#147): a reply under the comment that
        # carries the reply's marker at its position (#146) and whose first line opens with the
        # title the file's first line opens with. Only the marker counts, as in commented: a run
        # reads back only what it posted, and a run never crosses a version, so a reply with no
        # marker is never one, a teammate's that holds the workflow's whole lines included (#168,
        # R4-2). The title is read from the file, as reply reads the kind from it, so nothing is
        # named twice. A line that opens that way later in a reply and another pass's reply are
        # not one.
        title="$(jq -Rrs "$MARKS"'(split("\n")[0] // "" | bare | pass_title) // ""' "$3")"
        if [[ -z "$title" ]]; then
            echo "redline-gh.sh: $3 opens with no pass's title (Redline round <n>: or Redline human review <n>:); nothing to look for" >&2
            exit 2
        fi
        comments="$(gh api --paginate --slurp "repos/{owner}/{repo}/pulls/$1/comments")" || exit 2
        jq -c --argjson comment "$2" --arg title "$title" "$MARKS"'
            [.[][] | select(.in_reply_to_id == $comment and (((.body // "") | marked) == "reply"))
             | select(((.body // "") | split("\n")[0] // "" | bare | pass_title) == $title)
             | .id] | {comment: $comment, id: (max // 0)}' <<<"$comments"
        ;;

    commented)
        [[ $# -eq 2 ]] || usage
        need_int "$1" "pr number"
        need_file "$2" "comment file"
        # Whether the file is already posted as a PR comment (#147). The kind is read off the
        # file's opening, as comment reads it, and only a comment that carries that kind's marker
        # at its position counts (#146): a run reads back only what it posted, and a run never
        # crosses a version. A reply posted as a PR comment is told by its own lines at their
        # positions, the finding's marker, its header and the pass's title opening the fourth,
        # whatever the text after it; the title is needed because a later pass answers the same
        # finding behind the same two lines. A handoff, a cap-hit comment and a summary are told
        # by their whole text, the marker taken off, each line read without the carriage return
        # GitHub's line ends leave on it, and the line ends at the end aside: an earlier run's
        # handoff opens as this run's does, and a comment saved in GitHub's web editor keeps a
        # carriage return on every line (#168, R1-1).
        kind="$(jq -Rrs "$MARKS"'(split("\n")) as $l | ($l | opening("comment")) as $kind
            | if $kind == "body-reply" and ((($l[3] // "") | bare | pass_title) == null) then "untitled" else ($kind // "") end' "$2")"
        case "$kind" in
            "")
                echo "redline-gh.sh: $2 opens as none of the comments Redline posts; nothing to look for" >&2
                exit 2
                ;;
            untitled)
                echo "redline-gh.sh: $2 is a reply posted as a PR comment whose fourth line opens with no pass's title; nothing to look for" >&2
                exit 2
                ;;
        esac
        comments="$(gh api --paginate --slurp "repos/{owner}/{repo}/issues/$1/comments")" || exit 2
        jq -c --rawfile file "$2" --arg kind "$kind" "$MARKS"'
            def ends: if endswith("\n") or endswith("\r") then .[:-1] | ends else . end;
            ($file | split("\n") | map(bare)) as $f
            | [.[][] | (.body // "") as $body | select(($body | marked) == $kind)
               | select(if $kind == "body-reply"
                        then ($body | split("\n") | map(bare)) as $l
                            | $l[0] == $f[0] and $l[1] == $f[1] and (($l[3] // "") | pass_title) == ($f[3] | pass_title)
                        else ($body | unmarked([$kind]) | ends | split("\n") | map(bare)) == ($file | ends | split("\n") | map(bare)) end)]
            | {posted: (length > 0)}' <<<"$comments"
        ;;

    prior-findings)
        [[ $# -eq 1 ]] || usage
        need_int "$1" "pr number"
        # The three lists grow with the PR, so they reach jq through files, never the command line.
        reviews_file="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        comments_file="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        issues_file="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        trap 'rm -f "$reviews_file" "$comments_file" "$issues_file"' EXIT
        gh api --paginate --slurp "repos/{owner}/{repo}/pulls/$1/reviews" | jq '[.[][]]' > "$reviews_file" || exit 2
        gh api --paginate --slurp "repos/{owner}/{repo}/pulls/$1/comments" | jq '[.[][]]' > "$comments_file" || exit 2
        gh api --paginate --slurp "repos/{owner}/{repo}/issues/$1/comments" | jq '[.[][]]' > "$issues_file" || exit 2
        jq -n --slurpfile reviews "$reviews_file" --slurpfile comments "$comments_file" --slurpfile issues "$issues_file" "$MARKS$LINES"'
            # The disposition a reply states, by the fixed wording replyBody in the workflow writes.
            # A decline opens "declined:" and a space or the end of the line (#93); a reply that only
            # mentions one is decided. The
            # person a repository rule leaves a finding to is named by login since #93, or as "the
            # person running Redline" when the run had none; "the author" is the wording before it,
            # and a human review pass with no login writes it in the rule tail of a final nit pass
            # too (#94, R1-3). A login may hold an underscore, as an Enterprise Managed User login
            # does (#94, R2-1).
            def classify:
                if startswith("fixed in ") then "fixed"
                elif startswith("mitigated") or startswith("deferred") then "deferred"
                elif test("^declined:( |\r?\n|\r?$)") then "declined"
                elif startswith("not acted on in this run.") then "dropped"
                elif startswith("not changed in this round.") then "not-changed"
                elif startswith("carried forward as R") then "carried"
                elif startswith("left to the author") then "left"
                elif test("^left to (@[A-Za-z0-9_-]+|the person running Redline) under repository rule ") then "left"
                elif startswith("resolved; first reported as ") then "fixed"
                else "decided" end;
            ($comments[0]) as $all
            | ($issues[0]) as $issue_comments
            | [$reviews[0][] | select(redline_review($all)) | . as $r | review_round as $n | body_lines as $b
                | ($b.listed | finding_lines)[] | . as $f
                | ($f.tail | capture("^(?<title>.*?)(?<decision> · needs a decision)?(?<carried> · first reported as (?<from>R[0-9]+-[0-9]+))?(?<rule> · (yours|left to (@[A-Za-z0-9_-]+|the person running Redline|the author)) under rule [a-z][a-z0-9-]*)?$")) as $t
                | ($all | map(select(.in_reply_to_id == null and .pull_request_review_id == $r.id and ((.body // "") | startswith("**" + $f.id + "** · ")))) | first) as $root
                # A finding has its own comment (#88): that root comment of its review, or its
                # marker among the lines place moved. A line with neither is free text.
                | select($root != null or ($b.moved | index("<!-- redline:" + $f.id + " -->") != null))
                | ($root.id // 0) as $cid
                | (if $cid > 0
                   then ($all | map(select(.in_reply_to_id == $cid and ((.body // "") | test("^Redline round [0-9]+:( |\r?\n|\r?$)")) and redline_reply)) | sort_by(.id) | last)
                   else ($issue_comments | map(select((.body // "") | test("^<!-- redline:" + $f.id + " -->\n\\*\\*" + $f.id + "\\*\\* · [^\n]*from the Redline round " + ($n | tostring) + " review body\n"))) | sort_by(.id) | last)
                   end) as $reply
                # A reply is read by its place (#144, R1-2): from its first line, or from its fourth
                # behind a marker (an issue comment), with its round prefix taken off there once,
                # and without the marker the script wrote on it (#146).
                | {id: $f.id, round: $n, review_id: $r.id, category: $f.category, severity: $f.severity, confidence: $f.confidence,
                   file: $f.file, line: ($f.line | tonumber), title: $t.title, comment_id: $cid, body: ($root.body // ""),
                   reply: (if $reply == null then null else {id: $reply.id, body: ($reply.body | unmarked(["reply", "body-reply"]) | split("\n") | (if (.[0] // "") | startswith("<!-- redline:") then .[3:] else . end) | join("\n") | sub("^Redline round [0-9]+:( |(?=\r?\n)|\r?$)"; ""))} end),
                   carried_from: ($t.from // ""), carried_to: "", disposition: ""}] as $list
            | $list | map(. as $p
                | ($list | map(select(.carried_from == $p.id)) | first) as $later
                | (if $p.reply == null then "none" else ($p.reply.body | classify) end) as $d
                | .carried_to = (if $later != null then $later.id elif $d == "carried" then ($p.reply.body | capture("carried forward as (?<to>R[0-9]+-[0-9]+)") | .to) else "" end)
                | .disposition = (if $later != null then "carried" else $d end))
            | sort_by(.round, (.id | capture("-(?<k>[0-9]+)$") | .k | tonumber))'
        ;;

    human-review)
        [[ $# -eq 2 ]] || usage
        need_int "$1" "pr number"
        selector="$2"
        me=""
        case "$selector" in
            latest) me="$(gh api user --jq .login)" || exit 2 ;;
            @?*) ;;
            *)
                if ! [[ "$selector" =~ ^[0-9]+$ ]]; then
                    echo "redline-gh.sh: the selector must be a review id, @login or latest, got: $selector" >&2
                    exit 2
                fi
                ;;
        esac
        # The three lists grow with the PR, so they reach jq through files, never the command line.
        reviews_file="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        comments_file="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        issues_file="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        trap 'rm -f "$reviews_file" "$comments_file" "$issues_file"' EXIT
        gh api --paginate --slurp "repos/{owner}/{repo}/pulls/$1/reviews" | jq '[.[][]]' > "$reviews_file" || exit 2
        gh api --paginate --slurp "repos/{owner}/{repo}/pulls/$1/comments" | jq '[.[][]]' > "$comments_file" || exit 2
        gh api --paginate --slurp "repos/{owner}/{repo}/issues/$1/comments" | jq '[.[][]]' > "$issues_file" || exit 2
        jq -n --slurpfile reviews "$reviews_file" --slurpfile comments "$comments_file" --slurpfile issues "$issues_file" --arg selector "$selector" --arg me "$me" "$MARKS"'
            # Whose a review and a reply are is the library'"'"'s to say (#146): redline_review and
            # redline_reply, by the marker or, with none, by the workflow'"'"'s whole lines.
            def mine: redline_review($comments[0]);
            # The comments a reply names, read off its last line (empty lines after it aside),
            # where the workflow writes the marker (#88): one earlier in the reply is free text.
            def answers: ((.body // "") | split("\n") | map(sub("\r$"; "") | select(test("^[ \t]*$") | not)) | last // "") as $last
                | ([$last | capture("^<!-- redline:answers (?<ids>[0-9 ]+) -->$") | .ids] | first) as $s
                | if $s == null then null else [$s | splits(" +") | select(. != "") | tonumber] end;
            ($reviews[0] | map(select(mine) | .id)) as $redline_ids
            | ([$issues[0][] | (.body // "") | capture("^<!-- redline:H[0-9]+-[0-9]+ -->\\s+\\*\\*H[0-9]+-[0-9]+\\*\\* · from review (?<id>[0-9]+) by @") | .id | tonumber] | unique) as $answered_bodies
            | def open_body: (.body // "") != "" and (.id as $r | $answered_bodies | index($r) | not);
            ($comments[0] | map(. + {thread_id: (.in_reply_to_id // .id), login: (.user.login // "")})) as $all
            | ($all | map(select(redline_reply) | . + {answers: answers})) as $replies
            | ($all | map(select(
                  (.pull_request_review_id as $r | $redline_ids | index($r) | not)
                  and (redline_reply | not)
                  and (. as $c | any($replies[]; .thread_id == $c.thread_id and (if .answers == null then .id > $c.id else any(.answers[]; . == $c.id) end)) | not)))) as $open
            | ($reviews[0] | map(select(mine | not))) as $humans
            | (if $selector == "latest" then
                  ($humans
                   | map(select((.user.login // "") != $me and (open_body or (.id as $r | any($open[]; .pull_request_review_id == $r)))))
                   | sort_by(.submitted_at, .id) | last) as $r
                  | if $r == null then null else {kind: "id", id: $r.id} end
               elif ($selector | startswith("@")) then {kind: "login", login: ($selector[1:] | ascii_downcase)}
               else {kind: "id", id: ($selector | tonumber)} end) as $pick
            | if $pick == null then {selector: $selector, reviews: [], body: null, comments: []} else
              (if $pick.kind == "id" then ($open | map(select(.pull_request_review_id == $pick.id)))
               else ($open | map(select((.login | ascii_downcase) == $pick.login))) end
               | sort_by(.path, (.line // .original_line // 0), .id)) as $picked
              | (if $pick.kind == "id" then ($humans | map(select(.id == $pick.id and open_body)) | first)
                 else ($humans | map(select(((.user.login // "") | ascii_downcase) == $pick.login and open_body)) | sort_by(.submitted_at, .id) | last) end) as $with_body
              | ([$picked[].pull_request_review_id] + (if $with_body == null then [] else [$with_body.id] end) | unique) as $ids
              | {
                  selector: $selector,
                  reviews: ($humans | map(select(.id as $r | $ids | index($r) != null)) | sort_by(.id) | map({id, user: (.user.login // ""), state, body: (.body // ""), submitted_at})),
                  body: (if $with_body == null then null else {review_id: $with_body.id, user: ($with_body.user.login // ""), text: $with_body.body} end),
                  comments: ($picked | map({id, thread_id, review_id: .pull_request_review_id, user: .login, path, line: (.line // .original_line), side: (.side // "RIGHT"), body, in_reply_to_id, created_at}))
                }
              end'
        ;;

    threads)
        [[ $# -eq 1 ]] || usage
        need_int "$1" "pr number"
        # review_threads' temp file is made in one folder the EXIT trap removes, so an interrupt
        # while the threads are read leaves none behind (#157, R1-4).
        scratch="$(mktemp -d "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        trap 'rm -rf "$scratch"' EXIT
        TMPDIR="$scratch"
        review_threads "$1" || exit 2
        ;;

    last-human-review)
        [[ $# -eq 1 ]] || usage
        need_int "$1" "pr number"
        # The line the workflow writes the pass on (#88), in a post that is Redline's (#146): the
        # first of a reply in a thread and of the summary, the fourth of a reply posted as an
        # issue comment. The two lists grow with the PR, so they reach jq through files.
        comments_file="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        issues_file="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        trap 'rm -f "$comments_file" "$issues_file"' EXIT
        gh api --paginate --slurp "repos/{owner}/{repo}/pulls/$1/comments" | jq '[.[][]]' > "$comments_file" || exit 2
        gh api --paginate --slurp "repos/{owner}/{repo}/issues/$1/comments" | jq '[.[][]]' > "$issues_file" || exit 2
        jq -n --slurpfile comments "$comments_file" --slurpfile issues "$issues_file" \
            "$MARKS"'[($comments[0][] | pass_in_thread), ($issues[0][] | pass_in_comment)] | map(select(. != null)) | max // 0'
        ;;

    post-review)
        [[ $# -eq 2 ]] || usage
        need_int "$1" "pr number"
        need_file "$2" "review json"
        # Every comment is an object: recover_hunks reads each one's path before the placement's
        # own check below, and a jq error there stops the script under set -e with jq's exit 5
        # and message, not the exit 2 and line the header promises (#112, R3-2).
        if ! jq -e '(.body | type == "string") and (.comments | type == "array") and (.comments | all(type == "object"))' "$2" >/dev/null 2>&1; then
            echo "redline-gh.sh: $2 must be JSON with body (string) and comments (an array of objects)" >&2
            exit 2
        fi
        # Every temp file of this subcommand, the ones pr_files, recover_hunks and place_comments
        # make included, is made in one folder the EXIT trap removes, made before the listing is
        # read, so a run that fails or is interrupted leaves none behind (#112, R1-2, R2-3).
        scratch="$(mktemp -d "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        trap 'rm -rf "$scratch"' EXIT
        TMPDIR="$scratch"
        all="$(pr_files "$1")"
        hunks="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        response="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        gh_err="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        sourced="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        too_large="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        # The review's marker goes on the placed body as it is sent, each time it is sent (#146).
        if [[ -z "$(jq -r "$MARKS"'.body | mark("review").kind // ""' "$2")" ]]; then posted_unmarked "$2"; fi
        recover_hunks "$1" "$all" "$2" "$hunks"
        # The files whose hunks did not come from the listing: the only ones a refusal is acted on for.
        { grep -a $'^@@@redline-file\t' "$hunks" || true; } | cut -f2 > "$sourced"
        listing_only=0 refusal=''
        # Each pass ends the loop, adds one sourced file to too_large, or sets listing_only, which
        # is set once: at most one post per sourced file, one more, and the last (#96).
        while :; do
            # place_comments runs in a command substitution, where bash clears -e, so a step that
            # fails inside it does not stop it. Its status is read, since a failed step can leave
            # a well-formed placement behind (#112, R4-5), and what it printed is checked as well
            # before anything is posted (#112, R1-9).
            placed="$(place_comments "$all" "$2" "$hunks" "$too_large" "$listing_only" "$refusal")" || {
                echo "redline-gh.sh: could not place the comments of $2; nothing was posted" >&2
                exit 2
            }
            if ! jq -e '(.body | type == "string") and (.comments | type == "array") and (.moved | type == "array")' <<<"$placed" >/dev/null 2>&1; then
                echo "redline-gh.sh: could not place the comments of $2; nothing was posted" >&2
                exit 2
            fi
            payload="$(jq "$MARKS"'{event: "COMMENT", body: (.body | mark("review").body), comments: [.comments[] | {path, line, side, body}]}' <<<"$placed")"
            if gh api --method POST "repos/{owner}/{repo}/pulls/$1/reviews" --input - <<<"$payload" >"$response" 2>"$gh_err"; then
                cat "$gh_err" >&2
                break
            fi
            status="$(jq -r '.status // ""' "$response" 2>/dev/null || true)"
            # A host's error body may carry no status; gh's own line names the code whatever the
            # body holds (#112, R1-10).
            if [[ -z "$status" ]] && grep -qF '(HTTP 422)' "$gh_err"; then status=422; fi
            if [[ "$status" == "422" && "$listing_only" == 0 ]]; then
                named="$(jq -r '[.errors[]? | strings | capture("^Diff entry (?<path>.+) diff is too large$").path] | first // ""' "$response" 2>/dev/null || true)"
                if [[ -n "$named" ]] && grep -qxF -- "$named" "$sourced" && ! grep -qxF -- "$named" "$too_large"; then
                    printf '%s\n' "$named" >> "$too_large"
                    echo "redline-gh.sh: GitHub takes no comment on $named (its diff is too large); posting again with its comments in the review body" >&2
                    continue
                fi
                on_sourced="$(jq --rawfile sourced "$sourced" '($sourced | split("\n") | map(select(length > 0))) as $s | [.comments[].path | select(. as $p | $s | index($p) != null)] | length' <<<"$placed")"
                if [[ "$on_sourced" -gt 0 ]]; then
                    refusal="$(jq -r '[.errors[]? | if type == "string" then . else (.message // tostring) end] | if length > 0 then join("; ") else "" end' "$response" 2>/dev/null || true)"
                    if [[ -z "$refusal" ]]; then refusal="$(jq -r '.message // "422"' "$response" 2>/dev/null || echo 422)"; fi
                    refusal="${refusal//$'\n'/ }"
                    listing_only=1
                    echo "redline-gh.sh: GitHub refused the review ($refusal); posting again with only the comments on files the listing gives a patch for" >&2
                    continue
                fi
            fi
            # gh prints only the status line; the body carries GitHub's reason.
            cat "$gh_err" >&2
            jq -r '.message, (.errors // [] | .[] | tostring)' "$response" >&2 2>/dev/null || cat "$response" >&2
            exit 1
        done
        review_id="$(jq -r '.id' "$response")"
        review="$(cat "$response")"
        # The reviews/{id}/comments endpoint omits `line`; the PR comments list has it. Slurp the
        # pages and filter once: --paginate --jq filters each page on its own and prints one array
        # per page, which jq --argjson rejects once the PR has more than one page of comments.
        comments="$(gh api --paginate --slurp "repos/{owner}/{repo}/pulls/$1/comments" | jq --argjson id "$review_id" "$MARKS"'[.[][] | select(.pull_request_review_id == $id) | posted_comment]')"
        jq -n --argjson review "$review" --argjson comments "$comments" --argjson moved "$(jq '.moved' <<<"$placed")" \
            '{review_id: $review.id, html_url: $review.html_url, comments: $comments, moved: $moved}'
        ;;

    reply)
        [[ $# -eq 3 ]] || usage
        need_int "$1" "pr number"
        need_int "$2" "comment id"
        need_file "$3" "reply body"
        posting="$(jq -n --rawfile body "$3" "$MARKS"'$body | mark("reply")')"
        if [[ -z "$(jq -r '.kind // ""' <<<"$posting")" ]]; then posted_unmarked "$3"; fi
        jq '{body}' <<<"$posting" \
            | gh api --method POST "repos/{owner}/{repo}/pulls/$1/comments/$2/replies" --input - \
            | jq '{id, html_url}'
        ;;

    comment)
        [[ $# -eq 2 ]] || usage
        need_int "$1" "pr number"
        need_file "$2" "comment body"
        # The marked text goes through a file of its own, removed on every way out: gh reads a
        # body from a file, and the caller's file stays as the workflow wrote it (#146).
        comment_body="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        trap 'rm -f "$comment_body"' EXIT
        posting="$(jq -n --rawfile body "$2" "$MARKS"'$body | mark("comment")')"
        if [[ -z "$(jq -r '.kind // ""' <<<"$posting")" ]]; then posted_unmarked "$2"; fi
        jq -rj '.body' <<<"$posting" > "$comment_body"
        gh pr comment "$1" --body-file "$comment_body"
        ;;

    request-review)
        [[ $# -eq 2 ]] || usage
        need_int "$1" "pr number"
        gh pr edit "$1" --add-reviewer "$2"
        ;;

    defer)
        [[ $# -eq 4 ]] || usage
        trap defer_cleanup EXIT
        trap 'exit 130' INT
        trap 'exit 143' TERM
        mode="$1" finding="$2" draft="$3" record="$4"
        case "$mode" in
            issue|draft) ;;
            *) echo "redline-gh.sh: defer takes issue or draft, got: $mode" >&2; exit 2 ;;
        esac
        if ! [[ "$finding" =~ ^[RH][0-9]+-[0-9]+$ ]]; then
            echo "redline-gh.sh: finding must be an id such as R1-4, got: $finding" >&2
            exit 2
        fi
        need_file "$draft" "issue draft"
        title="$(head -n 1 "$draft")"
        if [[ "$title" != "# "?* || -n "$(sed -n '2p' "$draft")" ]]; then
            echo "redline-gh.sh: $draft must open with \"# <title>\" and an empty line" >&2
            exit 2
        fi
        title="${title#\# }"
        # The draft's last line names the pull request, the round and the finding: text only the
        # issue made from this draft carries, which is what the lookup below searches for.
        marker="$(grep -v '^[[:space:]]*$' "$draft" | tail -n 1)"
        # The draft's path as the record, the reply and the handoff give it: from its repository's
        # root, or as given when it sits in none.
        dir="$(cd "$(dirname "$draft")" && pwd)"
        if prefix="$(git -C "$dir" rev-parse --show-prefix 2>/dev/null)"; then
            path="$prefix$(basename "$draft")"
        else
            path="$draft"
        fi
        existing='{}'
        if [[ -f "$record" ]] && ! existing="$(jq -ce 'select(type == "object")' "$record" 2>/dev/null)"; then
            echo "redline-gh.sh: $record is not a JSON object" >&2
            exit 2
        fi
        held="$(jq -c --arg id "$finding" '.[$id] // null' <<<"$existing")"
        if [[ "$(jq -r '.where // ""' <<<"$held")" == "issue" ]]; then
            defer_print "$finding" "$held" true
            exit 0
        fi
        if [[ "$mode" == "draft" ]]; then
            entry="$(jq -cn --arg path "$path" '{where: "draft", path: $path}')"
            defer_record "$record" "$finding" "$entry"
            defer_print "$finding" "$entry" false
            exit 0
        fi
        # The second layer under the record: an issue opened by a run that died before it wrote
        # the record is found by the draft's last line, matched as the last line of the body
        # (empty lines after it aside), never by the search's own idea of a match and never by a
        # line above it, which can be free text (#88). GitHub's search can lag by seconds, so this is best
        # effort; the record is what makes a repeat safe. A failed call exits 1, as the header says,
        # whatever status gh gave it: 4 when it needs a login (#97, R4-1). The issue has to be
        # Redline's as well (#146): another's issue can end with the same line.
        found="$(gh issue list --state all --search "\"$marker\" in:body" --json number,url,body --limit 20)" || { echo 'redline-gh.sh: the lookup on GitHub failed' >&2; exit 1; }
        match="$(jq -c --arg m "$marker" "$MARKS"'[.[] | select(redline_issue and ((.body // "") | split("\n") | map(sub("\r$"; "") | select(test("^[[:space:]]*$") | not)) | last) == $m)] | sort_by(.number) | first // null' <<<"$found")"
        if [[ "$match" != "null" ]]; then
            entry="$(jq -c --arg path "$path" '{where: "issue", number: .number, url: .url, path: $path}' <<<"$match")"
            defer_record "$record" "$finding" "$entry"
            defer_print "$finding" "$entry" true
            exit 0
        fi
        defer_body="$(mktemp "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        # The issue's body is its marker and then the draft's, from the third line on (#146).
        tail -n +3 "$draft" | jq -Rrjs "$MARKS"'mark("issue").body' > "$defer_body"
        url="$(gh issue create --title "$title" --body-file "$defer_body")" || { echo 'redline-gh.sh: the create on GitHub failed' >&2; exit 1; }
        number="${url##*/}"
        if ! [[ "$number" =~ ^[0-9]+$ ]]; then
            echo "redline-gh.sh: gh issue create printed no issue URL: $url" >&2
            exit 1
        fi
        entry="$(jq -cn --arg path "$path" --arg url "$url" --argjson number "$number" '{where: "issue", number: $number, url: $url, path: $path}')"
        defer_record "$record" "$finding" "$entry"
        defer_print "$finding" "$entry" false
        ;;

    update)
        [[ $# -eq 3 || $# -eq 4 ]] || usage
        need_int "$1" "pr number"
        need_file "$3" "pr body"
        backup_dir="${REDLINE_BACKUP_DIR:-${TMPDIR:-/tmp}/redline-backups}"
        mkdir -p "$backup_dir"
        backup="$backup_dir/pr-$1-$(date -u +%Y%m%dT%H%M%SZ).json"
        gh pr view "$1" --json number,title,body,url > "$backup"
        echo "redline-gh.sh: backup of PR #$1 title and body: $backup" >&2
        copy="${4:-}"
        if [[ -n "$copy" && -e "$copy" ]]; then
            echo "redline-gh.sh: $copy already exists; kept as the older backup" >&2
        elif [[ -n "$copy" ]]; then
            mkdir -p "$(dirname "$copy")"
            cp "$backup" "$copy"
            echo "redline-gh.sh: backup copied to $copy" >&2
        fi
        title="$2"
        if [[ "$title" == "-" ]]; then
            title="$(jq -r '.title' "$backup")"
        fi
        gh pr edit "$1" --title "$title" --body-file "$3" >/dev/null
        after="$(gh pr view "$1" --json title,body)"
        if [[ "$(jq -r '.title' <<<"$after")" != "$title" ]]; then
            echo "redline-gh.sh: read-back title differs from what was sent; backup at $backup" >&2
            exit 1
        fi
        # Compare with trailing newlines and CRs normalised; GitHub keeps the body otherwise byte for byte.
        sent_body="$(sed 's/\r$//' "$3")"
        read_body="$(jq -r '.body' <<<"$after" | sed 's/\r$//')"
        if [[ "$sent_body" != "$read_body" ]]; then
            echo "redline-gh.sh: read-back body differs from $3; backup at $backup" >&2
            exit 1
        fi
        jq -n --arg backup "$backup" --arg copy "$copy" --argjson after "$after" '{title: $after.title, body_bytes: ($after.body | length), backup: $backup, copy: $copy}'
        ;;

    resolve-threads)
        [[ $# -ge 2 ]] || usage
        need_int "$1" "pr number"
        pr_n="$1"
        shift
        for id in "$@"; do need_int "$id" "comment id"; done
        # review_threads' temp file is made in one folder the EXIT trap removes, so an interrupt
        # while the threads are read leaves none behind (#157, R1-4).
        scratch="$(mktemp -d "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        trap 'rm -rf "$scratch"' EXIT
        TMPDIR="$scratch"
        threads="$(review_threads "$pr_n")" || exit 2
        ids="$(jq -cn '$ARGS.positional | map(tonumber)' --args "$@")"
        # Which threads the ids name, and which of those to resolve: open and every comment one of
        # the ids. The rest are skipped with the reason; an id in no thread is skipped last.
        plan="$(jq -c --argjson ids "$ids" '
            ($ids | map({key: tostring, value: true}) | from_entries) as $given
            | def mine: $given[(.id | tostring)] == true;
            [.[] | select(any(.comments[]; mine))] as $hit
            | ($hit | map(.comments[].id)) as $covered
            | {
                resolve: [$hit[] | select((.resolved | not) and all(.comments[]; mine)) | {id: .comments[0].id, thread: .id}],
                skipped: ([$hit[] | select(.resolved or (all(.comments[]; mine) | not))
                           | {id: .comments[0].id, reason: (
                               if .resolved then "already resolved"
                               elif (.comments[0] | mine | not) then "opened by comment \(.comments[0].id), not Redline'"'"'s"
                               elif (.comments[-1] | mine | not) then "last comment \(.comments[-1].id) is not Redline'"'"'s"
                               else "comment \(first(.comments[] | select(mine | not)).id) is not Redline'"'"'s" end)}]
                          + [$ids[] | select(. as $i | $covered | index($i) | not) | {id: ., reason: "no thread holds comment \(.)"}])
              }' <<<"$threads")"
        resolved='[]'
        while IFS=$'\t' read -r cid tid; do
            [[ -n "$tid" ]] || continue
            gh api graphql -f query="$RESOLVE_MUTATION" -F threadId="$tid" >/dev/null || exit 1
            resolved="$(jq --argjson cid "$cid" --arg tid "$tid" '. + [{id: $cid, thread: $tid}]' <<<"$resolved")"
        done <<<"$(jq -r '.resolve[] | "\(.id)\t\(.thread)"' <<<"$plan")"
        jq -n --argjson resolved "$resolved" --argjson skipped "$(jq '.skipped' <<<"$plan")" '{resolved: $resolved, skipped: $skipped}'
        ;;

    spec-status)
        [[ $# -eq 1 ]] || usage
        # The spec check's read (#57), made here since #147: until then the GitHub agent ran two
        # git grep lines and built two lists from what they printed, and an agent that printed
        # four files returned an empty list. Each fact is a true or false of its own, and the
        # folder is echoed, so an answer that was not filled in is no answer. A file counts when
        # it holds a line, as git grep -e '' listed it; the heading is a line that starts with
        # it, as the second grep read it.
        folder="$1"
        present() { if [[ -f "$folder/$1" && -s "$folder/$1" ]]; then echo true; else echo false; fi; }
        decisions=false
        if [[ "$(present shape.md)" == true ]] && grep -q -e '^## Decisions' -- "$folder/shape.md"; then decisions=true; fi
        jq -cn --arg folder "$folder" --argjson plan "$(present plan.md)" --argjson shape "$(present shape.md)" --argjson decisions "$decisions" \
            --argjson standards "$(present standards.md)" --argjson references "$(present references.md)" \
            '{folder: $folder, plan: $plan, shape: $shape, decisions: $decisions, standards: $standards, references: $references}'
        ;;

    record-status)
        [[ $# -ge 1 ]] || usage
        # Finish's read of the run record (#147): until then the GitHub agent ran git status and
        # cut the path out of each line it printed. An entry of git status -z is two status
        # letters, a space and the path, with no quoting; --no-renames keeps a moved file as a
        # deletion and an addition, so no entry is followed by a source field. The paths are
        # echoed, so an answer that was not filled in is no answer.
        # An entry whose letters are "D " is a deletion already staged (a git rm, or a moved
        # file's old name): it is left out, since git add cannot name a path neither the index
        # nor the tree holds, and the record commit takes it as staged (#168, R2-2).
        # A name that is not valid UTF-8 comes back with U+FFFD in place of each byte jq -R
        # cannot read, since JSON holds no such byte, so the name listed is no file's: the
        # workflow leaves it out of the record commit with a warning (#168, R3-1).
        # The temp file is made in one folder the EXIT trap removes.
        scratch="$(mktemp -d "${TMPDIR:-/tmp}/redline-gh.XXXXXX")"
        trap 'rm -rf "$scratch"' EXIT
        git status --porcelain=v1 -z --untracked-files=all --no-renames -- "$@" > "$scratch/status" || exit 2
        jq -Rs -c '([0] | implode) as $nul | {paths: $ARGS.positional, files: (split($nul) | map(select(length > 3 and .[0:2] != "D ") | .[3:]))}' "$scratch/status" --args "$@"
        ;;

    -h|--help|help)
        usage
        ;;

    *)
        echo "redline-gh.sh: unknown subcommand $cmd" >&2
        usage
        ;;
esac
