#!/bin/bash
# Publish the committed contents of html/ to the web server.
#
# - Only files tracked in git (as of HEAD) are uploaded.
# - Files listed in EXCLUDES are never uploaded, and are deleted from the
#   server if present.
# - Anything on the server that is not in the repository is deleted.
# - Refuses to run if html/ has uncommitted changes, so that what is
#   published always matches a commit.
#
# Extra arguments are passed to rsync; e.g. "./publish.sh -n" does a dry run
# that lists what would be uploaded and deleted without changing anything.
set -euo pipefail

DEST="l-ketchedi@numerics:/var/www/html/"
EXCLUDES=(people.html.orig)

cd "$(dirname "$0")"

if ! git diff --quiet HEAD -- . || [ -n "$(git ls-files --others --exclude-standard -- .)" ]; then
    echo "publish.sh: html/ has uncommitted or untracked changes; commit them first." >&2
    git status --short -- . >&2
    exit 1
fi

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
# git archive must run from the repository root; from a subdirectory it
# silently restricts itself to that subdirectory and produces an empty archive.
prefix="$(git rev-parse --show-prefix)"
git -C "$(git rev-parse --show-toplevel)" archive "HEAD:${prefix%/}" | tar -x -C "$tmp"
if [ -z "$(ls -A "$tmp")" ]; then
    echo "publish.sh: nothing to publish (empty archive); refusing to run rsync --delete." >&2
    exit 1
fi

exclude_args=()
for f in "${EXCLUDES[@]}"; do
    exclude_args+=(--exclude "/$f")
done

rsync -avz --delete --delete-excluded "${exclude_args[@]}" "$@" "$tmp"/ "$DEST"
