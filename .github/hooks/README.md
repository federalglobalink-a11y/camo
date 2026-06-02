PreToolUse hook
================

What this enforces
- **Event:** PreToolUse
- **Behavior:** Warns or blocks agent attempts to use terminal/shell-like tools. Injects a short confirmation context asking for an explicit `yes` when risky commands are detected.

Files
- pre_tool_use.json: hook definition
- check_pretool.sh: companion validator that scans commands and returns `BLOCK`, `WARN`, or `OK` style exit codes

How to test
1. Run the validator locally:

```bash
./.github/hooks/check_pretool.sh run_in_terminal "rm -rf /tmp/test"
```

2. Expected output: `BLOCK` (script exits with code 1).

Notes and next steps
- This is a draft hook. Please confirm:
  - Which tools must be blocked vs warned? (e.g., `run_in_terminal`, `send_to_terminal`)
  - Any additional keywords or allow-list commands?
  - Do you want automatic abort on block, or to surface a prompt to the user?

After confirming, I can iterate to add stricter rules or integrate with your agent runtime.
