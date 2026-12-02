# What Could Possibly Go Wrong? DNS & Service Discovery

## The Situation

In namespace `wcpgw-dns`, `caller-client` tries to reach `inventory-api` over its Kubernetes `Service` name, but calls keep failing while the `inventory-api` Pods themselves are running.

In real-world **development, testing, and operations**, DNS and Service discovery issues happen for several common reasons:
- **Developers & Testers:** A `Service` selector label (`app: ...`) does not match the Pod template labels, leaving `Endpoints` empty—or calling a Service in another namespace without `<service>.<namespace>.svc.cluster.local`.
- **Application Operators:** `NetworkPolicy` rules blocking ingress or egress (including DNS UDP/TCP port `53`), wrong `port` / `targetPort` mappings, or CoreDNS issues in the cluster.

## How This Lab Works

1. **Step 1 (Investigate & Try Yourself):** Set your namespace context, inspect Pods, YAML, Services, and Endpoints, and try fixing the Service discovery issue on your own first.
2. **Step 2 (Guided Solution):** Press **Check** if you already solved it, or click through the guided commands to find the mismatched selector, fix the `Service`, and confirm `caller-client` reaches `inventory-api`.

Click **Start** to begin investigating.