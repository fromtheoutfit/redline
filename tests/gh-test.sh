#!/usr/bin/env bash
#
# Unit test of the read subcommands of scripts/redline-gh.sh that a large pull request exercises:
# files, diff, place, last-round and has-review, and of defer, the one subcommand that opens an
# issue (#95), against the fixtures under tests/gh-fixtures/.
# Nothing reaches GitHub: a `gh` shim first on PATH serves the fixtures by endpoint (an array of
# pages for --paginate --slurp, the pages' lines for --paginate --jq, applied with the real jq),
# refuses `gh pr diff` the way GitHub does over 300 files, refuses every write but the five named
# below (the thread mutation, `gh issue create`, PR 20's review, a reply in a thread and
# `gh pr comment`, the last two since #146), serves `gh pr view <n> --json comments,reviews`
# from $PAGES/pr-view-<n>.json for pr-comments (#146), and, with
# GH_FAKE_OLD=1, rejects --slurp the way a gh before 2.48.0 does. PR 7 has 150 files over two
# pages (100 generated, then 44 generated and the six special files in files-7-special.json:
# two hunks, no patch, a rename with a patch, a patch-less rename with no text changes, a
# patch-less rename that changed, a removal) and five reviews; PR 8 has one human review. PR 10 is
# the human-review fixture (#36): a Redline round with its replies, a teammate's submitted review of
# three comments (one already answered by a Redline human review reply, one with a null line), their
# reply inside a Redline thread, their single comment outside a review, the author's hand reply, and
# one Redline human review summary among the issue comments. PR 11 is a thread two teammates share
# (#38, R1-1): under a teammate's comment, a Redline human review reply that names the one comment
# it answered, a second teammate's comment and the first teammate's follow-up. PR 12 is an answered
# review body (#38, R1-3): a teammate's review whose comment and body a Redline human review pass
# answered, the body by an issue comment whose header names the review, beside an older review of
# theirs whose body is still open and a comment of theirs that quotes the header without the marker.
# PR 13 is the review-thread fixture (#39), two GraphQL pages served to `threads` and
# `resolve-threads`: a Redline thread with its reply, one a teammate replied in after Redline, one a
# teammate opened, one already resolved, and one Redline thread with no reply yet, and one where a
# teammate commented between Redline's comment and its reply (#45, R1-2). PR 14 is the
# prior-findings fixture (#35): two Redline rounds, one finding per disposition (a fixed reply, no
# reply beside a teammate's, a dropped one, a body finding answered by an issue comment, a not
# changed one that round 2 carried as R2-2, a decided one, a round-2 finding a later run's reply resolved), an Already tracked line that is not a
# finding, and round 2's fresh finding with no reply. PR 15 is the posted-text fixture (#87): a
# finding line whose title is escaped and neutralised as the workflow writes it (`&lt;`, `&amp;`, the
# word joiner's reference `&#8288;` after `@`), carried by round 2, beside a For the person line and the set-aside block
# under its own `### Candidates set aside (N)` heading. PR 16 is the #93 fixture: two rounds in the
# layout that issue's review body has (items by kind, a could-not-confirm item with its Would confirm
# line, a scope-declined line that carries no bold id), with a declined reply in a thread and in an
# issue comment, a decided reply that only mentions a decline, and a rule's tail and reply naming the
# person by login and by the no-login fallback. PR 19 is the #95 fixture: one round whose replies
# open "deferred to #<n>" and "deferred; the issue draft is at", beside a dropped draft's reply and
# a deferral the person chose, which open with the decision. PR 22 is the #126 fixture: one round
# whose three findings were left to the person and deferred by them, so each reply keeps its
# opening and ends with where the drafted issue went: under a repository rule to an issue and to
# a draft file, and under the rule on Redline's own files. PR 23 is the #88 fixture, the readers
# that take a line from where the workflow writes it. Round 1 is a body as a run before 0.5.2
# posted it, with free text that holds line breaks: a summary whose second line is "Redline round
# 9", a title cut at a line break with a forged finding line after it, and a moved comment whose
# description holds a forged finding line and "Redline round 9", in prose and in a fenced block;
# the summary also quotes the marker of the forged line. Rounds 2 and 3 are bodies as 0.5.2 posts
# them, where the summary is one line: one that reads as a finding line, with that line's marker
# and a copy of the moved finding's own line quoted in a moved comment's fenced block, and one
# that reads "### Not placed inline", in a body with GitHub's line ends. Round 1 also has a title holding `&#183;` before words a suffix would
# read, and three paths that hold backticks, in the longer run the workflow writes them in. Its
# comments hold "Redline human review 9" on a later line of a description, of a decline's reason
# and of a handoff, beside a reply posted as an issue comment whose fourth line is the pass. PR 24
# is a thread whose Redline human review reply quotes the answers marker in its free text and
# names the comment it answers on its last line, beside one whose reply names one of two comments
# before it and ends in GitHub's line ends and an empty line. tests/gh-fixtures/code-spans.json lists four paths (no backtick, one, two, one at each end)
# with the code span each is written as: place is pinned to it here, and the workflow's inCode in
# tests/loop-test.mjs, so the two write a value the same way. The marker cases (#146) post through
# `reply`, `comment`, `post-review` and `defer` and read what the shim logged for each
# ($PAGES/replies.log, comments.log, posts.log and issue.log): the file's text with the kind's
# hidden line under the workflow's opening line, or as written, with one line on stderr, when
# the file opens with none of Redline's first lines. The shim is the
# one place a `gh api graphql` call is read rather than refused: a query serves the pages, a
# mutation appends its thread id and its text to $PAGES/resolved.log, which the cases read to pin
# which threads were resolved and that the mutation is the script's fixed string. It also answers
# `gh issue list` and `gh issue create` for `defer` (#95): each call is appended to
# $PAGES/issue.log (the search; the title and the body), a list is served from
# $PAGES/issues-list.json and a create is answered with an issue URL numbered from 123, so the
# cases pin that an issue is opened once, looked up before it is opened, and never opened twice.
# PR 20 is the patch-less fixture (#96): a listing in which a text file past the listing's limit, a
# removed file, a 22,000-change file and a text file whose changed line holds a NUL past byte 8,000
# (#112, R2-1) have no patch, beside a binary file, a rename with nothing changed and one
# small file with a patch, and a whole diff made by git in a throwaway repository,
# which the shim serves for the pull request's own endpoint under the diff media type (and refuses
# as GitHub does over 300 files when it has none, or with GH_FAKE_DIFF_FAIL=1). Every read is
# appended to $PAGES/api.log, endpoint then header, so the cases pin that the whole diff is read
# once when a comment names such a file and never otherwise. PR 21 is its counterpart past the
# whole diff's limit: 301 files over four pages, two of them without a patch, whose hunks can only
# come from the clone, which is the throwaway repository itself, with a base that moved on after
# the head branched and a rename that changed; the shim serves the pull request's base and head
# shas from $PAGES/pull-<n>.json, and the cases swap in shas the clone does not hold. PR 20's
# review is the one REST write the shim answers, for `post-review` (#96): each payload is appended
# to $PAGES/posts.log, and the post is refused with the 422 bodies GitHub gave the measurement,
# "Diff entry <path> diff is too large" for a comment on a path listed in $PAGES/too-large.txt
# and "Line could not be resolved" for one on a path in $PAGES/unresolved.txt or, with
# GH_FAKE_REFUSE_ALL=1, for every post, each body without its status field with
# GH_FAKE_NO_STATUS=1, as a host may give it; a post it takes is served back as the pull
# request's review comments, so the cases pin how many reviews were sent and what each one held,
# its first comment outdated (a null line, the posted one in original_line) with
# GH_FAKE_OUTDATED=1, as after a push between the post and the read (#168, R4-1).
# With GH_FAKE_TMP_WATCH=<dir>, a files read, a reviews read or a review-threads query logs to
# $PAGES/tmp-watch.log how many of the script's temp files sit directly in <dir> while it is in
# flight, which is what an interrupt then would leave behind (#112, R2-3; #157, R1-4).
# PR 38 is the fixture of the reads the GitHub agent made by its own reading until #147. Round 1
# is a review as the script posts it, with two inline comments and one finding moved under Not
# placed inline, whose description quotes a marker and a finding line of another id; the first
# inline comment holds a line that opens as the second's does, and the second is outdated, its
# line null and the line it was posted on in `original_line` (#168, R4-1). Beside it: a teammate's review
# that opens with Redline's words and has an inline comment that opens as a finding's does
# (`**R1-9** · correctness · high · confirmed`), their reply inside a Redline thread that opens
# `**R1-2** · `, a round 2 with no marker, as a release before 0.5.3 posted it, and a teammate's
# review whose first line is `Redline round 3`, with the review's marker quoted in a fence.
# Round 1's body also lists a finding that has neither a comment nor a marker and quotes, under
# Not placed inline, the marker of a finding that has its comment; round 1's review has a comment
# that opens with no finding and holds an id on a later line, one that opens with another round's
# id, and a reply that carries the review's own id; and round 2 was posted a second time, with
# the marker. Rounds 5, 6 and 7 are a teammate's reviews with no marker, each written as a round
# in one of the whole-line forms `has-review` takes: the scope sentence, an inline comment of its
# own that opens as the round's finding does, and a finding's marker below Not placed inline
# (#168, round 4).
# Its threads hold the replies `replied` reads: two of round 1 that the script posted in the first
# finding's thread; in the second finding's, a teammate's reply that opens `Redline round 1: `,
# one of theirs that quotes the reply's marker in a fence, a round 11 reply of Redline's, and a
# teammate's reply with no marker that is written as Redline's, the pass's title at its opening
# and an owner at its end (#168, R4-2); in round 2's, a reply whose later line opens
# `Redline round 3: `; and in the teammate's own thread a human review pass's reply with no
# marker, which holds its owner, beside a later pass's that carries the marker. Its issue
# comments are what `commented` reads: a reply posted as a PR comment for the moved finding and one for a human
# pass's review body; two handoffs, an earlier run's, which quotes another finding's marker and
# header and a cap-hit comment's text on later lines, and this run's; a summary; a handoff with no
# marker; and a teammate's two comments, one that is the cap-hit comment's text and one that opens
# as a reply posted as a PR comment does, neither with a marker. The summary is stored with
# GitHub's line ends, and one more reply posted as a PR comment answers a finding under a header
# that names another file.
# A cap-hit comment of several lines is stored with GitHub's line ends on every line (#168, R1-1).
# Runs in a throwaway repository under the system temp directory.
#
#   tests/gh-test.sh

set -uo pipefail
PLUGIN="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GH_SH="$PLUGIN/scripts/redline-gh.sh"
FIX="$PLUGIN/tests/gh-fixtures"
WORK="$(mktemp -d "${TMPDIR:-/tmp}/redline-gh-test.XXXXXX")"
trap 'rm -rf "$WORK"' EXIT
mkdir -p "$WORK/bin" "$WORK/repo" "$WORK/pages"
# The harness starts with no GIT_ variable, so the script under test reads the fixture's
# repository and never one the caller's environment names: it only reads through git, so an
# inherited GIT_DIR could not make it write anywhere, but it would read that repository in place
# of the fixture and the clone cases would fail wherever the harness runs from a hook (#112,
# R4-6). A hostile case sets what it needs on the script's call. Here, outside any function,
# unset is enough.
unset "${!GIT_@}"
# hgit: the harness's own git, with the developer's configuration and environment shut out by
# channel, so a fixture is the same on every machine and is built in its own folder only:
# - no GIT_ variable, each one the shell holds taken out of git's environment with env -u, found
#   by prefix and never listed by hand, so none has to be named again. Not `unset`: inside a
#   function whose call carries the variable (GIT_DIR=... again ...), bash's unset removes that
#   one and uncovers the exported value beneath it, which git would then follow. What they are:
#   GIT_DIFF_OPTS (#112, R2-4); configuration given through the environment, GIT_CONFIG_COUNT
#   with its key and value pairs or the GIT_CONFIG_PARAMETERS that git -c hands to what it runs
#   (#112, R3-3); the variables that name another repository or its index, as git exports
#   GIT_DIR and GIT_INDEX_FILE to a hook, which git -C does not override (#112, R4-6);
#   GIT_TEMPLATE_DIR, which git init reads ahead of init.templateDir (#112, R4-7);
# - no global or system configuration;
# - no user attributes file, and no user ignore file: both default to a path under
#   $XDG_CONFIG_HOME/git or ~/.config/git whatever GIT_CONFIG_GLOBAL says, and an ignore file that
#   lists lib/ or *.json would keep the fixture's own files out of add -A (#112, the round 4
#   spec);
# - no hook, whatever put one in the repository (#112, R4-7).
# The script under test runs its own git, which the hostile-configuration cases reach on
# purpose, each setting what it needs on the script's call.
hgit() {
    local v drop=()
    for v in "${!GIT_@}"; do drop+=(-u "$v"); done
    env ${drop[@]+"${drop[@]}"} GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 git -c core.attributesFile=/dev/null -c core.excludesFile=/dev/null -c core.hooksPath=/dev/null "$@"
}
hgit -C "$WORK/repo" init -q
pass=0; fail=0
ok() { pass=$((pass+1)); printf 'ok   %s\n' "$1"; }
bad() { fail=$((fail+1)); printf 'FAIL %s\n     got: %s\n' "$1" "$2"; }
# is <name> <got> <want>
is() { [[ "$2" == "$3" ]] && ok "$1" || bad "$1" "$2"; }
# has <name> <haystack> <needle>: a fixed-string containment check
has() { [[ "$2" == *"$3"* ]] && ok "$1" || bad "$1" "$(printf '%s' "$2" | head -c 400)"; }
# leftover <dir>: how many of defer's temp files are left in the folder, 0 when none is.
leftover() {
    local f n=0
    for f in "$1"/.redline-deferred.*; do [[ -e "$f" ]] && n=$((n + 1)); done
    printf '%s\n' "$n"
}
# leftover_gh <dir>: how many of redline-gh.sh's temp files or folders are left in the folder.
leftover_gh() {
    local f n=0
    for f in "$1"/redline-gh.*; do [[ -e "$f" ]] && n=$((n + 1)); done
    printf '%s\n' "$n"
}

# The two pages of PR 7's files: generated filler around the special files, 150 in all.
jq -n '[range(100) | {filename: "app/Gen\(.).php", status: "modified", previous_filename: null, patch: "@@ -1,2 +1,2 @@\n-old \(.)\n+new \(.)\n keep"}]' > "$WORK/pages/files-7-page1.json"
jq -n --slurpfile special "$FIX/files-7-special.json" '[range(100; 144) | {filename: "app/Gen\(.).php", status: "modified", previous_filename: null, patch: "@@ -1,2 +1,2 @@\n-old \(.)\n+new \(.)\n keep"}] + $special[0]' > "$WORK/pages/files-7-page2.json"
cp "$FIX/reviews-7.json" "$FIX/reviews-8.json" "$FIX/reviews-10.json" "$FIX/comments-10.json" "$FIX/issue-comments-10.json" "$FIX/reviews-11.json" "$FIX/comments-11.json" "$FIX/issue-comments-11.json" "$FIX/reviews-12.json" "$FIX/comments-12.json" "$FIX/issue-comments-12.json" "$FIX/threads-13-page1.json" "$FIX/threads-13-page2.json" "$FIX/reviews-14.json" "$FIX/comments-14.json" "$FIX/issue-comments-14.json" "$FIX/reviews-15.json" "$FIX/comments-15.json" "$FIX/issue-comments-15.json" "$FIX/reviews-16.json" "$FIX/comments-16.json" "$FIX/issue-comments-16.json" "$FIX/reviews-17.json" "$FIX/comments-17.json" "$FIX/issue-comments-17.json" "$FIX/reviews-18.json" "$FIX/comments-18.json" "$FIX/issue-comments-18.json" "$FIX/reviews-19.json" "$FIX/comments-19.json" "$FIX/issue-comments-19.json" "$FIX/reviews-22.json" "$FIX/comments-22.json" "$FIX/issue-comments-22.json" "$FIX/reviews-23.json" "$FIX/comments-23.json" "$FIX/issue-comments-23.json" "$FIX/reviews-24.json" "$FIX/comments-24.json" "$FIX/issue-comments-24.json" "$FIX/reviews-25.json" "$FIX/comments-25.json" "$FIX/issue-comments-25.json" "$FIX/reviews-26.json" "$FIX/comments-26.json" "$FIX/issue-comments-26.json" "$FIX/reviews-27.json" "$FIX/comments-27.json" "$FIX/issue-comments-27.json" "$WORK/pages/"
cp "$FIX/reviews-29-teammate.json" "$FIX/comments-29-teammate.json" "$FIX/issue-comments-29-teammate.json" "$FIX/reviews-31-teammate.json" "$FIX/comments-31-teammate.json" "$FIX/reviews-32-teammate.json" "$FIX/comments-32-teammate.json" "$FIX/issue-comments-32-teammate.json" "$FIX/pr-view-33.json" "$FIX/reviews-30.json" "$FIX/comments-30.json" "$FIX/issue-comments-30.json" "$FIX/reviews-37.json" "$FIX/comments-37.json" "$FIX/issue-comments-37.json" "$WORK/pages/"
# PR 7 has no inline comment: has-review and last-round read the list since #146.
echo '[]' > "$WORK/pages/comments-7.json"
# PR 8 has no inline comment and one plain issue comment; the fake gh's user is the author.
echo '[]' > "$WORK/pages/comments-8.json"
echo '[{"id": 1, "user": {"login": "marcamos"}, "body": "Looks fine."}]' > "$WORK/pages/issue-comments-8.json"
echo '{"login": "author"}' > "$WORK/pages/user.json"
# PR 9: one generated file of 60,000 added lines, so the positions list runs to megabytes, past
# what a command-line argument may carry (Losers League #778, 336 files, hit that limit).
jq -n '[{filename: "public/build/vendor.js", status: "added", previous_filename: null, patch: ("@@ -0,0 +1,60000 @@\n" + ([range(60000) | "+line \(.)"] | join("\n")))}]' > "$WORK/pages/files-9-page1.json"
jq -n '{body: "Redline round 1", comments: [{path: "public/build/vendor.js", line: 59999, body: "**R1-1** · nit · low · likely\n\n**Deep in a generated file**"}, {path: "public/build/vendor.js", line: 60001, body: "**R1-2** · nit · low · likely\n\n**Past its end**"}]}' > "$WORK/review-9.json"
# PR 20 (#96): files whose patch the listing omits. The listing is shaped as GitHub gave it for
# the measurement's pull request: a text file past the listing's per-file limit has no patch and
# `changes` above 0, a binary file no patch and `changes` 0. The whole diff is a real one, made by
# git in a throwaway repository, so its sections are what GitHub serves: src/big.js with two hunks
# in a section of about 290 KB, past the 100 KiB at which the listing drops a patch;
# data/huge.json with 22,000 changed lines, the size GitHub refused a comment on; a binary; a
# removed file; a rename with nothing changed. dist/absent.js is in the listing without a patch
# and in no diff, so nothing supplies its hunks.
# lib/nul.txt holds a NUL on its changed line 1500, past the 8,000 bytes git's binary test reads,
# so git diffs it as text and the NUL reaches the recovered hunks. That line is a hunk of its own,
# ahead of the file's other changes, and the file sorts before src/big.js, so the NUL sits in the
# first 32 KiB of the hunk stream, which is all of a file macOS's grep reads to call it binary
# (#112, R2-1).
# The repository that makes the diff is the one the script runs in, so it is also the clone the
# script reads when GitHub's whole diff cannot be had: PR 21 has 301 files, one past what that
# endpoint takes, and two of them without a patch, lib/local.txt and lib/new-name.txt, renamed
# from lib/old-name.txt with 600 of its 2,000 lines changed. Its base has moved on since the head
# branched: the base tip changes line 500 of lib/local.txt, which the head does not, so that line
# is in a diff against the base tip and in none against the merge base, which is the one GitHub
# shows. The shim serves each pull request's base and head shas from $PAGES/pull-<n>.json.
GEN="$WORK/repo"
gen_commit() { hgit -C "$GEN" add -A && hgit -C "$GEN" -c user.name=redline -c user.email=redline@example.invalid -c commit.gpgsign=false commit -q -m "$1"; }
# make_fixture: the fixture above, built in $GEN, a repository hgit has made there, with its three
# shas set. A function, so a case can make the fixture again in another folder under an
# environment the harness's own git must not follow (#112, R4-6, R4-7).
make_fixture() {
    mkdir -p "$GEN/src" "$GEN/data" "$GEN/assets" "$GEN/lib"
    seq 1 3000 | awk '{printf "big %05d %080d\n", $1, 0}' > "$GEN/src/big.js"
    seq 1 3000 | awk '{printf "nul %05d %080d\n", $1, 0}' > "$GEN/lib/nul.txt"
    seq 1 12000 | awk '{printf "huge %05d %040d\n", $1, 0}' > "$GEN/data/huge.json"
    seq 1 20 | awk '{print "small " $1}' > "$GEN/src/small.js"
    seq 1 2000 | awk '{printf "gone %05d %050d\n", $1, 0}' > "$GEN/lib/gone.txt"
    seq 1 5 | awk '{print "was " $1}' > "$GEN/lib/was.txt"
    printf 'BIN\0base\n' > "$GEN/assets/logo.png"
    seq 1 2400 | awk '{printf "local %05d %080d\n", $1, 0}' > "$GEN/lib/local.txt"
    seq 1 2000 | awk '{printf "name %05d %080d\n", $1, 0}' > "$GEN/lib/old-name.txt"
    # A name git quotes in a diff header ("b/lib/\345\220\215.txt"), as GitHub's whole diff does.
    seq 1 2000 | awk '{printf "quoted %05d %080d\n", $1, 0}' > "$GEN/lib/名.txt"
    gen_commit base
    awk 'NR==100 || (NR>=1001 && NR<=2500) {print $0 " changed"; next} {print}' "$GEN/src/big.js" > "$GEN/t" && mv "$GEN/t" "$GEN/src/big.js"
    awk 'NR>=2001 {print $0 " changed"; next} {print}' "$GEN/lib/nul.txt" > "$GEN/t"
    { head -n 1499 "$GEN/t"; printf 'nul 01500 changed, a NUL \0 past byte 8,000\n'; tail -n +1501 "$GEN/t"; } > "$GEN/lib/nul.txt" && rm "$GEN/t"
    awk 'NR<=11000 {print $0 " changed"; next} {print}' "$GEN/data/huge.json" > "$GEN/t" && mv "$GEN/t" "$GEN/data/huge.json"
    awk 'NR==10 {print $0 " changed"; next} {print}' "$GEN/src/small.js" > "$GEN/t" && mv "$GEN/t" "$GEN/src/small.js"
    rm "$GEN/lib/gone.txt"
    mv "$GEN/lib/was.txt" "$GEN/lib/renamed-only.txt"
    printf 'BIN\0head\n' > "$GEN/assets/logo.png"
    awk 'NR==100 || (NR>=1001 && NR<=2200) {print $0 " changed"; next} {print}' "$GEN/lib/local.txt" > "$GEN/t" && mv "$GEN/t" "$GEN/lib/local.txt"
    awk 'NR>=1001 && NR<=1600 {print $0 " changed"; next} {print}' "$GEN/lib/old-name.txt" > "$GEN/lib/new-name.txt" && rm "$GEN/lib/old-name.txt"
    awk 'NR>=1001 && NR<=1600 {print $0 " changed"; next} {print}' "$GEN/lib/名.txt" > "$GEN/t" && mv "$GEN/t" "$GEN/lib/名.txt"
    gen_commit head
    HEAD_SHA="$(hgit -C "$GEN" rev-parse HEAD)"; FORK_SHA="$(hgit -C "$GEN" rev-parse HEAD~1)"
    hgit -C "$GEN" checkout -q --detach "$FORK_SHA"
    awk 'NR==500 {print $0 " on the base"; next} {print}' "$GEN/lib/local.txt" > "$GEN/t" && mv "$GEN/t" "$GEN/lib/local.txt"
    gen_commit "the base moves on"
    BASE_TIP_SHA="$(hgit -C "$GEN" rev-parse HEAD)"
    hgit -C "$GEN" checkout -q -
}
make_fixture
jq -n --arg base "$FORK_SHA" --arg head "$HEAD_SHA" '{base: {sha: $base}, head: {sha: $head}}' > "$WORK/pages/pull-20.json"
jq -n --arg base "$BASE_TIP_SHA" --arg head "$HEAD_SHA" '{base: {sha: $base}, head: {sha: $head}}' > "$WORK/pages/pull-21.json"
jq -n '[range(299) | {filename: "app/Gen\(.).php", status: "modified", previous_filename: null, changes: 2, patch: "@@ -1,2 +1,2 @@\n-old \(.)\n+new \(.)\n keep"}] + [
    {filename: "lib/local.txt", status: "modified", previous_filename: null, additions: 1201, deletions: 1201, changes: 2402, patch: null},
    {filename: "lib/new-name.txt", status: "renamed", previous_filename: "lib/old-name.txt", additions: 600, deletions: 600, changes: 1200, patch: null}
]' > "$WORK/pages/files-21-all.json"
jq '.[0:100]' "$WORK/pages/files-21-all.json" > "$WORK/pages/files-21-page1.json"
jq '.[100:200]' "$WORK/pages/files-21-all.json" > "$WORK/pages/files-21-page2.json"
jq '.[200:300]' "$WORK/pages/files-21-all.json" > "$WORK/pages/files-21-page3.json"
jq '.[300:]' "$WORK/pages/files-21-all.json" > "$WORK/pages/files-21-page4.json"
jq -n '{body: "Redline round 1\n\nFive findings.", comments: [
    {path: "lib/local.txt", line: 1500, body: "**R1-1** · nit · low · confirmed\n\n**On an added line**"},
    {path: "lib/local.txt", line: 98, body: "**R1-2** · nit · low · confirmed\n\n**On a context line**"},
    {path: "lib/local.txt", line: 500, body: "**R1-3** · nit · low · confirmed\n\n**Changed on the base only**"},
    {path: "lib/new-name.txt", line: 1300, body: "**R1-4** · nit · low · confirmed\n\n**In a renamed file**"},
    {path: "lib/new-name.txt", line: 5, body: "**R1-5** · nit · low · confirmed\n\n**In its unchanged part**"}
]}' > "$WORK/review-21.json"
# A git configuration that would move every hunk if the script did not pin its own flags.
printf '[diff]\n\tcontext = 0\n\tnoprefix = true\n\talgorithm = patience\n\tinterHunkContext = 40\n\trenames = false\n' > "$WORK/gitconfig"
# The whole diff the shim serves as GitHub's, from the fork to the head.
whole_diff() { hgit -C "$GEN" -c core.quotepath=true diff --no-color --no-ext-diff --src-prefix=a/ --dst-prefix=b/ -M "$FORK_SHA" "$HEAD_SHA"; }
whole_diff > "$WORK/pages/diff-20.txt"
# again <dir>: the fixture made again from nothing in <dir>, by the same steps, and its whole diff
# on stdout. In a subshell, so the fixture's own GEN and shas stay as they are; git's complaints
# are dropped, since a fixture that could not be made shows in the diff that is compared.
again() { ( GEN="$1"; mkdir -p "$GEN" && hgit -C "$GEN" init -q && make_fixture && whole_diff ) 2>/dev/null; }
jq -n '[
    {filename: "assets/logo.png", status: "modified", previous_filename: null, additions: 0, deletions: 0, changes: 0, patch: null},
    {filename: "data/huge.json", status: "modified", previous_filename: null, additions: 11000, deletions: 11000, changes: 22000, patch: null},
    {filename: "dist/absent.js", status: "modified", previous_filename: null, additions: 250, deletions: 250, changes: 500, patch: null},
    {filename: "lib/gone.txt", status: "removed", previous_filename: null, additions: 0, deletions: 2000, changes: 2000, patch: null},
    {filename: "lib/nul.txt", status: "modified", previous_filename: null, additions: 1001, deletions: 1001, changes: 2002, patch: null},
    {filename: "lib/renamed-only.txt", status: "renamed", previous_filename: "lib/was.txt", additions: 0, deletions: 0, changes: 0, patch: null},
    {filename: "lib/名.txt", status: "modified", previous_filename: null, additions: 600, deletions: 600, changes: 1200, patch: null},
    {filename: "src/big.js", status: "modified", previous_filename: null, additions: 1501, deletions: 1501, changes: 3002, patch: null},
    {filename: "src/small.js", status: "modified", previous_filename: null, additions: 1, deletions: 1, changes: 2, patch: "@@ -7,7 +7,7 @@ small 6\n small 7\n small 8\n small 9\n-small 10\n+small 10 changed\n small 11\n small 12\n small 13"}
]' > "$WORK/pages/files-20-page1.json"
jq -n '{body: "Redline round 1\n\nThree findings.", comments: [
    {path: "src/big.js", line: 1500, body: "**R1-1** · correctness · high · confirmed\n\n**On an added line**"},
    {path: "src/big.js", line: 1500, side: "LEFT", body: "**R1-2** · correctness · low · confirmed\n\n**On a removed line**"},
    {path: "src/big.js", line: 98, body: "**R1-3** · nit · low · confirmed\n\n**On a context line**"}
]}' > "$WORK/review-20-text.json"
jq -n '{body: "Redline round 1\n\nOne finding.", comments: [
    {path: "assets/logo.png", line: 1, body: "**R1-1** · nit · low · confirmed\n\n**In an image**"}
]}' > "$WORK/review-20-binary.json"
jq -n '{body: "Redline round 1\n\nNine findings.", comments: [
    {path: "src/small.js", line: 10, body: "**R1-1** · nit · low · confirmed\n\n**On a listed patch**"},
    {path: "dist/absent.js", line: 5, body: "**R1-2** · nit · low · confirmed\n\n**No source has it**"},
    {path: "assets/logo.png", line: 1, body: "**R1-3** · nit · low · confirmed\n\n**In an image**"},
    {path: "src/big.js", line: 500, body: "**R1-4** · nit · low · confirmed\n\n**Between the hunks**"},
    {path: "README.md", line: 1, body: "**R1-5** · nit · low · confirmed\n\n**Outside the pull request**"},
    {path: "lib/renamed-only.txt", line: 1, body: "**R1-6** · nit · low · confirmed\n\n**Only renamed**"},
    {path: "src/big.js", line: 1500, body: "**R1-7** · nit · low · confirmed\n\n**On an added line**"},
    {path: "src/small.js", line: 1, body: "**R1-8** · nit · low · confirmed\n\n**Above the hunk**"},
    {path: "lib/gone.txt", line: 10, side: "LEFT", body: "**R1-9** · nit · low · confirmed\n\n**In a removed file**"}
]}' > "$WORK/review-20-causes.json"
jq -n '{body: "Redline round 1\n\nTwo findings.", comments: [
    {path: "lib/nul.txt", line: 1500, body: "**R1-1** · nit · low · confirmed\n\n**On a line that holds a NUL**"},
    {path: "src/big.js", line: 1500, body: "**R1-2** · nit · low · confirmed\n\n**On another patch-less file**"}
]}' > "$WORK/review-20-nul.json"
# GNU awk keeps a NUL that macOS's awk drops, so the NUL cases run under it when it is installed:
# a folder holding awk as a link to gawk goes first on PATH for them. On a Linux runner the
# system awk keeps a NUL already (#112, R2-1).
mkdir -p "$WORK/gnu-awk"
if command -v gawk >/dev/null 2>&1; then ln -s "$(command -v gawk)" "$WORK/gnu-awk/awk"; fi

