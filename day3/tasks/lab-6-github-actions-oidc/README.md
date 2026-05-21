# Lab 6 — GitHub Actions OIDC federation

Stand up a passwordless CI/CD pipeline. No client secret leaves Azure.

## What you build

1. An Entra ID **application registration** + service principal.
2. A **federated credential** that trusts JWTs from your GitHub repo.
3. Azure **RBAC** assigning Contributor at subscription scope to that SP.
4. A GitHub Actions workflow file that uses `azure/login` with OIDC.

## Prerequisites

- A GitHub repo where you can push the workshop code.
- `AZUREAD` provider permissions in your tenant, or run as a tenant admin.

## Subject format reference

| When pipeline runs from … | Subject claim |
|---|---|
| A branch | `repo:OWNER/REPO:ref:refs/heads/BRANCH` |
| A pull request | `repo:OWNER/REPO:pull_request` |
| A GitHub environment | `repo:OWNER/REPO:environment:NAME` |
| A tag | `repo:OWNER/REPO:ref:refs/tags/TAG` |

The lab creates **three** federated credentials: main branch, PR, and an
`environment:production` for the apply gate.

## Verify

After `terraform apply`:

1. Copy the three output values (`client_id`, `tenant_id`, `subscription_id`) into your GitHub repo as **Variables** (Settings → Secrets and variables → Actions → Variables).
2. Push the included `workflows/terraform.yml` to `.github/workflows/` in your repo.
3. Open a PR — the `plan` job runs and posts the plan as a comment.
4. Merge — the `apply` job runs, waiting for environment approval if you configured one.
