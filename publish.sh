#!/bin/bash
# Publishes tomalder.me. This repo IS the site: GitHub Pages serves main, so pushing main puts it live
# a minute or 2 later. (It used to be built from sb-lab/personal-site; since Dec 2026 it is edited here.)
#
#   ./publish.sh "What changed, in plain English"
#
# Commits everything, stamps the new version into every ?v= link in the HTML (so browsers fetch the new
# files instead of cached ones), and pushes.
set -euo pipefail
cd "$(dirname "$0")"
msg="${1:?Say what changed: ./publish.sh \"What changed\"}"
ver="$(date +%Y%m%d%H%M)"
perl -pi -e "s#\\?v=[0-9a-z]+#?v=$ver#g" index.html
git add -A
if git diff --cached --quiet; then echo "Nothing to publish"; exit 0; fi
git commit -q -m "$msg"
git push -q origin HEAD:main
echo "Pushed. tomalder.me updates in a minute or 2: $(git log --oneline -1)"