cat > "$WORK/bin/gh" <<'SHIM'
#!/usr/bin/env bash
# fake gh for tests/gh-test.sh: fixtures from $PAGES, an old gh when GH_FAKE_OLD=1
set -uo pipefail
# GH_FAKE_TMP_WATCH=<dir>: how many of redline-gh.sh's temp files sit directly in <dir> while a
# read is in flight, which is what an interrupt then would leave (#112, R2-3), logged on a files
# read, a reviews read and a review-threads query (#157, R1-4).
tmp_watch() {
    [[ -n "${GH_FAKE_TMP_WATCH:-}" ]] || return 0
    local f n=0
    for f in "$GH_FAKE_TMP_WATCH"/redline-gh.*; do [[ -f "$f" ]] && n=$((n + 1)); done
    printf '%s\n' "$n" >> "$PAGES/tmp-watch.log"
}
if [[ "${1:-}" == "--version" ]]; then echo "gh version 2.40.0 (2023-12-01)"; echo "https://github.com/cli/cli/releases/tag/v2.40.0"; exit 0; fi
if [[ "${1:-}" == "pr" && "${2:-}" == "diff" ]]; then echo "could not find pull request diff: HTTP 406: Sorry, the diff exceeded the maximum number of files (300). Consider using 'List pull requests files' API or locally cloning the repository instead." >&2; exit 1; fi
# gh issue (#95), the one write besides the thread mutation that is answered rather than refused.
# `list` is logged with its search and served from $PAGES/issues-list.json ([] when absent);
# `create` is logged with its title and its body (as one JSON string) and answered with an issue
# URL, numbered from 123. GH_FAKE_LIST_FAIL=1 and GH_FAKE_CREATE_FAIL=1 fail them as GitHub would,
# with GH_FAKE_FAIL_CODE as the exit status (1 when unset; gh's own is 4 when it needs a login).
# GH_FAKE_CREATE_WRITES=<file> writes GH_FAKE_CREATE_TEXT into that file before the create answers,
# as a defer for another finding finishing while this one is on GitHub would (#97).
if [[ "${1:-}" == "issue" ]]; then
    sub="${2:-}"; shift 2
    title=""; body=""; search=""
    while [[ $# -gt 0 ]]; do
        case "$1" in
            --title) title="$2"; shift 2 ;;
            --body-file) body="$2"; shift 2 ;;
            --search) search="$2"; shift 2 ;;
            --state|--json|--limit) shift 2 ;;
            *) echo "fake gh: unexpected issue argument $1" >&2; exit 1 ;;
        esac
    done
    case "$sub" in
        list)
            printf 'list\t%s\n' "$search" >> "$PAGES/issue.log"
            if [[ "${GH_FAKE_LIST_FAIL:-0}" == 1 ]]; then echo "HTTP 503: the search is unavailable" >&2; exit "${GH_FAKE_FAIL_CODE:-1}"; fi
            if [[ -f "$PAGES/issues-list.json" ]]; then cat "$PAGES/issues-list.json"; else echo '[]'; fi ;;
        create)
            if [[ "${GH_FAKE_CREATE_FAIL:-0}" == 1 ]]; then echo "HTTP 403: Resource not accessible by integration" >&2; exit "${GH_FAKE_FAIL_CODE:-1}"; fi
            n=$(( $(grep -c '^create' "$PAGES/issue.log" 2>/dev/null || true) + 123 ))
            printf 'create\t%s\t%s\n' "$title" "$(jq -Rs . "$body")" >> "$PAGES/issue.log"
            if [[ -n "${GH_FAKE_CREATE_WRITES:-}" ]]; then printf '%s\n' "${GH_FAKE_CREATE_TEXT:-}" > "$GH_FAKE_CREATE_WRITES"; fi
            echo "https://github.com/o/r/issues/$n" ;;
        *) echo "fake gh: unexpected issue subcommand $sub" >&2; exit 1 ;;
    esac
    exit 0
fi
# gh pr comment (#146): the body file is logged to $PAGES/comments.log, one JSON string a line, so
# a case pins what `comment` posted byte for byte, and answered with a comment URL.
if [[ "${1:-}" == "pr" && "${2:-}" == "comment" ]]; then
    if [[ $# -ne 5 || "$4" != "--body-file" ]]; then echo "fake gh: unexpected pr comment arguments: $*" >&2; exit 1; fi
    jq -Rs . "$5" >> "$PAGES/comments.log"
    echo "https://github.com/o/r/pull/$3#issuecomment-1"
    exit 0
fi
# gh pr view <n> --json comments,reviews (#146): what pr-comments prints from, served from
# $PAGES/pr-view-<n>.json. Any other pr view is refused, the text form with --comments included.
if [[ "${1:-}" == "pr" && "${2:-}" == "view" ]]; then
    if [[ $# -ne 5 || "$4" != "--json" || "$5" != "comments,reviews" || ! -f "$PAGES/pr-view-$3.json" ]]; then echo "fake gh: unexpected pr view arguments: $*" >&2; exit 1; fi
    cat "$PAGES/pr-view-$3.json"
    exit 0
fi
if [[ "${1:-}" != "api" ]]; then echo "fake gh: unexpected call: $*" >&2; exit 1; fi
shift
# GraphQL (#39): the one call that carries fields. A query is served from the PR's thread pages; a
# mutation is logged (thread id, tab, the query text) and answered as GitHub would.
if [[ "${1:-}" == "graphql" ]]; then
    shift
    query=""; number=""; thread=""; slurp=0
    while [[ $# -gt 0 ]]; do
        case "$1" in
            --paginate) shift ;;
            --slurp) slurp=1; shift ;;
            -f) [[ "$2" == query=* ]] || { echo "fake gh: unexpected field $2" >&2; exit 1; }; query="${2#query=}"; shift 2 ;;
            -F) case "$2" in
                    number=*) number="${2#number=}" ;;
                    threadId=*) thread="${2#threadId=}" ;;
                    owner=\{owner\}|name=\{repo\}) ;;
                    *) echo "fake gh: unexpected variable $2" >&2; exit 1 ;;
                esac; shift 2 ;;
            *) echo "fake gh: unexpected graphql argument $1" >&2; exit 1 ;;
        esac
    done
    if [[ "$query" == mutation* ]]; then
        printf '%s\t%s\n' "$thread" "$query" >> "$PAGES/resolved.log"
        jq -n --arg id "$thread" '{data: {resolveReviewThread: {thread: {id: $id, isResolved: true}}}}'
        exit 0
    fi
    tmp_watch
    case "$number" in
        13) pages=("$PAGES/threads-13-page1.json" "$PAGES/threads-13-page2.json") ;;
        *) echo "fake gh: no thread fixture for PR $number" >&2; exit 1 ;;
    esac
    if [[ "$slurp" == 1 ]]; then jq -s '.' "${pages[@]}"; else cat "${pages[@]}"; fi
    exit 0
fi
paginate=0; slurp=0; filter=""; endpoint=""; header=""; method=""; input=""
while [[ $# -gt 0 ]]; do
    case "$1" in
        --paginate) paginate=1; shift ;;
        --slurp) slurp=1; shift ;;
        --jq) filter="$2"; shift 2 ;;
        -H) header="$2"; shift 2 ;;
        --method) method="$2"; shift 2 ;;
        --input) input="$2"; shift 2 ;;
        -X|-f|-F) echo "fake gh: write call refused: $*" >&2; exit 1 ;;
        *) endpoint="$1"; shift ;;
    esac
done
# PR 20's review (#96), the one REST write that is answered: the payload is logged, then refused
# as GitHub refused the measurement's reviews (the JSON on stdout, gh's line on stderr, exit 1) or
# taken, in which case its comments become the pull request's review comments.
if [[ -n "$method" || -n "$input" ]]; then
    # A reply in a thread (#146): the payload is logged to $PAGES/replies.log, endpoint then the
    # JSON, and answered with the reply's id and URL, as GitHub answers `reply`.
    if [[ "$method" == "POST" && "$input" == "-" && "$endpoint" =~ ^repos/\{owner\}/\{repo\}/pulls/[0-9]+/comments/[0-9]+/replies$ ]]; then
        printf '%s\t%s\n' "$endpoint" "$(jq -c .)" >> "$PAGES/replies.log"
        echo '{"id": 7001, "html_url": "https://github.com/o/r/pull/20#discussion_r7001", "body": "not printed"}'
        exit 0
    fi
    if [[ "$method" != "POST" || "$input" != "-" || "$endpoint" != "repos/{owner}/{repo}/pulls/20/reviews" ]]; then
        echo "fake gh: write call refused: $method $endpoint" >&2; exit 1
    fi
    payload="$(cat)"
    jq -c . <<<"$payload" >> "$PAGES/posts.log"
    # GH_FAKE_NO_STATUS=1 leaves the body's status field out, as a host's error body may (#112, R1-10).
    refuse() {
        jq -cn --arg e "$1" --arg nostatus "${GH_FAKE_NO_STATUS:-0}" '{message: "Unprocessable Entity", errors: [$e], documentation_url: "https://docs.github.com/rest/pulls/reviews#create-a-review-for-a-pull-request"} + (if $nostatus == "1" then {} else {status: "422"} end)'
        echo "gh: Unprocessable Entity (HTTP 422)" >&2
        exit 1
    }
    # named <file>: the first comment path of the payload that the file lists, or nothing.
    named() { jq -r --rawfile t "$1" '($t | split("\n") | map(select(length > 0))) as $l | [.comments[].path | select(. as $p | $l | index($p) != null)] | first // ""' <<<"$payload"; }
    large="$(named "$PAGES/too-large.txt")"
    if [[ -n "$large" ]]; then refuse "Diff entry $large diff is too large"; fi
    if [[ -n "$(named "$PAGES/unresolved.txt")" || "${GH_FAKE_REFUSE_ALL:-0}" == 1 ]]; then refuse "Line could not be resolved"; fi
    # GH_FAKE_OUTDATED=1 serves the post's first comment back outdated, as GitHub gives one whose
    # line a push took away: a null line, and the line it was posted on in original_line (#168, R4-1).
    jq --arg outdated "${GH_FAKE_OUTDATED:-0}" '[.comments | to_entries[] | .value + {id: (9001 + .key), pull_request_review_id: 900, in_reply_to_id: null}
        | if $outdated == "1" and .id == 9001 then . + {original_line: .line, line: null} else . end]' <<<"$payload" > "$PAGES/comments-20.json"
    echo '{"id": 900, "html_url": "https://github.com/o/r/pull/20#pullrequestreview-900"}'
    exit 0
fi
if [[ "$slurp" == 1 && "${GH_FAKE_OLD:-0}" == 1 ]]; then echo "unknown flag: --slurp" >&2; exit 1; fi
# Every read is logged, endpoint then header, so a case can pin how many calls a subcommand made.
printf '%s\t%s\n' "$endpoint" "$header" >> "$PAGES/api.log"
case "$endpoint" in */files|*/reviews) tmp_watch ;; esac
# The whole-pull-request diff (#96): the pull request's own endpoint under the diff media type,
# served from $PAGES/diff-<n>.txt. With no such file, or with GH_FAKE_DIFF_FAIL=1, it is refused
# the way GitHub refuses a pull request over 300 files: the JSON on stdout, gh's line on stderr.
if [[ "$header" == "Accept: application/vnd.github.diff" ]]; then
    n="${endpoint##*/}"
    if [[ "$endpoint" == "repos/{owner}/{repo}/pulls/$n" && -f "$PAGES/diff-$n.txt" && "${GH_FAKE_DIFF_FAIL:-0}" != 1 ]]; then
        cat "$PAGES/diff-$n.txt"
        exit 0
    fi
    echo '{"message":"Sorry, the diff exceeded the maximum number of files (300). Consider using the List pull requests files API or locally cloning the repository instead.","errors":[{"resource":"PullRequest","field":"diff","code":"too_large"}],"status":"406"}'
    echo "gh: Sorry, the diff exceeded the maximum number of files (300). (HTTP 406)" >&2
    exit 1
fi
case "$endpoint" in
    "repos/{owner}/{repo}/pulls/7/files") pages=("$PAGES/files-7-page1.json" "$PAGES/files-7-page2.json") ;;
    "repos/{owner}/{repo}/pulls/7/reviews") pages=("$PAGES/reviews-7.json") ;;
    "repos/{owner}/{repo}/pulls/7/comments") pages=("$PAGES/comments-7.json") ;;
    "repos/{owner}/{repo}/pulls/9/files") pages=("$PAGES/files-9-page1.json") ;;
    "repos/{owner}/{repo}/pulls/8/reviews") pages=("$PAGES/reviews-8.json") ;;
    "repos/{owner}/{repo}/pulls/8/comments") pages=("$PAGES/comments-8.json") ;;
    "repos/{owner}/{repo}/issues/8/comments") pages=("$PAGES/issue-comments-8.json") ;;
    "repos/{owner}/{repo}/pulls/10/reviews") pages=("$PAGES/reviews-10.json") ;;
    "repos/{owner}/{repo}/pulls/10/comments") pages=("$PAGES/comments-10.json") ;;
    "repos/{owner}/{repo}/issues/10/comments") pages=("$PAGES/issue-comments-10.json") ;;
    "repos/{owner}/{repo}/pulls/11/reviews") pages=("$PAGES/reviews-11.json") ;;
    "repos/{owner}/{repo}/pulls/11/comments") pages=("$PAGES/comments-11.json") ;;
    "repos/{owner}/{repo}/issues/11/comments") pages=("$PAGES/issue-comments-11.json") ;;
    "repos/{owner}/{repo}/pulls/12/reviews") pages=("$PAGES/reviews-12.json") ;;
    "repos/{owner}/{repo}/pulls/12/comments") pages=("$PAGES/comments-12.json") ;;
    "repos/{owner}/{repo}/issues/12/comments") pages=("$PAGES/issue-comments-12.json") ;;
    "repos/{owner}/{repo}/pulls/14/reviews") pages=("$PAGES/reviews-14.json") ;;
    "repos/{owner}/{repo}/pulls/14/comments") pages=("$PAGES/comments-14.json") ;;
    "repos/{owner}/{repo}/issues/14/comments") pages=("$PAGES/issue-comments-14.json") ;;
    "repos/{owner}/{repo}/pulls/15/reviews") pages=("$PAGES/reviews-15.json") ;;
    "repos/{owner}/{repo}/pulls/15/comments") pages=("$PAGES/comments-15.json") ;;
    "repos/{owner}/{repo}/issues/15/comments") pages=("$PAGES/issue-comments-15.json") ;;
    "repos/{owner}/{repo}/pulls/16/reviews") pages=("$PAGES/reviews-16.json") ;;
    "repos/{owner}/{repo}/pulls/16/comments") pages=("$PAGES/comments-16.json") ;;
    "repos/{owner}/{repo}/issues/16/comments") pages=("$PAGES/issue-comments-16.json") ;;
    "repos/{owner}/{repo}/pulls/17/reviews") pages=("$PAGES/reviews-17.json") ;;
    "repos/{owner}/{repo}/pulls/17/comments") pages=("$PAGES/comments-17.json") ;;
    "repos/{owner}/{repo}/issues/17/comments") pages=("$PAGES/issue-comments-17.json") ;;
    "repos/{owner}/{repo}/pulls/18/reviews") pages=("$PAGES/reviews-18.json") ;;
    "repos/{owner}/{repo}/pulls/18/comments") pages=("$PAGES/comments-18.json") ;;
    "repos/{owner}/{repo}/issues/18/comments") pages=("$PAGES/issue-comments-18.json") ;;
    "repos/{owner}/{repo}/pulls/19/reviews") pages=("$PAGES/reviews-19.json") ;;
    "repos/{owner}/{repo}/pulls/19/comments") pages=("$PAGES/comments-19.json") ;;
    "repos/{owner}/{repo}/issues/19/comments") pages=("$PAGES/issue-comments-19.json") ;;
    "repos/{owner}/{repo}/pulls/22/reviews") pages=("$PAGES/reviews-22.json") ;;
    "repos/{owner}/{repo}/pulls/22/comments") pages=("$PAGES/comments-22.json") ;;
    "repos/{owner}/{repo}/issues/22/comments") pages=("$PAGES/issue-comments-22.json") ;;
    "repos/{owner}/{repo}/pulls/23/reviews") pages=("$PAGES/reviews-23.json") ;;
    "repos/{owner}/{repo}/pulls/23/comments") pages=("$PAGES/comments-23.json") ;;
    "repos/{owner}/{repo}/issues/23/comments") pages=("$PAGES/issue-comments-23.json") ;;
    "repos/{owner}/{repo}/pulls/24/reviews") pages=("$PAGES/reviews-24.json") ;;
    "repos/{owner}/{repo}/pulls/24/comments") pages=("$PAGES/comments-24.json") ;;
    "repos/{owner}/{repo}/issues/24/comments") pages=("$PAGES/issue-comments-24.json") ;;
    "repos/{owner}/{repo}/pulls/25/reviews") pages=("$PAGES/reviews-25.json") ;;
    "repos/{owner}/{repo}/pulls/25/comments") pages=("$PAGES/comments-25.json") ;;
    "repos/{owner}/{repo}/issues/25/comments") pages=("$PAGES/issue-comments-25.json") ;;
    "repos/{owner}/{repo}/pulls/26/reviews") pages=("$PAGES/reviews-26.json") ;;
    "repos/{owner}/{repo}/pulls/26/comments") pages=("$PAGES/comments-26.json") ;;
    "repos/{owner}/{repo}/issues/26/comments") pages=("$PAGES/issue-comments-26.json") ;;
    "repos/{owner}/{repo}/pulls/27/reviews") pages=("$PAGES/reviews-27.json") ;;
    "repos/{owner}/{repo}/pulls/27/comments") pages=("$PAGES/comments-27.json") ;;
    "repos/{owner}/{repo}/issues/27/comments") pages=("$PAGES/issue-comments-27.json") ;;
    "repos/{owner}/{repo}/pulls/20/files") pages=("$PAGES/files-20-page1.json") ;;
    "repos/{owner}/{repo}/pulls/20") pages=("$PAGES/pull-20.json") ;;
    "repos/{owner}/{repo}/pulls/20/comments") pages=("$PAGES/comments-20.json") ;;
    "repos/{owner}/{repo}/pulls/21/files") pages=("$PAGES/files-21-page1.json" "$PAGES/files-21-page2.json" "$PAGES/files-21-page3.json" "$PAGES/files-21-page4.json") ;;
    "repos/{owner}/{repo}/pulls/21") pages=("$PAGES/pull-21.json") ;;
    "user") pages=("$PAGES/user.json") ;;
    *)
        # A pull request with no line above (#146: PRs 28 to 30) is served from its own files,
        # reviews-<n>.json, comments-<n>.json and issue-comments-<n>.json, when the file is there.
        if [[ "$endpoint" =~ ^repos/\{owner\}/\{repo\}/pulls/([0-9]+)/(reviews|comments)$ && -f "$PAGES/${BASH_REMATCH[2]}-${BASH_REMATCH[1]}.json" ]]; then
            pages=("$PAGES/${BASH_REMATCH[2]}-${BASH_REMATCH[1]}.json")
        elif [[ "$endpoint" =~ ^repos/\{owner\}/\{repo\}/issues/([0-9]+)/comments$ && -f "$PAGES/issue-comments-${BASH_REMATCH[1]}.json" ]]; then
            pages=("$PAGES/issue-comments-${BASH_REMATCH[1]}.json")
        else
            echo "fake gh: no fixture for $endpoint" >&2; exit 1
        fi ;;
esac
if [[ "$slurp" == 1 ]]; then
    jq -s '.' "${pages[@]}"
elif [[ -n "$filter" ]]; then
    for p in "${pages[@]}"; do jq -r "$filter" "$p"; done
else
    cat "${pages[@]}"
fi
SHIM
chmod +x "$WORK/bin/gh"
export PATH="$WORK/bin:$PATH" PAGES="$WORK/pages"
cd "$WORK/repo"
gh() { "$GH_SH" "$@"; }   # the script under test, not the shim

echo "# files"
out="$(GH_FAKE_OLD=1 gh files 7 2>"$WORK/err")"; code=$?
is "old gh: files exits 2" "$code" "2"
has "old gh: names the installed version and the minimum" "$(cat "$WORK/err")" "redline-gh.sh: gh version 2.40.0 (2023-12-01) does not know --slurp; Redline needs gh 2.48.0 or newer"
is "old gh: prints nothing on stdout" "$out" ""
files="$(gh files 7)"; code=$?
is "files: exits 0" "$code" "0"
is "files: 150 paths, past the 100 of gh pr view" "$(jq 'length' <<<"$files")" "150"
is "files: page order, first" "$(jq -r '.[0]' <<<"$files")" "app/Gen0.php"
is "files: page order, 101st is the first of page 2" "$(jq -r '.[100]' <<<"$files")" "app/Gen100.php"
is "files: page order, last" "$(jq -r '.[-1]' <<<"$files")" "app/Legacy/Gone.php"
is "files: a file without a patch is still listed" "$(jq -r 'index("public/build/app.js") != null' <<<"$files")" "true"
is "files: a renamed file is listed under its new name" "$(jq -r 'index("app/Services/NewName.php") != null and index("app/Services/OldName.php") == null' <<<"$files")" "true"

echo "# diff"
diff_out="$(gh diff 7 2>"$WORK/err")"; code=$?
is "diff: exits 0 (never gh pr diff, which the shim refuses)" "$code" "0"
is "diff: one header per file" "$(grep -c '^diff --git ' <<<"$diff_out")" "150"
has "diff: a modified file's header" "$diff_out" $'diff --git a/app/Models/Order.php b/app/Models/Order.php\n--- a/app/Models/Order.php\n+++ b/app/Models/Order.php\n@@ -10,3 +10,4 @@ class Order'
has "diff: both hunks verbatim" "$diff_out" $'+added two\n context b\n@@ -40,2 +41,3 @@\n context c\n+added three\n context d'
has "diff: a rename's old name on the a/ side" "$diff_out" $'diff --git a/app/Services/OldName.php b/app/Services/NewName.php\n--- a/app/Services/OldName.php\n+++ b/app/Services/NewName.php'
has "diff: an added file comes from /dev/null" "$diff_out" $'diff --git a/public/build/app.js b/public/build/app.js\n--- /dev/null\n+++ b/public/build/app.js\n(no patch: binary or too large for GitHub)'
has "diff: a removed file goes to /dev/null" "$diff_out" $'--- a/app/Legacy/Gone.php\n+++ /dev/null\n@@ -1,2 +0,0 @@'
is "diff: two binary-or-too-large lines" "$(grep -c '^(no patch: binary or too large for GitHub)$' <<<"$diff_out")" "2"
has "diff: a rename with no text changes says so" "$diff_out" $'diff --git a/app/Services/Was.php b/app/Services/Moved.php\n--- a/app/Services/Was.php\n+++ b/app/Services/Moved.php\n(no patch: renamed, no text changes)'
has "diff: a changed rename without a patch is not called unchanged" "$diff_out" $'+++ b/public/build/vendor.min.js\n(no patch: binary or too large for GitHub)'

echo "# place"
placed="$(gh place 7 "$FIX/review-7.json")"; code=$?
is "place: exits 0" "$code" "0"
is "place: the comments on hunk lines stay inline" "$(jq -r '[.comments[].body | capture("^\\*\\*(?<id>R1-[0-9]+)\\*\\*").id] | join(",")' <<<"$placed")" "R1-1,R1-2,R1-5"
is "place: side defaults to RIGHT" "$(jq -r '[.comments[].side] | join(",")' <<<"$placed")" "RIGHT,LEFT,RIGHT"
is "place: off-hunk and no-patch comments are moved, with their ids" "$(jq -c '.moved' <<<"$placed")" '[{"id":"R1-3","path":"app/Models/Order.php","line":30,"side":"RIGHT"},{"id":"R1-4","path":"public/build/app.js","line":1,"side":"RIGHT"}]'
body="$(jq -r '.body' <<<"$placed")"
has "place: the body keeps its text and gains the section" "$body" $'Five findings.\n\n### Not placed inline\n\n'
has "place: a moved comment carries its marker before its path and line" "$body" $'<!-- redline:R1-3 -->\n`app/Models/Order.php:30`\n\n**R1-3** · nit · low · likely'
has "place: the second moved comment too" "$body" $'<!-- redline:R1-4 -->\n`public/build/app.js:1`\n\n**R1-4**'
is "place: no marker for a placed comment" "$(grep -c 'redline:R1-1' <<<"$body")" "0"
placed2="$(gh place 7 "$FIX/review-7-placed.json")"
is "place: a context line of the second hunk anchors" "$(jq -r '.comments | length' <<<"$placed2")" "1"
is "place: nothing moved leaves the body alone" "$(jq -r '.body' <<<"$placed2")" $'Redline round 1\n\nOne finding, on a hunk.'
is "place: nothing moved is an empty list" "$(jq -c '.moved' <<<"$placed2")" "[]"

big="$(gh place 9 "$WORK/review-9.json" 2>"$WORK/err")"; code=$?
is "place: a megabyte of positions does not overflow the command line" "$code" "0"
is "place: the deep line anchors and the one past the end moves" "$(jq -r '[(.comments | length), (.moved | map(.id) | join(","))] | join(" ")' <<<"$big")" "1 R1-2"
is "place: positions never reach a command-line argument" "$(grep -c 'Argument list too long' "$WORK/err")" "0"

