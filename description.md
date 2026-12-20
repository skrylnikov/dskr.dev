Update dskr.dev dependencies and verify builds and tests

Review dependencies and devDependencies in the root package.json and update them to compatible stable releases. Include major upgrades requiring only small compatibility fixes. Regenerate pnpm-lock.yaml and report remaining outdated packages with reasons. Preserve Node 24, pnpm 12.15.0, the release-age policy, existing behavior and test coverage. Verify frozen installation, the Astro build and project and travel tests, Indie build and tests, admin type checking, build and tests, and both local Playwright suites. Install the matching Playwright Chromium browser before browser checks. Run browser suites against their existing local fixtures.

## Files

- `package.json`
- `pnpm-lock.yaml`