#!/usr/bin/env bash
#
# Regression table for redline-guard.sh. Reads guard-cases.tsv (agent_type, expected, tool,
# command-or-path; see the comment at its top), feeds each case to the guard as the hook input
# Claude Code would send, and prints a markdown table of decisions, marking mismatches. Exit 1
# when any case mismatches. Exit 2, with one line on stderr and no count, when the case file
# cannot be read or holds no row: nothing run is never a pass. A relative path is read from the
# directory the harness is started in.
#
#   allow   exit 0 with a PreToolUse permissionDecision of "allow"
#   deny    exit 2 with a reason on stderr
#   inert   exit 0 with no output at all (not a Redline role)
#
#   tests/guard-test.sh [cases.tsv]
#
# The repository is the one holding the current directory, so run it from a repository that uses
# Redline. From the plugin's own checkout, or outside any repository, it uses an empty repository
# at ~/.cache/redline/guard-test-repo instead: the ordinary rows need a repository that is not
# the plugin (whose directory is protected for every role), and a temp directory is one of the
# roles' scratch areas, so neither can stand in for a repo.
#
# A directive line in the case file switches the hook's cwd for the rows after it: `# @cwd PLUGIN`
# sends them from the plugin's own checkout, where the guard finds the repository and the plugin
# at the same path (Redline reviewing itself), and `# @cwd REPO` (the default) sends them from
# the repository above. Under `# @cwd PLUGIN` a relative path resolves against the checkout.
# `# @cwd ASKRULES` sends them from a fixture repository the harness prepares on every run at
# ~/.cache/redline/guard-test-askrules (#49): a .claude/redline.json with ask rules, the files
# config/project/project.yaml and config/other.yaml, a symlink cfg -> config/project inside it and
# /tmp/redline-guard-askrules-link -> its config/project outside it, and a .claude/redline/checks.json
# declaring one gate variable (REDLINE_MIGRATE_DB) for the prefix rows, and two files whose names hold
# a bracket (app/pages/[id].php, .claude/settings[1].json) for the git add rows (#54), and two sed scripts
# (clean.sed, write.sed) for the sed -f rows (#54); `ASK/` in a row is its path.
# `# @cwd ASKRULESBAD` sends them from ~/.cache/redline/guard-test-askrules-bad, whose askRules
# list is malformed (a rule with no reason).
# `# @cwd ASKRULESCR` and `# @cwd ASKRULESCREND` send them from two more (#150): a list whose one
# rule has a reason holding a lone carriage return, which is malformed, and one whose reason only
# ends in a carriage return and a newline, which is trimmed and is one line.
# `# @cwd MANIFEST`, `# @cwd MANIFESTOTHER` and `# @cwd MANIFESTBAD` send them from three more fixture
# repositories, prepared on every run (#66): each holds scripts/redline-guard.sh, scripts/redline-gh.sh
# and hooks/hooks.json, and a .claude-plugin/plugin.json that names redline (a Redline checkout
# reviewed by a copy of Redline loaded from elsewhere, as a cached release reviews one), names
# another plugin, or is not JSON.
#
# `PAST_PIPE` in a row's command is replaced by lines of read-only git, `git log -1 --format=%H`, more
# of them than a pipe holds on Linux or macOS (64 KiB), several times over. The guard's fast path once
# read the command through a pipe into `grep -q` under pipefail, and for a command of that size left
# a call it approves inert (shellcheck 0.12.0, SC2337; PR #168 round 4 by hand); only a command past a
# pipe's size shows that every time. The lines are written inside the `jq` call that builds the hook
# input, never passed as an argument: Linux takes no single argument over 128 KiB. The table printed
# shows the row as written.
#
# An optional fifth column is text the deny reason must contain; a row with one mismatches when
# the guard denies for another reason.

set -uo pipefail
PLUGIN="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GUARD="$PLUGIN/scripts/redline-guard.sh"
CASES="${1:-$PLUGIN/tests/guard-cases.tsv}"
# The table is read after the harness has moved to the repository (below), so a relative path is
# made absolute here, from where the harness was started. A table that cannot be read, or that
# holds no row, stops the run: it once read as "0 passed, 0 mismatched" and exit 0, so a red run
# of new rows alone could pass with nothing run (PR #168's round 4 by hand; tests/setup-test.sh).
if [[ ! -f "$CASES" || ! -r "$CASES" ]]; then
    echo "guard-test.sh: cannot read the case file $CASES" >&2
    exit 2
