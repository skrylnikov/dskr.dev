```toml
key = "lesson-4"
kind = "lesson"
number = 4
state = "active"
version = "v-d23867358f36f0a2"
seq = 3
base = "v-157edff0d7fbf25b"
author = "foreman"
human = false
adr = false
title = "role: analyst"
short = "Follow public links and client-side redirects before using fallbacks. Prefer specific descriptions and real screenshots. If CM pushes without a local master branch, tell the user to verify origin and configure git push origin HEAD:refs/heads/master in CM. Skip repository changes and empty plans."
cue_role = "analyst"
at = 2026-12-24T08:22:28Z
```

Cue: role: analyst
Lesson: Follow public links and client-side redirects before using fallbacks. Prefer specific descriptions and real screenshots. If CM pushes without a local master branch, tell the user to verify origin and configure git push origin HEAD:refs/heads/master in CM. Skip repository changes and empty plans.
Evidence: Ticket pushmaster#01, run 8, confirmed the existing Orbital entry. Request r6 rejected its generic description and artwork from decision d-0001. Inspecting the destination revealed the interactive Selfhosting Wrapped 2026 story.; r9#01 confirmed that CM must use git push origin HEAD:refs/heads/master and verify origin. Both repository workflows already target master. Replan rejected an empty plan with plan.empty.

