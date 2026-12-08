# Jira Automation rules for Layer A

Where: Jira → your pilot project → **Project settings** → **Automation** → **Create rule**.
You need **project admin** rights. If you don't have them, send this file to your Jira admin.

Before you start you need: the **Fire URL** and **token** of the Claude task `QA Trigger Receiver` (see `claude-tasks.md`).

---

## Rule T3: QA Agent - T3 Ready for QA

**1. Trigger**
- Choose **Work item transitioned** (older Jira screens call it "Issue transitioned").
- From status: leave empty (any).
- To status: **Ready for QA** (or your project's status with that meaning).

**2. Condition (optional, recommended)**
- Add **Work item fields condition** → Field: **Work item type** (Issue Type) → Condition: **is one of** → Story, Task.

**3. Action: Send web request**
| Setting | Value |
|---|---|
| Web request URL | the Fire URL of `QA Trigger Receiver` |
| HTTP method | `POST` |
| Web request body | **Custom data** |
| Custom data | see below |
| Wait for response | Tick it, if shown, so the reply appears in the Audit log |

Custom data (paste as is):
```json
{"text": "trigger=T3; issue={{issue.key}}; url={{issue.url}}"}
```

Headers (add each with **Add header**):
| Name | Value |
|---|---|
| `Authorization` | `Bearer <your token>`. Tick **Hidden** if Jira shows that option. |
| `anthropic-beta` | `experimental-cc-routine-2026-04-01` |
| `anthropic-version` | `2023-06-01` |
| `Content-Type` | `application/json` |

**4. Optional action: Send Slack message**
- Needs a Slack incoming-webhook URL for your channel.
- Message: `{{issue.key}} is Ready for QA: {{issue.summary}}. QA agent notified.`

**5. Name and turn on**
- Rule name: `QA Agent - T3 Ready for QA` → **Turn on rule**.

---

## Rule T2: QA Agent - T2 PRD Ready

Same as Rule T3, with three changes:
- To status: **PRD Ready** (or your project's status with that meaning).
- Condition: Work item type is one of **Epic, Story** (whichever type carries the PRD link).
- Custom data:
```json
{"text": "trigger=T2; issue={{issue.key}}; url={{issue.url}}"}
```
- Rule name: `QA Agent - T2 PRD Ready`.

Team habit for T2: put the Google Drive link of the PRD in the ticket's description before moving it to PRD Ready. The agent reads it from there in Layer B.

---

## If the status doesn't exist in your workflow
Option 1: ask your Jira admin to add it to the workflow.
Option 2 (no workflow change): use a label instead.
- Trigger: **Field value changed** → Field: **Labels**.
- Condition: **Work item fields condition** → Labels **contains any of** `qa-ready` (for T3) or `prd-ready` (for T2).
- Everything else stays the same.

---

## How to test each rule
1. Move your test ticket into the trigger status.
2. Jira → Automation → the rule → **Audit log**: the newest entry should say **Success**.
3. Within 1 to 3 minutes a comment "QA agent: trigger T3 received …" appears on the ticket.
4. claude.ai/code/routines → `QA Trigger Receiver` → **History** shows the run.
5. Add a row to `docs/trigger-test-log.md`.
