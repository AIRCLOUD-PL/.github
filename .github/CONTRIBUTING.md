# Contributing to AIRCLOUD-PL Terraform modules

This org publishes a catalog of standalone Terraform modules (one cloud resource family per repo — see the [module catalog](https://github.com/orgs/AIRCLOUD-PL/repositories)). Every module shares the same shape, the same CI, and the same contribution process described here. A module's own README documents what it actually does; this file only covers the catalog-wide "how to contribute" mechanics, so individual repos don't need to repeat it.

## Before you open a PR

1. **Check the issue tracker first** for the specific module — avoid duplicate work.
2. **Keep PRs scoped to one module.** A fix that happens to apply to several modules (e.g. a shared breaking-change pattern) still goes in as separate PRs per repo, so each one's CI and version tag stay independent.
3. **Breaking changes bump the module's major version**, per its own semver tag — see the module's README for its current version.

## Local setup

```bash
git clone https://github.com/AIRCLOUD-PL/<module-name>.git
cd <module-name>

terraform fmt -check -recursive
terraform init -backend=false
terraform validate

# repeat init+validate inside every examples/* subdirectory — the shared CI
# workflow validates the module root but not examples/, so this is the only
# place that catches an example going stale
```

You don't need live cloud credentials to validate a module or its examples — `terraform validate` only checks syntax and schema, not real API calls.

## What CI actually checks

Every module calls the same reusable workflow (`AIRCLOUD-PL/.github/.github/workflows/terraform-module.yml`):

- `terraform fmt -check`, `init -backend=false`, `validate` on two pinned Terraform versions — **blocking**.
- Trivy (misconfiguration) and Checkov (IaC security) scans — **report-only**, surfaced in the repo's Security tab, reviewed by a human rather than gating the merge.
- `terraform-docs` regenerates the README's reference tables on every push to `main` — never hand-edit the block between `<!-- BEGIN_TF_DOCS -->` and `<!-- END_TF_DOCS -->`, it will just be overwritten.

## Coding conventions

- Prefer additive resources (`*_member`, `*_role_policy_attachment`) over authoritative ones (`*_binding`) wherever both exist — a module should compose safely with access granted elsewhere, not silently revoke it.
- Never hardcode a secret value, including in examples. Generate one with `random_password`/`random_id` when the caller doesn't supply it, and mark the relevant variable/output `sensitive = true`.
- Every example must independently pass `terraform validate` — it's the only test this catalog runs.
- Match the existing file layout (`main.tf`, `variables.tf`, `outputs.tf`, `versions.tf`, `examples/*/main.tf`) rather than introducing a new structure per module.

## Reporting a vulnerability

Security issues go through [`SECURITY.md`](SECURITY.md), not a public issue.

## License

By contributing, you agree your contribution is licensed under the same MIT license as the module.