echo "# place: a file whose patch the listing omits (#96)"
# diff_calls: how many times the whole-pull-request diff was read since api.log was emptied.
diff_calls() { grep -c $'\tAccept: application/vnd.github.diff$' "$PAGES/api.log" || true; }
: > "$PAGES/api.log"
text="$(gh place 20 "$WORK/review-20-text.json" 2>"$WORK/err")"; code=$?
is "place: a patch-less text file: exits 0" "$code" "0"
is "place: a patch-less text file: an added, a removed and a context line stay inline" "$(jq -r '[.comments[] | .side + " " + (.line | tostring)] | join(",")' <<<"$text")" "RIGHT 1500,LEFT 1500,RIGHT 98"
is "place: a patch-less text file: nothing is moved" "$(jq -c '.moved' <<<"$text")" "[]"
is "place: a patch-less text file: the body is left alone" "$(jq -r '.body' <<<"$text")" $'Redline round 1\n\nThree findings.'
is "place: a patch-less text file: the whole diff is read once" "$(diff_calls)" "1"
is "place: a patch-less text file: nothing on stderr" "$(cat "$WORK/err")" ""
: > "$PAGES/api.log"
binary="$(gh place 20 "$WORK/review-20-binary.json")"
is "place: a binary file: moved" "$(jq -c '.moved' <<<"$binary")" '[{"id":"R1-1","path":"assets/logo.png","line":1,"side":"RIGHT"}]'
is "place: a binary file: the body says why in one line" "$(jq -r '.body' <<<"$binary")" $'Redline round 1\n\nOne finding.\n\n### Not placed inline\n\nThe file is binary and has no hunks:\n\n<!-- redline:R1-1 -->\n`assets/logo.png:1`\n\n**R1-1** · nit · low · confirmed\n\n**In an image**'
is "place: a binary file: the listing says so, the whole diff is not read" "$(diff_calls)" "0"
: > "$PAGES/api.log"
causes="$(gh place 20 "$WORK/review-20-causes.json")"
is "place: causes: a listed patch, a recovered hunk and a removed file's line stay inline" "$(jq -r '[.comments[].body | capture("^\\*\\*(?<id>R1-[0-9]+)\\*\\*").id] | join(",")' <<<"$causes")" "R1-1,R1-7,R1-9"
is "place: causes: moved keeps the review's order and its shape" "$(jq -c '.moved' <<<"$causes")" '[{"id":"R1-2","path":"dist/absent.js","line":5,"side":"RIGHT"},{"id":"R1-3","path":"assets/logo.png","line":1,"side":"RIGHT"},{"id":"R1-4","path":"src/big.js","line":500,"side":"RIGHT"},{"id":"R1-5","path":"README.md","line":1,"side":"RIGHT"},{"id":"R1-6","path":"lib/renamed-only.txt","line":1,"side":"RIGHT"},{"id":"R1-8","path":"src/small.js","line":1,"side":"RIGHT"}]'
is "place: causes: one line for each cause, in a fixed order, its comments under it" "$(jq -r '.body' <<<"$causes")" $'Redline round 1\n\nNine findings.\n\n### Not placed inline\n\nThe file is not in this pull request:\n\n<!-- redline:R1-5 -->\n`README.md:1`\n\n**R1-5** · nit · low · confirmed\n\n**Outside the pull request**\n\nThe line is not in the pull request\'s diff:\n\n<!-- redline:R1-4 -->\n`src/big.js:500`\n\n**R1-4** · nit · low · confirmed\n\n**Between the hunks**\n\n<!-- redline:R1-8 -->\n`src/small.js:1`\n\n**R1-8** · nit · low · confirmed\n\n**Above the hunk**\n\nThe file is binary and has no hunks:\n\n<!-- redline:R1-3 -->\n`assets/logo.png:1`\n\n**R1-3** · nit · low · confirmed\n\n**In an image**\n\nThe file was renamed with no text changes and has no hunks:\n\n<!-- redline:R1-6 -->\n`lib/renamed-only.txt:1`\n\n**R1-6** · nit · low · confirmed\n\n**Only renamed**\n\nThe file\'s patch could not be had from GitHub\'s listing, its whole diff or this clone:\n\n<!-- redline:R1-2 -->\n`dist/absent.js:5`\n\n**R1-2** · nit · low · confirmed\n\n**No source has it**'
is "place: causes: three patch-less text files named, the whole diff read once" "$(diff_calls)" "1"
: > "$PAGES/api.log"
gh place 7 "$FIX/review-7.json" >/dev/null; gh place 7 "$FIX/review-7-placed.json" >/dev/null
is "place: no patch-less text file named, the whole diff is not read" "$(diff_calls)" "0"
has "place: PR 7's off-hunk comment sits under its cause" "$body" $'### Not placed inline\n\nThe line is not in the pull request\'s diff:\n\n<!-- redline:R1-3 -->'
has "place: PR 7's no-patch comment sits under its cause" "$body" $'The file is binary and has no hunks:\n\n<!-- redline:R1-4 -->'
# A comment with no path, as only a hand-written review file has (#112, R1-8): moved into the
# body, as before #96, never a jq error.
jq -n '{body: "Redline round 1\n\nTwo findings.", comments: [
    {line: 3, body: "**R1-1** · nit · low · confirmed\n\n**No path**"},
    {path: "README.md", line: 1, body: "**R1-2** · nit · low · confirmed\n\n**Outside the pull request**"}
]}' > "$WORK/review-20-nopath.json"
nopath_out="$(gh place 20 "$WORK/review-20-nopath.json" 2>"$WORK/err")"; code=$?
is "place: a comment with no path: exits 0, nothing on stderr" "$code $(cat "$WORK/err")" "0 "
is "place: a comment with no path: moved into the body, with the other" "$(jq -c '.moved' <<<"$nopath_out")" '[{"id":"R1-1","path":null,"line":3,"side":"RIGHT"},{"id":"R1-2","path":"README.md","line":1,"side":"RIGHT"}]'

echo "# place: the clone as the second source (#96)"
# sha_calls <n>: how many times the pull request's base and head shas were read since api.log was emptied.
sha_calls() { grep -c "^repos/{owner}/{repo}/pulls/$1"$'\t$' "$PAGES/api.log" || true; }
: > "$PAGES/api.log"
local_out="$(gh place 21 "$WORK/review-21.json" 2>"$WORK/err")"; code=$?
is "place: over 300 files: exits 0" "$code" "0"
is "place: over 300 files: the listing has 301" "$(gh files 21 | jq 'length')" "301"
is "place: over 300 files: added, context and renamed-file lines are placed from the clone" "$(jq -r '[.comments[].body | capture("^\\*\\*(?<id>R1-[0-9]+)\\*\\*").id] | join(",")' <<<"$local_out")" "R1-1,R1-2,R1-4"
is "place: over 300 files: the diff is against the merge base and follows the rename" "$(jq -r '.moved | map(.id) | join(",")' <<<"$local_out")" "R1-3,R1-5"
has "place: over 300 files: both off-hunk lines sit under their cause" "$(jq -r '.body' <<<"$local_out")" $'### Not placed inline\n\nThe line is not in the pull request\'s diff:\n\n<!-- redline:R1-3 -->\n`lib/local.txt:500`\n\n**R1-3** · nit · low · confirmed\n\n**Changed on the base only**\n\n<!-- redline:R1-5 -->'
is "place: over 300 files: the whole diff is not asked for" "$(diff_calls)" "0"
is "place: over 300 files: the two shas are read once" "$(sha_calls 21)" "1"
is "place: over 300 files: nothing on stderr" "$(cat "$WORK/err")" ""
pinned="$(GIT_CONFIG_GLOBAL="$WORK/gitconfig" gh place 21 "$WORK/review-21.json")"
is "place: the clone's diff is pinned against the user's git configuration" "$(jq -c '[[.comments[].line], [.moved[].id]]' <<<"$pinned")" '[[1500,98,1300],["R1-3","R1-5"]]'
diffopts="$(GIT_DIFF_OPTS=-u0 gh place 21 "$WORK/review-21.json")"
is "place: the clone's diff is pinned against GIT_DIFF_OPTS, which git lets override -U" "$(jq -c '[[.comments[].line], [.moved[].id]]' <<<"$diffopts")" '[[1500,98,1300],["R1-3","R1-5"]]'
# Git's own binary test, which GitHub does not share (#112, R2-2): a user attributes file that
# unsets diff for the file, and a big-file threshold between its size (223,200 bytes) and the
# rename pair's (184,000 and 188,800). The clone's diff reads a wanted file as text, so both
# place as the default run does.
printf 'lib/local.txt -diff\n' > "$WORK/attributes"
printf '[core]\n\tattributesFile = %s\n' "$WORK/attributes" > "$WORK/gitconfig-attributes"
printf '[core]\n\tbigFileThreshold = 200k\n' > "$WORK/gitconfig-bigfile"
attributes="$(GIT_CONFIG_GLOBAL="$WORK/gitconfig-attributes" gh place 21 "$WORK/review-21.json")"
is "place: the clone's diff reads a file a user attributes file marks -diff as text" "$(jq -c '[[.comments[].line], [.moved[].id]]' <<<"$attributes")" '[[1500,98,1300],["R1-3","R1-5"]]'
bigfile="$(GIT_CONFIG_GLOBAL="$WORK/gitconfig-bigfile" gh place 21 "$WORK/review-21.json")"
is "place: the clone's diff reads a file past core.bigFileThreshold as text" "$(jq -c '[[.comments[].line], [.moved[].id]]' <<<"$bigfile")" '[[1500,98,1300],["R1-3","R1-5"]]'
# A diff.orderFile git cannot read (#112, R4-4): a relative one is read against the repository
# root, and git ends a porcelain diff whose order file it cannot read, so the script cancels the
# setting on that call (-O/dev/null), and the run places as the default one does.
printf '[diff]\n\torderFile = .redline-no-such-orderfile\n' > "$WORK/gitconfig-orderfile"
orderfile="$(GIT_CONFIG_GLOBAL="$WORK/gitconfig-orderfile" gh place 21 "$WORK/review-21.json")"
is "place: the clone's diff cancels a diff.orderFile git cannot read" "$(jq -c '[[.comments[].line], [.moved[].id]]' <<<"$orderfile")" '[[1500,98,1300],["R1-3","R1-5"]]'
# A global pathspec setting beside the clone diff's --literal-pathspecs (#112, R3-1): git refuses
# glob or icase together with literal and exits, so the script unsets them on that call, and both
# place as the default run does.
icase="$(GIT_ICASE_PATHSPECS=1 gh place 21 "$WORK/review-21.json")"
is "place: the clone's diff runs with GIT_ICASE_PATHSPECS unset, which git refuses beside literal pathspecs" "$(jq -c '[[.comments[].line], [.moved[].id]]' <<<"$icase")" '[[1500,98,1300],["R1-3","R1-5"]]'
globbed="$(GIT_GLOB_PATHSPECS=1 gh place 21 "$WORK/review-21.json")"
is "place: the clone's diff runs with GIT_GLOB_PATHSPECS unset, which git refuses beside literal pathspecs" "$(jq -c '[[.comments[].line], [.moved[].id]]' <<<"$globbed")" '[[1500,98,1300],["R1-3","R1-5"]]'
# GIT_ATTR_SOURCE naming a tree the repository does not hold (#112, the round 4 spec's sweep): git
# ends a diff that cannot read its attributes from there, while the script's rev-parse, cat-file
# and merge-base all pass, so the script unsets it on that call, and the run places as the
# default one does.
attrsource="$(GIT_ATTR_SOURCE=refs/heads/redline-no-such-ref gh place 21 "$WORK/review-21.json")"
is "place: the clone's diff runs with GIT_ATTR_SOURCE unset, which ends git when it names no tree here" "$(jq -c '[[.comments[].line], [.moved[].id]]' <<<"$attrsource")" '[[1500,98,1300],["R1-3","R1-5"]]'
cp "$PAGES/pull-21.json" "$WORK/pull-21.json"
echo '{"base": {"sha": "1111111111111111111111111111111111111111"}, "head": {"sha": "2222222222222222222222222222222222222222"}}' > "$PAGES/pull-21.json"
nopatch="$(gh place 21 "$WORK/review-21.json" 2>"$WORK/err")"; code=$?
is "place: commits the clone does not hold: exits 0, nothing on stderr" "$code $(cat "$WORK/err")" "0 "
is "place: commits the clone does not hold: nothing is placed" "$(jq -r '[(.comments | length), (.moved | length)] | join(" ")' <<<"$nopatch")" "0 5"
has "place: commits the clone does not hold: the body says the patch could not be had" "$(jq -r '.body' <<<"$nopatch")" $'### Not placed inline\n\nThe file\'s patch could not be had from GitHub\'s listing, its whole diff or this clone:\n\n<!-- redline:R1-1 -->'
cp "$WORK/pull-21.json" "$PAGES/pull-21.json"
: > "$PAGES/api.log"
refused="$(GH_FAKE_DIFF_FAIL=1 gh place 20 "$WORK/review-20-text.json" 2>"$WORK/err")"; code=$?
is "place: the whole diff refused: exits 0, nothing on stderr" "$code $(cat "$WORK/err")" "0 "
is "place: the whole diff refused: the clone places all three" "$(jq -r '[(.comments | length), (.moved | length)] | join(" ")' <<<"$refused")" "3 0"
is "place: the whole diff refused: asked once, then the shas once" "$(diff_calls) $(sha_calls 20)" "1 1"
: > "$PAGES/api.log"
gh place 20 "$WORK/review-20-text.json" >/dev/null
is "place: the whole diff gave every file: the shas are not read" "$(diff_calls) $(sha_calls 20)" "1 0"
: > "$PAGES/api.log"
gh place 20 "$WORK/review-20-causes.json" >/dev/null
is "place: a file the whole diff lacks: the clone is asked, once" "$(diff_calls) $(sha_calls 20)" "1 1"
jq -n '{body: "Redline round 1\n\nOne finding.", comments: [{path: "lib/名.txt", line: 1300, body: "**R1-1** · nit · low · confirmed\n\n**In a file git quotes the name of**"}]}' > "$WORK/review-20-quoted.json"
: > "$PAGES/api.log"
quoted="$(gh place 20 "$WORK/review-20-quoted.json")"
is "place: a name a diff header quotes: the whole diff holds it quoted" "$(grep -c '^+++ "b/lib/' "$PAGES/diff-20.txt")" "1"
is "place: a name a diff header quotes: placed from the clone, which is asked not to quote it" "$(jq -c '[(.comments | length), (.moved | length)]' <<<"$quoted") $(diff_calls) $(sha_calls 20)" "[1,0] 1 1"
# A NUL in a recovered hunk (#112, R2-1): the file markers are still read, so both patch-less
# files keep their hunks and the whole diff is enough.
: > "$PAGES/api.log"
nul_out="$(PATH="$WORK/gnu-awk:$PATH" gh place 20 "$WORK/review-20-nul.json" 2>"$WORK/err")"; code=$?
is "place: a NUL in a recovered hunk: both patch-less files stay inline, nothing on stderr" "$code $(jq -c '[(.comments | length), (.moved | length)]' <<<"$nul_out") $(cat "$WORK/err")" "0 [2,0] "
is "place: a NUL in a recovered hunk: the whole diff gave both files, so the shas are not read" "$(diff_calls) $(sha_calls 20)" "1 0"
# The fixture's whole diff is the same under a developer's diff settings and GIT_DIFF_OPTS
# (#112, R2-4): made again under the hostile configuration above, it matches byte for byte.
is "the fixture's whole diff ignores the developer's git configuration and GIT_DIFF_OPTS" "$(if GIT_DIFF_OPTS=-u0 GIT_CONFIG_GLOBAL="$WORK/gitconfig" whole_diff | cmp -s - "$PAGES/diff-20.txt"; then echo same; else echo differs; fi)" "same"
# The same under configuration given through the environment rather than a file (#112, R3-3):
# GIT_CONFIG_COUNT with a key and value pair, and GIT_CONFIG_PARAMETERS, which git -c hands to
# what it runs (an alias, a hook). Either would shrink the whole diff's context to none.
is "the fixture's whole diff ignores git configuration given through GIT_CONFIG_COUNT" "$(if GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0=diff.context GIT_CONFIG_VALUE_0=0 whole_diff | cmp -s - "$PAGES/diff-20.txt"; then echo same; else echo differs; fi)" "same"
is "the fixture's whole diff ignores git configuration given through GIT_CONFIG_PARAMETERS" "$(if GIT_CONFIG_PARAMETERS="'diff.context=0'" whole_diff | cmp -s - "$PAGES/diff-20.txt"; then echo same; else echo differs; fi)" "same"
# The fixture made again from nothing in a second folder is the same fixture, byte for byte: what
# the cases below compare, seen first with nothing hostile set.
is "the fixture made again in a second folder is the same fixture" "$(if again "$WORK/again-plain" | cmp -s - "$PAGES/diff-20.txt"; then echo same; else echo differs; fi)" "same"
# Made again where the environment names another repository (#112, R4-6): git -C changes the
# directory, and GIT_DIR still names the repository and GIT_INDEX_FILE the index, as git exports
# them to a hook. The harness's git drops every GIT_ variable, so the fixture is built in its own
# folder and the other repository's HEAD and index are as they were.
mkdir -p "$WORK/other" && hgit -C "$WORK/other" init -q
printf 'kept\n' > "$WORK/other/kept.txt"
( GEN="$WORK/other"; gen_commit kept )
other_state() { printf '%s %s' "$(hgit -C "$WORK/other" rev-parse HEAD)" "$(cksum < "$WORK/other/.git/index")"; }
other_before="$(other_state)"
is "the fixture made again under GIT_DIR and GIT_INDEX_FILE is the same fixture" "$(if GIT_DIR="$WORK/other/.git" GIT_INDEX_FILE="$WORK/other/.git/index" again "$WORK/again-dir" | cmp -s - "$PAGES/diff-20.txt"; then echo same; else echo differs; fi)" "same"
is "the fixture made again under GIT_DIR and GIT_INDEX_FILE leaves that repository's HEAD and index alone" "$(other_state)" "$other_before"
# Made again under a template whose pre-commit hook refuses every commit (#112, R4-7): git init
# reads GIT_TEMPLATE_DIR ahead of init.templateDir, and a hook it copies in would stop the
# fixture's commits or change them. No GIT_ variable reaches the harness's git, and it runs no hook.
mkdir -p "$WORK/template/hooks"
printf '#!/bin/sh\nexit 1\n' > "$WORK/template/hooks/pre-commit"
chmod +x "$WORK/template/hooks/pre-commit"
is "the fixture made again under a GIT_TEMPLATE_DIR whose hook refuses commits is the same fixture" "$(if GIT_TEMPLATE_DIR="$WORK/template" again "$WORK/again-template" | cmp -s - "$PAGES/diff-20.txt"; then echo same; else echo differs; fi)" "same"
# Made again under a per-user ignore file that lists the fixture's own paths (#112, the round 4
# spec): core.excludesFile defaults to $XDG_CONFIG_HOME/git/ignore, or ~/.config/git/ignore,
# whatever GIT_CONFIG_GLOBAL says, and add -A leaves out what it lists. The harness's git reads
# none.
mkdir -p "$WORK/xdg/git"
printf 'lib/\n*.json\n' > "$WORK/xdg/git/ignore"
is "the fixture made again under a per-user ignore file that lists its paths is the same fixture" "$(if XDG_CONFIG_HOME="$WORK/xdg" again "$WORK/again-ignore" | cmp -s - "$PAGES/diff-20.txt"; then echo same; else echo differs; fi)" "same"

echo "# post-review: a refusal the new sources can cause (#96)"
jq -n '{body: "Redline round 1\n\nFour findings.", comments: [
    {path: "src/small.js", line: 10, body: "**R1-1** · nit · low · confirmed\n\n**On a listed patch**"},
    {path: "src/big.js", line: 1500, body: "**R1-2** · nit · low · confirmed\n\n**On a recovered hunk**"},
    {path: "data/huge.json", line: 5000, body: "**R1-3** · nit · low · confirmed\n\n**In a very large diff**"},
    {path: "assets/logo.png", line: 1, body: "**R1-4** · nit · low · confirmed\n\n**In an image**"}
]}' > "$WORK/review-20-post.json"
jq -n '{body: "Redline round 1\n\nTwo findings.", comments: [
    {path: "src/small.js", line: 10, body: "**R1-1** · nit · low · confirmed\n\n**On a listed patch**"},
    {path: "assets/logo.png", line: 1, body: "**R1-2** · nit · low · confirmed\n\n**In an image**"}
]}' > "$WORK/review-20-listed.json"
# fresh_posts: no review sent yet, and GitHub refuses nothing.
fresh_posts() { : > "$PAGES/posts.log"; : > "$PAGES/too-large.txt"; : > "$PAGES/unresolved.txt"; rm -f "$PAGES/comments-20.json"; }
posts() { wc -l < "$PAGES/posts.log" | tr -d ' '; }
# post_paths <k>: the paths of the inline comments the k-th review sent held.
post_paths() { sed -n "$1p" "$PAGES/posts.log" | jq -r '[.comments[].path] | join(",")'; }
post_body() { sed -n "$1p" "$PAGES/posts.log" | jq -r '.body'; }
BINARY_GROUP=$'The file is binary and has no hunks:\n\n<!-- redline:R1-4 -->\n`assets/logo.png:1`\n\n**R1-4** · nit · low · confirmed\n\n**In an image**'

fresh_posts
out="$(gh post-review 20 "$WORK/review-20-post.json" 2>"$WORK/err")"; code=$?
is "post-review: a review GitHub takes: exits 0, posted once, nothing on stderr" "$code $(posts) $(cat "$WORK/err")" "0 1 "
is "post-review: a review GitHub takes: the patch-less files' comments go inline" "$(post_paths 1)" "src/small.js,src/big.js,data/huge.json"
is "post-review: a review GitHub takes: the output names the review, its comments and the moved one" "$(jq -c '[.review_id, [.comments[].id], [.moved[].id]]' <<<"$out")" '[900,[9001,9002,9003],["R1-4"]]'
is "post-review: each comment it prints names its finding, read off the start of its body (#147)" "$(jq -c '[.comments[] | [.id, .finding]]' <<<"$out")" '[[9001,"R1-1"],[9002,"R1-2"],[9003,"R1-3"]]'
fresh_posts
out="$(GH_FAKE_OUTDATED=1 gh post-review 20 "$WORK/review-20-post.json" 2>/dev/null)"
is "post-review: a comment GitHub serves back outdated, after a push between the post and the read, is served with a null line and printed with the line it was posted on; every line printed is a number (#168, R4-1)" "$(jq -c '[.[] | select(.id == 9001) | [.line, .original_line]]' "$PAGES/comments-20.json") $(jq -c '[(.comments[0] | [.id, .finding, .path, .line]), (.comments | map(.line | type) | unique)]' <<<"$out")" '[[null,10]] [[9001,"R1-1","src/small.js",10],["number"]]'
fresh_posts
jq -n '{body: "Redline round 1", comments: [{path: "src/small.js", line: 10, body: "A note that opens with no finding.\n**R1-7** · nit · low · confirmed, on a later line."}]}' > "$WORK/review-20-note.json"
is "post-review: a comment whose body holds a finding's id on a later line only names none (#147)" "$(gh post-review 20 "$WORK/review-20-note.json" 2>/dev/null | jq -c '[.comments[] | .finding]')" '[""]'

fresh_posts; echo "data/huge.json" > "$PAGES/too-large.txt"
out="$(gh post-review 20 "$WORK/review-20-post.json" 2>"$WORK/err")"; code=$?
is "post-review: too large: exits 0 after two posts" "$code $(posts)" "0 2"
is "post-review: too large: the first review held the file's comment" "$(post_paths 1)" "src/small.js,src/big.js,data/huge.json"
is "post-review: too large: the second review holds every other inline comment" "$(post_paths 2)" "src/small.js,src/big.js"
is "post-review: too large: the body says why, under the binary file's line" "$(post_body 2)" $'Redline round 1\n<!-- redline:review -->\n\nFour findings.\n\n### Not placed inline\n\n'"$BINARY_GROUP"$'\n\nGitHub takes no comment on a diff this large:\n\n<!-- redline:R1-3 -->\n`data/huge.json:5000`\n\n**R1-3** · nit · low · confirmed\n\n**In a very large diff**'
is "post-review: too large: moved names both, in the review's order" "$(jq -c '[.review_id, (.comments | length), [.moved[].id]]' <<<"$out")" '[900,2,["R1-3","R1-4"]]'
is "post-review: too large: one line on stderr, and not gh's" "$(cat "$WORK/err")" "redline-gh.sh: GitHub takes no comment on data/huge.json (its diff is too large); posting again with its comments in the review body"

fresh_posts; echo "src/big.js" > "$PAGES/unresolved.txt"
out="$(gh post-review 20 "$WORK/review-20-post.json" 2>"$WORK/err")"; code=$?
is "post-review: a 422 that names no file: exits 0 after two posts" "$code $(posts)" "0 2"
is "post-review: a 422 that names no file: the second review holds only the listing's patches" "$(post_paths 2)" "src/small.js"
is "post-review: a 422 that names no file: the body says so, with GitHub's message" "$(post_body 2)" $'Redline round 1\n<!-- redline:review -->\n\nFour findings.\n\n### Not placed inline\n\n'"$BINARY_GROUP"$'\n\nGitHub refused a review that placed comments through its whole diff or this clone (Line could not be resolved), so these comments, on files its listing gives no patch for, are here:\n\n<!-- redline:R1-2 -->\n`src/big.js:1500`\n\n**R1-2** · nit · low · confirmed\n\n**On a recovered hunk**\n\n<!-- redline:R1-3 -->\n`data/huge.json:5000`\n\n**R1-3** · nit · low · confirmed\n\n**In a very large diff**'
is "post-review: a 422 that names no file: moved names all three" "$(jq -c '[(.comments | length), [.moved[].id]]' <<<"$out")" '[1,["R1-2","R1-3","R1-4"]]'
is "post-review: a 422 that names no file: one line on stderr" "$(cat "$WORK/err")" "redline-gh.sh: GitHub refused the review (Line could not be resolved); posting again with only the comments on files the listing gives a patch for"
# The fallback with a comment the first pass found off the recovered hunks (#112, R1-6): it is
# on a sourced file, so it sits under the refused line too, whose words claim no placement.
jq -n '{body: "Redline round 1\n\nThree findings.", comments: [
    {path: "src/small.js", line: 10, body: "**R1-1** · nit · low · confirmed\n\n**On a listed patch**"},
    {path: "src/big.js", line: 1500, body: "**R1-2** · nit · low · confirmed\n\n**On a recovered hunk**"},
    {path: "src/big.js", line: 500, body: "**R1-3** · nit · low · confirmed\n\n**Off the recovered hunks**"}
]}' > "$WORK/review-20-fallback.json"
fresh_posts; echo "src/big.js" > "$PAGES/unresolved.txt"
out="$(gh post-review 20 "$WORK/review-20-fallback.json" 2>"$WORK/err")"; code=$?
is "post-review: the fallback with an off-hunk comment: exits 0 after two posts, the second from the listing's patch" "$code $(posts) $(post_paths 2)" "0 2 src/small.js"
is "post-review: the fallback with an off-hunk comment: both sit under the refused line, which claims no placement" "$(post_body 2)" $'Redline round 1\n<!-- redline:review -->\n\nThree findings.\n\n### Not placed inline\n\nGitHub refused a review that placed comments through its whole diff or this clone (Line could not be resolved), so these comments, on files its listing gives no patch for, are here:\n\n<!-- redline:R1-2 -->\n`src/big.js:1500`\n\n**R1-2** · nit · low · confirmed\n\n**On a recovered hunk**\n\n<!-- redline:R1-3 -->\n`src/big.js:500`\n\n**R1-3** · nit · low · confirmed\n\n**Off the recovered hunks**'

