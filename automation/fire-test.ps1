# Fires the Claude task "QA Trigger Receiver" from your terminal (Windows PowerShell).
# Use it to test the receiver BEFORE building the Jira rules.
#
# 1. Set the URL and token for this terminal session only (never save them in a file in this repo):
#      $env:QA_FIRE_URL   = "https://api.anthropic.com/v1/claude_code/routines/trig_.../fire"
#      $env:QA_FIRE_TOKEN = "sk-ant-oat01-..."
# 2. Run (replace QAP-2 with your test ticket key):
#      powershell -ExecutionPolicy Bypass -File .\automation\fire-test.ps1 -IssueKey QAP-2 -Trigger T3

param(
  [string]$IssueKey = "QAP-2",
  [string]$Trigger  = "T3"
)

if (-not $env:QA_FIRE_URL -or -not $env:QA_FIRE_TOKEN) {
  Write-Error "Set QA_FIRE_URL and QA_FIRE_TOKEN first (see the top of this file)."
  exit 1
}

$headers = @{
  "Authorization"     = "Bearer $env:QA_FIRE_TOKEN"
  "anthropic-beta"    = "experimental-cc-routine-2026-04-01"
  "anthropic-version" = "2023-06-01"
}

$body = @{ text = "trigger=$Trigger; issue=$IssueKey; url=manual-test-from-terminal" } | ConvertTo-Json

$response = Invoke-RestMethod -Method Post -Uri $env:QA_FIRE_URL -Headers $headers -ContentType "application/json" -Body $body
$response | Format-List
Write-Host "Open claude_code_session_url above to watch the run."
