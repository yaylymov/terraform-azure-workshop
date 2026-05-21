# Schwarz IT — Terraform on Azure Workshop

Hands-on labs for a three-day Terraform-on-Azure workshop.
**Level 200–300.** Each day builds on the previous day's deployment.

## Repository layout

```
day1/  Foundations — RG, storage, observability, VNet, KV
day2/  Modular — remote state, modules, AVM, PaaS, MI
day3/  Application — Function App, PE, Front Door, GitHub Actions OIDC
```

Each day has `tasks/` (scaffolds with TODOs) and `solutions/` (working code).

## Continuity contract

Day 1 produces a **platform foundation** state file consumed by every Day 2
and Day 3 lab. Read `day1/solutions/lab-5-platform-foundation/README.md` for
the canonical foundation; Day 2/3 labs reference it via `terraform_remote_state`.

```text
   day1.platform.tfstate ──► day2 labs (read RG, VNet, LAW, KV)
                                │
                                └► day2.platform-services.tfstate ──► day3 labs
```

## Prerequisites

- Terraform ≥ 1.6 (`terraform -v`)
- Azure CLI ≥ 2.50 logged in (`az login`)
- Owner or Contributor + User Access Administrator on a subscription
- VS Code with the HashiCorp Terraform extension (recommended)
- For Day 3 Lab 6: a GitHub repo and tenant admin (or pre-created app reg)

## Workflow per lab

```bash
cd day1/tasks/lab-1-resource-group
# read README.md, fill in the TODO blocks
terraform init
terraform validate
terraform plan -var "subscription_id=$(az account show --query id -o tsv)"
terraform apply -var "subscription_id=$(az account show --query id -o tsv)"
```

If you get stuck, peek at the matching `solutions/` folder — but try
yourself first; the labs are designed for learning.

## Cleanup

```bash
cd <lab folder>
terraform destroy -var "subscription_id=<id>"
```

Or wipe everything at once:

```bash
az group delete --name rg-schwarz-tf-dev-weu --no-wait --yes
```