fresh_posts; echo "data/huge.json" > "$PAGES/too-large.txt"; echo "src/small.js" > "$PAGES/unresolved.txt"
out="$(gh post-review 20 "$WORK/review-20-post.json" 2>"$WORK/err")"; code=$?
is "post-review: the fallback refused as well: exits 1 after three posts, nothing on stdout" "$code $(posts) $out" "1 3 "
is "post-review: the fallback refused as well: the third review was the listing's patches only" "$(post_paths 3)" "src/small.js"
has "post-review: the fallback refused as well: the too-large file kept its own line in that review" "$(post_body 3)" $'GitHub takes no comment on a diff this large:\n\n<!-- redline:R1-3 -->'
has "post-review: the fallback refused as well: gh's line reaches stderr" "$(cat "$WORK/err")" "gh: Unprocessable Entity (HTTP 422)"
has "post-review: the fallback refused as well: so does GitHub's reason" "$(cat "$WORK/err")" $'Unprocessable Entity\nLine could not be resolved'

fresh_posts
out="$(GH_FAKE_REFUSE_ALL=1 gh post-review 20 "$WORK/review-20-listed.json" 2>"$WORK/err")"; code=$?
is "post-review: a 422 with nothing placed through a source: one post, exit 1, as before" "$code $(posts) $out" "1 1 "
has "post-review: a 422 with nothing placed through a source: GitHub's reason on stderr" "$(cat "$WORK/err")" $'gh: Unprocessable Entity (HTTP 422)\nUnprocessable Entity\nLine could not be resolved'

# Comments the placement cannot read (#112, R1-9): a moved comment whose body is no string, which
# the jq that writes the review body cannot join, so post-review stops before it posts anything.
jq -n '{body: "Redline round 1\n\nOne finding.", comments: [{path: "README.md", line: 1, body: 5}]}' > "$WORK/review-20-unplaceable.json"
# taken: whether the shim took a review since fresh_posts, which a taken post writes comments-20.json for.
taken() { if [[ -e "$PAGES/comments-20.json" ]]; then echo taken; else echo none; fi; }
fresh_posts
out="$(gh post-review 20 "$WORK/review-20-unplaceable.json" 2>"$WORK/err")"; code=$?
is "post-review: comments that cannot be placed: exit 2, nothing on stdout" "$code $out" "2 "
has "post-review: comments that cannot be placed: one line naming the review file" "$(cat "$WORK/err")" "redline-gh.sh: could not place the comments of $WORK/review-20-unplaceable.json; nothing was posted"
is "post-review: comments that cannot be placed: GitHub is sent no review" "$(posts) $(taken)" "0 none"
# A step of the placement that fails (#112, R4-5): the step that writes each file's kind fails
# and leaves its file empty, which the last step reads as every file absent, so what it prints is
# well formed and every comment sits under "The file is not in this pull request:". The
# placement's status is what stops the post. The jq here fails that one step (the only call that
# takes --rawfile recovered) and is the real jq for every other, the shim's own --rawfile call
# included.
mkdir -p "$WORK/old-jq"
printf '#!/bin/sh\ncase " $* " in *" --rawfile recovered "*) exit 2 ;; esac\nexec "%s" "$@"\n' "$(command -v jq)" > "$WORK/old-jq/jq"
chmod +x "$WORK/old-jq/jq"
jq -n '{body: "Redline round 1\n\nTwo findings.", comments: [
    {path: "src/small.js", line: 10, body: "**R1-1** · nit · low · confirmed\n\n**On a listed patch**"},
    {path: "src/big.js", line: 1500, body: "**R1-2** · nit · low · confirmed\n\n**On a recovered hunk**"}
]}' > "$WORK/review-20-kinds.json"
fresh_posts
out="$(PATH="$WORK/old-jq:$PATH" gh post-review 20 "$WORK/review-20-kinds.json" 2>"$WORK/err")"; code=$?
is "post-review: a placement step that fails: exit 2, nothing on stdout" "$code $out" "2 "
has "post-review: a placement step that fails: one line naming the review file" "$(cat "$WORK/err")" "redline-gh.sh: could not place the comments of $WORK/review-20-kinds.json; nothing was posted"
is "post-review: a placement step that fails: GitHub is sent no review" "$(posts) $(taken)" "0 none"
fresh_posts
out="$(gh post-review 20 "$WORK/review-20-kinds.json" 2>"$WORK/err")"; code=$?
is "post-review: the same review with every step working: one post, both comments inline" "$code $(posts) $(jq -c '[(.comments | length), (.moved | length)]' <<<"$out")" "0 1 [2,0]"
# A comment that is not an object (#112, R3-2): the review file's own check reads every comment's
# shape, so post-review stops before the listing is read, with its own line and exit 2, never jq's.
jq -n '{body: "Redline round 1", comments: [1]}' > "$WORK/review-20-nonobject.json"
fresh_posts; : > "$PAGES/api.log"
out="$(gh post-review 20 "$WORK/review-20-nonobject.json" 2>"$WORK/err")"; code=$?
is "post-review: a comment that is not an object: exit 2, nothing on stdout" "$code $out" "2 "
is "post-review: a comment that is not an object: one line naming the review file" "$(cat "$WORK/err")" "redline-gh.sh: $WORK/review-20-nonobject.json must be JSON with body (string) and comments (an array of objects)"
is "post-review: a comment that is not an object: nothing is read and no review is sent" "$(wc -l < "$PAGES/api.log" | tr -d ' ') $(posts) $(taken)" "0 0 none"

# A 422 whose body carries no status (#112, R1-10): gh's own line says 422, and the refusal is acted on.
fresh_posts; echo "src/big.js" > "$PAGES/unresolved.txt"
out="$(GH_FAKE_NO_STATUS=1 gh post-review 20 "$WORK/review-20-post.json" 2>"$WORK/err")"; code=$?
is "post-review: a 422 body with no status: the fallback still posts, from the listing's patches" "$code $(posts) $(post_paths 2)" "0 2 src/small.js"
is "post-review: a 422 body with no status: one line on stderr" "$(cat "$WORK/err")" "redline-gh.sh: GitHub refused the review (Line could not be resolved); posting again with only the comments on files the listing gives a patch for"
fresh_posts; echo "data/huge.json" > "$PAGES/too-large.txt"
out="$(GH_FAKE_NO_STATUS=1 gh post-review 20 "$WORK/review-20-post.json" 2>"$WORK/err")"; code=$?
is "post-review: a too-large 422 with no status: posted again without that file's comment" "$code $(posts) $(post_paths 2)" "0 2 src/small.js,src/big.js"
fresh_posts
out="$(GH_FAKE_REFUSE_ALL=1 GH_FAKE_NO_STATUS=1 gh post-review 20 "$WORK/review-20-listed.json" 2>"$WORK/err")"; code=$?
is "post-review: a 422 with no status and nothing placed through a source: one post, exit 1, as before" "$code $(posts) $out" "1 1 "

# A run that fails leaves no temp file behind (#112, R1-2): every one sits in a folder the trap removes.
mkdir -p "$WORK/tmp-place" "$WORK/tmp-post"
TMPDIR="$WORK/tmp-place" gh place 20 "$WORK/review-20-unplaceable.json" >/dev/null 2>&1
is "place: a run that fails leaves no temp file behind" "$(leftover_gh "$WORK/tmp-place")" "0"
fresh_posts
TMPDIR="$WORK/tmp-post" gh post-review 20 "$WORK/review-20-unplaceable.json" >/dev/null 2>&1
is "post-review: a run that fails leaves no temp file behind" "$(leftover_gh "$WORK/tmp-post")" "0"

# Two files GitHub takes no comment on in one review (#112, R1-11): one post more for each, then the post.
fresh_posts; printf 'data/huge.json\nsrc/big.js\n' > "$PAGES/too-large.txt"
out="$(gh post-review 20 "$WORK/review-20-post.json" 2>"$WORK/err")"; code=$?
is "post-review: two too-large files: exits 0 after three posts, the last with the listing's patch only" "$code $(posts) $(post_paths 3)" "0 3 src/small.js"
is "post-review: two too-large files: both sit under the too-large line, in the review's order" "$(post_body 3)" $'Redline round 1\n<!-- redline:review -->\n\nFour findings.\n\n### Not placed inline\n\n'"$BINARY_GROUP"$'\n\nGitHub takes no comment on a diff this large:\n\n<!-- redline:R1-2 -->\n`src/big.js:1500`\n\n**R1-2** · nit · low · confirmed\n\n**On a recovered hunk**\n\n<!-- redline:R1-3 -->\n`data/huge.json:5000`\n\n**R1-3** · nit · low · confirmed\n\n**In a very large diff**'
is "post-review: two too-large files: one stderr line each, in the order GitHub named them" "$(cat "$WORK/err")" $'redline-gh.sh: GitHub takes no comment on src/big.js (its diff is too large); posting again with its comments in the review body\nredline-gh.sh: GitHub takes no comment on data/huge.json (its diff is too large); posting again with its comments in the review body'

# A NUL in a recovered hunk (#112, R2-1): post-review reads which files were sourced as place
# does, so GitHub's too-large refusal on that file is acted on.
fresh_posts; echo "lib/nul.txt" > "$PAGES/too-large.txt"
out="$(PATH="$WORK/gnu-awk:$PATH" gh post-review 20 "$WORK/review-20-nul.json" 2>"$WORK/err")"; code=$?
is "post-review: a NUL in a recovered hunk: the too-large refusal on that file is acted on" "$code $(posts) $(post_paths 2)" "0 2 src/big.js"
# An interrupt while the listing is read leaves nothing behind (#112, R2-3): pr_files' own temp
# file is made in the scratch folder too, so none sits directly in the temp directory then.
mkdir -p "$WORK/tmp-watch"; : > "$PAGES/tmp-watch.log"
GH_FAKE_TMP_WATCH="$WORK/tmp-watch" TMPDIR="$WORK/tmp-watch" gh place 20 "$WORK/review-20-text.json" >/dev/null 2>&1
fresh_posts
GH_FAKE_TMP_WATCH="$WORK/tmp-watch" TMPDIR="$WORK/tmp-watch" gh post-review 20 "$WORK/review-20-listed.json" >/dev/null 2>&1
is "place and post-review: no temp file sits outside the scratch folder while the listing is read" "$(tr '\n' ' ' < "$PAGES/tmp-watch.log")" "0 0 "
# has-review and last-round (#157, R1-4): redline_rounds' two temp files are made in the scratch
# folder too, so none sits directly in the temp directory while the reviews are read.
: > "$PAGES/tmp-watch.log"
GH_FAKE_TMP_WATCH="$WORK/tmp-watch" TMPDIR="$WORK/tmp-watch" gh has-review 7 2 >/dev/null 2>&1
GH_FAKE_TMP_WATCH="$WORK/tmp-watch" TMPDIR="$WORK/tmp-watch" gh last-round 7 >/dev/null 2>&1
is "has-review and last-round: no temp file sits outside the scratch folder while the reviews are read (#157, R1-4)" "$(tr '\n' ' ' < "$PAGES/tmp-watch.log")" "0 0 "
# diff, files, threads and resolve-threads (#157, R1-4): the temp file of pr_files and of
# review_threads is made in the scratch folder too, so none sits directly in the temp directory
# while the files are read or the threads are queried. resolve-threads is given a root without
# its reply, a thread it skips, so it sends no mutation.
: > "$PAGES/tmp-watch.log"
GH_FAKE_TMP_WATCH="$WORK/tmp-watch" TMPDIR="$WORK/tmp-watch" gh diff 7 >/dev/null 2>&1
GH_FAKE_TMP_WATCH="$WORK/tmp-watch" TMPDIR="$WORK/tmp-watch" gh files 7 >/dev/null 2>&1
GH_FAKE_TMP_WATCH="$WORK/tmp-watch" TMPDIR="$WORK/tmp-watch" gh threads 13 >/dev/null 2>&1
GH_FAKE_TMP_WATCH="$WORK/tmp-watch" TMPDIR="$WORK/tmp-watch" gh resolve-threads 13 1301 >/dev/null 2>&1
is "diff, files, threads and resolve-threads: no temp file sits outside the scratch folder while the files are read or the threads are queried (#157, R1-4)" "$(tr '\n' ' ' < "$PAGES/tmp-watch.log")" "0 0 0 0 "

echo "# last-round and has-review"
is "last-round: the highest posted Redline round" "$(gh last-round 7)" "2"
is "last-round: a JSON number" "$(gh last-round 7 | jq -r 'type')" "number"
is "last-round: 0 when no Redline review exists" "$(gh last-round 8)" "0"
gh has-review 7 2 >/dev/null; is "has-review: round 2 is posted (exit 0)" "$?" "0"
gh has-review 7 3 >/dev/null; is "has-review: round 3 is not (exit 1)" "$?" "1"
gh has-review 7 9 >/dev/null; is "has-review: 'Redline roundabout 9' is not round 9" "$?" "1"
gh has-review 8 1 >/dev/null; is "has-review: no Redline review at all (exit 1)" "$?" "1"

echo "# prior-findings"
pf="$(gh prior-findings 14)"; code=$?
is "prior-findings: exits 0" "$code" "0"
is "prior-findings: every posted finding, by round then number; an Already tracked line is not a finding" "$(jq -c '[.[].id]' <<<"$pf")" '["R1-1","R1-2","R1-3","R1-4","R1-5","R1-6","R2-1","R2-2","R2-3","R2-4"]'
is "prior-findings: a fixed reply is fixed, with the thread's comment and reply ids" "$(jq -c '.[0] | [.disposition, .comment_id, .reply.id, .round, .review_id]' <<<"$pf")" '["fixed",1401,1411,1,20]'
is "prior-findings: the finding line's fields" "$(jq -c '.[0] | [.category, .severity, .confidence, .file, .line, .title]' <<<"$pf")" '["correctness","high","confirmed","app/a.php",5,"Missing status filter"]'
is "prior-findings: the inline body is the root comment's" "$(jq -r '.[0].body' <<<"$pf" | head -1)" "**R1-1** · correctness · high · confirmed"
is "prior-findings: no Redline reply is none; a teammate's reply is not a disposition" "$(jq -c '.[1] | [.disposition, .reply, .comment_id]' <<<"$pf")" '["none",null,1402]'
is "prior-findings: needs a decision is stripped from the title" "$(jq -r '.[1].title' <<<"$pf")" "Skin-toned emoji rejected"
is "prior-findings: a dropped reply is dropped, its text after the round prefix" "$(jq -c '.[2] | [.disposition, .reply.body]' <<<"$pf")" '["dropped","not acted on in this run. Fine as is. · decided by: @author"]'
is "prior-findings: a body finding's issue comment is its reply; mitigated is deferred" "$(jq -c '.[3] | [.disposition, .comment_id, .body, .reply.id]' <<<"$pf")" '["deferred",0,"",60]'
is "prior-findings: the issue comment's text after its header and the round prefix" "$(jq -r '.[3].reply.body' <<<"$pf" | head -c 20)" "mitigated in 3456789"
is "prior-findings: a finding a later round carried is carried, whatever its thread says" "$(jq -c '.[4] | [.disposition, .carried_to, .reply.body]' <<<"$pf")" '["carried","R2-2","not changed in this round. Disposition fix; no commit names it. · decided by: redline"]'
is "prior-findings: any other reply is decided" "$(jq -r '.[5].disposition' <<<"$pf")" "decided"
is "prior-findings: a fresh finding of the later round with no reply is none" "$(jq -c '.[6] | [.disposition, .carried_from, .round]' <<<"$pf")" '["none","",2]'
is "prior-findings: the carried finding names its origin, its title carries neither suffix, and not changed carries forward" "$(jq -c '.[7] | [.carried_from, .title, .disposition, .carried_to]' <<<"$pf")" '["R1-5","Streak one short","not-changed",""]'
# A finding a repository ask rule left to the person (#49): the rule tail is stripped from the title
# and its "left to the author" reply reads left, a disposition, so a later run never re-raises it.
is "prior-findings: the ask-rule tail is stripped from the title and a left reply is left" "$(jq -c '.[8] | [.title, .disposition, .comment_id, .reply.id, .file]' <<<"$pf")" '["Field handle renamed in project config","left",1423,1433,"config/project/project.yaml"]'
# A later run's resolved reply is Redline's own claim that the code no longer has the finding, so it reads fixed, never decided (#80, R4-3).
is "prior-findings: a later run's resolved reply is fixed, not decided" "$(jq -c '.[9] | [.id, .disposition, .comment_id, .reply.id, .round]' <<<"$pf")" '["R2-4","fixed",1424,1434,2]'
is "prior-findings: a PR with no Redline review prints an empty list" "$(gh prior-findings 8)" "[]"
gh prior-findings 99 >/dev/null 2>&1; is "prior-findings: a gh error exits 2" "$?" "2"
# Posted text (#87): a title the workflow escaped and neutralised comes back byte for byte (the
# workflow decodes it once at intake, never this script), still matches its id and its root comment,
# and still loses its suffixes; the For the person line, the set-aside block and its new heading are
# not findings, and the readers that count rounds see the heading as any other line. The
# fixture holds the joiner as its reference `&#8288;`, plain ASCII, as the workflow writes it (the #87
# follow-up spec); jq -a prints a raw joiner as its escape, so a stray one fails the match.
pf15="$(gh prior-findings 15)"; code=$?
is "posted text: prior-findings exits 0 with the set-aside heading in both bodies" "$code" "0"
is "posted text: only the two finding lines are findings; no For the person, heading or set-aside line is one" "$(jq -c '[.[].id]' <<<"$pf15")" '["R1-1","R2-1"]'
is "posted text: the escaped title comes back byte for byte, its needs-a-decision suffix stripped" "$(jq -a -c '.[0].title' <<<"$pf15")" '"Binds @&#8288;click to &lt;b> &amp; more"'
is "posted text: the escaped title still matches its root comment by id" "$(jq -c '.[0] | [.comment_id, .file, .line]' <<<"$pf15")" '[1501,"app/a.vue",3]'
is "posted text: the carried line keeps the same bytes, names its origin and carries the earlier finding" "$(jq -a -c '[.[1].title, .[1].carried_from, .[0].disposition, .[0].carried_to]' <<<"$pf15")" '["Binds @&#8288;click to &lt;b> &amp; more","R1-1","carried","R2-1"]'
is "posted text: last-round reads past the set-aside heading" "$(gh last-round 15)" "2"
gh has-review 15 2 >/dev/null; is "posted text: has-review finds round 2 with the heading present" "$?" "0"
# The #93 forms: a reply that opens "declined: " is a disposition of its own, in a thread and in a
# body item's issue comment, while a reply that only mentions a decline stays decided; a line under
# Could not confirm is a finding with that word; the rule's tail and its reply name the person by
# login, or by the no-login fallback, and read as the old "yours under rule" and "left to the
# author" forms do (PR 14 above still pins those). A scope-declined line carries no bold id and a
# Would confirm line no id at all, so neither is a finding.
pf16="$(gh prior-findings 16)"; code=$?
is "#93 forms: prior-findings exits 0" "$code" "0"
is "#93 forms: the lines under the new headings are findings; a scope-declined line, a Would confirm line, an Already tracked line and a line with an unknown fourth word are not" "$(jq -c '[.[].id]' <<<"$pf16")" '["R1-1","R1-2","R1-3","R1-4","R1-5","R2-1","R2-3"]'
is "#93 forms: a reply that opens declined: is declined, with its reason" "$(jq -c '.[0] | [.disposition, .comment_id, .reply.id, .reply.body]' <<<"$pf16")" '["declined",1601,1611,"declined: the pull request'"'"'s spec keeps cancelled orders out on purpose (decision 4 in its shape.md) · decided by: redline"]'
is "#93 forms: a reply that only mentions a decline is still decided" "$(jq -r '.[2].disposition' <<<"$pf16")" "decided"
is "#93 forms: a body item's issue comment that opens declined: is declined" "$(jq -c '.[3] | [.disposition, .comment_id, .reply.id]' <<<"$pf16")" '["declined",0,70]'
is "#93 forms: an unconfirmed line is a finding with that word, its title free of the Would confirm line" "$(jq -c '.[4] | [.confidence, .title, .file, .line, .disposition]' <<<"$pf16")" '["unconfirmed","Two workers can send twice","app/d.php",2,"declined"]'
is "#93 forms: the login tail is stripped from the title and a left to @login reply is left" "$(jq -c '.[1] | [.title, .disposition, .reply.id]' <<<"$pf16")" '["Field handle renamed in project config","left",1612]'
is "#93 forms: with no login the fallback tail is stripped and its reply is left" "$(jq -c '.[5] | [.title, .disposition, .round]' <<<"$pf16")" '["Fresh one","left",2]'
is "#93 forms: a decided reply that opens left to @login without the rule's words is still decided" "$(jq -c '.[6] | [.id, .disposition]' <<<"$pf16")" '["R2-3","decided"]'
is "#93 forms: last-round reads the new layout" "$(gh last-round 16)" "2"
# A final nit pass after a human review pass with no login names the person "the author" in a
# rule's tail (#94, R1-3): the tail is stripped from the title, and the reply still reads as left.
pf17="$(gh prior-findings 17)"
is "author tail: a left to the author under rule tail is stripped from the title" "$(jq -r '.[0].title' <<<"$pf17")" "Rule-covered nit"
is "author tail: its left to the author reply is still left" "$(jq -r '.[0].disposition' <<<"$pf17")" "left"
# A login may hold an underscore: an Enterprise Managed User login is <handle>_<shortcode> (#94,
# R2-1). Its rule tail is stripped from the title and its rule reply reads as left.
pf18="$(gh prior-findings 18)"
is "underscore login: the rule tail of a login with an underscore is stripped from the title" "$(jq -r '.[0].title' <<<"$pf18")" "Field handle renamed"
is "underscore login: its left to @login reply is left" "$(jq -r '.[0].disposition' <<<"$pf18")" "left"
# A finding minted from a candidate with no file is posted at (no file), line 0, so its line reads
# back (#94, R2-6).
is "no file: a finding minted with no file reads back at (no file), line 0" "$(jq -c '.[1] | [.id, .file, .line, .confidence]' <<<"$pf18")" '["R1-2","(no file)",0,"unconfirmed"]'
# The #95 replies (PR 19): a reply that opens "deferred" is deferred, to an issue or to a draft;
# a draft the person dropped and a deferral the person chose are their decisions, whose replies
# open with the decision and only mention a deferral.
pf19="$(gh prior-findings 19)"; code=$?
is "#95 forms: prior-findings exits 0" "$code" "0"
is "#95 forms: a reply that opens deferred to #<n> is deferred" "$(jq -c '.[0] | [.id, .disposition, .reply.id]' <<<"$pf19")" '["R1-1","deferred",1911]'
is "#95 forms: a reply that opens deferred; the issue draft is at is deferred" "$(jq -c '.[1] | [.id, .disposition]' <<<"$pf19")" '["R1-2","deferred"]'
is "#95 forms: a dropped draft's reply, which opens with the person's decision, is decided" "$(jq -c '.[2] | [.id, .disposition]' <<<"$pf19")" '["R1-3","decided"]'
is "#95 forms: a deferral the person chose, whose reply ends Deferred to #<n>, is decided" "$(jq -c '.[3] | [.id, .disposition]' <<<"$pf19")" '["R1-4","decided"]'
# The #126 replies (PR 22): a finding left to the person that they deferred keeps the opening of a
# left finding's reply and ends with where its drafted issue went. The script reads a reply by its
# opening, so nothing in it changed: under a repository rule the reply still reads as left, with an
# issue's number or a draft's path at its end, and on Redline's own files as decided, as before.
pf22="$(gh prior-findings 22)"; code=$?
is "#126 forms: prior-findings exits 0" "$code" "0"
is "#126 forms: a left reply under a repository rule that ends Deferred to #<n> is still left, its rule tail off the title" "$(jq -c '.[0] | [.id, .disposition, .title, .reply.id]' <<<"$pf22")" '["R1-1","left","Field handle renamed in project config",2211]'
is "#126 forms: the reply is read back whole, the issue's number at its end" "$(jq -r '.[0].reply.body' <<<"$pf22")" "left to @author under repository rule craft-config (Craft project config is applied through the control panel). The author tracks the rename in an issue and makes it after the merge. Deferred to #843. · decided by: @author"
is "#126 forms: a left reply under the rule on Redline's own files that ends Deferred to #<n> is decided, as such a reply always was" "$(jq -c '.[1] | [.id, .disposition, .reply.id]' <<<"$pf22")" '["R1-2","decided",2212]'
is "#126 forms: a left reply under a repository rule that ends with a draft's path is still left" "$(jq -c '.[2] | [.id, .disposition, .title]' <<<"$pf22")" '["R1-3","left","Section handle renamed in project config"]'

echo "# human-review and last-human-review"
hr="$(gh human-review 10 @marcamos)"; code=$?
is "human-review @login: exits 0" "$code" "0"
is "human-review @login: every un-replied comment by that login, in path, line, id order" "$(jq -c '[.comments[].id]' <<<"$hr")" "[904,907,905,909]"
is "human-review @login: a reply inside a Redline thread carries its root as thread_id" "$(jq -c '.comments[0] | [.thread_id, .in_reply_to_id, .review_id, .user, .path, .line]' <<<"$hr")" '[902,902,5,"marcamos","app/b.php",9]'
is "human-review @login: a top-level comment is its own thread" "$(jq -c '.comments[2] | [.thread_id, .in_reply_to_id]' <<<"$hr")" "[905,null]"
is "human-review @login: a null line falls back to original_line, side as given" "$(jq -c '.comments[1] | [.line, .side, .body]' <<<"$hr")" '[1,"LEFT","Nice."]'
is "human-review @login: the comment a Redline human review reply answered is left out" "$(jq -c '[.comments[].id] | index(906)' <<<"$hr")" "null"
is "human-review @login: the body is the newest non-empty review body by that login" "$(jq -c '.body' <<<"$hr")" '{"review_id":7,"user":"marcamos","text":"Two things inline, one general: the empty case needs a test somewhere."}'
is "human-review @login: reviews lists the ones the comments and body came from" "$(jq -c '[.reviews[] | [.id, .user, .state]]' <<<"$hr")" '[[5,"marcamos","COMMENTED"],[7,"marcamos","COMMENTED"],[8,"marcamos","COMMENTED"]]'
is "human-review @login: the selector is echoed" "$(jq -r '.selector' <<<"$hr")" "@marcamos"
is "human-review @login: the login matches in any case, and the owner is GitHub's spelling" "$(gh human-review 10 @MarcAmos | jq -c '[[.comments[].id], .body.review_id, .body.user, .selector]')" '[[904,907,905,909],7,"marcamos","@MarcAmos"]'
byid="$(gh human-review 10 7)"
is "human-review <id>: that review's un-replied comments and its body" "$(jq -c '[[.comments[].id], .body.review_id, [.reviews[].id]]' <<<"$byid")" "[[907,905],7,[7]]"
latest="$(gh human-review 10 latest)"
is "human-review latest: the newest review not Redline's and not the gh user's, with a comment or a body" "$(jq -c '[[.comments[].id], .body, [.reviews[].id]]' <<<"$latest")" "[[909],null,[8]]"
author="$(gh human-review 10 @author)"
is "human-review @author: Redline's own comments and replies never appear; a hand reply does; no non-empty body" "$(jq -c '[[.comments[].id], .body]' <<<"$author")" "[[910],null]"
is "human-review <id> of a Redline review: nothing" "$(jq -c '[.comments, .body, .reviews]' <<<"$(gh human-review 10 2)")" "[[],null,[]]"
is "human-review: a login with no comment is empty, exit 0" "$(gh human-review 10 @nobody | jq -c '[.comments, .body]')" "[[],null]"
is "human-review 11 @login: a comment in another teammate's thread is open when the Redline reply there does not name it" "$(gh human-review 11 @sam | jq -c '[[.comments[].id], .comments[0].thread_id, .body, [.reviews[].id]]')" '[[911],905,null,[8]]'
is "human-review 11 @login: the follow-up is open, the comment the reply names is answered" "$(gh human-review 11 @marcamos | jq -c '[[.comments[].id], .body, [.reviews[].id]]')" '[[912],null,[10]]'
is "human-review 11 latest: the newest review with a comment no Redline reply names" "$(gh human-review 11 latest | jq -c '[[.comments[].id], .body, [.reviews[].id]]')" '[[912],null,[10]]'
is "human-review 11 <id>: the review whose comment the reply names has nothing open" "$(gh human-review 11 7 | jq -c '[.comments, .body, .reviews]')" '[[],null,[]]'
is "human-review 12 <id>: a body a Redline human review comment names as answered is not taken again" "$(gh human-review 12 7 | jq -c '[.comments, .body, .reviews]')" '[[],null,[]]'
is "human-review 12 @login: the newest body not yet answered, from an older review" "$(gh human-review 12 @marcamos | jq -c '[[.comments[].id], .body.review_id, [.reviews[].id]]')" '[[],6,[6]]'
is "human-review 12 latest: skips the review whose body is answered" "$(gh human-review 12 latest | jq -c '[[.comments[].id], .body.review_id, [.reviews[].id]]')" '[[],6,[6]]'
is "human-review 12 <id>: a comment that quotes the header without the marker answers nothing" "$(gh human-review 12 6 | jq -r '.body.text')" "Older note: document the new flag in the README."
is "last-human-review: the highest Redline human review N across replies and issue comments" "$(gh last-human-review 10)" "1"
is "last-human-review: a JSON number" "$(gh last-human-review 10 | jq -r 'type')" "number"
is "last-human-review: 0 when none" "$(gh last-human-review 8)" "0"

