# What Could Possibly Go Wrong? `CreateContainerConfigError`

## The Situation

A `billing-worker` Deployment was rolled out to namespace `wcpgw-configerr`, and testers report that the Pods never start—they stay in `CreateContainerConfigError`.

In real-world **development, testing, and operations**, `CreateContainerConfigError` happens before the container even starts:
- **Testers:** Deploying an application manifest into a test or staging namespace before applying its required `ConfigMap` or `Secret` (or applying objects in the wrong order in CI/CD).
- **Developers:** Referencing a `ConfigMap` name, `Secret` name, or `key` in `env` / `envFrom` / volume mounts that does not match what exists in the cluster.
- **Application Operators:** Creating the `ConfigMap` or `Secret` in a different namespace than the Pod, or accidentally deleting a config object still referenced by running Pods.

## How This Lab Works

1. **Step 1 (Investigate & Try Yourself):** Set your namespace context, inspect the Pod YAML and events, and try fixing the missing configuration on your own first.
2. **Step 2 (Guided Solution):** Press **Check** if you already solved it, or click through the guided commands to pinpoint the missing `ConfigMap`, create or fix it, and verify the Pods start.

Click **Start** to begin investigating.