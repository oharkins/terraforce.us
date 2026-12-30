# AGENTS.md

Instructions for agents working on the terraforce.us site.

## What the site is

terraforce.us is the Terraforce Excavation site, a static site built with Hugo. The public name is Terraforce Excavation. The owner is Ogden Harkins. Published contact details are the owner-provided phone and street address in `hugo.toml`. People can call any time, and Terraforce offers emergency call-out. Inner pages use normal directory URLs such as `/contact/` and `/services/`. CloudFront must rewrite those requests to `index.html` because the origin is the private S3 REST endpoint. Do not invent an email address or other facts that were not provided.

## How the Hugo site is laid out

| Path | What it is |
| --- | --- |
| `hugo.toml` | Site config: title, base URL, params, Hugo deploy target |
| `content/` | Page copy for home, services, about, service area, blog, and contact |
| `layouts/` | HTML templates (`index.html`, `404.html`, `_default/baseof.html`, `partials/`, `robots.txt`) |
| `assets/css/main.css` | Site stylesheet |
| `static/favicon.svg` | Favicon |
| `.github/workflows/hugo-build-deploy-s3.yml` | Build, verify, and deploy workflow |
| `infra/setup.sh` and `infra/site.yaml` | One-time AWS setup |

Edit page text under `content/`. Edit the title, description, menus, and deploy placeholders in `hugo.toml`. Edit structure in `layouts/`. Edit appearance in `assets/css/main.css`.

## Local development

Requires Hugo **0.166.0+** with deploy support.

```bash
hugo server
hugo --gc --minify
```

The production build writes `public/`. That directory is gitignored.

## How deploy works

Deploy happens by pushing to `main`.

1. A push to `main` (or a manual `workflow_dispatch`) runs `.github/workflows/hugo-build-deploy-s3.yml`.
2. The action installs Hugo 0.166.0, runs `hugo --gc --minify`, and checks that `public/index.html`, `public/404.html`, and `public/favicon.svg` exist.
3. On push to `main` or `workflow_dispatch`, the action assumes the IAM role `terraforce.us_Deployment_Role` and runs `hugo deploy`, which publishes `public/` to the S3 bucket `terraforce.us` and invalidates CloudFront.
4. Pull requests targeting `main` build and verify only. They do not configure AWS credentials and they do not deploy.

The deploy role trust policy allows only `repo:oharkins/terraforce.us:ref:refs/heads/main`.

## One-time infra setup

Do not create or change AWS resources unless a human asked for that. `./infra/setup.sh` is the one-time setup script. It uses region `us-east-1`.

The Route 53 hosted zone already exists:

- Hosted zone ID: `Z04890321BUH6CIRW2GPV`

`infra/site.yaml` and `infra/setup.sh` attach certificate validation and alias records to that existing zone. They do not create a new hosted zone.

After `./infra/setup.sh` succeeds, fill these placeholders:

- `hugo.toml`: set `cloudFrontDistributionID` from `REPLACE_ME` to the printed distribution ID
- `.github/workflows/hugo-build-deploy-s3.yml`: replace `ACCOUNT_ID` in `role-to-assume` with the AWS account ID

Until those are filled, a push to `main` can build the site but cannot deploy it.

The GitHub OIDC provider `token.actions.githubusercontent.com` must already exist in the AWS account.

## history and gotcha

- `history/` holds dated notes of what changed and why. Add a short dated entry when you change the site, deploy path, or infra.
- `gotcha/` holds pitfalls that bit someone while working on or deploying the site. Add a short note when you hit one so the next person does not repeat it.

Keep both folders short. Do not turn them into long guides.
