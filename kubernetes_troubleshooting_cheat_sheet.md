# Kubernetes Troubleshooting Cheat-Sheet (`killercoda-k8s-wcpgw`)

Kompakte Befehlsübersicht für die tägliche Fehleranalyse in Kubernetes – abgestimmt auf die 10 Szenarien aus der Reihe **What Could Possibly Go Wrong?**.

---

## 0. Kontext & Namespace setzen

Spart das ständige Wiederholen von `-n <namespace>`:

```bash
# Aktuellen Namespace im Kontext setzen
kubectl config set-context --current --namespace=<namespace>

# Aktiven Namespace prüfen
kubectl config view --minify --output 'jsonpath={..namespace}'

# Verfügbare Cluster-Kontexte anzeigen & wechseln
kubectl config get-contexts
kubectl config use-context <context-name>
```

---

## 1. Schneller Überblick & Events

```bash
# Pods inklusive IP und Node-Zuweisung anzeigen
kubectl get pods -o wide

# Alle Pods clusterweit filtern (nicht laufende anzeigen)
kubectl get pods -A --field-selector=status.phase!=Running

# Alle Standard-Ressourcen im Namespace auf einen Blick
kubectl get all

# Aktuelle Events chronologisch sortiert ausgeben
kubectl get events --sort-by='.lastTimestamp'
```

---

## 2. Details, Manifeste & Status prüfen

```bash
# Detaillierte Infos, Exit-Codes, Limits & Events am Ende der Ausgabe
kubectl describe pod <pod-name>
kubectl describe deployment <deployment-name>

# Vollständiges Live-Manifest als YAML lesen (mit 'q' beenden)
kubectl get pod <pod-name> -o yaml | less

# Gezielt einzelne Felder per jsonpath auslesen (z. B. Image & LastState)
kubectl get pod <pod-name> -o jsonpath='{.spec.containers[*].image}{"\n"}{.status.containerStatuses[*].lastState}{"\n"}'
```

---

## 3. Container-Logs analysieren

```bash
# Aktuelle Logs eines Pods (bei mehreren Containern zusätzlich -c <container>)
kubectl logs <pod-name>

# Logs der vorherigen, abgestürzten Container-Instanz (CrashLoopBackOff / OOMKilled)
kubectl logs <pod-name> --previous

# Live-Logs aller Pods eines Deployments über Label verfolgen
kubectl logs -l app=<app-label> --tail=50 -f
```

---

## 4. Im Container & per Debug-Pod testen

```bash
# Interaktive Shell in einem laufenden Container öffnen
kubectl exec -it <pod-name> -- sh

# Einzelnen Befehl im Container ausführen (z. B. Health-Endpunkt prüfen)
kubectl exec <pod-name> -- wget -qO- http://localhost:8080/healthz

# Temporären Wegwerf-Pod für DNS- und Netzwerktests starten
kubectl run tmp-debug --rm -it --image=busybox:1.36 -- sh

# Ephemeren Debug-Container an einen laufenden/distroless Pod anhängen
kubectl debug -it <pod-name> --image=busybox:1.36 --target=<container-name>
```

---

## 5. Netzwerk, Storage, Ressourcen & RBAC

```bash
# Services, Endpoints, Ingress und NetworkPolicies gemeinsam prüfen
kubectl get svc,ep,ingress,netpol
kubectl describe svc <service-name>
kubectl describe ingress <ingress-name>

# ConfigMaps und Secrets im Namespace prüfen
kubectl get configmap,secret

# Speicher-Status (PVC, PV & Node-Attachments) prüfen
kubectl get pvc,pv
kubectl describe pvc <pvc-name>
kubectl get volumeattachment

# Aktuellen CPU- und RAM-Verbrauch anzeigen (erfordert metrics-server)
kubectl top pods --containers
kubectl top nodes

# RBAC-Berechtigungen eines ServiceAccounts testen
kubectl auth can-i <verb> <ressource> --as=system:serviceaccount:<namespace>:<sa-name>
```

---

## 6. Schnelle Korrekturen & Rollouts

```bash
# Live-Objekt im Editor anpassen (Standard: vi)
kubectl edit deployment <deployment-name>

# Gezielte Änderung per JSON-Patch anwenden
kubectl patch deployment <deployment-name> --type='json' \
  -p='[{"op": "replace", "path": "/spec/template/spec/containers/0/image", "value": "nginx:1.27-alpine"}]'

# Rollout-Status überwachen oder bei Fehlern sofort zurückrollen
kubectl rollout status deployment/<deployment-name>
kubectl rollout undo deployment/<deployment-name>
```

---

## Lizenz

* **Code-Beispiele & Befehle:** Apache License, Version 2.0
* **Text & Dokumentation:** Creative Commons Attribution 4.0 International (CC BY 4.0)
