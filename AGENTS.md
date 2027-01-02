# AGENTS.md

## Purpose

This file guides AI coding agents working in the `www.kimai.org` repository.

The repository contains the source for the public Kimai website. 
It is a Jekyll site with custom plugins, a webpack-based frontend asset pipeline, and a multilingual content setup.

Agents are allowed to work across the full repository: content, templates, includes, layouts, frontend assets, custom Jekyll plugins, repo structure, and workflow improvements.

## Repository Overview

- Main site generator: Jekyll
- Frontend asset pipeline: webpack
- Primary site language: English
- Secondary site language: German
- More languages existing for the main pages, see `languages` in `_config.yml` 
- Content location: `collections/_*/`
- Custom Jekyll plugins: `_plugins/`
- Shared templates and partials: `_layouts/`, `_includes/`
- Data and translations: `_data/`
- Frontend source and assets: `src/`, `assets/`, `images/`

Important: Jekyll is configured with `collections_dir: "collections"`, so content lives under `collections/`, not in top-level `_pages`, `_posts`, and similar legacy paths.

## Working Rules

- Agents may make broad changes when useful, including restructuring the website and improving multilingual workflows
- Prefer solving problems properly over preserving incidental structure
- Keep changes focused and coherent so the repository owner can review and revert easily if needed
- Preserve backward compatibility when touching layouts, includes, or plugins unless the task clearly requires a behavior change
- Prefer content or template changes over plugin changes when both are reasonable, but modify `_plugins/` when that is the correct fix
- When renaming or moving files and directories, also use `git mv` to keep the change history

## Collections

Most collections map to a specific content type and often use locale subdirectories such as `en/` and `de/`. The main exceptions are versioned docs, which use release-number directories, and technical collections such as `_error`, `_security`, and `_changelogs`.

- `collections/_alternatives` - competitor comparison landing pages such as "Kimai vs. Clockify"; currently English-focused
- `collections/_blog_tags` - rendered tag/category archive pages for the blog, for example `cloud`, `general`, and `on-premise`
- `collections/_changelogs` - Kimai Cloud update, maintenance, and rollout announcements; date-based entries that are also shown inside customer environments
- `collections/_docu_versioned` - archived documentation for older Kimai releases, organized by version directory such as `1.30.0/` or `2.13.0/`
- `collections/_documentation` - the current documentation set, including user manual, cloud docs, developer docs, Docker docs, and on-premise installation/operation guides
- `collections/_error` - static error pages such as `400`, `404`, `500`, and `503`, including locale-specific variants used by webserver configuration
- `collections/_industries` - industry-specific SEO landing pages such as agency, freelancer, lawyer, and university use cases
- `collections/_keywords` - keyword-targeted SEO landing pages for important search phrases such as `open-source-time-tracker`
- `collections/_landingpage` - campaign and audience-specific landing pages such as discount-code, and community offers
- `collections/_pages` - the main site pages for each locale, including homepage, pricing, support, legal pages, and section index pages
- `collections/_posts` - blog posts published under localized blog routes; currently organized primarily in English and German
- `collections/_security/` - security advisory pages published under `/security/`; these are listed on the "Security advisories" documentation page (`collections/_documentation/developer/security.md`)
- `collections/_store` - marketplace entries for plugins, bundles, integrations, apps, and other Kimai ecosystem add-ons; heavily translated across locales
- `collections/_stories` - customer stories and case studies with company background, quotes, results, and product usage details

## Generated And Dependency Directories

Never edit or commit generated or dependency-managed directories:

- `_site/`
- `node_modules/`
- `.jekyll-cache/`
- `vendor/`
- `package-lock.json`
- `Gemfile.lock`
- `composer.lock`

## Local Workflow

There is no mandatory verification step for content-only edits. Full builds are intentionally optional because the site build is slow enough to hurt iteration speed.

Preferred commands:

- Local Jekyll development server: `scripts/start-dev.sh`
- Direct Jekyll serve: `bundle exec jekyll serve -H 127.0.0.1 --incremental --config _config.yml,_config.dev.yml`
- Frontend development build: `npm run dev`
- Frontend production build: `npm run build`

Use verification proportionally:

- Content-only edits: no build required by default
- Layout, include, plugin, config, or asset-pipeline changes: run the most relevant local command if it is cheap enough and useful
- If verification is skipped, state that clearly in the final handoff

## Scripts

Committed scripts in `scripts/` should be considered part of the supported workflow:

- `scripts/start-dev.sh`: starts the local Jekyll dev server with `_config.dev.yml` and incremental mode
- `scripts/translate-pages.php`: scaffolds and updates multilingual page/store content from English sources
- `scripts/translate-post.php`: translates English blog posts into another locale using an external translation provider
- `scripts/update-bundles.php`: fetches and updates bundle release/changelog data
- `scripts/update-plans.php`: fetches and updates Kimai Cloud plan data
- `scripts/update-roadmap.php`: fetches feature requests from Fider (roadmap.kimai.org) for every store item with a `roadmap_category` and writes `_data/roadmap/<category>.yml`; needs the env variable `FIDER_API_TOKEN`; rendered via `_includes/roadmap-items.html`; do not edit the YAML manually
- `scripts/update-version-number.sh`: updates `kimai_v2_version` in `_config.yml`
- `scripts/generate-world-map.sh`: generates the world map SVGs `images/world-map-*.svg` from Natural Earth data
- `scripts/update-customer-map.php`: writes `_data/customer-map.yml` from the raw customer numbers in `src/data/countries-*.csv` (git-ignored, never commit or publish them); do not edit the YAML manually

