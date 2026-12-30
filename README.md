# terraforce.us

Terraforce Excavation. Built with [Hugo](https://gohugo.io/).

## Pages

| URL | Source | Purpose |
| --- | --- | --- |
| `/` | `content/_index.md` | Homepage |
| `/services/index.html` | `content/services/_index.md` | Services overview |
| `/services/foundations/index.html` | `content/services/foundations.md` | Foundations |
| `/services/septic/index.html` | `content/services/septic.md` | Septic |
| `/services/material-transport/index.html` | `content/services/material-transport.md` | Material transport |
| `/services/dirt-work/index.html` | `content/services/dirt-work.md` | Dirt and heavy-equipment work |
| `/about/index.html` | `content/about.md` | Owner and company |
| `/service-area/index.html` | `content/service-area.md` | Billings and 200-mile area |
| `/blog/index.html` | `content/blog/_index.md` | Blog list |
| `/blog/welcome/index.html` | `content/blog/welcome.md` | First blog post |
| `/contact/index.html` | `content/contact.md` | Phone, address, and how to request work |

## Local development

Requires Hugo **0.166.0+** (extended / withdeploy).

```bash
hugo server
hugo --gc --minify
```

Site title and description live in `hugo.toml` under `[params]`. Page copy lives under `content/`. Deploy settings are under `[deployment]` (bucket `terraforce.us`).

A push to `main` builds Hugo and deploys to S3 and CloudFront. Pull requests only build and verify.

## Infrastructure

Run `./infra/setup.sh` once on a computer with AWS credentials. Setup attaches the site to the existing Route 53 hosted zone `Z04890321BUH6CIRW2GPV` and does not create a new zone. After it finishes, put the printed distribution ID in `hugo.toml` and the account ID in the deploy workflow. `ACCOUNT_ID` and `REPLACE_ME` are placeholders until that is done.

See `AGENTS.md` for layout, deploy, and the history and gotcha folders.
