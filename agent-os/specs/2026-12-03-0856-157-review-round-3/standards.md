# Standards for PR #157 Review Round 3

Shaped by Redline in unattended mode. The following standards apply to this work. Each is copied as it reads at `7523c4c`, before this round's tasks and retrospective. For a long line, the part the round applies is copied, with `[...]` where it is cut.

---

## process/docs-gate (applied lines)

Line 16 (`docs/` and the README need no Docs entry of their own; Tasks 2 and 3):

- A change to `docs/` is reader-facing by nature and needs no Docs entry of its own. `docs/scripts.md` quotes every script's header verbatim, so a change under `scripts/` that touches a header names `docs/scripts.md` in its entry and updates it in the same commit (#14)

Line 17 (a cost a render records is named in Known limits; R3-1 completes it; retrospective item 1 appends to it):

- A cost a spec's renderer Evidence records (a link that breaks, an entity that shows) is named in README Known limits in the same PR, each Evidence row read against the costs list before the docs are written: [...] and it said a fence in a writer's blockquote shows as lines of text, true of a backtick fence, whose run the rule writes as references, and not of a tilde fence, which it leaves as written, until #144, R3-1, R3-3 and R3-4

Line 18 (a behaviour not measured is stated as expected; R3-1, which no role in this run can render):

- A behaviour a spec records as unmeasured is stated as expected, never as fact, everywhere a reader meets it (the README, `docs/`, a line the skill says), and README Known limits lists every case of it: the #81 spec recorded a pinned relaunch's permission prompt as unmeasured both in bypass-permissions and outside it, and `docs/running.md` and the skill's spoken line stated both as fact while Known limits listed only the second, until #91, R2-1

Line 23 (a list a reader meets in more than one place is checked item by item; R3-2's sweep; retrospective item 2 appends to it):

- A list a reader meets in more than one place (the whole lines that tell a post with no marker: README Known limits, `docs/running.md` and `scripts/bash-conventions.md`) is checked item by item against the code that decides it whenever any copy is written, not only when the code changes: the README and the standard left out a reply posted as a PR comment, which `opening("comment")` and `prior-findings` still take by its finding's marker and header and `docs/running.md` listed, until #157, R2-2

---

## testing/tests (applied lines)

Line 17 (the statements a reader meets are pinned by key phrase in the loop test; each task adds one check):

- The statements of the endings and the done rule that a person or an agent meets are pinned by key phrase in the loop test (#95): the README's opening and its Known limits entries, both plugin descriptions, the skill's description, the mission, the reviewer file's opening, the workflow's `meta.description` and the facts-only sentence of every review prompt. #79 left three of them on the old rule until a fifth round, and #93 left `meta.description` stale until #95

Line 36 (red before green; each task's check fails before its doc edit):

- A bug fix lands red before green: the case that reproduces it is added first and seen to fail, then the fix. [...] and a red count a spec records is the harness's own summary line, read off the run: one that was not read is measured again from the commits, the task's committed test against the tree before it, and the record says so (the follow-up of #127)

---

## process/standards-retrospective (applied lines)

Line 7 (the shaper proposes; the standards approver approves; the implementer applies in one commit):

- In a Redline run the shaper proposes the edits under `## Standards retrospective (proposed)` in `shape.md`, the standards approver approves the list, and the implementer applies it in one commit

Line 10 (a clause appended to a standards line is read back whole; retrospective items 1 and 2):

- A clause appended to a standards line is read back in the whole line: it closes what it opens and replaces the citation it supersedes. Two round fixes of #112 appended to `testing/tests.md` and left an unclosed parenthesis and a doubled citation for the next round to find (#112, R4-2, R4-3)

Line 12 (the retrospective keeps the file's headings):

- A standards edit keeps the file's headings: they diff empty against `main` unless the spec names the section it adds, renames or removes

---

## scripts/bash-conventions (applied lines)

Line 44 (the whole lines R3-2's sweep reads, as they stand; it holds):

- [...] Whose a post is is told at a position too, never by how the post opens or by who posted it (#146): [...] A marker on any other line, of another kind, or quoted in a fenced block proves nothing, and a post with no marker counts only by the workflow's whole lines (a review's first line with its own comment, its own marker or its scope sentence; a reply's opening with its owner; the finding's marker and header that open a reply posted as a PR comment; a summary's opening; an issue's last line with its Why and Proposed fix items). [...]

Line 47 (CI's shellcheck before a push that changes a `.sh` file; none does here):

- Every script runs under Apple's bash 3.2 with BSD tools [...] and under bash 5 with GNU tools (Ubuntu), [...]; shellcheck covers `scripts/*.sh`, `tests/*.sh` and the generated `checks.sh` at severity warning [...]

---

## prompts/attribution (applied lines)

- `Redline round N` review titles, the `redline:` commit prefix, the `Redline handoff` comment and `decided by: redline` are a tool's name and are allowed everywhere
- No `Co-Authored-By`, no "Generated with", no model or vendor name in a commit message, PR body, review, reply, issue, spec file or standard. The guard refuses a commit message that carries one (`ATTRIBUTION` in `scripts/redline-guard.sh`), after stripping path spellings such as `.claude/` and `CLAUDE.md`
