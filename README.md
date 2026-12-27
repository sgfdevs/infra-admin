# Springfield Devs infrastructure administration

**State migration is pending.** The original repositories remain authoritative.
Do not apply this checkout. Terragrunt blocks apply and destroy in `root.hcl`.
The existing AWS state still contains the deployment roles and SES resources.
A plan against it could propose deleting them.

| Unit | Scope | Source |
| --- | --- | --- |
| `aws/foundation` | State storage and locking, Identity Center, workload federation and boundaries | [infra-aws-core](https://github.com/sgfdevs/infra-aws-core) |
| `aws/ses` | SES identities, delivery settings and sender policies | [infra-aws-core](https://github.com/sgfdevs/infra-aws-core) |
| `aws/github-actions` | AWS OIDC and deployment permissions for existing repositories | [infra-aws-core](https://github.com/sgfdevs/infra-aws-core) |
| `gcp/method-conf` | Google Cloud project, APIs, service account and release federation | [infra-gcp-core](https://github.com/sgfdevs/infra-gcp-core) |
| `github` | Organization membership, teams, repositories and rulesets | [infra-gh](https://github.com/sgfdevs/infra-gh) |

`gcp/foundation/` is reserved for shared Google Cloud resources. It has no state.

The GitHub unit declares imports for both new repositories. Review the proposed
repository settings and team permissions before adoption. The existing private
`infra-iam` repository remains separate. The root `.envrc` selects OpenTofu
and loads the GitHub App private key from SSM for local use.

## Validate from the repository root

Use the pinned OpenTofu and Terragrunt versions. Initialization downloads
providers and modules but does not access the state backend.

```sh
terragrunt list --as plan
terragrunt dag graph
terragrunt hcl fmt --check
terragrunt hcl validate
tofu fmt -recursive -check
terragrunt run --all -- init -backend=false -lockfile=readonly
terragrunt run --all --no-auto-init -- validate
```
