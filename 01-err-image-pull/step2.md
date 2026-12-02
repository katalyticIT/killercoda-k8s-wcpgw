# Step 2: Guided Solution

If you already solved the issue in Step 1, you can press **Check** now to verify your solution. Otherwise, follow the guided commands below in order by clicking each command block to run it in the terminal.

## 1. Check Pod Status

Confirm the Pods are stuck in `ErrImagePull` or `ImagePullBackOff`:

`kubectl get pods`{{exec}}

## 2. Inspect the Failing Pod's Image and Events

Check the configured image and read the `Events` section for the pull error:

`kubectl describe pod -l app=web-frontend | grep -E "Name:|Image:|State:|Reason:|Message:|Events:" -A 8`{{exec}}

You should see that the container image is set to `nginx:1.999-nonexistent` and the event reports that the manifest/tag was not found.

## 3. Update the Deployment Image

If you are familiar with `vi`, you can open the live Deployment in your editor and change `nginx:1.999-nonexistent` to `nginx:1.27-alpine`:

`kubectl edit deployment web-frontend`{{exec}}

Otherwise, patch the container image directly using `kubectl patch`:

`kubectl patch deployment web-frontend --type='json' -p='[{"op": "replace", "path": "/spec/template/spec/containers/0/image", "value": "nginx:1.27-alpine"}]'`{{exec}}

## 4. Rollout Status and Pod Verification

Watch the rollout complete and verify all Pods are `Running` and `1/1` ready:

`kubectl rollout status deployment/web-frontend`{{exec}}

`kubectl get pods`{{exec}}

## Key Takeaway

- `ErrImagePull` is the immediate pull failure; `ImagePullBackOff` means Kubernetes is backing off before retrying to avoid hammering the registry.
- **Always check `kubectl describe pod` events first** — the message tells you whether it is a
  - *manifest/tag error*,
  - *authentication (`401`/`403`)*,
  - *rate limit (`429`)*, or
  - *network timeout*.
