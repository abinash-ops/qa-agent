# Trigger Register (Layer A)

Owner: Abinash · Status: **Draft, for lead review** · Last updated: 2026-12-08

Every way the QA workflow can start is listed here. During Layer A each trigger only proves it fires: it posts a Jira comment and does no testing. Real work is attached in Layers B to D.

## 1. Settings: fill these first

| Item | Value | Notes |
|---|---|---|
| Pilot Jira project key | TBD (sample CRM used for practice; real project from lead later) | A sandbox project is best, so test comments don't reach clients |
| Log ticket (collects nightly and fallback comments) | TBD (needed from A5) | Create a Task named "QA Agent: Trigger Log" |
| Test ticket (moved around during tests) | TBD (needed from A5) | Create a Story named "QA Agent: trigger test story" |
| Status meaning "PRD is ready" | TBD (needed from A5) | Use the existing status name if your workflow has one |
| Status meaning "dev done, deployed to QA" | TBD (needed from A5) | Often "Ready for QA", "In QA" or "QA" |
| Module codes for pilot project | AUTH = Authentication, DASH = Dashboard, SET = Settings (sample CRM) | Used from Layer B |
| GitHub repo | abinash-m/qa-agent | Private |
| Claude task for T2, T3, T5 | TBD (needed from A5) | API trigger. Fire URL + token live only in the Jira rule and your password manager |
| Claude task for T4 | TBD (needed from A5) | Schedule trigger |
| Slack channel (optional) | TBD (needed from A5) | Only if Jira's Slack action is used |

## 2. Triggers

| ID | Trigger | Fires when | Set up in | Sends | Layer A action (test only) | Later action | Who fires it | Status |
|---|---|---|---|---|---|---|---|---|
| T1 | Manual command | Someone types `/verification-checklist <modules>` in Claude Code inside this repo | `.claude/skills/verification-checklist/SKILL.md` | Module names | Reply in Claude Code + a line in `docs/trigger-test-log.md` | Build the real Verification Checklist | QA / dev | Pass (08 Dec 2026) |
| T2 | PRD ready | A Jira ticket moves to **PRD Ready** | Jira Automation rule `QA Agent - T2 PRD Ready` → Claude task `QA Trigger Receiver` | Trigger ID, issue key, issue URL | Comment on that ticket | Draft the checklist for the PRD linked in the ticket | Lead / BA | Later (after Layer D) |
| T3 | Ready for QA | A story moves to **Ready for QA** | Jira Automation rule `QA Agent - T3 Ready for QA` → Claude task `QA Trigger Receiver` | Trigger ID, issue key, issue URL | Comment on that ticket | Run that story's test cases | Developer | Later (after Layer D) |
| T4 | Nightly | Every day at 11:05 PM IST | Claude task `QA Nightly` (schedule trigger) | Nothing | Comment on the log ticket | Nightly regression run + summary | Automatic | Later (after Layer D) |
| T5 | Deployed to QA | The dev pipeline finishes a QA deploy | One extra step in the dev pipeline → Claude task `QA Trigger Receiver` | Trigger ID, build number, environment URL | Comment on the log ticket | Smoke run on the new build | Dev pipeline | **Later** (needs dev lead) |

Why 11:05 PM and not 11:00: scheduled runs set exactly on the hour can start several minutes late.

## 3. Rules for every trigger
- One receiver task (`QA Trigger Receiver`) serves T2, T3 and T5. One schedule task (`QA Nightly`) serves T4.
- The Fire token is a password. It lives only in the Jira rule header and your password manager. Never in this repo, Slack, email or a chat.
- Layer A test mode: a trigger action only adds a Jira comment. No testing, no ticket edits, no code changes.
- Pause `QA Nightly` after it passes its test, so it doesn't use your Claude usage every night until Layer D.
- When a trigger fails: check (1) the Jira rule's **Audit log**, (2) the task's **History** at claude.ai/code/routines, (3) the run transcript.

## 4. T5 handoff for the dev lead (Later)
When the dev team is ready, add this as the last step of the QA deploy job. The token must come from the pipeline's secret store.

```bash
curl -X POST "$QA_FIRE_URL" \
  -H "Authorization: Bearer $QA_FIRE_TOKEN" \
  -H "anthropic-beta: experimental-cc-routine-2026-04-01" \
  -H "anthropic-version: 2023-06-01" \
  -H "Content-Type: application/json" \
  -d "{\"text\": \"trigger=T5; build=$BUILD_NUMBER; env=$QA_ENV_URL\"}"
```

## 5. Approval

| Reviewed by | Date | Decision | Notes |
|---|---|---|---|
| | | | |
