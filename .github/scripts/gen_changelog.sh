#!/usr/bin/env bash
set -euo pipefail

# Writes a short release note to stdout.
#
#   gen_changelog.sh <mode: pre|release> <curr_tag> [target_ref]
#
# One line, plus a "Full changelog" compare link to GitHub, which shows every commit to anyone who wants them. Listing
# the commits in the note only bloats it. The person can still pass their own notes to the workflow (changelog_notes),
# which replace this.
MODE="${1:-pre}"
CURR_TAG="${2:-HEAD}"
TARGET_REF="${3:-HEAD}"

REPO="${GITHUB_REPOSITORY:-Najip/RKP-Mfr-Auto-Match}"
TARGET_SHA="$(git rev-parse "${TARGET_REF}")"

# The previous tag to compare against:
# - pre: the most recent tag of any kind before this commit
# - release: the most recent full release (vX.Y.Z, no "-") before this commit
PREV_TAG=""
while IFS= read -r t; do
  [[ -z "$t" || "$t" == "$CURR_TAG" ]] && continue
  [[ "$t" == v* ]] || continue
  [[ "$t" == *-canary-* ]] && continue   # canary tags are deleted by CI, so a compare link to one would break
  [[ "$MODE" == "release" && "$t" == *-* ]] && continue
  [[ "$(git rev-parse "${t}^{commit}" 2>/dev/null || true)" == "$TARGET_SHA" ]] && continue
  PREV_TAG="$t"
  break
done < <(git tag --merged "${TARGET_REF}" --sort=-committerdate)

if [[ "$MODE" == "release" ]]; then
  echo "Full release of RKP-Mfr-Auto-Match ${CURR_TAG}."
else
  echo "Test build (pre-release). Install from the WebUI (Settings > Updates > Pre-release) or flash the ZIP."
fi
echo ""
if [[ -n "$PREV_TAG" ]]; then
  echo "**Full changelog**: https://github.com/${REPO}/compare/${PREV_TAG}...${CURR_TAG}"
else
  echo "**Full changelog**: https://github.com/${REPO}/commits/${CURR_TAG}"
fi
