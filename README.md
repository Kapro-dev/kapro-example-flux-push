# Kapro Example: Flux Push Mode

This example shows a central platform pattern where the Kapro hub pushes a
selected version into Flux-facing configuration on the target cluster.

```mermaid
flowchart LR
  Release[Kapro Release] --> Hub[Kapro hub]
  Hub --> ResourceSet[Flux Operator ResourceSet input]
  ResourceSet --> Flux[Flux reconciliation]
  Flux --> Workload[Workloads]
```

Use pull mode first unless your platform intentionally centralizes remote apply.

## Apply

```bash
kubectl apply -f clusters/
kubectl apply -f bundles/
kubectl apply -f pipelines/
kubectl apply -f releases/
```

`flux-operator/` contains an illustrative ResourceSet shape for the object that
push mode mutates.

