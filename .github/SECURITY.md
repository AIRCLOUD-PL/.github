# Security Policy

This applies to every repository in the AIRCLOUD-PL org (the Terraform module catalog). A module's own README documents its specific security design (e.g. private networking defaults, additive-vs-authoritative IAM, sensitive-value handling) — this file only covers vulnerability *reporting*, which is identical everywhere.

## Supported versions

Only the latest major version tag of a given module receives fixes. Earlier majors are not patched — upgrade to the current major and re-read its README for breaking changes first.

## Reporting a vulnerability

1. **Do not open a public GitHub issue.**
2. Email **security@aircloud.pl** with: which module and version, a description of the issue, steps to reproduce, and potential impact.
3. Expect an initial response within a few business days. Fixes ship as a new patch/minor release of the affected module; the advisory is published once the fix is live.

## Automated scanning

Every module's CI runs Trivy (misconfiguration) and Checkov (IaC security) on each push, report-only — findings land in the repo's Security tab for manual review rather than blocking merges, since a Terraform module's "misconfiguration" is often just a deliberately permissive default meant to be overridden by the caller.

## Contact

security@aircloud.pl
