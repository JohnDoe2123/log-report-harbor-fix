# log-report Harbor Task Fix

This repository contains the repaired `log-report` TB3 / Harbor task.

The task asks an agent to parse `/app/access.log` and write `/app/report.json`
with:

- `total_requests`: `6`
- `unique_ips`: `3`
- `top_path`: `/index.html`

Validation performed locally:

- `harbor run -p . -a oracle`: reward `1`, CTRF `4 passed, 0 failed`
- `harbor run -p . --agent nop`: reward `0`, CTRF `0 passed, 4 failed`
- Bugged oracle with `total_requests: 5`: reward `0`, CTRF `3 passed, 1 failed`
- Restored oracle after the bug test: reward `1`, CTRF `4 passed, 0 failed`

