```toml
key = "lesson-1"
kind = "lesson"
number = 1
state = "active"
version = "v-f89d6005c84cd61e"
seq = 1
author = "foreman"
human = false
adr = false
title = "failure: ticket.red"
short = "For Docker socket permission failures, compare the running Worker's groups with the account's configured groups. If membership is stale, wait for a fresh runner session before retrying."
cue_failure = "ticket.red"
at = 2026-12-20T05:21:15Z
```

Cue: failure: ticket.red
Lesson: For Docker socket permission failures, compare the running Worker's groups with the account's configured groups. If membership is stale, wait for a fresh runner session before retrying.
Evidence: r5#01, Runs 6 and 7, question #1. The build passed with Docker group membership active.

