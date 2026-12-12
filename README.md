# actions-journey

A hands-on lab of **21 GitHub Actions workflows** and **2 composite actions**, each one focused on a
single CI/CD feature. I built it to learn GitHub Actions properly, one concept at a time, before
using them in real pipelines.

## What's covered

| Topic | Workflow(s) | What it demonstrates |
|---|---|---|
| Basics and contexts | `hello.yml`, `inspect.yml`, `broken.yml`, `context.yml` | Manual and push triggers, reading the `github` and `runner` contexts |
| Variables | `env-demo.yml`, `region.yml` | Workflow-, job- and step-level `env`, and repository variables (`vars.DEPLOY_REGION`) |
| Conditionals and expressions | `gated-deploy.yml`, `label.yml` | Deploy step gated with `if: github.ref == 'refs/heads/main'`; build labels built with `format()` |
| Matrix builds | `matrix.yml` | The same job on Python 3.10, 3.11 and 3.12 in parallel |
| Dependency caching | `deps.yml` | `actions/cache` keyed on `requirements.txt` to speed up installs |
| Artifacts | `report.yml`, `handoff.yml` | Uploading a file in one job and downloading it in another |
| Reusable workflows | `checks.yml` ← `pipeline.yml`, `notify.yml` ← `release.yml` | `workflow_call` with typed inputs and passed-through secrets |
| Composite actions | `.github/actions/announce`, `.github/actions/build-info` (used by `announce.yml`, `build-info.yml`) | Packaging repeated steps into a local action |
| Secrets | `secret-check.yml` | Passing a repository secret into a step through `env` (masked in logs) |
| Hardening | `secure.yml` | Least-privilege `permissions: contents: read`, actions pinned to a full commit SHA |
| Failure handling | `cleanup.yml` | A cleanup step with `if: always()` that runs even when tests fail |

## Repository layout

```
.github/
  workflows/   21 workflows, one feature each
  actions/
    announce/     composite action
    build-info/   composite action
requirements.txt  used by the caching and matrix examples
```

## Run it yourself

1. Fork the repository.
2. Under **Settings → Secrets and variables → Actions**, add the secrets the secret and notify examples expect.
3. Push a commit, or run the manual workflows from the **Actions** tab, and read each run's log next to its YAML.

## What I took from it

- Reusable workflows and composite actions keep pipelines DRY. I use both in
  [devsecops-cicd-k8s](https://github.com/saivaishno143/devsecops-cicd-k8s).
- Pin third-party actions to a commit SHA and default `permissions` to read-only.
- Cache dependencies and use matrices to keep CI fast while still testing several versions.
