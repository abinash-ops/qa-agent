# qa-agent

The QA team's workflow, written as files that Claude Code reads and runs.
Built layer by layer (A to H). Current layer: **A. Trigger**.

| Layer | What it covers | Status |
|---|---|---|
| A. Trigger | How work begins (manual command, Jira status, nightly schedule, deploy) | In setup |
| B. Context | PRD, Figma, rules, skills, templates, past bugs | Not started |
| C. AI / Decision | Checklist, test cases, scripts, bug drafts, summaries | Not started |
| D. Tool orchestration | Claude Code + Playwright + Jira + Slack working together | Not started |
| E. Validation | Schema, coverage, source and flaky checks | Not started |
| F. Human in the loop | Approvals before anything reaches devs or the client | Not started |
| G. Output | Checklist, test cases, scripts, Jira bugs, reports | Not started |
| H. Feedback | Learn from escaped bugs and reviewer corrections | Not started |

## Folders

```
qa-agent/
├── CLAUDE.md                     QA rules Claude Code reads at the start of every session
├── .claude/skills/               Skills you run as /commands in Claude Code
├── docs/triggers.md              Trigger Register (Layer A main doc)
├── docs/trigger-test-log.md      Result of every trigger test
├── automation/                   Jira rules, Claude task prompts, test scripts
├── prd/                          Local PRD copies only (ignored by git)
├── templates/                    Empty templates (Layer B)
├── test-cases/                   Markdown test cases per module (Layer B onward)
└── evals/                        Sample PRD + expected output to test the agent (Layer H)
```

## Safety
- No passwords or tokens in this repo. Use environment variables or the tool's secret store.
- Client PRDs stay in Google Drive. `prd/` is ignored by git.
- Developer repositories are read-only. Never push to them.
