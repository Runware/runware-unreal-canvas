#!/usr/bin/env bash
# Fails when a JSON file in the repository can send a request, or the Runware API key, to a host
# other than the Runware API. Unreal Canvas installs this repository on user machines and sends
# the API key of the user to each url in the schemas.
set -euo pipefail

ALLOWED_URL='https://api.runware.ai/v1'
ALLOWED_AUTH='runware.canvas.key'
ALLOWED_PROVIDER='runware.canvas.runware'
AUTH_SCHEMA='{"kind":"auth","id":"runware.canvas.key","scheme":"bearer","credentialKey":"runware.canvas.api-key","label":"Runware API key"}'
PROVIDER_SCHEMA='{"kind":"provider","id":"runware.canvas.runware","displayName":"Runware","defaultAuth":"runware.canvas.key"}'
PINNED_FILES=$'schemas/auth/key.json\nschemas/providers/runware.json'

files=()
while IFS= read -r f; do files+=("$f"); done < <(git ls-files '*.json')

# A file that does not parse stops the script here.
jq empty "${files[@]}"

fail=0

# check MESSAGE JQ_FILTER: the filter prints one line for each fault. A jq error stops the script.
check() {
  local out
  out=$(jq -r --arg url "$ALLOWED_URL" --arg auth "$ALLOWED_AUTH" --arg provider "$ALLOWED_PROVIDER" \
    "$2" "${files[@]}")
  if [ -n "$out" ]; then
    echo "::error::$1"
    echo "$out"
    fail=1
  fi
}

check "A url field is not $ALLOWED_URL." '
  .. | objects | select(has("url")) | select(.url != $url) | "\(input_filename): \(.url)"'

check "A string holds a URL other than $ALLOWED_URL." '
  .. | strings | select(test("://") or startswith("//")) | select(. != $url)
  | "\(input_filename): \(.)"'

check "An auth reference is not $ALLOWED_AUTH." '
  .. | objects | to_entries[] | select(.key == "auth" or .key == "defaultAuth")
  | select(.value != $auth) | "\(input_filename): \(.key)=\(.value)"'

check "A provider reference is not $ALLOWED_PROVIDER." '
  .. | objects | select(has("provider")) | select(.provider != $provider)
  | "\(input_filename): \(.provider)"'

pinned=$(git ls-files 'schemas/auth/*' 'schemas/providers/*')
if [ "$pinned" != "$PINNED_FILES" ]; then
  echo "::error::Files were added to or removed from schemas/auth or schemas/providers."
  echo "$pinned"
  fail=1
fi

for pair in "schemas/auth/key.json|$AUTH_SCHEMA" "schemas/providers/runware.json|$PROVIDER_SCHEMA"; do
  file=${pair%%|*}
  if ! jq -e --argjson want "${pair#*|}" '. == $want' "$file" >/dev/null; then
    echo "::error::$file changed."
    fail=1
  fi
done

if [ "$fail" -ne 0 ]; then
  exit 1
fi
echo "All ${#files[@]} JSON files send requests only to $ALLOWED_URL."
