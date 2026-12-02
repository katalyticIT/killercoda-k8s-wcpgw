# What Could Possibly Go Wrong? `OOMKilled`

## The Situation

A batch reporting workload named `report-processor` was deployed to namespace `wcpgw-oomkilled`. Pods start up, allocate memory while processing data, and soon get terminated with `OOMKilled` (and eventually enter `CrashLoopBackOff` as restarts continue).

In real-world **development, testing, and operations**, `OOMKilled` shows up across teams:
- **Developers:** Unbounded in-memory caches, large payloads loaded all at once, or runtimes (such as JVM or Node.js) whose heap settings ignore container memory limits.
- **Testers:** Load or spike tests pushing realistic batch sizes through an environment with tighter memory limits than production.
- **Application Operators:** Undersized `resources.limits.memory` values or node memory pressure.

## How This Lab Works

1. **Step 1 (Investigate & Try Yourself):** Set your namespace context, inspect Pod termination reasons and memory limits, and try fixing the Deployment on your own first.
2. **Step 2 (Guided Solution):** Press **Check** if you already solved it, or click through the guided commands to confirm `OOMKilled` (`Exit Code 137`), raise the memory limit, and verify the Pods stay healthy.

Click **Start** to begin investigating.
