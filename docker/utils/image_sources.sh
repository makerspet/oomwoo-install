#!/usr/bin/env bash
# List every repo that docker/kaiaai/Dockerfile clones, with the commit its
# branch is on right now: one "url branch commit" line per repo.
#
# CI hashes this list into the image's com.oomwoo.sources label, and the nightly
# run rebuilds the image only when the hash has changed since then.
#
#   docker/utils/image_sources.sh [Dockerfile]
set -euo pipefail

dockerfile=${1:-$(dirname "$0")/../kaiaai/Dockerfile}

repos=$(sed -nE 's/.*git clone -b ([^ ]+) (--depth 1 )?(https:[^ ]+).*/\3 \1/p' "$dockerfile")

# A clone line this pattern misses would silently never trigger a rebuild.
want=$(grep -c '^[^#]*git clone' "$dockerfile")
got=$(grep -c . <<<"$repos")
if [ "$want" -ne "$got" ]; then
  echo "error: $dockerfile has $want 'git clone' lines, parsed $got" >&2
  exit 1
fi

while read -r url branch; do
  # --exit-code: a branch that is gone must fail here, not hash as "no commit".
  commit=$(git ls-remote --exit-code "$url" "refs/heads/$branch" | cut -f1)
  echo "$url $branch $commit"
done <<<"$repos"
