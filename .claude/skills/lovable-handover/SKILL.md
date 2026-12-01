---
name: lovable-handover
description: Use when a workshop participant's Lovable app (TanStack Start template) must be hosted outside Lovable — GitHub Pages, Cloudflare Workers or a spare laptop — or needs a custom-domain/DNS runbook or a DEPLOY.md to take home.
---

# Lovable handover

Take a participant's Lovable app off Lovable hosting, without touching anything Lovable manages, and leave them a runbook.

## Intake

1. Participant connects Lovable to their own GitHub and adds `Laoujin` as collaborator (site pages `lovable-koppelen`, `lesgever-toegang`).
2. `git clone <repo> ~/temp/<repo>` and start a Claude session in that folder, one per participant.
3. Collect:

| What                | Where                                                                       |
| ------------------- | --------------------------------------------------------------------------- |
| Lovable project id  | `README.md`, the `lovable.dev/projects/<id>` link                           |
| Server functions    | `grep -rl createServerFn src`                                               |
| Lovable CDN assets  | `ls src/assets/*.asset.json`                                                |
| Current domain/host | ask; then `whois`, `dig NS/MX/A` — note who hosts the **mail**              |
| Who does the DNS    | participant, or a technical relative: decides language and depth of runbook |

## Pick a host

| App                                         | Host               | Files           |
| ------------------------------------------- | ------------------ | --------------- |
| No server functions                         | GitHub Pages       | `github-pages/` |
| Server functions (forms, Supabase writes)   | Cloudflare Workers | `cloudflare/`   |
| Participant wants to run it on own hardware | Spare laptop, Node | none, see below |

Pages can't run server functions: the browser calls them on the same origin (`/_serverFn/…`), so a Pages + Worker split buys nothing. Lovable's own `bun run build` already targets Cloudflare (`cloudflare-module` preset + generated `wrangler.json`).

## Ground rules

