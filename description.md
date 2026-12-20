Исправить приоритет правила слияния для npm

In .gitattributes:24, *.json overrides the package-lock.json rule on line 1. Move the lockfile rules below the generic code rules. Run git check-attr merge -- package-lock.json pnpm-lock.yaml package.json. Expect spruce-lock for both lockfiles and spruce-code for package.json.

A Finding of the review after main of r1#01.

Severity: low
Place: .gitattributes:24

The later *.json rule overrides the explicit package-lock.json rule. Confirmed with git check-attr that package-lock.json resolves to spruce-code instead of spruce-lock. Move the lockfile rules below the generic code rules. The repository currently uses pnpm, whose lockfile resolves correctly.