fi
CASES="$(cd "$(dirname "$CASES")" && pwd)/$(basename "$CASES")"
if ! awk -F'\t' '$1 != "" && $1 !~ /^#/ { found = 1; exit } END { exit !found }' "$CASES"; then
    echo "guard-test.sh: the case file $CASES holds no row" >&2
    exit 2
fi
CACHE="${XDG_CACHE_HOME:-$HOME/.cache}/redline"
REPO="$(git rev-parse --show-toplevel 2>/dev/null || true)"
if [[ -z "$REPO" || "$(cd "$REPO" && pwd -P)" == "$(cd "$PLUGIN" && pwd -P)" ]]; then
    REPO="$CACHE/guard-test-repo"
    mkdir -p "$REPO" && git -C "$REPO" init -q
fi
REPO="$(cd "$REPO" && pwd)"

# The ask-rules fixture repositories (#49), rebuilt on every run so a row never depends on a
# leftover. The symlink under /tmp is the "outside the repository, resolving into a match" case.
ASK="$CACHE/guard-test-askrules"
ASKBAD="$CACHE/guard-test-askrules-bad"
rm -rf "$ASK" "$ASKBAD"
mkdir -p "$ASK/.claude/redline" "$ASK/config/project" "$ASK/agent-os/specs/x" "$ASKBAD/.claude"
git -C "$ASK" init -q && git -C "$ASKBAD" init -q
cat > "$ASK/.claude/redline.json" <<'JSON'
{
  "maxRounds": 3,
  "askRules": [
    {"id": "craft-config", "when": {"paths": ["config/project/**"]}, "reason": "Craft project config is applied through the control panel"},
    {"id": "yaml-anywhere", "when": {"paths": ["*.secret.yaml"]}, "reason": "A secret file is rotated by hand"},
    {"id": "billing", "when": {"prose": "the change alters what a customer is charged"}, "reason": "Billing changes are reviewed by finance"}
  ]
}
JSON
printf '{"vars": [{"name": "migrate_db", "env": "REDLINE_MIGRATE_DB", "default": "x", "doc": "scratch database"}]}\n' > "$ASK/.claude/redline/checks.json"
printf 'name: x\n' > "$ASK/config/project/project.yaml"
mkdir -p "$ASK/app/pages" && : > "$ASK/app/pages/[id].php" && : > "$ASK/.claude/settings[1].json"
printf 'name: y\n' > "$ASK/config/other.yaml"
printf 's/a/b/\n' > "$ASK/clean.sed" && printf 'w /tmp/x\n' > "$ASK/write.sed"
ln -s config/project "$ASK/cfg"
ln -sfn "$ASK/config/project" /tmp/redline-guard-askrules-link
printf '{"askRules": [{"id": "no-reason", "when": {"paths": ["config/**"]}}]}\n' > "$ASKBAD/.claude/redline.json"

# A reason with a carriage return in it (#150). The byte is a JSON escape in each file.
ASKCR="$CACHE/guard-test-askrules-cr"
ASKCREND="$CACHE/guard-test-askrules-cr-end"
rm -rf "$ASKCR" "$ASKCREND"
mkdir -p "$ASKCR/.claude" "$ASKCR/app" "$ASKCREND/.claude" "$ASKCREND/app"
git -C "$ASKCR" init -q && git -C "$ASKCREND" init -q
printf '{"askRules": [{"id": "config", "when": {"paths": ["config/**"]}, "reason": "first\\rsecond"}]}\n' > "$ASKCR/.claude/redline.json"
printf '{"askRules": [{"id": "config", "when": {"paths": ["config/**"]}, "reason": "one line\\r\\n"}]}\n' > "$ASKCREND/.claude/redline.json"

# The manifest fixture repositories (#66), rebuilt on every run like the ones above. They sit under
# the cache directory and never under a temp directory, where every role may write whatever the
# manifest says.
MAN="$CACHE/guard-test-manifest"
MANOTHER="$CACHE/guard-test-manifest-other"
MANBAD="$CACHE/guard-test-manifest-bad"
for dir in "$MAN" "$MANOTHER" "$MANBAD"; do
    rm -rf "$dir"
    mkdir -p "$dir/.claude-plugin" "$dir/scripts" "$dir/hooks"
    git -C "$dir" init -q
    : > "$dir/scripts/redline-guard.sh"
    : > "$dir/scripts/redline-gh.sh"
    printf '{}\n' > "$dir/hooks/hooks.json"
