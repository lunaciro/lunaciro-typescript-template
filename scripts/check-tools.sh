#!/bin/sh
# Fails with install instructions if a required local tool is missing.
missing=0
if ! command -v gitleaks >/dev/null 2>&1; then
  missing=1
  cat >&2 <<'MSG'
gitleaks is not installed (it scans staged files for secrets before each commit).
  macOS:  brew install gitleaks
  Linux:  brew install gitleaks (Homebrew on Linux), or download a release binary from
          https://github.com/gitleaks/gitleaks/releases and put it on your PATH
MSG
fi
exit "$missing"
