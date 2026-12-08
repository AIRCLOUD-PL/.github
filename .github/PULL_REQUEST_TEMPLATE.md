## What changed and why

<!-- One or two sentences. Link the issue this closes, if any. -->

## Breaking change?

- [ ] No — safe as a patch/minor release
- [ ] Yes — requires a new major version tag (explain the migration below)

## Checklist

- [ ] `terraform fmt -check -recursive` passes
- [ ] `terraform validate` passes in the module root **and** every `examples/*` subdirectory
- [ ] README's `<!-- BEGIN_TF_DOCS -->` block is regenerated (`terraform-docs markdown table --config .terraform-docs.yml .`), not hand-edited
- [ ] No secret, password, or credential-shaped literal anywhere, including in examples
- [ ] If this bumps a provider major version: the relevant upgrade guide was actually checked, not assumed
