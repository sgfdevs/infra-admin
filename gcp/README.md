# Google Cloud administration

`gcp/method-conf` manages the `sgfdevs-method-conf` project, billing association,
APIs and service account. Workload identity federation trusts manual Play
deployments from the designated GitHub workflow on `main`. See the
[migration warning](../README.md) before provisioning.

Supply the organization ID and billing account ID separately. Use short-lived
credentials instead of service account keys. In Play Console, grant app-specific
read access and release access to testing tracks. Grant production release
access only when needed. Do not grant account-wide access.
