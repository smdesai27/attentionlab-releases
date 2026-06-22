#!/usr/bin/env bash
#
# Report GitHub Release .dmg download counts for AttentionLab — one invocation.
#
# GitHub tracks a per-asset `download_count` for every release asset, for free
# and retroactively. This wraps the `gh api .../releases` call, breaks the
# counts down per release + asset, and prints a grand total.
#
# Caveats (a download is not a person):
#   - Counts downloads, not unique humans — re-downloads, CDN/mirror caching,
#     and bots all inflate the number. Treat it as a directional signal.
#   - Only sees assets hosted on GitHub Releases. If the .dmg is served from a
#     landing page / bucket (Cloudflare R2, S3, Netlify, …), the real count
#     lives in THAT host's request logs, not here.
#   - Release assets in a PRIVATE repo are not publicly downloadable, so counts
#     stay ~0 until the repo/release is public (or you distribute elsewhere).
#
# Usage:
#   ./scripts/downloads.sh                      # defaults to smdesai27/attentionlab-releases
#   ./scripts/downloads.sh owner/other-repo     # override the repo
#   ATTENTIONLAB_REPO=owner/repo ./scripts/downloads.sh
#
# Requires the GitHub CLI (`gh`) authenticated with read access to the repo.
set -euo pipefail

REPO="${1:-${ATTENTIONLAB_REPO:-smdesai27/attentionlab-releases}}"

if ! command -v gh >/dev/null 2>&1; then
  echo "error: GitHub CLI (gh) is not installed — see https://cli.github.com" >&2
  exit 1
fi

if ! gh auth status >/dev/null 2>&1; then
  echo "error: gh is not authenticated. Run 'gh auth login' first." >&2
  exit 1
fi

echo "Download counts for $REPO"
echo

# tag <TAB> asset-name <TAB> download_count, one line per asset, across all
# releases (paginated). Releases with no assets contribute no lines.
rows="$(gh api "repos/$REPO/releases" --paginate \
  --jq '.[] | .tag_name as $t | (.assets[]? | [$t, .name, .download_count] | @tsv)')"

if [ -z "$rows" ]; then
  echo "No release assets found yet (no published releases, or releases have no .dmg attached)."
  exit 0
fi

printf '%s\n' "$rows" | awk -F'\t' '
  {
    total += $3
    printf "  %-12s %-44s %8d\n", $1, $2, $3
  }
  END {
    print  "  ------------------------------------------------------------------------"
    printf "  %-12s %-44s %8d\n", "TOTAL", "", total
  }
'
