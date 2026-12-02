# What Could Possibly Go Wrong? `CrashLoopBackOff`

## The Situation

A background worker Deployment named `order-worker` was rolled out to namespace `wcpgw-crashloop`. The Pods start briefly, fail, restart, and soon enter `CrashLoopBackOff`.

In real-world **development, testing, and operations**, `CrashLoopBackOff` happens for several common reasons:
- **Developers:** Unhandled exceptions on startup, wrong entrypoint/command arguments, or missing environment variables/config files expected during initialization.
- **Application Operators:** Unreachable upstream dependencies (such as a database or message queue), insufficient startup time before health checks run, or broken configuration after a release.

## How This Lab Works

1. **Step 1 (Investigate & Try Yourself):** Set your namespace context, inspect logs and Pod events, and try fixing the Deployment on your own first.
2. **Step 2 (Guided Solution):** Press **Check** if you already solved it, or click through the guided commands to inspect the crash reason, fix the Deployment, and confirm the Pods stay up.

Click **Start** to begin investigating.
