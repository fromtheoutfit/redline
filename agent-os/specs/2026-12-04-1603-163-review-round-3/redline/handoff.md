Redline handoff

Redline ran 3 review rounds. The last was a final nit pass over the fix diff only, which found no correctness bugs in the nit fixes. The coverage pass reviewed the whole PR at the head of every round but the final nit pass; see [Known limits](https://github.com/fromtheoutfit/redline/blob/main/README.md#known-limits) in Redline's README.

Resolved 13 threads; 0 left open.

@marcamos, over to you for the human review.

### Rounds

- Round 1 (pr): 11 items: 5 fixed, 2 declined, 1 deferred, 3 overruled by @michaelfromtheoutfit; 12 commits; spec `agent-os/specs/2026-12-04-1603-163-review-round-1`
- Round 2 (fix-diff): 3 items: 3 fixed; 6 commits; spec `agent-os/specs/2026-12-04-1603-163-review-round-2`
- Round 3 (final-nit-pass): no new items; 0 commits; spec `agent-os/specs/2026-12-04-1603-163-review-round-3`

### Overruled by @michaelfromtheoutfit (3)

- **R1-2** Name rule still lets two checks share one output file: @&#8288;michaelfromtheoutfit does not want this tracked: only a hand-written checks.sh can hold two checks of one name, since a generated one refuses it, so the Known limits line is the outcome. No issue was opened. Mitigated in e46f472. · decided by: @michaelfromtheoutfit
- **R1-3** uncommitted drops a staged rename's source, hiding a deletion: @&#8288;michaelfromtheoutfit does not want a separate issue for this: listing a staged rename's source under uncommitted is the same template change as R1-4, whose issue already names the uncommitted list, so that one issue tracks both. No issue was opened. Mitigated in 30f6a44. · decided by: @michaelfromtheoutfit
- **R1-5** A role can switch off the #66 protection by editing the manifest: @&#8288;michaelfromtheoutfit does not want this tracked: the gap needs a cached release reviewing this checkout, where point 11 of the unattended section still keeps the two files out of a plan, so the pinned guard row and the README sentence are the outcome. No issue was opened. Mitigated in 4e21c17. · decided by: @michaelfromtheoutfit

### Declined by Redline (2)

To overrule one, reply in its thread (for one in the review body, which has no thread, submit a pull request review whose body names its id), then run `/redline:redline-revise 163 review @<login>` with the login of whoever replied, such as `review @michaelfromtheoutfit`.

- **R1-7** Reason checks still split on a CR followed by U+FEFF or U+0085: declined: The pull request's spec declined this cause by the person's answer 6 (each check trims with its own language's whitespace, each fails closed, each needs a hand-written reason made of invisible characters, and one list kept in three languages costs more than the fault), and a carriage return before U+FEFF or U+0085 is the twin of its 'a newline followed by U+FEFF' row, with the same three reasons · decided by: redline
- **R1-6** Cached-release refusal calls the checkout's file the guard vetting the run: declined: The pull request's spec handed this wording to the person who pasted the guard edit and left the rewording to them (its plan.md, Task 3: 'Reword it when you paste if you want'), the edit was pasted as written, and the part of the refusal a role acts on, that a person changes the file, holds in every load mode · decided by: redline

### Deferred (1)

- **R1-4** git diff's rename detection hides a moved file's source: deferred to #164; mitigated in b5939b5 · decided by: redline

### Fixed (8)

<details>
<summary>With the commits that fixed each</summary>

- **R1-10** --force after an in-place failure resets the kept checker without saying so: fixed in 21d4da9 · decided by: redline
- **R1-1** Gate text still says the baseline is almost all the guard table: fixed in 9ca9e8a · decided by: redline
- **R1-8** Header says an absent checker gets the baseline's mode; it exits 1: fixed in 570dafa · decided by: redline
- **R1-9** prose_phrase writes an en-dash range or a later step as singular: fixed in 47d8691 · decided by: redline
- **R1-11** &amp;&amp; line tells the person to split commands that must stay joined: fixed in 2a442ca · decided by: redline
- **R2-1** prose_phrase now writes a step whose description holds a number as plural: fixed in 3873566 · decided by: redline
- **R2-2** &amp;&amp; line advises splitting a formatter or Octane command checks.json cannot split: fixed in bb5e95e · decided by: redline
- **R2-3** Skill and setup doc say a rerun never touches checker; it replaces neither-mode values: fixed in 70c7283 · decided by: redline

</details>

### Candidates set aside in round 2 (1)

<details>
<summary>Refuted, collapsed or already tracked</summary>

- `scripts/redline-setup.sh:917` · When a person asks for a mode with `--checker` and the file can't be updated in place, the exit-1 line says only `pass --force`, but `--force` without `--checker` writes the baseline's mode, so the mode they asked for is quietly replaced. In `cmd_config`, `kept` is only filled in when `--checker` was not given, so this branch always prints the bare `--force` advice, and the setup skill's exit-1 rule (offer `--force`, or `--force --checker` only when `kept` holds `checker`) offers the same. This is the same gap R1-10 closed for a mode kept from the file, here for a mode the person chose. Fix: when `chosen` is set, name `--force --checker $chosen` in the line (or report the chosen mode in the JSON), and have the skill keep `--checker` when it offers `--force`. · refuted: Claim: after `--checker` plus an exit 1, following the line's `pass --force` writes the baseline's mode instead of the one asked for. Evidence: `pass --force` adds the flag to the call that already carries `--checker`, and with both flags `checker="${chosen:-$derived}"` (scripts/redline-setup.sh:857) is the chosen mode, which the `--force` write uses (869-871, 939-942). The skill puts `--checker` on the call (skills/setup/SKILL.md:109) and offers `--force` on it. The mode is lost only if the person drops `--checker`, which the line and the skill never advise.

</details>

### Commits

- 2b20c84 redline: save review round 1 spec for PR #163 (#140)
- 9ca9e8a redline: R1-1 point the gate text at the header for what takes the baseline time (#140)
- e46f472 redline: R1-2 name the shared check name gap under Known limits, a person's template change (#140)
- 30f6a44 redline: R1-3 name the staged rename gap in uncommitted under Known limits, a person's template change (#140)
- b5939b5 redline: R1-4 name the rename detection gap in the changed-files list under Known limits, a person's template change (#140)
- 4e21c17 redline: R1-5 pin the implementer's write of the manifest and say how far the manifest test reaches (#140)
- 570dafa redline: R1-8 say in the config header that a redline.json with no checker exits 1 (#140)
- 47d8691 redline: R1-9 write a prose range as plural whatever joins its numbers (#140)
- 21d4da9 redline: R1-10 name the kept checker and --force --checker on the exit that offers --force (#140)
- 2a442ca redline: R1-11 make the &amp;&amp; line's advice conditional on separate commands (#140)
- ba0a74c redline: record the round 1 review lessons in the standards (#140)
- 76f70c4 redline: record the as-built state of review round 1 for PR #163 (#140)
- 59a983b redline: save review round 2 spec for PR #163 (#140)
- 3873566 redline: R2-1 read a number inside one prose step's words as no second step (#140)
- bb5e95e redline: R2-2 say in the &amp;&amp; line only what holds for the formatter, the Octane suite and a recorded step (#140)
- 70c7283 redline: R2-3 say in the skill, the docs and the comments that a rerun writes the baseline's mode over a checker that holds neither mode (#140)
- 07e1a95 redline: record the round 2 review lessons in the standards (#140)
- 7a35595 redline: record the as-built state of review round 2 for PR #163 (#140)
