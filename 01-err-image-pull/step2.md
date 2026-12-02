# Step 2: Guided Solution

If you already solved the issue in Step 1, you can press **Check** now to verify your solution. Otherwise, follow the guided commands below in order by clicking each command block to run it in the terminal.

## 1. Check Pod Status

Confirm the Pods are stuck in `ErrImagePull` or `ImagePullBackOff`:

`kubectl get pods -n wcpgw-imgpull`{{exec}}

## 2. Inspect the Failing Pod's Image and Events

Check the configured image and read the `Events` section for the pull error:

`kubectl describe pod -l app=web-frontend -n wcpgw-imgpull | grep -E "Name:|Image:|State:|Reason:|Message:|Events:" -A 8`{{exec}}

You should see that the container image is set to `nginx:1.999-nonexistent` and the event reports that the manifest/tag was not found.

## 3. Update the Deployment Image

Update `web-frontend` to use a valid image tag (`nginx:1.27-alpine`):

`kubectl set image deployment/web-frontend web=nginx:1.27-alpine -n wcpgw-imgpull`{{exec}}

## 4. Rollout Status and Pod Verification

Watch the rollout complete and verify all Pods are `Running` and `1/1` ready:

`kubectl rollout status deployment/web-frontend -n wcpgw-imgpull`{{exec}}

`kubectl get pods -n wcpgw-imgpull`{{exec}}

## Key Takeaway

- `ErrImagePull` is the immediate pull failure; `ImagePullBackOff` means Kubernetes is backing off before retrying to avoid hammering the registry.
- Always check `kubectl describe pod` events first—the message tells you whether it is a **manifest/tag error**, **authentication (`401`/`403`)**, **rate limit (`429`)**, or **network timeout**.
