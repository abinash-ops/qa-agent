---
name: verification-checklist
description: Layer A stub. Confirms the /verification-checklist trigger reaches Claude Code. Replaced by the real Verification Checklist skill in Layer B.
disable-model-invocation: true
---

# Verification Checklist (Layer A stub: trigger test only)

Do not build a checklist yet. This skill only proves that trigger T1 works.

When this skill runs:

1. Take the module names typed after the command (for example `Dashboard, Leave`). If none were typed, use "none given".
2. List the file names in the `prd/` folder. Do not open or summarise the files.
3. Reply with exactly this block, filled in:

   ```
   T1 trigger received
   - Modules: <modules>
   - PRD files in prd/: <file names, or "none found">
   - Time: <current date and time>
   - Next: real checklist generation arrives in Layer B.
   ```

4. Add one row at the end of the table in `docs/trigger-test-log.md`:

   `| <date and time IST> | T1 | /verification-checklist <modules> in Claude Code | Pass | Reply in terminal | Stub skill |`

Do not change any other file. Do not commit or push.
