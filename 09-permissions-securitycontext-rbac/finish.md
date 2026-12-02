# Scenario Complete

You diagnosed a container startup failure caused by `readOnlyRootFilesystem: true` without a writable path, checked `ServiceAccount` RBAC permissions with `kubectl auth can-i`, and mounted an `emptyDir` volume at `/var/log/audit-agent` so `audit-agent` runs cleanly.

## Dual License Note
- **Code / scripts:** Apache License 2.0
- **Text / Markdown:** CC BY 4.0