echo "# readers by position (#88)"
# Each reader takes the workflow's line from where the workflow writes it, so no line of a free
# text is read as one. PR 23's round 1 is a body posted before 0.5.2, where a free text could hold
# a line break; its rounds 2 and 3 are bodies as 0.5.2 posts them.
gh has-review 23 9 >/dev/null; is "by position: 'Redline round 9' on a later line of a body, in a summary, a moved description or a fenced block, is not a posted round (exit 1)" "$?" "1"
gh has-review 23 3 >/dev/null; is "by position: a round on the first line of its body is posted (exit 0)" "$?" "0"
is "by position: last-round reads the first line of each body" "$(gh last-round 23)" "3"
pf23="$(gh prior-findings 23)"; code=$?
is "by position: prior-findings exits 0" "$code" "0"
is "by position: a finding line is read with its own comment or its marker, and a forged one, in a title, a moved description, a fenced block or a summary, is not" "$(jq -c '[.[].id]' <<<"$pf23")" '["R1-1","R1-2","R1-3","R1-4","R1-5","R1-6","R2-1","R3-1"]'
is "by position: a finding whose comment was moved is read by its marker under Not placed inline, with no comment id" "$(jq -c '.[1] | [.id, .comment_id, .body, .file, .line, .reply.id, .disposition]' <<<"$pf23")" '["R1-2",0,"","app/gone.php",2,81,"declined"]'
is "by position: a title posted before 0.5.2 with a line break reads back cut at its first line, and the rest is no finding" "$(jq -c '.[0] | [.id, .title, .comment_id]' <<<"$pf23")" '["R1-1","first",2301]'
is "by position: a title holding &#183; before a suffix's words is read as posted, and names no earlier finding" "$(jq -c '.[2] | [.title, .carried_from, .disposition]' <<<"$pf23")" '["unrelated &#183; first reported as R1-9","","none"]'
is "by position: a summary that reads as a finding line is not one, though a moved comment quotes its marker; nor is a line below Not placed inline that copies a moved finding's own" "$(jq -c '[.[] | select(.round == 2) | [.id, .file]]' <<<"$pf23")" '[["R2-1","app/gone.php"]]'
is "by position: a summary that reads '### Not placed inline' hides no finding line after it, in a body with GitHub's line ends, whose title reads back without one" "$(jq -c '[.[] | select(.round == 3) | [.id, .comment_id, .title]]' <<<"$pf23")" '[["R3-1",2331,"Read after a summary that reads as the heading"]]'
# The same finding line with its comment under another review's id: it has neither then.
jq '[.[] | if .id == 2331 then .pull_request_review_id = 70 else . end]' "$FIX/comments-23.json" > "$WORK/pages/comments-23.json"
is "by position: a root comment that belongs to another review is not a finding line's own" "$(gh prior-findings 23 | jq -c '[.[] | select(.round == 3) | .id]')" '[]'
cp "$FIX/comments-23.json" "$WORK/pages/comments-23.json"
is "by position: last-human-review reads a comment's first line, or its fourth behind a marker, never a later line of a description, a reason or a handoff" "$(gh last-human-review 23)" "2"
# The answers marker (PR 24): the reply's last line names the comment it answers; the same marker
# quoted in its free text names nothing.
hr24="$(gh human-review 24 @marcamos)"
is "by position: a reply answers the comment its last line names, not the one a marker in its text names" "$(jq -c '[.comments[].id | select(. < 950)]' <<<"$hr24")" '[905]'
is "by position: a marker followed by GitHub's line ends and an empty line is still read, so the comment it does not name stays open" "$(jq -c '[.comments[].id | select(. > 950)]' <<<"$hr24")" '[962]'
# A value as code: place writes a moved comment's path line as the workflow's inCode writes a
# value, and prior-findings reads each form back off a finding line. The four paths and their
# spans are the fixture tests/loop-test.mjs pins inCode to.
jq '{body: "Redline round 1\n\nS", comments: [to_entries[] | {path: .value.path, line: .value.line, body: ("**R1-" + (.key + 1 | tostring) + "** · nit · low · confirmed\n\n**t**")}]}' "$FIX/code-spans.json" > "$WORK/review-spans.json"
is "a value as code: place writes each path line as the fixture's span, the workflow's own form" "$(gh place 7 "$WORK/review-spans.json" | jq -c '.body | split("\n") as $l | [range(0; $l | length) | select($l[.] | startswith("<!-- redline:")) | $l[. + 1]]')" "$(jq -c '[.[].span]' "$FIX/code-spans.json")"
is "a value as code: prior-findings reads each path back off a finding line written in that form" "$(jq -c --slurpfile spans "$FIX/code-spans.json" '[$spans[0][] | . as $s | any($pf[]; .file == $s.path and .line == $s.line)]' --argjson pf "$pf23" -n)" '[true,true,true,true]'
is "a value as code: the fixture's finding lines hold the fixture's spans" "$(jq -r --slurpfile spans "$FIX/code-spans.json" '.[0].body as $b | [$spans[0][] | .span as $s | ($b | contains(" · " + $s + " · "))] | all' "$FIX/reviews-23.json")" "true"
# A reply's text by its place (#144, R1-2): a reason that quotes a round prefix keeps its words and its disposition.
pf25="$(gh prior-findings 25)"; code=$?
is "reply by position: prior-findings exits 0" "$code" "0"
is "reply by position: a reply whose free text quotes a round prefix keeps its disposition, in a thread and as an issue comment" "$(jq -c '[.[] | [.id, .disposition]]' <<<"$pf25")" '[["R1-1","declined"],["R1-2","declined"],["R1-3","declined"],["R1-4","fixed"]]'
is "reply by position: a reply's text is everything after its own prefix" "$(jq -r '.[] | select(.id == "R1-1") | .reply.body' <<<"$pf25")" "declined: the Redline round 1: fixed reply on the sibling was wrong · decided by: redline"
is "reply by position: an issue comment's text is read from its fourth line" "$(jq -c '.[] | select(.id == "R1-3") | [.reply.body, .comment_id]' <<<"$pf25")" '["declined: it quotes Redline round 1: fixed in abc1234 on purpose · decided by: redline",0]'
# A round reply whose first line ends at the colon (#167, R1-2): a reply of several lines ends its
# first line in the space after the workflow's words, and a copy that loses that space is still
# Redline's reply, read with its disposition, in a thread and as an issue comment. R1-4 runs on
# after declined: with no space and stays decided.
pf37="$(gh prior-findings 37)"; code=$?
is "colon at the line's end: prior-findings exits 0" "$code" "0"
is "colon at the line's end: a round reply whose first line ends at the round's colon, or a decline's at declined:, is found and keeps its disposition (#167, R1-2)" "$(jq -c '[.[] | [.id, .disposition]]' <<<"$pf37")" '[["R1-1","declined"],["R1-2","decided"],["R1-3","decided"],["R1-4","decided"],["R1-5","decided"]]'
is "colon at the line's end: the text after the prefix starts with the colon's line end where no space follows, without the marker (#167, R1-2)" "$(jq -c '[.[] | select(.id == "R1-1" or .id == "R1-2" or .id == "R1-5") | .reply.body]' <<<"$pf37")" '["declined:\n\nthe filter is applied upstream,\nin the scope the controller adds.\n\n· decided by: redline","\n\nTrack it:\n\n- in an issue\n\n· decided by: @author","\n\nKept as is: the caller checks it.\n\n· decided by: @author"]'
# A value as code is one line (#144, R1-4): place writes a path's line break as a space, as inCode does.
jq '{body: "Redline round 1\n\nS", comments: [to_entries[] | {path: .value.path, line: .value.line, body: ("**R1-" + (.key + 1 | tostring) + "** · nit · low · confirmed\n\n**t**")}]}' "$FIX/code-line-breaks.json" > "$WORK/review-line-breaks.json"
is "a value as code: place writes a path that holds a line break on one line, as the fixture's span" "$(gh place 7 "$WORK/review-line-breaks.json" | jq -c '.body | split("\n") as $l | [range(0; $l | length) | select($l[.] | startswith("<!-- redline:")) | $l[. + 1]]')" "$(jq -c '[.[].span]' "$FIX/code-line-breaks.json")"
# A marker quoted in code proves nothing (#144, R1-1): a Resolved and an Already tracked line in the form the workflow posts are no finding lines.
pf26="$(gh prior-findings 26)"; code=$?
is "marker in code: prior-findings exits 0" "$code" "0"
is "marker in code: a Resolved and an Already tracked line posted with their dots as references are no finding lines, though a moved comment quotes their markers in a fence" "$(jq -c '[.[] | [.id, .round, .disposition]]' <<<"$pf26")" '[["R1-3",1,"fixed"],["R2-1",2,"none"]]'
# Text posted before 0.5.2 (#144, R2-2): a later line of a title, or of a summary after its own heading line, that reads as a finding line for a finding of the same review with its own comment is read as one more line for it, as docs/upgrading.md says; a summary as 0.5.2 posts it is one line and is not read.
pf27="$(gh prior-findings 27)"; code=$?
is "pre-0.5.2 text: prior-findings exits 0" "$code" "0"
is "pre-0.5.2 text: a later line of a title, or of a summary after its own heading line, is read as one more line for a finding with its own comment, and a summary posted from 0.5.2 on is not" "$(jq -c '[.[] | [.id, .file]]' <<<"$pf27")" '[["R1-1","app/a.php"],["R1-3","app/forged.php"],["R1-3","app/b.php"],["R2-1","app/forged.php"],["R2-1","app/c.php"],["R3-1","app/d.php"]]'
# A path that begins with a space keeps it (#144, R2-3): place writes it as inCode does, and prior-findings takes off only the padding both ends carry.
jq '{body: "Redline round 1\n\nS", comments: [to_entries[] | {path: .value.path, line: .value.line, body: ("**R1-" + (.key + 1 | tostring) + "** · nit · low · confirmed\n\n**t**")}]}' "$FIX/code-spans-leading-space.json" > "$WORK/review-leading-space.json"
is "a value as code: place writes a path that begins with a space as the fixture's span" "$(gh place 7 "$WORK/review-leading-space.json" | jq -c '.body | split("\n") as $l | [range(0; $l | length) | select($l[.] | startswith("<!-- redline:")) | $l[. + 1]]')" "$(jq -c '[.[].span]' "$FIX/code-spans-leading-space.json")"
jq '[{id: 70, user: {login: "author"}, state: "COMMENTED", body: ("Redline round 1\n\nS\n\n### Correctness (" + (length | tostring) + ")\n\n" + ([to_entries[] | "- **R1-" + (.key + 1 | tostring) + "** · correctness · low · confirmed · " + .value.span + " · t"] | join("\n")))}]' "$FIX/code-spans-leading-space.json" > "$WORK/pages/reviews-23.json"
jq '[to_entries[] | {id: (2400 + .key + 1), pull_request_review_id: 70, in_reply_to_id: null, user: {login: "author"}, path: .value.path, line: .value.line, side: "RIGHT", body: ("**R1-" + (.key + 1 | tostring) + "** · correctness · low · confirmed\n\n**t**")}]' "$FIX/code-spans-leading-space.json" > "$WORK/pages/comments-23.json"
is "a value as code: prior-findings reads a path that begins with a space back with it, and takes the padding off only when both ends carry it" "$(gh prior-findings 23 | jq -c '[.[] | [.file, .line]]')" "$(jq -c '[.[] | [.path, .line]]' "$FIX/code-spans-leading-space.json")"
cp "$FIX/reviews-23.json" "$FIX/comments-23.json" "$WORK/pages/"

echo "# threads and resolve-threads"
rm -f "$WORK/pages/resolved.log"
th="$(gh threads 13)"; code=$?
is "threads: exits 0" "$code" "0"
is "threads: every thread of both pages, in path, line, first comment order" "$(jq -c '[.[].id]' <<<"$th")" '["PRRT_1","PRRT_2","PRRT_3","PRRT_4","PRRT_5","PRRT_6"]'
is "threads: a thread carries its state, place and each comment's id and login" "$(jq -c '.[1] | [.resolved, .path, .line, [.comments[] | [.id, .user]]]' <<<"$th")" '[false,"app/b.php",9,[[1303,"author"],[1304,"author"],[1305,"marcamos"]]]'
is "threads: a resolved thread says so, a null line stays null" "$(jq -c '[.[3].resolved, .[4].line]' <<<"$th")" "[true,null]"
is "threads: reads nothing but the query (no mutation logged)" "$([[ -e "$WORK/pages/resolved.log" ]] && echo yes || echo no)" "no"
rt="$(gh resolve-threads 13 1301 1302 1303 1304 1307 1308 1309 1399)"; code=$?
is "resolve-threads: exits 0" "$code" "0"
is "resolve-threads: resolves the thread whose first and last comments are both in the list" "$(jq -c '.resolved' <<<"$rt")" '[{"id":1301,"thread":"PRRT_1"}]'
is "resolve-threads: skips a thread a human last spoke in, one a human opened (only its reply is Redline's), one already resolved and an id in no thread, each with its reason" "$(jq -c '.skipped' <<<"$rt")" '[{"id":1303,"reason":"last comment 1305 is not Redline'\''s"},{"id":1306,"reason":"opened by comment 1306, not Redline'\''s"},{"id":1308,"reason":"already resolved"},{"id":1399,"reason":"no thread holds comment 1399"}]'
is "resolve-threads: a thread none of the ids name is not touched or listed" "$(jq -c '[.resolved[].id, .skipped[].id] | index(1310)' <<<"$rt")" "null"
is "resolve-threads: one mutation, for the resolved thread only" "$(cut -f1 "$WORK/pages/resolved.log")" "PRRT_1"
is "resolve-threads: the mutation is the pinned string, parameterised by the thread id alone" "$(cut -f2 "$WORK/pages/resolved.log")" 'mutation($threadId: ID!) { resolveReviewThread(input: {threadId: $threadId}) { thread { id isResolved } } }'
rm -f "$WORK/pages/resolved.log"
is "resolve-threads: a root given without its reply id is skipped, since the last comment is not in the list" "$(gh resolve-threads 13 1301 | jq -c '[.resolved, .skipped]')" '[[],[{"id":1301,"reason":"last comment 1302 is not Redline'\''s"}]]'
is "resolve-threads: nothing resolved means no mutation sent" "$([[ -e "$WORK/pages/resolved.log" ]] && echo yes || echo no)" "no"
is "resolve-threads: the reply id alone names its thread too, and the thread is handled once" "$(gh resolve-threads 13 1302 1301 1302 | jq -c '[.resolved, .skipped]')" '[[{"id":1301,"thread":"PRRT_1"}],[]]'
rm -f "$WORK/pages/resolved.log"
is "resolve-threads: a thread with a teammate's comment between Redline's two is skipped with that comment's id" "$(gh resolve-threads 13 1311 1313 | jq -c '[.resolved, .skipped]')" '[[],[{"id":1311,"reason":"comment 1312 is not Redline'\''s"}]]'
is "resolve-threads: a comment between Redline's two means no mutation sent" "$([[ -e "$WORK/pages/resolved.log" ]] && echo yes || echo no)" "no"

echo "# defer: a deferred finding's drafted issue, filed once (#95)"
D="$WORK/repo/agent-os/specs/2026-11-16-1026-94-review-round-2/redline"; mkdir -p "$D"
REL="agent-os/specs/2026-11-16-1026-94-review-round-2/redline"
LOG="$WORK/pages/issue.log"
LAST='Deferred from pull request #94 by Redline (round 2, finding R2-3).'
# draft <file> <title> <last line>: a draft as the workflow writes it.
draft() { printf '%s\n' "# $2" '' 'The job retries at once.' '' '- **Where:** `app/Jobs/SyncOrders.php:88`' '' "$3" > "$1"; }
draft "$D/issue-R2-3.md" 'Back off retries in <b> the queue client for @sam' "$LAST"
REC="$D/round-2-deferred.json"
out="$(gh defer issue R2-3 "$D/issue-R2-3.md" "$REC")"; code=$?
is "defer issue: exits 0" "$code" "0"
is "defer issue: prints the finding, the issue, the draft's path from its repository's root, and that it was opened" "$(jq -c . <<<"$out")" "{\"finding\":\"R2-3\",\"where\":\"issue\",\"number\":123,\"url\":\"https://github.com/o/r/issues/123\",\"path\":\"$REL/issue-R2-3.md\",\"reused\":false}"
is "defer issue: the record holds the finding's entry" "$(jq -c . "$REC")" "{\"R2-3\":{\"where\":\"issue\",\"number\":123,\"url\":\"https://github.com/o/r/issues/123\",\"path\":\"$REL/issue-R2-3.md\"}}"
is "defer issue: one lookup, then one create" "$(cut -f1 "$LOG" | tr '\n' ' ')" "list create "
is "defer issue: the lookup searches issue bodies for the draft's last line" "$(sed -n '1p' "$LOG" | cut -f2)" "\"$LAST\" in:body"
is "defer issue: the title is the draft's first line without its marker, as written" "$(sed -n '2p' "$LOG" | cut -f2)" 'Back off retries in <b> the queue client for @sam'
is "defer issue: the body is the issue's marker, then everything after the empty second line" "$(sed -n '2p' "$LOG" | cut -f3)" "\"<!-- redline:issue -->\\nThe job retries at once.\\n\\n- **Where:** \`app/Jobs/SyncOrders.php:88\`\\n\\n$LAST\\n\""
out="$(gh defer issue R2-3 "$D/issue-R2-3.md" "$REC")"
is "defer issue, again: the recorded issue is printed as reused" "$(jq -c '[.number, .reused]' <<<"$out")" "[123,true]"
is "defer issue, again: GitHub is not called, so no second issue is opened" "$(wc -l < "$LOG" | tr -d ' ')" "2"
is "defer draft over a recorded issue: the issue stands" "$(gh defer draft R2-3 "$D/issue-R2-3.md" "$REC" | jq -c '[.where, .number, .reused]')" '["issue",123,true]'
draft "$D/issue-R2-6.md" 'Split OrderExporter out of the controller' 'Deferred from pull request #94 by Redline (round 2, finding R2-6).'
is "defer issue, a second finding: its own issue" "$(gh defer issue R2-6 "$D/issue-R2-6.md" "$REC" | jq -c '[.finding, .number, .reused]')" '["R2-6",124,false]'
is "defer issue, a second finding: the record keeps both" "$(jq -c '[keys, .["R2-3"].number, .["R2-6"].number]' "$REC")" '[["R2-3","R2-6"],123,124]'
rm -f "$LOG"
out="$(gh defer draft R2-7 "$D/issue-R2-3.md" "$D/round-2-drafts.json")"; code=$?
is "defer draft: exits 0 and prints the path, with no number" "$code $(jq -c . <<<"$out")" "0 {\"finding\":\"R2-7\",\"where\":\"draft\",\"number\":0,\"url\":\"\",\"path\":\"$REL/issue-R2-3.md\",\"reused\":false}"
is "defer draft: the record holds the path" "$(jq -c . "$D/round-2-drafts.json")" "{\"R2-7\":{\"where\":\"draft\",\"path\":\"$REL/issue-R2-3.md\"}}"
is "defer draft: GitHub is not called" "$([[ -e "$LOG" ]] && echo yes || echo no)" "no"
is "defer issue over a recorded draft: the issue is opened and replaces the entry" "$(gh defer issue R2-7 "$D/issue-R2-3.md" "$D/round-2-drafts.json" | jq -c '[.where, .number, .reused]') $(jq -r '.["R2-7"].where' "$D/round-2-drafts.json")" '["issue",123,false] issue'
rm -f "$LOG"
# The record is gone and the issue is not: the draft's last line finds it, as the last line of the
# body (GitHub's line ends and an empty line after it included), never inside another line.
jq -n --arg last "$LAST" '[{number: 78, url: "https://github.com/o/r/issues/78", body: ("- **Where:** `app/Jobs/SyncOrders.php:88`\n- **Why it is not fixed in #94:** The retry policy lives in the queue client.\n- **Proposed fix:** Back off.\n\nIt quotes the line: " + $last + " and goes on")}, {number: 77, url: "https://github.com/o/r/issues/77", body: ("The job retries at once.\r\n\r\n- **Where:** `app/Jobs/SyncOrders.php:88`\r\n- **Why it is not fixed in #94:** The retry policy lives in the queue client.\r\n- **Proposed fix:** Back off.\r\n\r\n" + $last + "\r\n")}]' > "$WORK/pages/issues-list.json"
out="$(gh defer issue R2-3 "$D/issue-R2-3.md" "$D/lost.json")"
is "defer issue, no record but the issue exists: found by the draft's last line, and reused" "$(jq -c '[.number, .url, .reused]' <<<"$out")" '[77,"https://github.com/o/r/issues/77",true]'
is "defer issue, no record but the issue exists: recorded" "$(jq -c '.["R2-3"] | [.where, .number]' "$D/lost.json")" '["issue",77]'
is "defer issue, no record but the issue exists: nothing is created" "$(cut -f1 "$LOG" | tr '\n' ' ')" "list "
rm -f "$LOG"
jq -n --arg last "$LAST" '[{number: 78, url: "https://github.com/o/r/issues/78", body: ("- **Where:** `app/Jobs/SyncOrders.php:88`\n- **Why it is not fixed in #94:** The retry policy lives in the queue client.\n- **Proposed fix:** Back off.\n\nIt quotes the line: " + $last + " and goes on")}]' > "$WORK/pages/issues-list.json"
is "defer issue: a body that only quotes the line inside another is no match, so the issue is opened" "$(gh defer issue R2-3 "$D/issue-R2-3.md" "$D/quoted.json" | jq -c '[.number, .reused]') $(cut -f1 "$LOG" | tr '\n' ' ')" '[123,false] list create '
rm -f "$LOG"
# The line on a line of its own above the body's last (#88): the body of another finding's issue,
# whose free text quoted this one's line and which ends with its own. It is no match.
jq -n --arg last "$LAST" '[{number: 79, url: "https://github.com/o/r/issues/79", body: ("The job retries at once.\n" + $last + "\n\n- **Where:** `app/Jobs/SyncOrders.php:88`\n- **Why it is not fixed in #94:** The retry policy lives in the queue client.\n- **Proposed fix:** Back off.\n\nDeferred from pull request #94 by Redline (round 2, finding R2-2).\n")}]' > "$WORK/pages/issues-list.json"
is "defer issue: a body that holds the line above its own last line is another finding's, so the issue is opened" "$(gh defer issue R2-3 "$D/issue-R2-3.md" "$D/above.json" | jq -c '[.number, .reused]') $(cut -f1 "$LOG" | tr '\n' ' ')" '[123,false] list create '
rm -f "$LOG" "$WORK/pages/issues-list.json"
GH_FAKE_CREATE_FAIL=1 gh defer issue R2-8 "$D/issue-R2-3.md" "$D/failed.json" >/dev/null 2>"$WORK/err"; code=$?
is "defer issue, a failed create: exits 1 with gh's error, then the call that failed" "$code $(cat "$WORK/err")" "1 HTTP 403: Resource not accessible by integration"$'\n''redline-gh.sh: the create on GitHub failed'
is "defer issue, a failed create: writes no record" "$([[ -e "$D/failed.json" ]] && echo yes || echo no)" "no"
rm -f "$LOG"
GH_FAKE_LIST_FAIL=1 gh defer issue R2-8 "$D/issue-R2-3.md" "$D/failed.json" >/dev/null 2>&1; code=$?
is "defer issue, a failed lookup: exits 1, creates nothing and writes no record" "$code $(cut -f1 "$LOG" | tr '\n' ' ')$([[ -e "$D/failed.json" ]] && echo yes || echo no)" "1 list no"
rm -f "$LOG"
# gh's own exit status is not the script's (#97, R4-1): a lookup or create that gh fails with 4,
# as it does when it needs a login, still exits 1, names the call and writes no record.
GH_FAKE_FAIL_CODE=4 GH_FAKE_LIST_FAIL=1 gh defer issue R2-8 "$D/issue-R2-3.md" "$D/failed.json" >/dev/null 2>"$WORK/err"; code=$?
is "defer issue, a lookup gh fails with status 4: exits 1, names the lookup, creates nothing and writes no record" "$code $(grep -c '^redline-gh.sh: the lookup on GitHub failed$' "$WORK/err") $(cut -f1 "$LOG" | tr '\n' ' ')$([[ -e "$D/failed.json" ]] && echo yes || echo no)" "1 1 list no"
rm -f "$LOG"
GH_FAKE_FAIL_CODE=4 GH_FAKE_CREATE_FAIL=1 gh defer issue R2-8 "$D/issue-R2-3.md" "$D/failed.json" >/dev/null 2>"$WORK/err"; code=$?
is "defer issue, a create gh fails with status 4: exits 1, names the create and writes no record" "$code $(grep -c '^redline-gh.sh: the create on GitHub failed$' "$WORK/err") $([[ -e "$D/failed.json" ]] && echo yes || echo no)" "1 1 no"
rm -f "$LOG"
# A defer for another finding that finished while this one was on GitHub (#97, R1-2): the entry is
# merged into the record as the file stands when it is written, so the other entry is kept.
GH_FAKE_CREATE_WRITES="$D/overlap.json" GH_FAKE_CREATE_TEXT='{"R2-5":{"where":"issue","number":90,"url":"https://github.com/o/r/issues/90","path":"x.md"}}' gh defer issue R2-8 "$D/issue-R2-3.md" "$D/overlap.json" >/dev/null
is "defer issue, another finding recorded meanwhile: the record keeps both entries" "$(jq -c 'keys' "$D/overlap.json")" '["R2-5","R2-8"]'
is "defer issue, another finding recorded meanwhile: this finding's entry is the issue it opened" "$(jq -c '[.["R2-8"].number, .["R2-5"].number]' "$D/overlap.json")" '[123,90]'
rm -f "$LOG"
# A record that is no JSON object when the entry is written (#97, R1-3): exit 1, naming the entry
# with the issue it opened, and no temp file left beside the record.
mkdir -p "$D/corrupt"
GH_FAKE_CREATE_WRITES="$D/corrupt/round-2-deferred.json" GH_FAKE_CREATE_TEXT='not json' gh defer issue R2-8 "$D/issue-R2-3.md" "$D/corrupt/round-2-deferred.json" >/dev/null 2>"$WORK/err"; code=$?
is "defer issue, a record that is no JSON object when the entry is written: exits 1, naming the issue opened" "$code $(grep -c 'https://github.com/o/r/issues/123' "$WORK/err")" "1 1"
is "defer issue, a record that is no JSON object when the entry is written: no temp file is left beside it" "$(leftover "$D/corrupt")" "0"
rm -f "$LOG"
# A record that cannot be written once the issue is open (#97, R2-1): its folder is a file, so
# making it fails after the create; exit 1, naming the entry with the issue it opened.
printf 'not a folder\n' > "$D/blocked"
gh defer issue R2-8 "$D/issue-R2-3.md" "$D/blocked/round-2-deferred.json" >/dev/null 2>"$WORK/err"; code=$?
is "defer issue, a record whose folder cannot be made once the issue is open: exits 1, naming the issue opened" "$code $(grep -c 'not recorded: .*https://github.com/o/r/issues/123' "$WORK/err")" "1 1"
rm -f "$LOG"
cp "$D/issue-R2-3.md" "$WORK/pages/loose.md"
is "defer draft: a draft outside any repository keeps its path as given" "$(gh defer draft R2-9 "$WORK/pages/loose.md" "$WORK/pages/loose.json" | jq -r .path)" "$WORK/pages/loose.md"
gh defer open R2-3 "$D/issue-R2-3.md" "$REC" 2>/dev/null; is "defer: a mode other than issue or draft exits 2" "$?" "2"
gh defer issue 23 "$D/issue-R2-3.md" "$REC" 2>/dev/null; is "defer: a finding that is no id exits 2" "$?" "2"
gh defer issue R2-3 "$D/missing.md" "$REC" 2>/dev/null; is "defer: a missing draft exits 2" "$?" "2"
printf '%s\n' 'Back off retries' '' 'body' > "$D/untitled.md"
gh defer issue R2-3 "$D/untitled.md" "$D/untitled.json" 2>/dev/null; is "defer: a draft whose first line is no title exits 2" "$?" "2"
printf '%s\n' '# Back off retries' 'body on the second line' > "$D/crowded.md"
gh defer issue R2-3 "$D/crowded.md" "$D/untitled.json" 2>/dev/null; is "defer: a draft whose second line is not empty exits 2" "$?" "2"
echo '[]' > "$D/array.json"
gh defer issue R2-3 "$D/issue-R2-3.md" "$D/array.json" 2>/dev/null; is "defer: a record that is not a JSON object exits 2" "$?" "2"
is "defer: a usage error calls nothing" "$([[ -e "$LOG" ]] && echo yes || echo no)" "no"
gh issue-create "A title" "$D/issue-R2-3.md" 2>/dev/null; is "issue-create is gone: defer is the one way an issue is opened" "$?" "2"
is "issue-create is gone: nothing was opened" "$([[ -e "$LOG" ]] && echo yes || echo no)" "no"

