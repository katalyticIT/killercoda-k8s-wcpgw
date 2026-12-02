# What Could Possibly Go Wrong? Storage & Mount Issues

## The Situation

A `metrics-collector` workload was deployed to namespace `wcpgw-storage` with a `PersistentVolumeClaim` (`metrics-pvc`) mounted at `/var/lib/metrics`. The Pod remains stuck in `Pending` and never begins collecting metrics.

In real-world **development, testing, and operations**, storage and mount issues happen for several common reasons:
- **Developers & Testers:** Mismatched `storageClassName`, capacity, or `accessModes` (`ReadWriteOnce` vs. `ReadWriteMany`) preventing a `PVC` from binding, or writing to a mount path with wrong `fsGroup` / directory permissions.
- **Application Operators:** Missing `StorageClass` / provisioner, `MountVolume.SetUp failed` errors, or `Multi-Attach error` when a `ReadWriteOnce` volume is still attached to a previous Pod on another node.

## How This Lab Works

1. **Step 1 (Investigate & Try Yourself):** Set your namespace context, inspect Pods, YAML, PVCs, and PVs, and try fixing the storage binding on your own first.
2. **Step 2 (Guided Solution):** Press **Check** if you already solved it, or click through the guided commands to pinpoint the unbound `PVC`, fix `storageClassName`, and verify the Pod starts and mounts `/var/lib/metrics`.

Click **Start** to begin investigating.