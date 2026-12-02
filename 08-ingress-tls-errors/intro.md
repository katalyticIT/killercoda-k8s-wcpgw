# What Could Possibly Go Wrong? Ingress & TLS Errors

## The Situation

Testers report that requests to `https://portal.wcpgw.local` in namespace `wcpgw-ingress` fail with `502 Bad Gateway` even though the `portal-web` Pods are running.

In real-world **development, testing, and operations**, Ingress and TLS issues usually come down to a few common mistakes:
- **Developers & Testers:** Wrong `Host` or `path` rule in the `Ingress`, or targeting a backend `Service` port number (`8080`) that does not match the `Service`'s exposed `port` (`80`), resulting in `502 Bad Gateway` or `404 Not Found`.
- **Application Operators:** Missing or expired TLS `Secret`s, `tls.crt` / `tls.key` mismatches, or `IngressClass` / controller issues.

## How This Lab Works

1. **Step 1 (Investigate & Try Yourself):** Set your namespace context, inspect Pods, YAML, Ingress rules, and TLS secrets, and try fixing the Ingress configuration on your own first.
2. **Step 2 (Guided Solution):** Press **Check** if you already solved it, or click through the guided commands to pinpoint the bad backend port, fix `portal-ingress`, and verify HTTPS access.

Click **Start** to begin investigating.