Add Orbital to the shared project list and localized cards

Append exactly one Orbital entry after dskr.photos in src/data/projects.ts with slug orbital, live URL https://orbital.dskr.dev and short neutral Russian and English descriptions. Reuse ProjectCard styling and its decorative preview with Orbital’s name and domain. Use a generic project label and omit unavailable source and stack details. Extend the existing data and rendered-page tests to verify one article#orbital on /projects/ and /en/projects/, localized copy, correct preview branding, the exact external URL and existing external-link attributes, and no empty stack or invalid source link. Verify one localized #orbital preview link on each homepage. Preserve the data, order and rendered content of dskr.dev, Phoronis and dskr.photos.

## Files

- `src/data/projects.ts`
- `src/components/ProjectCard.astro`
- `src/data/projects.test.ts`
- `src/pages/_projects.test.ts`