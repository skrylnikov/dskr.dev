```toml
key = "lesson-4"
kind = "lesson"
number = 4
state = "active"
version = "v-5d76e10e3164145b"
seq = 4
base = "v-d23867358f36f0a2"
author = "foreman"
human = false
adr = false
title = "role: analyst"
short = "Follow public links and client-side redirects before using fallbacks; prefer specific descriptions and real screenshots. If CM pushes without a local master branch, ask the user to verify origin and configure `git push origin HEAD:refs/heads/master` in CM; skip repository changes and empty plans."
cue_role = "analyst"
at = 2026-12-25T04:22:32Z
```

Cue: role: analyst
Lesson: Follow public links and client-side redirects before using fallbacks; prefer specific descriptions and real screenshots. If CM pushes without a local master branch, ask the user to verify origin and configure `git push origin HEAD:refs/heads/master` in CM; skip repository changes and empty plans.
Evidence: Ticket pushmaster#01, run 8, confirmed the existing Orbital entry. Request r6 rejected its generic description and artwork from decision d-0001. Inspecting the destination revealed the interactive Selfhosting Wrapped 2026 story.; r9#01 confirmed that CM must use git push origin HEAD:refs/heads/master and verify origin. Both repository workflows already target master. Replan rejected an empty plan with plan.empty.

