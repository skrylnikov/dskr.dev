Give Orbital localized descriptions and real screenshots

Replace Orbital’s placeholder descriptions in src/data/projects.ts so the homepage and Projects page share the following copy.
RU — Интерактивные итоги 2026 года в моей домашней лаборатории. Как я перешёл от Docker Compose к кластеру k3s, что хранится на домашних серверах и сколько устройств подключено к умному дому.
EN — An interactive look back at my home lab in 2026. How I moved from Docker Compose to a k3s cluster, what’s on my servers and how many devices make up my smart home.
Show SELFHOSTING WRAPPED 2026 above the Orbital title.
Visit https://orbital.dskr.dev/ and capture the actual Russian and English interfaces. Start with the home infrastructure map on slide two after its animation settles. Choose the strongest composition and save optimized local WebP screenshots for each language. Extend the existing project image handling to select the matching screenshot while preserving other projects’ images. Replace Orbital’s placeholder art and fill the visual panel without distortion, important clipping or an empty lower half.
Preserve Orbital’s title, position, #orbital anchor, localized homepage links and https://orbital.dskr.dev live link with its existing attributes. Keep source and stack hidden. Leave other projects, the homepage layout and Orbital itself unchanged.
Update the existing project data and built-page tests to assert the exact descriptions in both languages on both surfaces, label, order, links, hidden source and stack, absence of placeholder art and matching distinct, decodable local screenshot files. Preserve existing checks for other projects. Tests must run offline.
- «you check» [open: url http://localhost:4321/projects/#orbital] [check: agent] Inspect /projects/#orbital and /en/projects/#orbital at desktop and mobile widths. Compare both cards with the actual captures. Confirm the graphic is clear, fills its panel without distortion or lost details, and the text and link fit.

## Files

- `src/data/projects.ts`
- `src/components/ProjectCard.astro`
- `src/styles/blog.css`
- `public/assets/orbital-ru.webp`
- `public/assets/orbital-en.webp`
- `src/data/projects.test.ts`
- `src/pages/_projects.test.ts`