# Access Log Summary

Parse the access log at `/app/access.log` and write a JSON report to
`/app/report.json`.

The report must be a JSON object with these fields:

- `total_requests`: the number of non-empty log entries in `/app/access.log`
- `unique_ips`: the number of distinct client IP addresses, using the first
  whitespace-delimited token on each non-empty log line
- `top_path`: the request path that appears most often inside the quoted HTTP
  request, such as `/index.html`

Success criteria:

1. `/app/report.json` exists and contains a JSON object with exactly the keys
   `total_requests`, `unique_ips`, and `top_path`.
2. `total_requests` is `6`.
3. `unique_ips` is `3`.
4. `top_path` is `/index.html`.
