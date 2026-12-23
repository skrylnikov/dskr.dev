```toml
key = "lesson-4"
kind = "lesson"
number = 4
state = "active"
version = "v-157edff0d7fbf25b"
seq = 2
base = "v-acbfbcc2a4909703"
author = "foreman"
human = false
adr = false
title = "role: analyst"
short = "Follow public links and client-side redirects before using fallback copy or artwork, and use concrete descriptions and real screenshots when available. If CM controls the push and the deploy checkout lacks local master, report the required CM setting and leave the fix to the person without inventing repository changes or submitting an empty plan."
cue_role = "analyst"
at = 2026-12-23T12:22:11Z
```

Cue: role: analyst
Lesson: Follow public links and client-side redirects before using fallback copy or artwork, and use concrete descriptions and real screenshots when available. If CM controls the push and the deploy checkout lacks local master, report the required CM setting and leave the fix to the person without inventing repository changes or submitting an empty plan.
Evidence: Ticket pushmaster#01, run 8, confirmed the existing Orbital entry. Request r6 rejected its generic description and artwork from decision d-0001. Inspecting the destination revealed the interactive Selfhosting Wrapped 2026 story.; r9#01 confirmed that CM must use git push origin HEAD:refs/heads/master and verify origin. Both repository workflows already target master. Replan rejected an empty plan with plan.empty.

