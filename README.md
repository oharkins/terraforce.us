# terraforce.us

Ogdens Site. Built with [Hugo](https://gohugo.io/).

## Pages

| URL | Source | Purpose |
| --- | --- | --- |
| `/` | `content/_index.md` | Homepage |

## Local development

Requires Hugo **0.166.0+** (extended / withdeploy).

```bash
hugo server
hugo --gc --minify
```

Site title and description live in `hugo.toml` under `[params]`. Page copy lives in `content/_index.md`. Deploy settings are under `[deployment]` (bucket `terraforce.us`).

A push to `main` builds Hugo and deploys to S3 and CloudFront. Pull requests only build and verify.

## Infrastructure

Run `./infra/setup.sh` once on a computer with AWS credentials. Setup attaches the site to the existing Route 53 hosted zone `Z04890321BUH6CIRW2GPV` and does not create a new zone. After it finishes, put the printed distribution ID in `hugo.toml` and the account ID in the deploy workflow. `ACCOUNT_ID` and `REPLACE_ME` are placeholders until that is done.

See `AGENTS.md` for layout, deploy, and the history and gotcha folders.
