#!/bin/bash
# Static checks run by CI. Needs pipx and gettext.
set -euo pipefail
cd "$(dirname "$0")/.."

pipx run --spec shellcheck-py==0.12.0.1 shellcheck --severity=warning \
    scripts/*.sh usr/bin/update-system usr/bin/update-checker usr/libexec/update-manager/*

pipx run ruff==0.17.7 check --isolated --select E4,E7,E9,F \
    usr/bin/update-viewer usr/bin/update-console

for po in locale/*/LC_MESSAGES/*.po; do
    msgfmt --check -o /dev/null "$po"
done

echo "lint ok"
