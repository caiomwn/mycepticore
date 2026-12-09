#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null
export GIT_AUTHOR_DATE="2020-01-01T00:00:00Z" GIT_COMMITTER_DATE="2020-01-01T00:00:00Z"
unset GIT_DIR GIT_WORK_TREE GIT_INDEX_FILE GIT_COMMON_DIR GIT_OBJECT_DIRECTORY
unset GIT_ALTERNATE_OBJECT_DIRECTORIES GIT_NAMESPACE GIT_CONFIG_COUNT
repo=$(mktemp -d)
trap 'rm -rf -- "$repo"' EXIT
cd "$repo"

git init -q --template= --initial-branch=fixture
fixture_git() {
    git -c user.name='Synthetic Fixture' -c user.email='fixture@example.invalid' \
        -c commit.gpgsign=false -c core.hooksPath=/dev/null "$@"
}

cat > check.sh <<'CHECK'
#!/usr/bin/env bash
set -euo pipefail
expected=15
actual=0
while IFS= read -r amount; do
    actual=$((actual + amount))
done < rows.txt
if [ "$actual" -ne "$expected" ]; then
    printf 'FAIL: expected %s, got %s\n' "$expected" "$actual"
    exit 1
fi
printf 'PASS: total %s\n' "$actual"
CHECK
printf '7\n8\n' > rows.txt
fixture_git add check.sh rows.txt
fixture_git commit -qm 'Add checked example'
reported=$(fixture_git rev-parse HEAD)
first=$(bash check.sh)
printf 'Handoff: check passed at %s\n' "$reported"

printf '7\n8\n8\n' > rows.txt
fixture_git add rows.txt
fixture_git commit -qm 'Import another row'
current=$(fixture_git rev-parse HEAD)
[ "$current" != "$reported" ]

# Re-run in the revision the handoff actually names, then in the target.
fixture_git checkout -q --detach "$reported"
printf 'Replayed %s: %s\n' "$reported" "$(bash check.sh)"
fixture_git checkout -q --detach "$current"
if result=$(bash check.sh); then
    printf 'Unexpected pass at %s\n' "$current" >&2
    exit 1
else
    status=$?
    [ "$status" -eq 1 ]
fi
[ "$first" = 'PASS: total 15' ]
[ "$result" = 'FAIL: expected 15, got 23' ]
printf 'Replayed %s: %s\n' "$current" "$result"
printf '%s\n' 'Decision: HOLD. Reopen after the same check passes on the target revision and the change is reviewed.'
