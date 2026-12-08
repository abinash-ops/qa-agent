#!/usr/bin/env bash
# Fires the Claude task "QA Trigger Receiver" from your terminal (macOS / Linux / Git Bash).
# Use it to test the receiver BEFORE building the Jira rules.
#
# 1. Set the URL and token for this terminal session only (never save them in a file in this repo):
#      export QA_FIRE_URL="https://api.anthropic.com/v1/claude_code/routines/trig_.../fire"
#      export QA_FIRE_TOKEN="sk-ant-oat01-..."
# 2. Run (replace QAP-2 with your test ticket key):
#      bash automation/fire-test.sh QAP-2 T3

set -euo pipefail

ISSUE="${1:-QAP-2}"
TRIGGER="${2:-T3}"

if [[ -z "${QA_FIRE_URL:-}" || -z "${QA_FIRE_TOKEN:-}" ]]; then
  echo "Set QA_FIRE_URL and QA_FIRE_TOKEN first (see the top of this file)." >&2
  exit 1
fi

curl -sS -X POST "$QA_FIRE_URL" \
  -H "Authorization: Bearer $QA_FIRE_TOKEN" \
  -H "anthropic-beta: experimental-cc-routine-2026-04-01" \
  -H "anthropic-version: 2023-06-01" \
  -H "Content-Type: application/json" \
  -d "{\"text\": \"trigger=$TRIGGER; issue=$ISSUE; url=manual-test-from-terminal\"}"
echo
echo "Open claude_code_session_url above to watch the run."
