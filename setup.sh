#!/usr/bin/env bash
# setup.sh — one-shot iOS project materialisation. Run after cloning so
# the generated MBQuickDemo.xcodeproj is created and opened in Xcode.
#
# Also writes the gitignored Config/Secrets.local.xcconfig: if API_BASE_URL
# is exported in your shell it wins; otherwise any value already present in
# Secrets.local.xcconfig is preserved (never clobbered by a partial
# environment). A fresh clone with nothing exported just builds against the
# committed placeholder in Config/Base.xcconfig.
set -euo pipefail

if ! command -v xcodegen >/dev/null 2>&1; then
  echo "Installing XcodeGen via Homebrew (one-time)…"
  brew install xcodegen
fi

SECRETS_FILE="Config/Secrets.local.xcconfig"

existing_api_base_url=""
if [ -f "$SECRETS_FILE" ]; then
  existing_api_base_url="$(grep '^API_BASE_URL' "$SECRETS_FILE" 2>/dev/null || true)"
fi

if [ -n "${API_BASE_URL:-}" ]; then
  escaped_url="${API_BASE_URL//:\/\//:\/\$()\/}"
  api_base_url_line="API_BASE_URL = ${escaped_url}"
elif [ -n "$existing_api_base_url" ]; then
  api_base_url_line="$existing_api_base_url"
else
  api_base_url_line=""
fi

{
  echo "// Secrets.local.xcconfig — generated/merged by setup.sh. Do not commit."
  if [ -n "$api_base_url_line" ]; then
    echo "$api_base_url_line"
  fi
} > "$SECRETS_FILE"

xcodegen generate
open -a Xcode *.xcodeproj 2>/dev/null || \
  echo "✓ Project generated. Open the .xcodeproj in Xcode to start."