echo "# the marker: what each writer posts (#146)"
# What `reply`, `comment`, `post-review` and `defer` put on GitHub: the file's text with one hidden
# line, <!-- redline:<kind> -->, directly under the workflow's opening line (line 2; line 3 of a
# reply posted as a PR comment, in the empty line under its header; line 1 of an issue). The kind is
# read off the file's own first line, and a file that opens with none of Redline's first lines is
# posted as written, with one line on stderr. Each body is compared as the JSON string the shim
# logged, so a trailing newline counts.
MK="$WORK/marker"; mkdir -p "$MK"
RLOG="$PAGES/replies.log"; CLOG="$PAGES/comments.log"
posted_reply() { tail -n 1 "$RLOG" | cut -f2 | jq -c '.body'; }
posted_comment() { tail -n 1 "$CLOG"; }
UNMARKED="opens with none of Redline's first lines; posted without a marker"
printf '%s\n' 'Redline round 1: fixed in 1234567 (redline: R1-1 add the filter). · decided by: redline' > "$MK/reply.md"
out="$(gh reply 20 1001 "$MK/reply.md" 2>"$WORK/err")"; code=$?
is "marker: reply exits 0 and prints the reply's id and URL, with nothing on stderr" "$code $(jq -c . <<<"$out") $(cat "$WORK/err")" '0 {"id":7001,"html_url":"https://github.com/o/r/pull/20#discussion_r7001"} '
is "marker: a reply in a thread carries its marker on line 2" "$(posted_reply)" '"Redline round 1: fixed in 1234567 (redline: R1-1 add the filter). · decided by: redline\n<!-- redline:reply -->\n"'
is "marker: the reply goes to its comment's thread" "$(tail -n 1 "$RLOG" | cut -f1)" 'repos/{owner}/{repo}/pulls/20/comments/1001/replies'
printf '%s\n' 'Redline human review 1: fixed in 2345678 (redline: H1-1 test the empty case). · decided by: @marcamos' '' '<!-- redline:answers 906 -->' > "$MK/human.md"
gh reply 20 906 "$MK/human.md" >/dev/null
is "marker: a human review reply carries it on line 2 and keeps its answers line last" "$(posted_reply)" '"Redline human review 1: fixed in 2345678 (redline: H1-1 test the empty case). · decided by: @marcamos\n<!-- redline:reply -->\n\n<!-- redline:answers 906 -->\n"'
printf '%s\n' 'Redline human review 1:' '' '**H1-1**: fixed in 2345678 (x). · decided by: @marcamos' '' '**H1-2**: no change requested. A remark. · decided by: redline' > "$MK/merged.md"
gh reply 20 906 "$MK/merged.md" >/dev/null
is "marker: a reply that answers several findings carries it under its title line" "$(posted_reply)" '"Redline human review 1:\n<!-- redline:reply -->\n\n**H1-1**: fixed in 2345678 (x). · decided by: @marcamos\n\n**H1-2**: no change requested. A remark. · decided by: redline\n"'
printf '%s\n' 'Redline round 1: declined: the filter is applied upstream,' 'in the scope the controller adds.' '' ' · decided by: redline' > "$MK/runs-on.md"
gh reply 20 1001 "$MK/runs-on.md" >/dev/null
is "marker: a reply whose free text runs on to a second line carries it between the two" "$(posted_reply)" '"Redline round 1: declined: the filter is applied upstream,\n<!-- redline:reply -->\nin the scope the controller adds.\n\n · decided by: redline\n"'
printf '%s' 'Redline round 2: not changed in this round. x · decided by: redline' > "$MK/bare.md"
gh reply 20 1001 "$MK/bare.md" >/dev/null
is "marker: a file with no final newline gets none: the marker is its last line" "$(posted_reply)" '"Redline round 2: not changed in this round. x · decided by: redline\n<!-- redline:reply -->"'
printf '%s\n' 'Will do.' > "$MK/hand.md"
out="$(gh reply 20 1001 "$MK/hand.md" 2>"$WORK/err")"; code=$?
is "marker: a reply that opens with none of Redline's first lines is posted as written, exit 0" "$code $(posted_reply)" '0 "Will do.\n"'
is "marker: and one line on stderr names the file and says it went without a marker" "$(cat "$WORK/err")" "redline-gh.sh: $MK/hand.md $UNMARKED"
printf '%s\n' 'Redline round 1 said fixed, but the export still fails.' > "$MK/no-colon.md"
gh reply 20 1001 "$MK/no-colon.md" >/dev/null 2>"$WORK/err"
is "marker: Redline's words with no colon after the round are not a reply's first line" "$(posted_reply) $(grep -c "$UNMARKED" "$WORK/err")" '"Redline round 1 said fixed, but the export still fails.\n" 1'
printf '%s\n' 'Redline round 1:' '' 'Track it:' 'a second line' '' '· decided by: @author' > "$MK/colon-end.md"
gh reply 20 1001 "$MK/colon-end.md" >/dev/null 2>"$WORK/err"
is "marker: a round reply whose first line ends at the round's colon carries its marker on line 2, with nothing on stderr (#167, R1-2)" "$(posted_reply) $(grep -c "$UNMARKED" "$WORK/err")" '"Redline round 1:\n<!-- redline:reply -->\n\nTrack it:\na second line\n\n· decided by: @author\n" 0'
printf '%s\n' 'Redline round 1: declined:' '' 'the filter is applied upstream,' 'in the scope the controller adds.' '' '· decided by: redline' > "$MK/declined-end.md"
gh reply 20 1001 "$MK/declined-end.md" >/dev/null 2>"$WORK/err"
is "marker: a decline whose first line ends at \`declined:\` is marked, before this change and after it, since the round's colon keeps its space (#167, R1-2)" "$(posted_reply) $(grep -c "$UNMARKED" "$WORK/err")" '"Redline round 1: declined:\n<!-- redline:reply -->\n\nthe filter is applied upstream,\nin the scope the controller adds.\n\n· decided by: redline\n" 0'
printf '%s\n' 'Redline round 1:x' > "$MK/colon-runs-on.md"
gh reply 20 1001 "$MK/colon-runs-on.md" >/dev/null 2>"$WORK/err"
is "marker: words that run on after the round's colon are still no reply's first line (#167, R1-2)" "$(posted_reply) $(grep -c "$UNMARKED" "$WORK/err")" '"Redline round 1:x\n" 1'
printf '%s\n' 'Redline round 1: fixed in 1234567 (x). · decided by: redline' '<!-- redline:reply -->' > "$MK/twice.md"
gh reply 20 1001 "$MK/twice.md" >/dev/null 2>"$WORK/err"
is "marker: a body that already holds the marker on its line is not marked twice" "$(posted_reply) $(cat "$WORK/err")" '"Redline round 1: fixed in 1234567 (x). · decided by: redline\n<!-- redline:reply -->\n" '
printf '%s\n' 'Redline round 1: declined: the marker is quoted below. · decided by: redline' '' '```' '<!-- redline:reply -->' '```' > "$MK/quoted.md"
gh reply 20 1001 "$MK/quoted.md" >/dev/null
is "marker: a marker quoted in a fenced block is no marker: the reply still gets its own on line 2" "$(posted_reply)" '"Redline round 1: declined: the marker is quoted below. · decided by: redline\n<!-- redline:reply -->\n\n```\n<!-- redline:reply -->\n```\n"'
printf '%s\n' 'Redline round 1: fixed in 1234567 (x). · decided by: redline' '<!-- redline:review -->' > "$MK/other-kind.md"
gh reply 20 1001 "$MK/other-kind.md" >/dev/null
is "marker: a marker of another kind on line 2 is not the reply's: its own goes above it" "$(posted_reply)" '"Redline round 1: fixed in 1234567 (x). · decided by: redline\n<!-- redline:reply -->\n<!-- redline:review -->\n"'

printf '%s\n' 'Redline handoff' '' 'Redline ran 2 review rounds.' > "$MK/handoff.md"
out="$(gh comment 20 "$MK/handoff.md" 2>"$WORK/err")"; code=$?
is "marker: comment exits 0 and prints the comment's URL, with nothing on stderr" "$code $out $(cat "$WORK/err")" "0 https://github.com/o/r/pull/20#issuecomment-1 "
is "marker: the handoff carries its marker on line 2" "$(posted_comment)" '"Redline handoff\n<!-- redline:handoff -->\n\nRedline ran 2 review rounds.\n"'
printf '%s\n' 'Redline stopped at the round cap' '' 'Redline reached its cap of 3 revise rounds.' > "$MK/cap.md"
gh comment 20 "$MK/cap.md" >/dev/null
is "marker: the cap-hit comment carries its own" "$(posted_comment)" '"Redline stopped at the round cap\n<!-- redline:cap -->\n\nRedline reached its cap of 3 revise rounds.\n"'
printf '%s\n' 'Redline human review 1 · review by @marcamos: fixed H1-1 in 1 commit (pushed).' > "$MK/summary.md"
gh comment 20 "$MK/summary.md" >/dev/null
is "marker: the one-line summary carries its own on line 2" "$(posted_comment)" '"Redline human review 1 · review by @marcamos: fixed H1-1 in 1 commit (pushed).\n<!-- redline:summary -->\n"'
printf '%s\n' 'Redline human review 1 · review by @coderabbitai[bot]: fixed H1-1 in 1 commit (pushed).' > "$MK/summary-bot.md"
gh comment 20 "$MK/summary-bot.md" >/dev/null 2>"$WORK/err"
BOTSUM="$(posted_comment)"
is "marker: a summary for a bot's review, whose login ends in [bot], carries its own on line 2 (#157, R1-1)" "$BOTSUM $(cat "$WORK/err")" '"Redline human review 1 · review by @coderabbitai[bot]: fixed H1-1 in 1 commit (pushed).\n<!-- redline:summary -->\n" '
printf '%s\n' 'Redline human review 1 · review by @: fixed H1-1 in 1 commit (pushed).' > "$MK/summary-nobody.md"
gh comment 20 "$MK/summary-nobody.md" >/dev/null 2>"$WORK/err"
is "marker: so does one whose reviewer had no login (#157, R1-1)" "$(posted_comment) $(cat "$WORK/err")" '"Redline human review 1 · review by @: fixed H1-1 in 1 commit (pushed).\n<!-- redline:summary -->\n" '
printf '%s\n' 'Redline human review 4 · review by @marcamos and @sam: two reviewers.' > "$MK/summary-two.md"
gh comment 20 "$MK/summary-two.md" >/dev/null 2>"$WORK/err"
is "marker: a login is one run with no space: a first line naming two is no summary (#157, R1-1)" "$(posted_comment) $(grep -c "$UNMARKED" "$WORK/err")" '"Redline human review 4 · review by @marcamos and @sam: two reviewers.\n" 1'
printf '%s\n' '<!-- redline:R1-3 -->' '**R1-3** · `app/gone.php:2` · from the Redline round 1 review body' '' 'Redline round 1: fixed in 3456789 (redline: R1-3 drop it). · decided by: redline' > "$MK/body-reply.md"
gh comment 20 "$MK/body-reply.md" >/dev/null 2>"$WORK/err"
is "marker: a reply posted as a PR comment carries it on line 3, in place of the empty line, so the reply stays line 4" "$(posted_comment) $(cat "$WORK/err")" '"<!-- redline:R1-3 -->\n**R1-3** · `app/gone.php:2` · from the Redline round 1 review body\n<!-- redline:reply -->\nRedline round 1: fixed in 3456789 (redline: R1-3 drop it). · decided by: redline\n" '
printf '%s\n' '<!-- redline:H1-2 -->' '**H1-2** · from review 7 by @marcamos' '' 'Redline human review 1: no change requested. A remark. · decided by: redline' > "$MK/body-reply-human.md"
gh comment 20 "$MK/body-reply-human.md" >/dev/null
is "marker: so does the answer to a teammate's review body" "$(posted_comment)" '"<!-- redline:H1-2 -->\n**H1-2** · from review 7 by @marcamos\n<!-- redline:reply -->\nRedline human review 1: no change requested. A remark. · decided by: redline\n"'
printf '%s\n' '<!-- redline:R1-3 -->' '**R1-4** · `app/gone.php:2` · from the Redline round 1 review body' '' 'Redline round 1: fixed.' > "$MK/body-reply-other-id.md"
gh comment 20 "$MK/body-reply-other-id.md" >/dev/null 2>"$WORK/err"
is "marker: a header that names another finding than its marker is no reply's opening" "$(posted_comment | jq -r 'split("\n")[2]') $(grep -c "$UNMARKED" "$WORK/err")" ' 1'
printf '%s\n' '<!-- redline:R1-3 -->' '**R1-3** · `app/gone.php:2` · from the Redline round 1 review body' 'Redline round 1: fixed.' > "$MK/body-reply-no-gap.md"
gh comment 20 "$MK/body-reply-no-gap.md" >/dev/null 2>"$WORK/err"
is "marker: nor is one whose third line is not empty: no line of it is replaced" "$(posted_comment) $(grep -c "$UNMARKED" "$WORK/err")" '"<!-- redline:R1-3 -->\n**R1-3** · `app/gone.php:2` · from the Redline round 1 review body\nRedline round 1: fixed.\n" 1'
printf '%s\n' 'Redline round 3' '' 'Reviewed the whole pull request.' > "$MK/review-as-comment.md"
gh comment 20 "$MK/review-as-comment.md" >/dev/null 2>"$WORK/err"
is "marker: a review's first line opens no PR comment: posted as written, and stderr says so" "$(posted_comment) $(cat "$WORK/err")" "\"Redline round 3\\n\\nReviewed the whole pull request.\\n\" redline-gh.sh: $MK/review-as-comment.md $UNMARKED"
printf '%s\n' 'Redline stopped at the round cap, and then some' > "$MK/cap-like.md"
gh comment 20 "$MK/cap-like.md" >/dev/null 2>"$WORK/err"
is "marker: a first line that only begins with the cap-hit comment's is not the cap-hit comment's" "$(posted_comment) $(grep -c "$UNMARKED" "$WORK/err")" '"Redline stopped at the round cap, and then some\n" 1'
printf '%s\n' 'Redline handoff notes, by hand' > "$MK/handoff-like.md"
gh comment 20 "$MK/handoff-like.md" >/dev/null 2>"$WORK/err"
is "marker: a first line that only begins with the handoff's is not the handoff's" "$(posted_comment) $(grep -c "$UNMARKED" "$WORK/err")" '"Redline handoff notes, by hand\n" 1'

fresh_posts
out="$(gh post-review 20 "$WORK/review-20-listed.json" 2>"$WORK/err")"; code=$?
is "marker: post-review exits 0 with nothing on stderr" "$code $(cat "$WORK/err")" "0 "
is "marker: a review carries its marker on line 2, above its summary" "$(sed -n '1p' "$PAGES/posts.log" | jq -c '.body | split("\n")[0:4]')" '["Redline round 1","<!-- redline:review -->","","Two findings."]'
is "marker: the comment moved into the body keeps its own marker, under the heading" "$(post_body 1 | grep -c '^<!-- redline:R1-2 -->$') $(post_body 1 | grep -c '^<!-- redline:review -->$')" "1 1"
is "marker: no inline comment carries one, as posted or as printed" "$(sed -n '1p' "$PAGES/posts.log" | jq -c '[.comments[].body]') $(jq -c '[.comments[].body]' <<<"$out")" '["**R1-1** · nit · low · confirmed\n\n**On a listed patch**"] ["**R1-1** · nit · low · confirmed\n\n**On a listed patch**"]'
is "marker: place prints the placement alone, with no marker" "$(gh place 20 "$WORK/review-20-listed.json" | jq -c '.body | split("\n")[0:3]')" '["Redline round 1","","Two findings."]'
jq -n '{body: "Redline round 1\n<!-- redline:review -->\n\nOne finding.", comments: [{path: "src/small.js", line: 10, body: "**R1-1** · nit · low · confirmed\n\n**On a listed patch**"}]}' > "$MK/review-twice.json"
fresh_posts
gh post-review 20 "$MK/review-twice.json" >/dev/null 2>"$WORK/err"
is "marker: a review body that already holds the marker on line 2 is not marked twice" "$(post_body 1) $(cat "$WORK/err")" $'Redline round 1\n<!-- redline:review -->\n\nOne finding. '
jq -n '{body: "Redline round 1: a first line that runs on\n\nOne finding.", comments: [{path: "src/small.js", line: 10, body: "**R1-1** · nit · low · confirmed\n\n**On a listed patch**"}]}' > "$MK/review-other.json"
fresh_posts
gh post-review 20 "$MK/review-other.json" >/dev/null 2>"$WORK/err"; code=$?
is "marker: a review whose first line is not the round alone is posted as written, exit 0, and stderr says so" "$code $(post_body 1 | head -n 1) $(cat "$WORK/err")" "0 Redline round 1: a first line that runs on redline-gh.sh: $MK/review-other.json $UNMARKED"
fresh_posts; echo "data/huge.json" > "$PAGES/too-large.txt"
gh post-review 20 "$WORK/review-20-post.json" >/dev/null 2>&1
is "marker: a review posted again after a refusal carries the marker each time" "$(post_body 1 | sed -n 2p) $(post_body 2 | sed -n 2p)" "<!-- redline:review --> <!-- redline:review -->"
fresh_posts

echo "# whose a review is: has-review and last-round (#146)"
# PR 28 is a pull request as this release posts it, made here by the writers: round 1 with five
# findings (four inline, one moved into the body), round 2 with no finding, and round 11, a
# review posted by hand through the script with none of the workflow's other lines, which only
# its marker tells; then a reply in the thread of R1-1 and of R1-5 (whose own text quotes the
# marker in a fenced block and names no owner, so only its marker tells it) and a reply to R1-2
# posted as a PR comment. Every body is taken from
# what the script sent the shim, so the readers read what the writer wrote. PR 29 is PR 28 with a
# teammate's posts beside Redline's (tests/gh-fixtures/*-29-teammate.json). The reviews: T1, which
# opens with Redline's words; T2, which also quotes the marker in a fenced block; T2 with the
# fence left open; a first line that is the round alone over a teammate's own words; and the
# marker on line 1, on line 3, of another kind on line 2, and under a fence. The replies and the
# PR comments are described where they are read. PR 30 holds posts with no marker, one for each
# half of the whole-line test and the ones that hold none.
jq -n '{body: "Redline round 1\n\nReviewed the whole pull request.\n\nFive findings.\n\n### Correctness (5)\n\n- **R1-1** · correctness · high · confirmed · `src/small.js:7` · Missing status filter\n- **R1-2** · correctness · low · confirmed · `assets/logo.png:1` · In an image\n- **R1-3** · correctness · low · confirmed · `src/small.js:8` · Never answered\n- **R1-4** · correctness · low · confirmed · `src/small.js:10` · Never answered either\n- **R1-5** · nit · low · confirmed · `src/small.js:11` · Declined with a quote\n\nEach item has an inline comment.", comments: [
    {path: "src/small.js", line: 7, body: "**R1-1** · correctness · high · confirmed\n\n**Missing status filter**"},
    {path: "assets/logo.png", line: 1, body: "**R1-2** · correctness · low · confirmed\n\n**In an image**"},
    {path: "src/small.js", line: 8, body: "**R1-3** · correctness · low · confirmed\n\n**Never answered**"},
    {path: "src/small.js", line: 10, body: "**R1-4** · correctness · low · confirmed\n\n**Never answered either**"},
    {path: "src/small.js", line: 11, body: "**R1-5** · nit · low · confirmed\n\n**Declined with a quote**"}
]}' > "$MK/review-28.json"
jq -n '{body: "Redline round 2\n\nFinal nit pass: reviewed only the nit fixes (aaaaaaa..bbbbbbb) for correctness bugs they introduced.\n\nNo findings.", comments: []}' > "$MK/review-clean.json"
jq -n '{body: "Redline round 11\n\nA review posted by hand through the script, with none of the other lines the workflow writes.", comments: []}' > "$MK/review-hand.json"
fresh_posts
gh post-review 20 "$MK/review-28.json" >/dev/null 2>&1
jq '[.[] | . + {user: {login: "author"}, original_line: .line, created_at: "2026-12-02T10:00:00Z"}]' "$PAGES/comments-20.json" > "$MK/inline-28.json"
gh post-review 20 "$MK/review-clean.json" >/dev/null 2>&1
gh post-review 20 "$MK/review-hand.json" >/dev/null 2>&1
jq -s '[to_entries[] | {id: (900 + .key), user: {login: "author"}, state: "COMMENTED", body: .value.body, submitted_at: "2026-12-02T10:0\(.key):00Z"}]' "$PAGES/posts.log" > "$PAGES/reviews-28.json"
fresh_posts
# The replies, posted through the script and served back as GitHub would: 9101 in the thread of
# R1-1 and 9102 in that of R1-5, each in a review of its own, and PR comment 60 for R1-2.
: > "$RLOG"; : > "$CLOG"
printf '%s' 'Redline round 1: declined: the filter is applied upstream. · decided by: redline' > "$MK/reply-R1-1.md"
printf '%s' $'Redline round 1: declined: the marker is quoted below, and this reply names no owner.\n\n```\n<!-- redline:reply -->\n```' > "$MK/reply-R1-5.md"
printf '%s' $'<!-- redline:R1-2 -->\n**R1-2** · `assets/logo.png:1` · from the Redline round 1 review body\n\nRedline round 1: fixed in 3456789 (redline: R1-2 drop it). · decided by: redline' > "$MK/reply-R1-2.md"
gh reply 20 9001 "$MK/reply-R1-1.md" >/dev/null; gh reply 20 9004 "$MK/reply-R1-5.md" >/dev/null; gh comment 20 "$MK/reply-R1-2.md" >/dev/null
jq -R 'split("\t") | {to: (.[0] | capture("comments/(?<id>[0-9]+)/replies").id | tonumber), body: (.[1] | fromjson | .body)}' "$RLOG" \
    | jq -s --slurpfile inline "$MK/inline-28.json" '$inline[0] + [to_entries[] | {id: (9101 + .key), user: {login: "author"}, pull_request_review_id: (910 + .key), in_reply_to_id: .value.to, path: "src/small.js", line: 10, original_line: 10, side: "RIGHT", body: .value.body, created_at: "2026-12-02T10:30:00Z"}]' > "$PAGES/comments-28.json"
