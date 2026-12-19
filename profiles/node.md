# Profile: Node

| Area | Standard |
|---|---|
| Runtime | Node.js **LTS**, exact version in `.node-version`; `engines.node` range in `package.json` |
| Package manager | **npm**, exact version in `package.json` `packageManager` |
| Lock | `package-lock.json` committed; CI uses `npm ci` |
| Language | **TypeScript** with `"strict": true` (plus `noUncheckedIndexedAccess`); no plain JavaScript sources |
| Format | Prettier (config committed) |
| Lint | ESLint flat config with typescript-eslint type-checked rules |
| Types | `tsc --noEmit` in CI |
| Tests | Vitest (unit); Playwright for E2E when there is a UI |
| Coverage | Vitest v8 coverage (line + branch), no absolute threshold; must not drop vs `main` |
| Docs | TSDoc on exported API; TypeDoc as CI artifact when there is a public library |
| Version source | `package.json` `version` |
| Scripts | `npm run format:check`, `lint`, `typecheck`, `test`, `build` |
| Dependabot | ecosystem `npm` + `github-actions` |
