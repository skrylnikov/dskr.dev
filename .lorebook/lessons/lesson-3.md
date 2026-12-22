```toml
key = "lesson-3"
kind = "lesson"
number = 3
state = "replaced"
version = "v-9de6b5fe7172a61b"
seq = 1
author = "analyst"
human = false
adr = false
title = "role: analyst"
short = "When a deploy checkout lacks a local master ref and the push command belongs to CM, report the external setting correction and leave the fix parked for the person. Do not invent a repository change or submit an empty plan."
cue_role = "analyst"
at = 2026-12-22T14:53:06Z
```

Cue: role: analyst
Lesson: When a deploy checkout lacks a local master ref and the push command belongs to CM, report the external setting correction and leave the fix parked for the person. Do not invent a repository change or submit an empty plan.
Evidence: r9#01 confirmed that CM must use git push origin HEAD:refs/heads/master and verify origin. Both repository workflows already target master. Replan rejected an empty plan with plan.empty.

