#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
count=0

while IFS= read -r -d '' file; do
  node --input-type=module --check < "$file"
  count=$((count + 1))
done < <(find "$root/src/web/js" -type f -name '*.js' -print0 | sort -z)

if (( count == 0 )); then
  echo "No JavaScript modules found under src/web/js" >&2
  exit 1
fi

printf 'JavaScript syntax OK: %d modules\n' "$count"