- Add files under `.github/` (and runbooks, a README section). Never change `vite.config.ts`, `src/`, `supabase/`, `drizzle/`. Lovable ignores `.github/`.
- Push to `main` syncs to Lovable. Never force-push or rewrite pushed history (`AGENTS.md`).
- Lovable's **Publish** button only updates the `lovable.app` copy.
- Lovable ToS allows hosting the app anywhere ([terms](https://lovable.dev/terms), [self-hosting](https://docs.lovable.dev/tips-tricks/self-hosting)). GitHub Pages forbids commercial transactions (webshop, payments); a showcase site is fine.

## A. GitHub Pages

1. Copy `github-pages/vite.config.ts` and `postbuild.sh` to `.github/pages/`, `pages.yml` to `.github/workflows/`.
2. Set `LOVABLE_ASSET_HOST` to `id-preview--<project-id>.lovable.app`.
3. Build locally, serve under `/<repo>/`, check no console errors and all images 200:

   ```sh
   PAGES_BASE_PATH=/<repo> bunx vite build --config .github/pages/vite.config.ts
   .github/pages/postbuild.sh dist/client /<repo> id-preview--<project-id>.lovable.app
   ```

4. Repo **Settings → Pages → Source: GitHub Actions**, push. Site: `https://<owner>.github.io/<repo>/`.
5. Custom domain: `PAGES_BASE_PATH: ""` in the workflow, verify the domain on the account first (TXT `_github-pages-challenge-<owner>`), then repo **Settings → Pages → Custom domain**. No `CNAME` file with an Actions deploy.

## B. Cloudflare Workers

1. Copy `cloudflare/deploy.yml` to `.github/workflows/`, `fetch-lovable-assets.sh` to `.github/cloudflare/`.
2. Set `LOVABLE_ASSET_HOST`, `--name <worker-name>`, and the `secrets:` list to every `process.env[...]` the server code reads.
3. Check locally: `bun run build`, fetch assets, `bunx wrangler dev --config .output/server/wrangler.json`.
4. Cloudflare account on the **participant's** email, Free plan. API token template **Edit Cloudflare Workers**.
5. GitHub secrets: `CLOUDFLARE_API_TOKEN`, `CLOUDFLARE_ACCOUNT_ID`, plus the server secrets (Supabase URL + service role key from Lovable Cloud).
6. Test on `<worker>.<sub>.workers.dev` before touching DNS.
7. Custom domain needs the zone on Cloudflare: nameservers move, registrar stays. Worker → **Domains & Routes → Custom domain**.

## C. Spare laptop

`NITRO_PRESET=node-server bunx vite build`, then `node --env-file=server.env.local .output/server/index.mjs`. Full systemd / Task Scheduler / Cloudflare Tunnel write-up: automatch `DEPLOY.md` below.

## Runbook

- Lives in the repo, linked from a `README.md` section, so it travels with the code.
- Non-technical reader: Dutch, click paths. Technical relative: commands + `dig`/`curl` checks.
- Always: snapshot current DNS first, keep MX/SPF/DKIM/DMARC (on Cloudflare: **DNS only**), DNSSEC DS records off before a nameserver switch, verification table, rollback, troubleshooting.
- Hand-over means you are out: no "send the token to Wouter" steps. Add an **Onderhoud** section (what happens when they change things in Lovable) and **Open risks**.

## Pitfalls

| Symptom                                              | Cause / fix                                                                                                                                         |
| ---------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------- |
| Images 404 off Lovable                               | `*.asset.json` → `/__l5e/assets-v1/…`, served only by Lovable. The scripts copy them from the preview host; deploy fails if Lovable locks that host |
| Fewer assets fetched than `.asset.json` files        | Unused assets aren't in the build. Fine                                                                                                             |
| Favicon 404 on Pages subpath                         | Root-absolute, also in backtick strings in JS; `postbuild.sh` rewrites it                                                                           |
| Pages prerender fails with 500 on a route            | Loader calls a server function needing a secret at build time → use Cloudflare                                                                      |
| Worker name differs per run                          | Generated from checkout path; pin `--name`                                                                                                          |
| Actions warn "Node.js 20 deprecated"                 | `checkout@v7`, `upload-pages-artifact@v5`, `deploy-pages@v5`                                                                                        |
| Auth mails link to `/reset-password` without subpath | Pages subpath; use a custom domain, add the URL to Supabase **Auth → Redirect URLs**                                                                |
| Lovable free plan: no custom domain                  | Reason to host elsewhere at all                                                                                                                     |
| Service role key                                     | Unverified whether Lovable Cloud shows it; else ask Lovable support                                                                                 |
| Database stays in Lovable Cloud                      | Free only as long as the participant's Lovable plan allows                                                                                          |

## Done so far

| Session              | Repo                                   | Host               | Runbook                                                                | Status                                       |
| -------------------- | -------------------------------------- | ------------------ | ---------------------------------------------------------------------- | -------------------------------------------- |
| 2026-12-01 Erpe-Mere | [MCtje/optiek-olemans][optiek]         | GitHub Pages       | `docs/runbook-domain.md`: one.com → Strato, custom `.com` on Pages     | Live on `mctje.github.io`; domain move open  |
| 2026-12-01 Erpe-Mere | [100procentNoor/100-noor][noor]        | Cloudflare Workers | `.github/cloudflare/RUNBOOK.md` (NL, for her brother): NS → Cloudflare | Waiting for secrets; deploy fails until then |
| 2026-12-01 Erpe-Mere | [Quack-Sparrow/automatch-advies][auto] | GitHub Pages       | `DEPLOY.md`: Pages + spare laptop (Windows/Linux)                      | Pushed; forms need the laptop route          |

[optiek]: https://github.com/MCtje/optiek-olemans
[noor]: https://github.com/100procentNoor/100-noor
[auto]: https://github.com/Quack-Sparrow/automatch-advies