- Before replacing script-based behavior with manual edits, check whether an existing script already owns that workflow.

### Publish security advisories

One skill writes the advisory for the website and for GitHub. Every advisory consists of an introduction, a bullet list with details and the `## Solution`. Description and Solution are identical in both places, only the link to the website is added on GitHub.

1. Verify the report and develop the fix, both not public
2. Run `./scripts/security-advisory.sh GHSA-xxxx-yyyy-zzzz`: this creates a new `.md` file in `collections/_security/`, e.g. `collections/_security/2026-05-05-ghsa-xxxx-yyyy-zzzz.md`. It reads the report from the description on GitHub, so it has to run before that text is replaced
3. Run the skill `/kimai-security-advisory` with the GHSA ID or the filename as input, e.g. `/kimai-security-advisory GHSA-xxxx-yyyy-zzzz`: it writes the website page and prints text and form values for GitHub, nothing is changed on GitHub
4. Replace the report in the GitHub draft with the printed text
5. Request the CVE ID from GitHub, or reserve it as own CNA, and add it to the file and the GitHub advisory
6. Publish the release
7. At least two weeks later, publish the website page and the GitHub advisory at the same time
8. As own CNA: publish the CVE Record within 24 hours, with the page on kimai.org as reference

Never commit a file in `collections/_security/` before its advisory is finished: until then it contains the raw report with its proof of concept.

### Publish success stories

- Run the skill `/kimai-publish-story` with the finished story text (German or English) and the header, person and logo images: it creates the English and German posts in `collections/_posts/`, copies the images to `images/stories/`, previews both pages locally, and after approval opens a pull request on GitHub

### Add partner profiles

- Run the skill `/kimai-add-partner` with the details the partner sent (email, form or text, optionally a logo): it merges them with the partner's existing `_data/developer.yml` entry, writes `collections/_partner/<slug>.md` in German and English, previews the profile and `/partner/find` locally, and after approval opens a pull request on GitHub

### Publish blog posts

- Run the skill `/kimai-publish-blog-post` with the post text (German, English or both), the teaser picture and any inline pictures, or with a link to a BookStack wiki page plus an API token to take the text and pictures from the wiki: it creates the English and German posts in `collections/_posts/`, puts the pictures in `images/blog/` (German versions in `images/blog/de/`), previews both pages locally, and after approval opens a pull request on GitHub

## Multilingual Rules

- English is the main website language and should be treated as the default source language unless the existing workflow for a section says otherwise
- German content may also be authored directly when appropriate
- Do not create or rewrite translations unless the task asks for it or the workflow clearly requires it
- It is acceptable to edit only the requested language
- When changing English source content that likely affects translated pages, note the translation follow-up in the final handoff if translations were not updated
- Respect the locale layout already used in `collections/`

Routing and domain rules matter:

- All locales use `https://www.kimai.org/<locale>/...`
- English is the primary base language
- `he` and `zh_Hant` currently have custom-domain behavior configured in `_config.yml`
- Those custom domains are part of an SEO test, so agents should avoid casual routing, canonical, permalink, or domain-logic changes without understanding the impact

## Writing Style

- American English, second person (you)
- Gender-neutral (they/them)
- Use contractions (it's, don't, you're)
- Avoid: "just", "obviously", "easy", "simply"
- Realistic examples (no foo/bar placeholders)
- Write for non-native English speakers: use simple vocabulary, avoid idioms, and complex sentence structures
- Use "we" (not "I") when referring to the Kimai team or business in documentation
- Markdown blockquotes (`>`) may use "I", as they are personal (founder) statements and to visually distinguish them from factual/operational text

## Images And Assets

- Prefer `webp` for new image assets unless there is a clear reason not to
- Place images in the established repo locations and follow existing naming patterns nearby
- Preserve the Bootstrap/theme-based visual system unless the task explicitly calls for design changes

## Frontend

- Apply all styling changes in the top-level `src/*.scss` files
- Use `src/scss/_variables.scss` for variable overrides and `src/bundle.scss` to control the import order of top-level frontend styles
- If a change appears to require editing `src/scss/components/`, stop and find a solution through `src/scss/*.scss` instead
- If there is truly no other way, ask for approval before touching `src/scss/components/`
- Changing Javascript, CSS or SCSS files needs a new frontend rebuild via npm. A new frontend build needs an incremented cache-buster IDs in `_layouts/base.html`

## Safe Change Boundaries

The owner reviews all changes before commit, so agents do not need extra approval layers inside the repository. Still, use normal engineering judgment:

- Do not touch generated output just to satisfy a task that should be solved in source files
- Do not make dependency updates without human confirmation
- Do not rewrite unrelated content while touching a page
- Do not change deployment or server behavior incidentally while working on content or UI unless that is part of the requested fix

## Branching And Commits

Small changes can be done on `main`, for everything else a branch should be used.

- Keep edits reviewable
- Prefer small, focused diffs
- Mention skipped verification when relevant
- Commits may not contain the name of any AI Agent 
- Do not mention Claude, Claude Code, Anthropic, Codex, Gemini, Qwen, ChatGPT, OpenAI, AI or any other product title 