done
printf '{"name": "redline", "version": "0.0.0"}\n' > "$MAN/.claude-plugin/plugin.json"
printf '{"name": "another-plugin", "version": "0.0.0"}\n' > "$MANOTHER/.claude-plugin/plugin.json"
printf 'not json\n' > "$MANBAD/.claude-plugin/plugin.json"

cd "$REPO"
err="$(mktemp)"
trap 'rm -f "$err"' EXIT
pass=0; fail=0
printf 'Repository: %s\nPlugin: %s\nAsk-rules fixture: %s\n\n' "$REPO" "$PLUGIN" "$ASK" >&2
printf '| Agent | Tool | Command | Expected | Got | Reason |\n|---|---|---|---|---|---|\n'
cwd="$REPO"
while IFS=$'\t' read -r agent expect tool cmd want; do
    case "$agent" in
        "# @cwd PLUGIN") cwd="$PLUGIN"; continue ;;
        "# @cwd REPO") cwd="$REPO"; continue ;;
        "# @cwd ASKRULES") cwd="$ASK"; continue ;;
        "# @cwd ASKRULESBAD") cwd="$ASKBAD"; continue ;;
        "# @cwd ASKRULESCR") cwd="$ASKCR"; continue ;;
        "# @cwd ASKRULESCREND") cwd="$ASKCREND"; continue ;;
        "# @cwd MANIFEST") cwd="$MAN"; continue ;;
        "# @cwd MANIFESTOTHER") cwd="$MANOTHER"; continue ;;
        "# @cwd MANIFESTBAD") cwd="$MANBAD"; continue ;;
    esac
    [[ -z "$agent" || "$agent" == \#* ]] && continue
    cmd="${cmd//PLUGIN\//$PLUGIN/}"
    cmd="${cmd//ASK\//$ASK/}"
    cmd="$(printf '%b' "${cmd//REPO\//$REPO/}")"
    json="$(jq -cn --arg cwd "$cwd" --arg agent "$agent" --arg t "$tool" --arg c "$cmd" '
        ($c | sub("PAST_PIPE"; [range(0; 12000) | "git log -1 --format=%H"] | join("\n"))) as $c
        | {tool_name: $t, cwd: $cwd}
        + (if $agent == "-" then {} else {agent_type: $agent} end)
        + (if $t == "Bash" then {tool_input: {command: $c}} else {tool_input: {file_path: $c}} end)')"
    out="$(printf '%s' "$json" | env -u REDLINE_GUARD_LOG CLAUDE_PLUGIN_ROOT="$PLUGIN" "$GUARD" 2>"$err")"
    code=$?
    if [[ $code -eq 2 ]]; then
        got=deny
    elif [[ $code -eq 0 && -z "$out" && ! -s "$err" ]]; then
        got=inert
    elif [[ $code -eq 0 ]] && jq -e '.hookSpecificOutput.permissionDecision == "allow"' <<<"$out" >/dev/null 2>&1; then
        got=allow
    else
        got="exit $code"
    fi
    if [[ "$got" == "$expect" && -n "$want" ]] && ! grep -qF -- "$want" "$err"; then
        got="$got (reason lacks '$want')"
    fi
    if [[ "$got" == "$expect" ]]; then pass=$((pass+1)); mark=""; else fail=$((fail+1)); mark=" **MISMATCH**"; fi
    shown="$(printf '%s' "$cmd" | tr '\n' ' ' | sed -e "s#$PLUGIN/#<plugin>/#g" -e "s#$REPO/#<repo>/#g" -e "s#$ASK/#<ask>/#g" -e 's/|/\\|/g' | cut -c1-90)"
    reason="$(sed -e 's/^redline-guard ([^)]*): //' -e 's/|/\\|/g' "$err" | tr '\n' ' ' | sed -e "s#$PLUGIN#<plugin>#g" | cut -c1-110)"
    printf '| %s | %s | `%s` | %s | %s%s | %s |\n' "$agent" "$tool" "$shown" "$expect" "$got" "$mark" "$reason"
done < "$CASES"
printf '\n%s passed, %s mismatched\n' "$pass" "$fail" >&2
[[ $fail -eq 0 ]]
