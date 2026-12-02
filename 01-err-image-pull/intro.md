# What Could Possibly Go Wrong? `ErrImagePull` & `ImagePullBackOff`

## The Situation

A new release of `web-frontend` was deployed to namespace `wcpgw-imgpull`, and testers report that the application is unavailable. When checking workload status, Pods fail to start and transition into `ErrImagePull` and then `ImagePullBackOff`.

In real-world **development, testing, and operations**, this happens for a few classic reasons:
- **Developers:** Typo in the image repository name or tag, or pushing an image to a different tag/registry than the manifest specifies.
- **Testers:** Pulling from a test or staging registry that requires credentials or network reachability not present in the environment.
- **Application Operators:** Missing or expired `imagePullSecrets`, registry rate limits, or firewall/proxy blocks.

## How This Lab Works

1. **Step 1 (Investigate & Try Yourself):** You get the core inspection commands and what to look for. Try diagnosing and fixing the Deployment on your own first.
2. **Step 2 (Guided Solution):** Click through the step-by-step commands to verify the root cause, apply the fix, and confirm the Pods are healthy.

Click **Start** to begin investigating.
