# Step 1: Investigate & Try Yourself

Start in the `wcpgw-imgpull` namespace and find out why `web-frontend` cannot pull its container image.

## Basic Commands to Use

1. **Change to the namespace wher the pods fail:""
   ```bash
   kubectl config set-context --current --namespace=wcpgw-imgpull
   ```

2. **List Pods and their current status:**
   Check which Pods are failing and how many restarts/attempts have occurred.
   ```bash
   kubectl get pods
   ```

3. **Inspect Pod details and Kubernetes events:**
   Look closely at the Containers image field and scroll down to Events to read the exact error message returned when pulling the image.
   ```bash
   kubectl describe deployment web-frontend | less   # press q to exit less
   ```
   You can also describe a specific failing Pod directly:

   ```bash
   kubectl describe pod <pod-name>   # press q to exit less
   ```

4. **Check image pull secrets in the namespace:**
   See if any pull secrets exist in wcpgw-imgpull or if the image reference itself is invalid.
   ```bash
   kubectl get secret
   ```

## Your Task
* Identify the exact image reference causing ErrImagePull / ImagePullBackOff.
* Decide whether the issue is a bad image name/tag, a missing secret, or a registry problem.
* Update the web-frontend Deployment in wcpgw-imgpull to use a valid nginx tag (for example nginx:1.27-alpine) and verify that all Pods reach Running and Ready.

When you are ready—or if you want to walk through the exact commands—click `Check` or move to Step 2: Guided Solution.
