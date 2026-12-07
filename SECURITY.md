# Security and sensitive-data notice

## Previously committed credential

The older Metrocar SQL Word document appears to contain a database connection URL with a username and password. **That credential was not reproduced in the cleaned source files, and the original Word/PDF SQL documents were removed from the current branch.**

**Required action:** rotate/revoke that database password at its provider immediately and review the service for unexpected access. A secret in a public GitHub repository must be assumed compromised.

**Critical limitation:** deleting files in a new Git commit does **not** erase them from previous commits, forks, caches, downloaded copies or public Git history. Historic blob removal requires a deliberate history-rewrite/credential-remediation procedure, which has **not** been performed here; do not claim the old secret has been eliminated from the internet.

See GitHub's official documentation on [removing sensitive data from a repository](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/removing-sensitive-data-from-a-repository).

## Safe portfolio practices

- Never commit credentials, private customer-level exports, database URLs with passwords or `.env` files.
- Keep source database parameters in environment variables or a local secret manager.
- Commit only code and appropriately aggregated, shareable data.
- Any actual production data requires clear publication rights.

No live database connection was attempted during this cleanup.