jq -s '[to_entries[] | {id: (60 + .key), user: {login: "author"}, body: .value}]' "$CLOG" > "$PAGES/issue-comments-28.json"
jq -s '.[0] + .[1]' "$PAGES/reviews-28.json" "$PAGES/reviews-29-teammate.json" > "$PAGES/reviews-29.json"
jq -s '.[0] + .[1]' "$PAGES/comments-28.json" "$PAGES/comments-29-teammate.json" > "$PAGES/comments-29.json"
jq -s '.[0] + .[1]' "$PAGES/issue-comments-28.json" "$PAGES/issue-comments-29-teammate.json" > "$PAGES/issue-comments-29.json"
# rounds <pr> <round>...: has-review's exit for each round, in order.
rounds() { local n="$1" r out=""; shift; for r in "$@"; do gh has-review "$n" "$r" >/dev/null 2>&1; out="$out$?"; done; printf '%s\n' "$out"; }
is "whose review: the three reviews the script posted carry the marker on line 2" "$(jq -c '[.[].body | split("\n")[1]]' "$PAGES/reviews-28.json")" '["<!-- redline:review -->","<!-- redline:review -->","<!-- redline:review -->"]'
is "whose review: has-review finds each round the script posted, and no other" "$(rounds 28 1 2 3)" "001"
is "whose review: a review posted through the script with none of the workflow's other lines is Redline's by its marker alone" "$(rounds 28 11)" "0"
is "whose review: last-round reads them" "$(gh last-round 28)" "11"
is "whose review: beside a teammate's reviews, Redline's own rounds are still found" "$(rounds 29 1 2)" "00"
is "whose review: a teammate's review that opens with Redline's words is no posted round (T1)" "$(rounds 29 3)" "1"
is "whose review: nor is one that quotes the marker in a fenced block (T2)" "$(rounds 29 4)" "1"
is "whose review: nor one that leaves that fence open (T2 open)" "$(rounds 29 5)" "1"
is "whose review: a first line that is the round alone, over a teammate's own words, is no round" "$(rounds 29 6)" "1"
is "whose review: the marker on line 1, on line 3, of another kind on line 2, or under a fence proves nothing" "$(rounds 29 7 8 9 10)" "1111"
is "whose review: a first line that runs on past the round, over the scope sentence, is no round" "$(rounds 29 12)" "1"
is "whose review: last-round counts Redline's rounds alone" "$(gh last-round 29)" "11"
is "whose review, no marker: its own inline comment, its own marker under Not placed inline, or the scope sentence makes it Redline's" "$(rounds 30 1 2 3)" "000"
is "whose review, no marker: the first line alone does not, nor another review's comment, nor a comment of its own that opens with another round's id, nor a reply of its own that opens with one of its ids" "$(rounds 30 4)" "1"
is "whose review, no marker: the scope sentence under a second line that is not empty does not" "$(rounds 30 8)" "1"
is "whose review, no marker: its own finding's marker above the Not placed inline heading does not" "$(rounds 30 9)" "1"
is "whose review, no marker: a finding's marker above any Not placed inline heading does not" "$(rounds 30 5)" "1"
is "whose review: a marked body with GitHub's line ends is read" "$(rounds 30 6)" "0"
is "whose review, no marker: another round's marker under the heading does not" "$(rounds 30 7)" "1"
is "whose review: last-round over them" "$(gh last-round 30)" "6"
is "whose review: both read the reviews and the inline comments, once each" "$(: > "$PAGES/api.log"; gh has-review 30 1 >/dev/null; gh last-round 30 >/dev/null; cut -f1 "$PAGES/api.log" | tr '\n' ' ')" 'repos/{owner}/{repo}/pulls/30/reviews repos/{owner}/{repo}/pulls/30/comments repos/{owner}/{repo}/pulls/30/reviews repos/{owner}/{repo}/pulls/30/comments '
gh has-review 99 1 >/dev/null 2>&1; is "whose review: a gh error exits 2" "$?" "2"
gh last-round 99 >/dev/null 2>&1; is "whose review: last-round exits 2 on one too" "$?" "2"
# PR 36 (#157, R1-2): rounds a release from 0.4.0 to 0.5.2 posted, with no marker: round 1, then
# round 2, after round 1 changed no code, whose scope sentence says so and which placed no finding.
# Beside them, a teammate's review that opens "Redline round 3" with that sentence under a second
# line that is not empty.
jq -n '[
    {id: 960, user: {login: "author"}, state: "COMMENTED", submitted_at: "2026-11-20T10:00:00Z", body: "Redline round 1\n\nReviewed the whole pull request.\n\nNo findings."},
    {id: 961, user: {login: "author"}, state: "COMMENTED", submitted_at: "2026-11-20T11:00:00Z", body: "Redline round 2\n\nRound 1 changed no code; reviewed the coverage pass'"'"'s candidates over the whole pull request at bbbbbbb.\n\nThe coverage pass returned 2 candidates; neither is a finding of this round.\n\nNothing new.\n\nNo findings."},
    {id: 962, user: {login: "marcamos"}, state: "COMMENTED", submitted_at: "2026-11-20T12:00:00Z", body: "Redline round 3\nMy own line.\nRound 2 changed no code; reviewed the coverage pass'"'"'s candidates over the whole pull request at ccccccc.\n\nNo findings."}
]' > "$PAGES/reviews-36.json"
echo '[]' > "$PAGES/comments-36.json"; echo '[]' > "$PAGES/issue-comments-36.json"
is "whose review, no marker: a round after one that changed no code is Redline's by its scope sentence (#157, R1-2)" "$(rounds 36 1 2)" "00"
is "whose review, no marker: last-round counts it (#157, R1-2)" "$(gh last-round 36)" "2"
is "whose review, no marker: human-review takes neither round for a teammate's review, for the account that posted them (#157, R1-2)" "$(gh human-review 36 @author | jq -c '[.body, [.reviews[].id]]')" '[null,[]]'
is "whose review, no marker: that scope sentence under a second line that is not empty is no round (#157, R1-2)" "$(rounds 36 3)" "1"

echo "# whose a reply is: prior-findings and review-comments (#146)"
# On PR 29 a teammate replied in three of Redline's threads with text that opens "Redline round
# 1: ": after Redline's own reply to R1-1 (T1), and in the threads of R1-3 and R1-4, which Redline
# never answered, quoting the marker in a fenced block (T2) and in one left open. Two PR comments
# of theirs open as a reply to the body finding R1-2 does, one with no marker above its header and
# one with marker and header inside a fence. 9204 and 9205 hold a marker where the script never
# writes one. On PR 30, with no marker anywhere, a reply that holds the workflow's whole lines is
# followed by two that only open with its words.
pf28="$(gh prior-findings 28)"; code=$?
is "whose reply: prior-findings exits 0 on what the script posted, and lists round 1's findings" "$code $(jq -c '[.[].id]' <<<"$pf28")" '0 ["R1-1","R1-2","R1-3","R1-4","R1-5"]'
is "whose reply: the reply the script posted is the finding's, handed on without its marker" "$(jq -c '.[0] | [.disposition, .round, .review_id, .comment_id, .reply.id, .reply.body]' <<<"$pf28")" '["declined",1,900,9001,9101,"declined: the filter is applied upstream. · decided by: redline"]'
is "whose reply: a reply posted as a PR comment, its marker on line 3, is read from line 4" "$(jq -c '.[1] | [.disposition, .comment_id, .reply.id, .reply.body]' <<<"$pf28")" '["fixed",0,60,"fixed in 3456789 (redline: R1-2 drop it). · decided by: redline"]'
is "whose reply: a reply the script posted that names no owner is Redline's by its marker alone, and the marker it quotes in its own fenced block is handed on as it is" "$(jq -c '.[4] | [.disposition, .reply.id]' <<<"$pf28") $(jq -r '.[4].reply.body' <<<"$pf28")" '["declined",9102] '$'declined: the marker is quoted below, and this reply names no owner.\n\n```\n<!-- redline:reply -->\n```'
is "whose reply: a finding the script never answered has no reply" "$(jq -c '[.[2,3] | [.disposition, .reply]]' <<<"$pf28")" '[["none",null],["none",null]]'
pf29="$(gh prior-findings 29)"
is "whose reply: after a teammate's reply that opens with Redline's words, Redline's own is still the finding's (T1)" "$(jq -c '.[0] | [.disposition, .reply.id]' <<<"$pf29")" '["declined",9101]'
is "whose reply: a finding answered only by a teammate who quotes the marker stays unanswered (T2)" "$(jq -c '.[2] | [.disposition, .reply]' <<<"$pf29")" '["none",null]'
is "whose reply: and so does one whose teammate left the fence open (T2 open)" "$(jq -c '.[3] | [.disposition, .reply]' <<<"$pf29")" '["none",null]'
is "whose reply: a teammate's PR comment that opens with the header, bare or inside a fence, is no reply to the body finding" "$(jq -c '.[1] | [.disposition, .reply.id]' <<<"$pf29")" '["fixed",60]'
is "whose reply, no marker: a reply with the workflow's whole lines is the finding's, and newer ones that only open with its words are not" "$(gh prior-findings 30 | jq -c '[.[] | [.id, .disposition, .reply.id]]')" '[["R1-1","fixed",4010],["R2-1","none",null]]'
rc28="$(gh review-comments 28)"
is "whose reply: review-comments prints a reply without its marker, as its file read" "$(jq -r '.[] | select(.id == 9101) | .body' <<<"$rc28")" "$(cat "$MK/reply-R1-1.md")"
is "whose reply: and keeps the marker the reply quotes in its own fenced block" "$(jq -r '.[] | select(.id == 9102) | .body' <<<"$rc28")" "$(cat "$MK/reply-R1-5.md")"
is "whose reply: what the script posted held the marker on line 2 of both" "$(jq -c '[.[] | select(.id == 9101 or .id == 9102) | .body | split("\n")[1]]' "$PAGES/comments-28.json")" '["<!-- redline:reply -->","<!-- redline:reply -->"]'
is "whose reply: review-comments leaves the inline comments as they are" "$(jq -c '[.[] | select(.id < 9100) | .body] == $inline[0]' --slurpfile inline <(jq '[.[].body]' "$MK/inline-28.json") <<<"$rc28")" "true"
rc29="$(gh review-comments 29)"
is "whose reply: review-comments prints a marker a teammate quoted in a fenced block as it is" "$(jq -c '[.[] | select(.id == 9202 or .id == 9203) | .body] == $t[0]' --slurpfile t <(jq '[.[] | select(.id == 9202 or .id == 9203) | .body]' "$FIX/comments-29-teammate.json") <<<"$rc29")" "true"
is "whose reply: and a review's marker on line 2 of an inline comment, or a reply's on line 3, where the script writes neither" "$(jq -c '[.[] | select(.id == 9204 or .id == 9205) | .body] == $t[0]' --slurpfile t <(jq '[.[] | select(.id == 9204 or .id == 9205) | .body]' "$FIX/comments-29-teammate.json") <<<"$rc29")" "true"

echo "# whose a review, a comment and a reply are: human-review and last-human-review (#146)"
# PR 31 is PR 28 after a teammate's review (50: a body, a comment and a second comment in its
# thread) and a human review pass of this release, whose answers are posted here through the
# script: a reply in the thread that names the first comment, the answer to the review's body as
# a PR comment, and the summary. PR 32 is PR 31 with a teammate's texts that open with Redline's
# words, each beside Redline's own of its kind (tests/gh-fixtures/*-32-teammate.json says which
# is which).
: > "$RLOG"; : > "$CLOG"
printf '%s' $'Redline human review 1: fixed in 2345678 (redline: H1-1 test the empty case). · decided by: @marcamos\n\n<!-- redline:answers 5001 -->' > "$MK/reply-H1-1.md"
printf '%s' $'<!-- redline:H1-3 -->\n**H1-3** · from review 50 by @marcamos\n\nRedline human review 1: no change requested. A remark. · decided by: redline' > "$MK/reply-H1-3.md"
printf '%s' 'Redline human review 1 · review by @marcamos: fixed H1-1 in 1 commit (pushed).' > "$MK/summary-H1.md"
gh reply 20 5001 "$MK/reply-H1-1.md" >/dev/null; gh comment 20 "$MK/reply-H1-3.md" >/dev/null; gh comment 20 "$MK/summary-H1.md" >/dev/null
jq -s '.[0] + .[1]' "$PAGES/reviews-28.json" "$PAGES/reviews-31-teammate.json" > "$PAGES/reviews-31.json"
jq -R 'split("\t") | {to: (.[0] | capture("comments/(?<id>[0-9]+)/replies").id | tonumber), body: (.[1] | fromjson | .body)}' "$RLOG" \
    | jq -s --slurpfile posted "$PAGES/comments-28.json" --slurpfile theirs "$PAGES/comments-31-teammate.json" '$posted[0] + $theirs[0] + [to_entries[] | {id: (9111 + .key), user: {login: "author"}, pull_request_review_id: (920 + .key), in_reply_to_id: .value.to, path: "src/small.js", line: 12, original_line: 12, side: "RIGHT", body: .value.body, created_at: "2026-12-02T13:30:00Z"}]' > "$PAGES/comments-31.json"
jq -s --slurpfile posted "$PAGES/issue-comments-28.json" '$posted[0] + [to_entries[] | {id: (65 + .key), user: {login: "author"}, body: .value}]' "$CLOG" > "$PAGES/issue-comments-31.json"
jq -s '.[0] + .[1]' "$PAGES/reviews-31.json" "$PAGES/reviews-32-teammate.json" > "$PAGES/reviews-32.json"
jq -s '.[0] + .[1]' "$PAGES/comments-31.json" "$PAGES/comments-32-teammate.json" > "$PAGES/comments-32.json"
jq -s '.[0] + .[1]' "$PAGES/issue-comments-31.json" "$PAGES/issue-comments-32-teammate.json" > "$PAGES/issue-comments-32.json"
# picked <pr> <selector>: the comments, sorted by id, the body's review and the reviews human-review prints.
picked() { gh human-review "$1" "$2" | jq -c '[([.comments[].id] | sort), .body.review_id, [.reviews[].id]]'; }
is "whose comment: the pass's reply carries the reply's marker on line 2 and its answers line last" "$(jq -c '.[] | select(.id == 9111) | .body | split("\n") | [.[1], .[-1]]' "$PAGES/comments-31.json")" '["<!-- redline:reply -->","<!-- redline:answers 5001 -->"]'
is "whose comment: after a pass of this release, the comment its reply names and the body its PR comment answers are closed, and the second comment is open" "$(picked 31 @marcamos)" '[[5002],null,[50]]'
is "whose comment: the same by the review's id and by latest" "$(picked 31 50) $(picked 31 latest)" '[[5002],null,[50]] [[5002],null,[50]]'
is "whose comment: Redline's own review, comments and replies are nobody's review comments" "$(picked 31 @author) $(picked 31 900)" '[[],null,[]] [[],null,[]]'
is "whose comment: last-human-review counts the pass from the reply, the PR comment and the summary the script posted" "$(gh last-human-review 31)" "1"
is "whose comment: a teammate's review that opens with Redline's words is theirs, with its body and its inline comment (T1)" "$(picked 32 51)" '[[5010],51,[51]]'
is "whose comment: latest is that review, the newest that is not Redline's" "$(picked 32 latest)" '[[5010],51,[51]]'
is "whose comment: by login, every text of theirs that opens with Redline's words is kept, with the comments before each: an inline comment that opens as a finding's does (5011), a reply (9513) and the plain comment before it (9512), replies that quote the marker in a fence (5014) and in one left open (5015), and comments that open with a human review pass (5019, 5020)" "$(gh human-review 32 @marcamos | jq -c '[([.comments[].id] | sort), .body.review_id]')" '[[5002,5010,5011,5014,5015,5019,5020,9512,9513,9516,9517,9518],51]'
is "whose comment: an answers marker a teammate quotes in a fence left open answers nothing: the two comments before it and the reply itself are open" "$(gh human-review 32 @marcamos | jq -c '[.comments[].id | select(. == 9516 or . == 9517 or . == 9518)] | sort')" '[9516,9517,9518]'
is "whose comment: beside them, what the pass answered stays answered and Redline's own stays out" "$(gh human-review 32 @marcamos | jq -c '[.comments[].id | select(. == 5001 or . < 5000 or (. > 9000 and . < 9500))]') $(picked 32 @author)" '[] [[],null,[]]'
is "whose comment: last-human-review counts no pass from a teammate's inline comment, reply or PR comment, bare, with the marker in a fence left open, or behind a fence" "$(gh last-human-review 32)" "1"
is "whose comment, no marker: a reply with the workflow's whole lines answers the comments before it, and the two that only open with its words are a teammate's" "$(picked 30 @marcamos)" '[[4011,4012],null,[49,50]]'
is "whose comment, no marker: a pass that only a reply in a thread names is counted" "$(gh last-human-review 30)" "3"
# PRs 34 and 35 (#157, R1-1): a human review pass over a bot's review that left no reply on the pull
# request, so its summary alone names the pass: on 34 as the script posted it (BOTSUM, from the
# writer's case above), on 35 as a release before 0.5.3 posted it, with no marker.
echo '[]' > "$PAGES/comments-34.json"; echo '[]' > "$PAGES/comments-35.json"
jq -n --argjson b "$BOTSUM" '[{id: 70, user: {login: "author"}, body: $b}]' > "$PAGES/issue-comments-34.json"
jq -n --rawfile b "$MK/summary-bot.md" '[{id: 71, user: {login: "author"}, body: ($b | rtrimstr("\n"))}]' > "$PAGES/issue-comments-35.json"
is "whose comment: a pass only its summary names, for a bot's review, is counted from the summary the script posted (#157, R1-1)" "$(gh last-human-review 34)" "1"
is "whose comment, no marker: and from that summary as a release before 0.5.3 posted it (#157, R1-1)" "$(gh last-human-review 35)" "1"
gh human-review 99 latest >/dev/null 2>&1; is "whose comment: a gh error exits 2" "$?" "2"
gh last-human-review 99 >/dev/null 2>&1; is "whose comment: last-human-review exits 2 on one too" "$?" "2"

echo "# whose an issue is: defer's lookup (#146)"
# The lookup takes an issue for the filed one when its last line is the draft's and the issue is
# Redline's: its first line is the marker defer writes, or, with no marker (an issue a release
# before 0.5.3 filed), it holds the Why and Proposed fix items every draft has (the Where item,
# which a draft has only for a finding with a file, is not read; #157, R1-3). looked <body> runs
# defer for R2-3 with one existing issue, #88, of that body, and prints what defer printed and what
# it called: "[88,true] list " when the issue was taken, "[123,false] list create " when one was
# opened.
looked() {
    rm -f "$LOG" "$D/look.json"
    jq -n --arg body "$1" '[{number: 88, url: "https://github.com/o/r/issues/88", body: $body}]' > "$PAGES/issues-list.json"
    printf '%s %s\n' "$(gh defer issue R2-3 "$D/issue-R2-3.md" "$D/look.json" | jq -c '[.number, .reused]')" "$(cut -f1 "$LOG" | tr '\n' ' ')"
}
TAKEN='[88,true] list '; OPENED='[123,false] list create '
rm -f "$LOG" "$D/filed.json" "$PAGES/issues-list.json"
gh defer issue R2-3 "$D/issue-R2-3.md" "$D/filed.json" >/dev/null
FILED="$(sed -n '2p' "$LOG" | cut -f3 | jq -r .)"
THREE=$'- **Where:** `app/Jobs/SyncOrders.php:88`\n- **Why it is not fixed in #94:** The retry policy lives in the queue client.\n- **Proposed fix:** Back off.'
is "whose issue: the issue defer filed opens with its marker" "$(head -n 1 <<<"$FILED")" "<!-- redline:issue -->"
is "whose issue: the lookup takes the issue the script filed, by its marker: the draft here holds one of the three items" "$(looked "$FILED")" "$TAKEN"
is "whose issue: the same with GitHub's line ends" "$(looked "${FILED//$'\n'/$'\r\n'}")" "$TAKEN"
is "whose issue: the same body without its marker is not Redline's, so the issue is opened" "$(looked "$(tail -n +2 <<<"$FILED")")" "$OPENED"
is "whose issue, no marker: an issue that holds the three items and ends with the draft's last line is the filed one" "$(looked "The job retries at once."$'\n\n'"$THREE"$'\n\n'"$LAST")" "$TAKEN"
is "whose issue, no marker: without the Where item, which a draft has only for a finding with a file, it is the filed one (#157, R1-3)" "$(looked "The job retries at once."$'\n\n'"$(sed -n '2p;3p' <<<"$THREE")"$'\n\n'"$LAST")" "$TAKEN"
is "whose issue, no marker: nor without the Why item" "$(looked "The job retries at once."$'\n\n'"$(sed -n '1p;3p' <<<"$THREE")"$'\n\n'"$LAST")" "$OPENED"
is "whose issue, no marker: nor without the Proposed fix item" "$(looked "The job retries at once."$'\n\n'"$(sed -n '1p;2p' <<<"$THREE")"$'\n\n'"$LAST")" "$OPENED"
is "whose issue, no marker: the Where item is not read, so one after other words does not stop it (#157, R1-3)" "$(looked "The job retries at once."$'\n\n'"$(sed '1s/^/See /' <<<"$THREE")"$'\n\n'"$LAST")" "$TAKEN"
is "whose issue, no marker: the Why item after other words" "$(looked "The job retries at once."$'\n\n'"$(sed '2s/^/See /' <<<"$THREE")"$'\n\n'"$LAST")" "$OPENED"
is "whose issue, no marker: the Proposed fix item after other words" "$(looked "The job retries at once."$'\n\n'"$(sed '3s/^/See /' <<<"$THREE")"$'\n\n'"$LAST")" "$OPENED"
is "whose issue, no marker: a draft for a finding with no file, whose Why opens with a block, is the filed one (#157, R1-3)" "$(looked "The job retries at once."$'\n\n- **Why it is not fixed in #94:** \n\n  ```\n  retry()\n  ```\n- **Proposed fix:** Back off.\n\n'"$LAST")" "$TAKEN"
is "whose issue: a teammate's issue that ends with Redline's line is not the filed one (T1)" "$(looked "Follow-up to the queue work. The Redline item reads:"$'\n\n'"$LAST")" "$OPENED"
is "whose issue: nor one that quotes the marker in a fenced block (T2)" "$(looked "Follow-up to the queue work. Redline files these as:"$'\n\n```\n<!-- redline:issue -->\n```\n\n'"$LAST")" "$OPENED"
is "whose issue: nor one that leaves that fence open, the line inside it (T2 open)" "$(looked "Follow-up to the queue work. Redline files these as:"$'\n\n```\n<!-- redline:issue -->\n'"$LAST")" "$OPENED"
is "whose issue: the marker on line 2, or another kind's on line 1, proves nothing" "$(looked "A note first."$'\n'"$FILED") $(looked "${FILED/redline:issue/redline:review}")" "$OPENED $OPENED"
is "whose issue: a marked issue someone added text below is not found, as before" "$(looked "$FILED"$'\n\nAdded later by hand.')" "$OPENED"
rm -f "$LOG" "$PAGES/issues-list.json"

# The line under a draft's found (#145): the workflow writes <!-- --> between the found and its
# items, so a found that ends in a "-" list does not take them in. tests/gh-fixtures/draft-line.json
# holds the draft as the workflow composes it (tests/loop-test.mjs holds issueDraft to it). defer
# files it as written and finds the issue again: by its marker, and with no marker by the Why and
# Proposed fix items, which the line leaves at line starts, as an issue filed before 0.5.3 is told.
# These hold before and after the workflow's change, since no reader changes; the fixture with its
# Why item moved off its line start is the mutation that turns the second red (the spec's As built).
jq -rj '.draft' "$FIX/draft-line.json" > "$D/issue-R1-1.md"
rm -f "$LOG" "$D/filed-line.json" "$PAGES/issues-list.json"
gh defer issue R1-1 "$D/issue-R1-1.md" "$D/filed-line.json" >/dev/null
FILED_LINE="$(sed -n '2p' "$LOG" | cut -f3 | jq -r .)"
looked_line() {
    rm -f "$LOG" "$D/look-line.json"
    jq -n --arg body "$1" '[{number: 88, url: "https://github.com/o/r/issues/88", body: $body}]' > "$PAGES/issues-list.json"
    printf '%s %s\n' "$(gh defer issue R1-1 "$D/issue-R1-1.md" "$D/look-line.json" | jq -c '[.number, .reused]')" "$(cut -f1 "$LOG" | tr '\n' ' ')"
}
is "the line under the found: defer files the draft's body as written, the line between the found's list and the items (#145)" "$(sed -n '1,7p' <<<"$FILED_LINE" | jq -Rsc 'split("\n")[0:7]')" '["<!-- redline:issue -->","Two callers miss the guard:","- `a.php`","- `b.php`","","<!-- -->",""]'
is "the line under the found: the issue is the filed one, by its marker" "$(looked_line "$FILED_LINE")" "$TAKEN"
is "the line under the found: with no marker it is the filed one by its Why and Proposed fix items, still at line starts" "$(looked_line "$(tail -n +2 <<<"$FILED_LINE")")" "$TAKEN"
is "the line under the found: the same with GitHub's line ends" "$(looked_line "$(tail -n +2 <<<"${FILED_LINE//$'\n'/$'\r\n'}")")" "$TAKEN"
rm -f "$LOG" "$PAGES/issues-list.json"

echo "# pr-comments, printed by position (#146)"
# pr-comments prints the PR's comments and reviews from gh's JSON, in the layout gh's own
# `pr view --comments` prints (measured byte-identical on 46 pull requests, but for the Copilot
# reviewer's display name), with the marker taken off each body at the one line the script writes
# it on. PR 33 (tests/gh-fixtures/pr-view-33.json) pins the layout and the lines, and two reviews
# not yet submitted, which are left out (#157, R1-5), against the text in pr-comments-33.json: one
# JSON string, since two bodies hold carriage returns, which git takes out of a text file where
# core.autocrlf says so. PR 31's view is made here from what the script posted, with the handoff
# and the cap-hit comment posted now.
out="$(gh pr-comments 33)"; code=$?
is "pr-comments: exits 0" "$code" "0"
is "pr-comments: the layout, in time order: four header lines, the body between two -- lines; a review with no body is left out unless it approves, asks for changes or was dismissed, a review not yet submitted is left out, and a hidden comment is left out" "$out" "$(jq -r . "$FIX/pr-comments-33.json")"
is "pr-comments: the marker is off a review, a reply posted as a PR comment (its empty line back, with the line end GitHub left on it), the cap-hit comment (its line ends kept), the handoff and the summary" "$(grep -c -e '^<!-- redline:review -->$' -e '^<!-- redline:reply -->$' -e '^<!-- redline:cap -->' -e '^<!-- redline:summary -->$' <<<"$out") $(grep -c '^<!-- redline:handoff -->$' <<<"$out")" "1 4"
is "pr-comments: a marker quoted in a fenced block, on line 1 or line 3, of another kind, or in a review where the script writes a comment's, is printed as it is" "$(jq -r '[(.comments[], .reviews[]) | select(.author.login == "marcamos") | .body | select(test("<!-- redline:"))] | length' "$FIX/pr-view-33.json") $(grep -c '^<!-- redline:' <<<"$out")" "5 7"
: > "$CLOG"
gh comment 20 "$MK/handoff.md" >/dev/null; gh comment 20 "$MK/cap.md" >/dev/null
jq -n --slurpfile reviews "$PAGES/reviews-31.json" --slurpfile comments "$PAGES/issue-comments-31.json" --slurpfile more <(jq -s . "$CLOG") '{
    reviews: [$reviews[0][] | {author: {login: .user.login}, authorAssociation: "MEMBER", body, state, submittedAt: .submitted_at, includesCreatedEdit: false}],
    comments: [($comments[0] + [$more[0][] | {user: {login: "author"}, body: .}]) | to_entries[] | {author: {login: .value.user.login}, authorAssociation: "MEMBER", body: .value.body, createdAt: "2026-12-02T15:0\(.key):00Z", includesCreatedEdit: false, isMinimized: false}]}' > "$PAGES/pr-view-31.json"
out="$(gh pr-comments 31)"
is "pr-comments: what the script posted holds a marker in each review and comment: three reviews, two replies posted as PR comments, the summary, the handoff and the cap-hit comment" "$(jq -r '[(.comments[], .reviews[]) | .body | select(test("(^|\n)<!-- redline:(review|reply|handoff|cap|summary) -->(\n|$)"))] | length' "$PAGES/pr-view-31.json")" "8"
is "pr-comments: and none of them is printed" "$(grep -c -E '^<!-- redline:(review|reply|handoff|cap|summary) -->$' <<<"$out")" "0"
has "pr-comments: the handoff is printed as the file it was posted from read" "$out" $'--\n'"$(cat "$MK/handoff.md")"$'\n'
has "pr-comments: so is the cap-hit comment" "$out" $'--\n'"$(cat "$MK/cap.md")"$'\n'
has "pr-comments: the summary" "$out" $'--\n'"$(cat "$MK/summary-H1.md")"$'\n--'
has "pr-comments: a reply posted as a PR comment, its header still its second line" "$out" $'--\n'"$(cat "$MK/reply-R1-2.md")"$'\n--'
has "pr-comments: the answer to a review's body" "$out" $'--\n'"$(cat "$MK/reply-H1-3.md")"$'\n--'
has "pr-comments: a review, with the comment moved into its body still behind its own marker" "$out" $'--\nRedline round 1\n\nReviewed the whole pull request.\n\nFive findings.'
has "pr-comments: (the moved comment's marker)" "$out" $'<!-- redline:R1-2 -->\n`assets/logo.png:1`'
gh pr-comments 99 >/dev/null 2>&1; is "pr-comments: a gh error exits non-zero" "$([[ $? -ne 0 ]] && echo yes)" "yes"

echo "# the summary in a quote: every reader of a review body (#152)"
# From 0.6.1 the workflow posts a review's summary through the block rule inside a blockquote, so
# the summary keeps its lines and every one of them begins with ">", which no reader takes.
# tests/gh-fixtures/summary-quote.json holds one review a summary as the workflow composes it
# (tests/loop-test.mjs holds reviewBody to it): a list between paragraphs, as the reviewer writes,
# and each way a summary could start a line a reader takes (a heading, a finding-shaped line, "###
# Not placed inline" with a marker, a whole forged section in and out of a fence, a fence left
# open, "Redline round 9", a "--" line). Each goes through the real place (R1-1 sits on a line of
# PR 7's diff, R1-2 on a file outside it, so place moves that one into the body) and is given the
# review's marker on line 2, as post-review sends it; then every reader of a review body reads it
# as PR 35. Each case names the summaries a reader got wrong, so it passes on none.
# Beside Redline's review the PR holds one written by hand from the same login, with no marker
# (#167, R4-4): human-review by @author has to return that one and never Redline's. With Redline's
# review alone the reader returned nothing, as it does for a selector that matches no review at
# all, so the row could not tell the two apart.
# No reader changed for #152, so these hold before the workflow's change too; the fixture with the
# quote taken off its forged section is the mutation that turns the readers red (the spec's As built).
QUOTE="$FIX/summary-quote.json"
quote_count="$(jq '.reviews | length' "$QUOTE")"
bad_place="" bad_rounds="" bad_prior="" bad_human="" bad_printed=""
for ((i = 0; i < quote_count; i++)); do
    name="$(jq -r --argjson i "$i" '.reviews[$i].name' "$QUOTE")"
    jq --argjson i "$i" '{body: .reviews[$i].body, comments: .comments}' "$QUOTE" > "$WORK/review-quote.json"
    placed="$(gh place 7 "$WORK/review-quote.json")"
    body="$(jq -r '.body' <<<"$placed" | awk 'NR == 1 { print; print "<!-- redline:review -->"; next } { print }')"
    jq -n --arg body "$body" '[{id: 350, user: {login: "author"}, state: "COMMENTED", body: $body, submitted_at: "2026-12-07T10:00:00Z"}, {id: 351, user: {login: "author"}, state: "COMMENTED", body: "Looks fine.", submitted_at: "2026-12-07T11:00:00Z"}]' > "$PAGES/reviews-35.json"
    jq '[.comments | to_entries[] | .value + {id: (3501 + .key), pull_request_review_id: 350, in_reply_to_id: null, user: {login: "author"}}]' <<<"$placed" > "$PAGES/comments-35.json"
    echo '[]' > "$PAGES/issue-comments-35.json"
    jq -n --arg body "$body" '{comments: [], reviews: [{author: {login: "author"}, authorAssociation: "MEMBER", includesCreatedEdit: false, state: "COMMENTED", body: $body, submittedAt: "2026-12-07T10:00:00Z"}, {author: {login: "author"}, authorAssociation: "MEMBER", includesCreatedEdit: false, state: "COMMENTED", body: "Looks fine.", submittedAt: "2026-12-07T11:00:00Z"}]}' > "$PAGES/pr-view-35.json"
    [[ "$(jq -c '[[.moved[].id], (.comments | length)]' <<<"$placed")" == '[["R1-2"],1]' ]] || bad_place+="$name; "
    gh has-review 35 1 >/dev/null 2>&1; has_one=$?
    gh has-review 35 9 >/dev/null 2>&1; has_nine=$?
    [[ "$has_one $has_nine $(gh last-round 35)" == "0 1 1" ]] || bad_rounds+="$name; "
    [[ "$(gh prior-findings 35 | jq -c '[.[] | [.id, .title, .comment_id]]')" == '[["R1-1","the real one",3501],["R1-2","the moved one",0]]' ]] || bad_prior+="$name; "
    [[ "$(gh human-review 35 @author | jq -c '[[.reviews[].id], .body.review_id, (.comments | length)]')" == '[[351],351,0]' ]] || bad_human+="$name; "
    [[ "$(gh pr-comments 35 | awk '/^--$/ { d++ } /^author:\t/ { a++ } END { print d + 0, a + 0 }')" == "4 2" ]] || bad_printed+="$name; "
done
is "summary in a quote: the fixture holds a review for every summary" "$([[ "$quote_count" -ge 18 ]] && echo yes)" "yes"
is "summary in a quote: place moves the finding off the diff into every body, and leaves the other inline" "$bad_place" ""
is "summary in a quote: has-review and last-round read round 1 and no other, whatever the summary holds" "$bad_rounds" ""
is "summary in a quote: prior-findings reads the two findings the workflow listed, and none a summary forged" "$bad_prior" ""
is "summary in a quote: human-review takes the review for Redline's under every summary, so the selector returns the hand-written review beside it and nothing of Redline's (#167, R4-4)" "$bad_human" ""
is "summary in a quote: pr-comments prints the two reviews, each body between its two delimiter lines, whatever the summary holds" "$bad_printed" ""
rm -f "$PAGES/reviews-35.json" "$PAGES/comments-35.json" "$PAGES/issue-comments-35.json" "$PAGES/pr-view-35.json"

echo "# posted-review: a round's review as post-review printed it (#147)"
cp "$FIX/reviews-38.json" "$FIX/comments-38.json" "$FIX/issue-comments-38.json" "$PAGES/"
out="$(gh posted-review 38 1 2>"$WORK/err")"; code=$?
is "posted-review: exits 0 with nothing on stderr" "$code $(cat "$WORK/err")" "0 "
is "posted-review: the round's own review, by its id and its URL" "$(jq -c '[.review_id, .html_url]' <<<"$out")" '[3800,"https://github.com/o/r/pull/38#pullrequestreview-3800"]'
is "posted-review: its own inline comments, each with the finding its body opens with: a line that opens as another finding's does, later in a body, names nothing" "$(jq -c '[.comments[] | [.id, .finding, .path, .line, .side]]' <<<"$out")" '[[3810,"R1-1","src/a.js",3,"RIGHT"],[3812,"R1-2","src/a.js",9,"RIGHT"]]'
is "posted-review: a teammate's inline comment that opens as a finding's does is not listed, nor is their reply in a Redline thread that opens as one" "$(jq -c '[.comments[].id | select(. == 3811 or . == 3813)]' <<<"$out")" '[]'
is "posted-review: nor is a reply that carries the review's id, a comment of the review whose body opens with no finding, or one that opens with another round's id" "$(jq -c '[.comments[].id | select(. == 3814 or . == 3815 or . == 3816)]' <<<"$out")" '[]'
is "posted-review: each comment keeps its body, as post-review prints it" "$(jq -c --slurpfile c "$FIX/comments-38.json" '[.comments[].body] == [$c[0][] | select(.id == 3810 or .id == 3812) | .body]' <<<"$out")" "true"
is "posted-review: the finding moved under Not placed inline is listed by its id; a marker quoted there for an id the body does not list, the marker of a finding that has its own comment, and a listed line with neither a comment nor a marker are not" "$(jq -c '.moved' <<<"$out")" '[{"id":"R1-3"}]'
is "posted-review: the keys are post-review's" "$(jq -c 'keys' <<<"$out")" '["comments","html_url","moved","review_id"]'
is "posted-review: an outdated comment, whose line GitHub gives as null, is printed with the line it was posted on; every line printed is a number (#168, R4-1)" "$(jq -c '[.[] | select(.id == 3812) | [.line, .original_line]]' "$FIX/comments-38.json") $(jq -c '[[.comments[] | select(.id == 3812) | .line], (.comments | map(.line | type) | unique)]' <<<"$out")" '[[null,9]] [[9],["number"]]'
out="$(gh posted-review 38 2 2>"$WORK/err")"; code=$?
is "posted-review: a round with no marker, as a release before 0.5.3 posted it, is not read, though has-review reads it by its whole lines: of two reviews of the round, the one that carries the marker (#168, round 4)" "$code $(jq -c '[.review_id, [.comments[] | [.id, .finding]], .moved]' <<<"$out") $(gh has-review 38 2; echo $?)" '0 [3804,[],[]] 0'
out="$(gh posted-review 38 3 2>"$WORK/err")"; code=$?
is "posted-review: a teammate's review whose first line is the round, with the marker quoted in a fence, is no round: exit 1, nothing printed, as has-review says" "$code [$out] $(gh has-review 38 3; echo $?)" "1 [] 1"
has "posted-review: and one line on stderr names the round and the pull request" "$(cat "$WORK/err")" "redline-gh.sh: no Redline round 3 review on pull request 38"
gh posted-review 38 9 >/dev/null 2>&1; is "posted-review: a round never posted exits 1" "$?" "1"
out="$(gh posted-review 38 5 2>"$WORK/err")"; code=$?
is "posted-review: a teammate's review with no marker that holds the round's first line and the scope sentence, which has-review takes for the round, is no round the script posted: exit 1, nothing printed (#168, round 4)" "$code [$out] $(gh has-review 38 5; echo $?)" "1 [] 0"
is "posted-review: and the line on stderr says the review must carry the marker, and which rounds have none" "$(cat "$WORK/err")" "redline-gh.sh: no Redline round 5 review on pull request 38 carries the review's marker (a round posted before 0.5.3, or written by hand, has none)"
out="$(gh posted-review 38 6 2>/dev/null)"; code=$?
is "posted-review: nor is theirs with no marker that has its own inline comment opening as the round's finding does, so that comment is no finding's" "$code [$out] $(gh has-review 38 6; echo $?) $(jq -c '[.[] | select(.id == 3840) | [.pull_request_review_id, .in_reply_to_id, (.body | startswith("**R6-1** · "))]]' "$FIX/comments-38.json")" '1 [] 0 [[3806,null,true]]'
out="$(gh posted-review 38 7 2>/dev/null)"; code=$?
is "posted-review: nor is theirs with no marker that lists a finding and holds its marker below Not placed inline, so nothing is read as moved" "$code [$out] $(gh has-review 38 7; echo $?)" "1 [] 0"
gh posted-review 99 1 >/dev/null 2>&1; is "posted-review: a failed read exits 2" "$?" "2"

echo "# replied: a pass's reply already in a thread (#147)"
RP="$WORK/replied"; mkdir -p "$RP"
printf '%s' 'Redline round 1: fixed in 1234567 (redline: R1-1 guard the empty list). · decided by: redline' > "$RP/r1.md"
printf '%s' 'Redline round 2: declined: the caller checks it. · decided by: redline' > "$RP/r2.md"
printf '%s' 'Redline round 3: carried forward as R3-1; fixed in 7654321 (redline: R3-1 x). · decided by: redline' > "$RP/r3.md"
printf '%s' 'Redline round 11: fixed in 3456789 (redline: R11-1 x). · decided by: redline' > "$RP/r11.md"
printf '%s' $'Redline human review 1:\n\n**H1-1**: fixed in 2345678 (redline: H1-1 test the empty case). · decided by: @marcamos\n\n**H1-2**: no change requested. · decided by: redline' > "$RP/h1.md"
printf '%s' $'Redline human review 2:\n\n**H2-1**: fixed in 4567890 (redline: H2-1 name the empty case). · decided by: @marcamos' > "$RP/h2.md"
printf '%s' 'Fixed in 1234567, thanks.' > "$RP/plain.md"
printf '%s' 'Redline round 1:fixed in 1234567, with no space after the colon.' > "$RP/nospace.md"
printf '%s' 'As Redline round 1: said, fixed in 1234567.' > "$RP/later.md"
out="$(gh replied 38 3810 "$RP/r1.md" 2>"$WORK/err")"; code=$?
is "replied: a reply of the pass that the script posted in the thread is found, the newest by its id; exit 0, nothing on stderr" "$code $(jq -c . <<<"$out") $(cat "$WORK/err")" '0 {"comment":3810,"id":3835} '
is "replied: a teammate's reply that opens with the pass's title and its colon is not one, nor is theirs that quotes the reply's marker in a fence, nor a round 11 reply for round 1; the same title in another thread is not this thread's" "$(gh replied 38 3812 "$RP/r1.md" | jq -c .)" '{"comment":3812,"id":0}'
is "replied: round 11's reply in that thread is found for round 11" "$(gh replied 38 3812 "$RP/r11.md" | jq -c .)" '{"comment":3812,"id":3837}'
is "replied: the title on a later line of another pass's reply is no reply of the pass, and an earlier pass's reply is no duplicate" "$(gh replied 38 3821 "$RP/r3.md" | jq -c .) $(gh replied 38 3821 "$RP/r2.md" | jq -c .)" '{"comment":3821,"id":0} {"comment":3821,"id":3833}'
is "replied: a reply with no marker that holds its owner is not one, though prior-findings reads it as Redline's: a run reads back only what it posted (#168, R4-2); a round's title finds nothing there" "$(gh replied 38 3811 "$RP/h1.md" | jq -c .) $(gh replied 38 3811 "$RP/r1.md" | jq -c .)" '{"comment":3811,"id":0} {"comment":3811,"id":0}'
is "replied: a human review pass's reply that carries the marker is found under a title that ends its line at the colon" "$(gh replied 38 3811 "$RP/h2.md" | jq -c .)" '{"comment":3811,"id":3839}'
is "replied: a teammate's reply with no marker, written as Redline's with the pass's title at its opening and an owner at its end, is in the thread and is not one (#168, R4-2)" "$(jq -c '[.[] | select(.id == 3838) | [.in_reply_to_id, .user.login, (.body | test("^Redline round 1: .* · decided by: @marcamos$"))]]' "$FIX/comments-38.json") $(gh replied 38 3812 "$RP/r1.md" | jq -c .)" '[[3812,"marcamos",true]] {"comment":3812,"id":0}'
is "replied: a comment no thread holds has no reply" "$(gh replied 38 9999 "$RP/r1.md" | jq -c .)" '{"comment":9999,"id":0}'
out="$(gh replied 38 3810 "$RP/plain.md" 2>"$WORK/err")"; code=$?
is "replied: a file that opens with no pass's title is refused: exit 2, nothing printed" "$code [$out]" "2 []"
has "replied: and one line names the file and the titles" "$(cat "$WORK/err")" "redline-gh.sh: $RP/plain.md opens with no pass's title (Redline round <n>: or Redline human review <n>:); nothing to look for"
is "replied: so is one whose title is not followed by a space or the line's end, and one whose first line holds the title after other words" "$(gh replied 38 3810 "$RP/nospace.md" 2>/dev/null; echo $?) $(gh replied 38 3810 "$RP/later.md" 2>/dev/null; echo $?)" "2 2"
gh replied 99 3810 "$RP/r1.md" >/dev/null 2>&1; is "replied: a failed read exits 2" "$?" "2"

echo "# commented: a PR comment already posted (#147)"
CM="$WORK/commented"; mkdir -p "$CM"
HDR3='**R1-3** · `src/b.js:1` · from the Redline round 1 review body'
printf '%s' $'<!-- redline:R1-3 -->\n'"$HDR3"$'\n\nRedline round 1: fixed in 1234567 (redline: R1-3 x). · decided by: redline' > "$CM/body-r1.md"
printf '%s' $'<!-- redline:R1-3 -->\n'"$HDR3"$'\n\nRedline round 2: carried forward as R2-2; not changed in this round. · decided by: redline' > "$CM/body-r2.md"
printf '%s' $'<!-- redline:R1-3 -->\n'"$HDR3"$'\n\nRedline round 1: reworded since, but the same reply. · decided by: redline' > "$CM/body-r1-reworded.md"
printf '%s' $'<!-- redline:R1-5 -->\n**R1-5** · `src/c.js:2` · from the Redline round 1 review body\n\nRedline round 1: fixed in 0000000. · decided by: redline' > "$CM/body-quoted.md"
printf '%s' $'<!-- redline:R1-6 -->\n**R1-6** · `src/c.js:5` · from the Redline round 1 review body\n\nRedline round 1: fixed in 1111111. · decided by: redline' > "$CM/body-teammate.md"
printf '%s' $'<!-- redline:H1-3 -->\n**H1-3** · from review 50 by @marcamos\n\nRedline human review 1: no change requested. A remark. · decided by: redline' > "$CM/body-h1.md"
printf '%s' $'<!-- redline:R1-3 -->\n'"$HDR3"$'\n\nFixed, thanks.' > "$CM/body-untitled.md"
printf '%s' $'<!-- redline:R1-7 -->\n**R1-7** · `src/y.js:2` · from the Redline round 1 review body\n\nRedline round 1: fixed in 2222222. · decided by: redline' > "$CM/body-other-header.md"
printf '%s' $'<!-- redline:R1-7 -->\n**R1-7** · `src/x.js:1` · from the Redline round 1 review body\n\nRedline round 1: fixed in 2222222. · decided by: redline' > "$CM/body-same-header.md"
printf '%s\n' $'Redline handoff\n\nRounds 1 and 2 are done.\n\n### Fixed (2)\n\n- **R1-1** First\n- **R1-2** Second' > "$CM/handoff.md"
printf '%s' $'Redline handoff\n\nRounds 1 and 2 are done.\n\n### Fixed (2)\n\n- **R1-1** First\n- **R1-2** Second, reworded' > "$CM/handoff-other.md"
printf '%s' $'Redline handoff\n\nAn older run\'s, posted before the marker existed.' > "$CM/handoff-unmarked.md"
printf '%s' $'Redline stopped at the round cap\n\nRound 4 left two items open.' > "$CM/cap.md"
printf '%s\n' $'Redline stopped at the round cap\n\nRound 3 left one item open:\n\n- **R3-1** First' > "$CM/cap-crlf.md"
printf '%s\n' $'Redline stopped at the round cap\n\nRound 3 left one item open:\n\n- **R3-1** Second' > "$CM/cap-crlf-other.md"
printf '%s' 'Redline human review 1 · review by @marcamos: fixed H1-1 in 1 commit (pushed).' > "$CM/summary.md"
printf '%s' 'Redline human review 1 · review by @marcamos: fixed H1-1 and H1-2 in 2 commits (pushed).' > "$CM/summary-other.md"
printf '%s' 'Looks good to me.' > "$CM/plain.md"
posted() { gh commented 38 "$CM/$1" | jq -c .posted; }
out="$(gh commented 38 "$CM/body-r1.md" 2>"$WORK/err")"; code=$?
is "commented: a reply posted as a PR comment is found by its finding's marker, its header and its pass's title on the fourth line; exit 0, nothing on stderr" "$code $(jq -c . <<<"$out") $(cat "$WORK/err")" '0 {"posted":true} '
is "commented: the same reply is found whatever its text after the title, so a file copied otherwise is not posted again" "$(posted body-r1-reworded.md)" "true"
is "commented: another pass's reply to the same finding, with the same marker and header, is not this pass's" "$(posted body-r2.md)" "false"
is "commented: a marker and a header on later lines of a handoff are no reply" "$(posted body-quoted.md)" "false"
is "commented: a teammate's comment that opens as a reply posted as a PR comment does, with no marker, is not one" "$(posted body-teammate.md)" "false"
is "commented: a human pass's reply to a review body is found the same way" "$(posted body-h1.md)" "true"
is "commented: a reply to the same finding under another header is not the file's, and under the file's header it is" "$(posted body-other-header.md) $(posted body-same-header.md)" "false true"
is "commented: a handoff is found by its whole text, the marker taken off and the line ends at the end aside" "$(posted handoff.md)" "true"
is "commented: an earlier run's handoff, and one that differs in a word, are not this one" "$(posted handoff-other.md)" "false"
is "commented: a handoff with no marker is not counted: a run never meets one of its own" "$(posted handoff-unmarked.md)" "false"
is "commented: a teammate's comment that is the cap-hit comment's text, and that text quoted on later lines of a handoff, are no cap-hit comment" "$(posted cap.md)" "false"
is "commented: a summary is found by its whole text, here posted with GitHub's line ends and one after its marker, and one that differs is not" "$(posted summary.md) $(posted summary-other.md)" "true false"
is "commented: a cap-hit comment of several lines stored with GitHub's line ends on every line is found by its whole text, each line without its carriage return, and one that differs in a word is not (#168, R1-1)" "$(posted cap-crlf.md) $(posted cap-crlf-other.md)" "true false"
out="$(gh commented 38 "$CM/plain.md" 2>"$WORK/err")"; code=$?
is "commented: a file that opens as none of the comments Redline posts is refused: exit 2, nothing printed" "$code [$out]" "2 []"
has "commented: and one line names the file" "$(cat "$WORK/err")" "redline-gh.sh: $CM/plain.md opens as none of the comments Redline posts; nothing to look for"
out="$(gh commented 38 "$CM/body-untitled.md" 2>"$WORK/err")"; code=$?
is "commented: a reply posted as a PR comment whose fourth line opens with no pass's title is refused too" "$code [$out]" "2 []"
gh commented 99 "$CM/handoff.md" >/dev/null 2>&1; is "commented: a failed read exits 2" "$?" "2"

echo "# spec-status: a round's spec folder, read from the working tree (#147)"
SF="agent-os/specs/2026-12-09-0708-38-review-round-1"
mkdir -p "$SF/redline" "$SF/sub"
printf '%s\n' '# Plan' > "$SF/plan.md"; printf '%s\n' '# Shape' '' '## Decisions' '' '1. One.' > "$SF/shape.md"
printf '%s\n' '# Standards' > "$SF/standards.md"; printf '%s\n' '# References' > "$SF/references.md"
status() { gh spec-status "$1" | jq -c '[.folder, .plan, .shape, .decisions, .standards, .references]'; }
out="$(gh spec-status "$SF" 2>"$WORK/err")"; code=$?
is "spec-status: a whole folder: exit 0, nothing on stderr, the folder as given and every fact true" "$code $(jq -c . <<<"$out") $(cat "$WORK/err")" "0 {\"folder\":\"$SF\",\"plan\":true,\"shape\":true,\"decisions\":true,\"standards\":true,\"references\":true} "
is "spec-status: the same from an absolute path, echoed as given" "$(status "$WORK/repo/$SF")" "[\"$WORK/repo/$SF\",true,true,true,true,true]"
rm "$SF/standards.md"; : > "$SF/references.md"
is "spec-status: a missing file is false, and so is an empty one, as the commands it replaces listed neither; exit 0" "$(status "$SF") $(gh spec-status "$SF" >/dev/null; echo $?)" "[\"$SF\",true,true,true,false,false] 0"
printf '%s\n' '# Shape' '' ' ## Decisions' 'See ## Decisions below.' '### Decisions' > "$SF/shape.md"
mkdir "$SF/standards.md"; echo inside > "$SF/standards.md/note"
is "spec-status: a folder of a file's name is no file" "$(status "$SF" | jq -c '.[4]')" "false"
rm -rf "$SF/standards.md"
is "spec-status: a Decisions heading counts only at the start of a line, at its own level" "$(status "$SF")" "[\"$SF\",true,true,false,false,false]"
printf '%s\n' '# Shape' '' '## Decisions and what follows' > "$SF/shape.md"
is "spec-status: a line that starts with the heading counts, as the grep it replaces read it" "$(status "$SF" | jq -c '.[3]')" "true"
rm "$SF/shape.md"
is "spec-status: with plan.md there and shape.md gone, each answers for itself, and the heading is not looked for: nothing on stderr" "$(status "$SF") [$(gh spec-status "$SF" 2>&1 >/dev/null)]" "[\"$SF\",true,false,false,false,false] []"
rm "$SF/plan.md"; printf '%s\n' '# Plan' > "$SF/sub/plan.md"; printf '%s\n' '## Decisions' > "$SF/sub/shape.md"
is "spec-status: a plan.md and a shape.md in a folder under it are not the folder's" "$(status "$SF")" "[\"$SF\",false,false,false,false,false]"
is "spec-status: a folder that is not there is every fact false, exit 0: that is the answer" "$(status agent-os/specs/none) $(gh spec-status agent-os/specs/none >/dev/null; echo $?)" '["agent-os/specs/none",false,false,false,false,false] 0'
is "spec-status: it calls nothing on GitHub" "$(: > "$PAGES/api.log"; gh spec-status "$SF" >/dev/null; wc -l < "$PAGES/api.log" | tr -d ' ')" "0"
rm -rf agent-os

echo "# record-status: the run record's files that no commit holds (#147)"
RD="agent-os/specs/2026-12-09-0708-38-review-round-1/redline"; RD2="agent-os/specs/2026-12-09-0708-38-review-round-2/redline"
mkdir -p "$RD" "$RD2" other
echo one > "$RD/round-1-review.json"; echo two > "$RD/round-1-findings.json"; echo gone > "$RD/old.md"; echo cut > "$RD/cut.md"; echo cached > "$RD/uncached.md"; echo keep > other/kept.txt
hgit add -- "$RD" other; hgit -c user.name=t -c user.email=t@example.com commit -q -m "record fixture"
echo changed >> "$RD/round-1-findings.json"; rm "$RD/old.md"; echo new > "$RD/handoff.md"; echo stray > other/stray.txt
QUOTED="$RD"$'/round-1-reply "R1-1" \303\251.md'; echo quoted > "$QUOTED"
out="$(gh record-status "$RD/" "$RD2/" 2>"$WORK/err")"; code=$?
is "record-status: exit 0, nothing on stderr, and the paths asked about, as given" "$code $(jq -c .paths <<<"$out") $(cat "$WORK/err")" "0 [\"$RD/\",\"$RD2/\"] "
is "record-status: an untracked file, a changed one and a deleted one under the paths are listed; a committed file that did not change, and a file outside the paths, are not" "$(jq -c '[.files[] | split("/") | last] | sort' <<<"$out")" '["handoff.md","old.md","round-1-findings.json","round-1-reply \"R1-1\" é.md"]'
is "record-status: a name git would print in quotes is listed as it is, whole" "$(jq -r --arg want "$QUOTED" '.files | index($want) != null' <<<"$out")" "true"
is "record-status: every file is a path from the repository's root, with no status letters before it" "$(jq -c --arg rd "$RD/" '[.files[] | startswith($rd)] | all' <<<"$out")" "true"
is "record-status: a path that holds nothing uncommitted, or that is not there, gives no file: exit 0" "$(gh record-status "$RD2/" agent-os/none/ | jq -c .) $(gh record-status "$RD2/" >/dev/null; echo $?)" "{\"paths\":[\"$RD2/\",\"agent-os/none/\"],\"files\":[]} 0"
is "record-status: one path that is a file is listed when no commit holds it" "$(gh record-status "$RD/handoff.md" | jq -c .files)" "[\"$RD/handoff.md\"]"
hgit mv "$RD/round-1-review.json" "$RD/round-1-review-moved.json"; hgit rm -q "$RD/cut.md"; hgit rm -q --cached "$RD/uncached.md"; echo late > "$RD2/handoff.md"
is "record-status: a file moved and staged is listed under its new name only: its old name is a deletion already staged, which no git add can name and the commit takes as staged (#168, R2-2)" "$(gh record-status "$RD/" | jq -c '[.files[] | select(test("/round-1-review[^/]*$"))] | sort')" "[\"$RD/round-1-review-moved.json\"]"
is "record-status: a file removed with git rm is not listed, one taken out of the index with git rm --cached and still in the tree is listed once, as untracked, and a deletion not yet staged still is (#168, R2-2)" "$(gh record-status "$RD/" | jq -c '[.files[] | split("/") | last | select(. == "cut.md" or . == "uncached.md" or . == "old.md")] | sort')" '["old.md","uncached.md"]'
is "record-status: a file in a folder no commit holds is listed itself, not its folder" "$(gh record-status "$RD2/" | jq -c .files)" "[\"$RD2/handoff.md\"]"
is "record-status: it calls nothing on GitHub" "$(: > "$PAGES/api.log"; gh record-status "$RD/" >/dev/null; wc -l < "$PAGES/api.log" | tr -d ' ')" "0"
# A name that is not valid UTF-8 (#168, R3-1). No APFS volume holds one, so git is scripted for
# this one call: first on PATH, it answers the script's rev-parse with the working directory and
# its status with one entry whose name holds the Latin-1 byte 0xE9 and one plain entry.
mkdir -p "$WORK/latin1-git"
cat > "$WORK/latin1-git/git" <<'SH'
#!/bin/sh
case "$1" in
    rev-parse) pwd ;;
    status) printf '?? agent-os/specs/x/redline/caf\351.md\000?? agent-os/specs/x/redline/plain.md\000' ;;
    *) exit 2 ;;
