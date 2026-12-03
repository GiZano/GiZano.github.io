#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 4 ]; then
    echo "Usage: $0 <branch> <title> <commit-message> <path>..." >&2
    exit 2
fi

BRANCH="$1"
TITLE="$2"
MESSAGE="$3"
shift 3
PATHS=("$@")

if [ -z "$(git status --porcelain -- "${PATHS[@]}")" ]; then
    echo "No changes detected for: ${PATHS[*]}"
    exit 0
fi

git config user.name "github-actions[bot]"
git config user.email "41898282+github-actions[bot]@users.noreply.github.com"

git checkout -B "$BRANCH"
git add -- "${PATHS[@]}"
git commit -m "$MESSAGE"
git push --force origin "$BRANCH"

PR_NUMBER="$(gh pr list --head "$BRANCH" --state open --json number --jq '.[0].number // empty')"

if [ -z "$PR_NUMBER" ]; then
    BODY="$(cat <<'EOF'
This PR was generated automatically by a scheduled workflow.

`main` is protected, so the update is proposed via pull request. If GitHub asks to approve workflow runs, approve them and merge once the pre-flight audit is green.
EOF
)"
    gh pr create --base main --head "$BRANCH" --title "$TITLE" --body "$BODY"
else
    echo "Updated existing PR #$PR_NUMBER"
fi
