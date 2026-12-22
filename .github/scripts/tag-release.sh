#!/usr/bin/env bash
# Pushes the tag v<version> from extension.json on the current commit. A version that already has
# its tag is left alone.
set -euo pipefail

version=$(jq -r .version extension.json)
if ! [[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "::error::The version in extension.json is not of the form 1.2.3."
  exit 1
fi

tag="v$version"
existing=$(git ls-remote --tags origin "refs/tags/$tag")
if [ -n "$existing" ]; then
  echo "$tag already exists, so there is nothing to release."
  exit 0
fi

git push origin "HEAD:refs/tags/$tag"
