# Step 1: Investigate & Try Yourself

Start in the `wcpgw-imgpull` namespace and find out why `web-frontend` cannot pull its container image.

## Basic Commands to Use

0. **Switch your current context to the `wcpgw-imgpull` namespace:**
   ```bash
   kubectl config set-context --current --namespace=wcpgw-imgpull
   ```
   Verify with kubectl config view --minify --output 'jsonpath={..namespace}' that it prints wcpgw-imgpull.

1. **List Pods and their current status:**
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
1. Identify the exact image reference causing ErrImagePull / ImagePullBackOff.
2. Decide whether the issue is a bad image name/tag, a missing secret, or a registry problem.
3. Update the web-frontend Deployment in wcpgw-imgpull to use a valid nginx tag (for example nginx:1.27-alpine) and verify that all Pods reach Running and Ready.

When you are ready, move on to Step 2: Guided Solution.

