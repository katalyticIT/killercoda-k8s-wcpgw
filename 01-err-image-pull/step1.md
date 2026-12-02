# Step 1: Investigate & Try Yourself

Start in the `wcpgw-imgpull` namespace and find out why `web-frontend` cannot pull its container image.

## Basic Commands to Use

1. **List Pods and their current status:**
   Check which Pods are failing and how many restarts/attempts have occurred.
   ```bash
   kubectl get pods -n wcpgw-imgpull
