# What Could Possibly Go Wrong? `SecurityContext` & RBAC Permissions

## The Situation

An `audit-agent` Deployment was rolled out to namespace `wcpgw-perms`, and operations reports that the Pods are crashing (`CrashLoopBackOff`) right after startup.

In real-world **development, testing, and operations**, permission errors show up in two distinct layers:
- **Container `SecurityContext`:** Setting `readOnlyRootFilesystem: true` or `runAsNonRoot: true` blocks writes to unmounted directories or prevents binding privileged ports—a classic surprise for developers whose code writes temp files, caches, or logs to disk.
- **Cluster RBAC (`Forbidden`):** A Pod's `ServiceAccount` lacks a `Role` / `RoleBinding` (or `ClusterRole` / `ClusterRoleBinding`) for the Kubernetes API resource and verb (`get`, `list`, `create`, `patch`, `delete`) it calls.

## How This Lab Works

1. **Step 1 (Investigate & Try Yourself):** Set your namespace context, inspect Pods, YAML, logs, and RBAC permissions, and try fixing the workload on your own first.
2. **Step 2 (Guided Solution):** Press **Check** if you already solved it, or click through the guided commands to pinpoint the read-only filesystem error, add an `emptyDir` volume mount, and verify the Pods stay running.

Click **Start** to begin investigating.