esac
SH
chmod +x "$WORK/latin1-git/git"
is "record-status: a name that is not valid UTF-8 is listed with U+FFFD (65533) in place of the byte, so it names no file, and the workflow leaves it out of the record commit (#168, R3-1)" "$(PATH="$WORK/latin1-git:$PATH" gh record-status agent-os/specs/x/redline/ | jq -c '[.files[] | explode | map(if . > 127 then "<\(.)>" else ([.] | implode) end) | join("")]')" '["agent-os/specs/x/redline/caf<65533>.md","agent-os/specs/x/redline/plain.md"]'
rm -rf agent-os other

echo "# usage"
gh posted-review 38 2>/dev/null; is "usage: posted-review without a round exits 2" "$?" "2"
gh record-status 2>/dev/null; is "usage: record-status without a path exits 2" "$?" "2"
gh spec-status 2>/dev/null; is "usage: spec-status without a folder exits 2" "$?" "2"
gh spec-status a b 2>/dev/null; is "usage: spec-status with two folders exits 2" "$?" "2"
gh replied 38 3810 2>/dev/null; is "usage: replied without a file exits 2" "$?" "2"
gh replied 38 x "$RP/r1.md" 2>/dev/null; is "usage: replied with a non-number comment exits 2" "$?" "2"
gh replied 38 3810 "$WORK/missing.md" 2>/dev/null; is "usage: replied with a missing file exits 2" "$?" "2"
gh commented 38 2>/dev/null; is "usage: commented without a file exits 2" "$?" "2"
gh commented 38 "$WORK/missing.md" 2>/dev/null; is "usage: commented with a missing file exits 2" "$?" "2"
gh posted-review 38 x 2>/dev/null; is "usage: posted-review with a non-number round exits 2" "$?" "2"
gh threads 2>/dev/null; is "usage: threads without a number exits 2" "$?" "2"
gh resolve-threads 13 2>/dev/null; is "usage: resolve-threads without an id exits 2" "$?" "2"
gh resolve-threads 13 1301 x 2>/dev/null; is "usage: resolve-threads with an id that is not a number exits 2" "$?" "2"
gh human-review 10 2>/dev/null; is "usage: human-review without a selector exits 2" "$?" "2"
gh human-review 10 seven 2>/dev/null; is "usage: human-review with a selector that is not an id, @login or latest exits 2" "$?" "2"
gh last-human-review 2>/dev/null; is "usage: last-human-review without a number exits 2" "$?" "2"
gh files 2>/dev/null; is "usage: files without a number exits 2" "$?" "2"
gh last-round x 2>/dev/null; is "usage: last-round with a non-number exits 2" "$?" "2"
gh prior-findings 2>/dev/null; is "usage: prior-findings without a number exits 2" "$?" "2"
gh place 7 "$WORK/missing.json" 2>/dev/null; is "usage: place with a missing file exits 2" "$?" "2"
gh --help 2>"$WORK/err"; code=$?
is "usage: --help exits 2" "$code" "2"
has "usage: --help prints the writes section to its last line" "$(grep -v '^$' "$WORK/err" | tail -1)" "mutation after the ones already sent, 2 on usage or a failed read"
is "usage: --help stops at the header's end" "$(grep -c 'set -euo pipefail' "$WORK/err")" "0"

printf '\n%s passed, %s failed\n' "$pass" "$fail"
[[ "$fail" -eq 0 ]]
