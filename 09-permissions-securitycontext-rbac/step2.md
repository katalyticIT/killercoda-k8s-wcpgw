# Step 2: Guided Solution

If you already solved the issue in Step 1, you can press **Check** now to verify your solution. Otherwise, follow the guided commands below in order by clicking each command block to run it in the terminal.

## 1. Check Pod Status and Previous Logs

Confirm the `audit-agent` Pods are restarting and check the previous container log output:

`kubectl get pods`{{exec}}

`kubectl logs -l app=audit-agent -c agent --previous --tail=20`{{exec}}

You should see `mkdir: can't create directory '/var/log/audit-agent': Read-only file system` because `readOnlyRootFilesystem: true` is set.

## 2. Inspect `SecurityContext` and RBAC Permissions

Check `securityContext` and test `kubectl auth can-i` for `audit-sa`:

`kubectl get pod -l app=audit-agent -o jsonpath='{range .items[0].spec.containers[*]}{.name}{" securityContext="}{.securityContext}{"\n"}{end}'`{{exec}}

`kubectl auth can-i list pods --as=system:serviceaccount:wcpgw-perms:audit-sa`{{exec}}

`kubectl auth can-i create deployments --as=system:serviceaccount:wcpgw-perms:audit-sa`{{exec}}

Notice that `audit-sa` can `list pods` (`yes`), while the crash is caused by writing to a read-only root filesystem without a writable volume mount.

## 3. Mount an `emptyDir` Volume at `/var/log/audit-agent`

If you are familiar with `vi`, open the live Deployment in your editor and add an `emptyDir` volume named `audit-logs` mounted at `/var/log/audit-agent`:

`kubectl edit deployment audit-agent`{{exec}}

Otherwise, patch `spec.template.spec.volumes` and `spec.template.spec.containers[0].volumeMounts` directly using `kubectl patch`:

`kubectl patch deployment audit-agent --type='json' -p='[{"op": "add", "path": "/spec/template/spec/volumes", "value": [{"name": "audit-logs", "emptyDir": {}}]}, {"op": "add", "path": "/spec/template/spec/containers/0/volumeMounts", "value": [{"name": "audit-logs", "mountPath": "/var/log/audit-agent"}]}]'`{{exec}}

## 4. Rollout Status and Pod Verification

Watch the rollout complete and confirm all Pods are `Running` and `1/1` ready:

`kubectl rollout status deployment/audit-agent`{{exec}}

`kubectl get pods`{{exec}}

## Key Takeaway

- Keep `readOnlyRootFilesystem: true` and least-privilege RBAC—when an app needs scratch space, logs, or sockets, mount an `emptyDir` volume on that specific path instead of disabling root filesystem protection.
- Always distinguish **in-container filesystem/user restrictions** (`SecurityContext`) from **Kubernetes API authorization denials** (`Forbidden` / `kubectl auth can-i`).