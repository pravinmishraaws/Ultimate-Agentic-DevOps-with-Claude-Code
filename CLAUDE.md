# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Static HTML/CSS portfolio website deployed to AWS using S3 and CloudFront, provisioned with Terraform, and automated via GitHub Actions.

## Architecture

- Pure HTML5 and CSS3
- No JavaScript
- No build step
- No framework

## Commands
clad
- terraform init
- terraform plan
- terraform apply

## Conventions

- All infrastructure changes go through Terraform — never modify AWS resources manually
- No JavaScript in this project
- CSS uses mobile-first approach with breakpoints at 900px, 768px, and 600px

## Safety

Never put secrets in this file. No API keys, passwords, or AWS credentials.

## Structure

- `index.html` — single-page site; content is organized into `<section>` elements anchored by id: `home`, `about`, `services`, `courses`, `book`, `community`, `contact`. Nav links target these anchors.
- `style.css` — all styling for every page (there is no per-page stylesheet).
- `privacy.html`, `terms.html` — standalone legal pages sharing `style.css`.
- `images/` — logo, profile, signature, and section imagery referenced by relative path.

## Running / previewing

There is nothing to build or compile. To view locally, open `index.html` in a browser, or serve the directory:

```bash
python -m http.server 8000   # then visit http://localhost:8000
```

There are **no tests, no linter, and no package manifest** — do not add npm/build tooling unless a task explicitly calls for it.

## Deployment (the project's actual purpose)

The intended target is **Ubuntu + Nginx**, serving the repository contents as the web root (e.g. copy all files into `/var/www/html/`). Because it is fully static, GitHub Pages, Netlify, Vercel, or Cloudflare Pages also work with zero configuration.

## Mandatory DMI ownership rule (from README)

Before deploying, the footer in `index.html` must be edited to add a "Deployed by" proof line. The existing line is at `index.html` around line 604:

```html
<p>Crafted with <span>cloud</span> excellence by Pravin Mishra</p>
```

Add a line such as `<p><strong>Deployed by:</strong> DMI Cohort N | Name | Group N | Week 1 | DD-MM-YYYY</p>`. This proof must be visible in the browser screenshot submission.

## Known quirk: missing JavaScript

The markup references client-side behavior that **is not implemented anywhere in the repo**:
- `onclick="goToSection('...')"` handlers on the logo and mobile-menu buttons call an undefined function (no-op).
- `<span id="year"></span>` in the footer is meant to be filled by script and renders empty.

Nav still works via plain anchor `href="#section"` links. If asked to "fix the navigation," "make the mobile menu work," or "show the current year," the fix is to add the missing JavaScript (define `goToSection` and populate `#year`), not to rework the existing HTML.
