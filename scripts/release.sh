#!/bin/sh
set -eu

level=${1:-patch}

latest_tag=$(git tag --list 'v*.*.*' --sort=-v:refname | head -n 1)
latest_version=${latest_tag#v}
latest_version=${latest_version:-0.0.0}
IFS=. read -r major minor patch <<EOF
$latest_version
EOF

case "$level" in
  major)
    version=$((major + 1)).0.0
    ;;
  minor)
    version=${major}.$((minor + 1)).0
    ;;
  patch)
    version=${major}.${minor}.$((patch + 1))
    ;;
  *)
    echo 'Use patch, minor, or major.' >&2
    exit 1
    ;;
esac

tag="v${version}"
plugin_manifest=plugins/lem/.claude-plugin/plugin.json
pi_manifest=package.json

test "$(git branch --show-current)" = main || {
  echo 'Run the release from main.' >&2
  exit 1
}

# Show the changes that the release commits, then ask before any change to the repository.
echo "Latest release: ${latest_tag:-none}"
echo "Next release: $tag"
echo "Plugin version in $plugin_manifest: $version"
echo "Pi package version in $pi_manifest: $version"
changes=$(git status --short)
if [ -n "$changes" ]; then
  echo 'The release commits these changes:'
  echo "$changes"
fi
printf 'Release %s and push it to origin? [y/N] ' "$tag"
read -r answer </dev/tty || answer=
case "$answer" in
  y | Y | yes | YES) ;;
  *)
    echo 'Release cancelled.'
    exit 1
    ;;
esac

# Keep both package versions aligned with the release tag.
node -e '
const fs = require("fs");
const [version, ...files] = process.argv.slice(1);
for (const file of files) {
  const manifest = JSON.parse(fs.readFileSync(file, "utf8"));
  manifest.version = version;
  fs.writeFileSync(file, JSON.stringify(manifest, null, 2) + "\n");
}
' "$version" "$plugin_manifest" "$pi_manifest"

git add --all
git diff --cached --check
if ! git diff --cached --quiet; then
  git commit -m "Release $tag"
fi
git push origin main
git tag "$tag"
git push origin "$tag"
