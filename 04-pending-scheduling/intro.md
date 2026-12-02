# What Could Possibly Go Wrong? `Pending` Pods & Scheduling

## The Situation

A workload named `analytics-engine` was deployed to namespace `wcpgw-pending`, and testers report that the Pods never start—they remain stuck in `Pending`.

In real-world **development, testing, and operations**, `Pending` pods typically point to scheduling or binding blockers:
- **Developers:** Overly strict `nodeSelector` or `affinity` rules, or resource requests that exceed what a single node can provide.
- **Testers:** Shared test or staging clusters already filled up with other test workloads (`Insufficient cpu` or `Insufficient memory`).
- **Application Operators:** Nodes carrying `Taints` that the Pod lacks `Tolerations` for, or a `PersistentVolumeClaim` waiting on storage provisioning or binding.

## How This Lab Works

1. **Step 1 (Investigate & Try Yourself):** Set your namespace context, inspect the `Pending` Pod YAML and events, and try fixing the Deployment on your own first.
2. **Step 2 (Guided Solution):** Press **Check** if you already solved it, or click through the guided commands to find the scheduling constraint, remove or fix it, and verify the Pods start.

Click **Start** to begin investigating.