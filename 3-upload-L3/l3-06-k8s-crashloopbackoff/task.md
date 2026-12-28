1. Find out why the `payment-api` pod in the namespace `prod` is crashing
2. Compare the ConfigMaps in the namespace with the one used by the deployment
3. Fix the **deployment** so that the pod stays `Running`

Do not change the ConfigMaps.

When you have finished, click **Check**.

<details><summary>Hint</summary>

Use `kubectl -n prod logs deploy/payment-api --previous` and `kubectl -n prod get configmap -o yaml`. Then look at `envFrom` with `kubectl -n prod edit deployment payment-api`.

</details>

<details><summary>Solution</summary>

```bash
kubectl -n prod get pods
kubectl -n prod logs deploy/payment-api
kubectl -n prod get configmap payment-config payment-config-old -o yaml
kubectl -n prod get deploy payment-api -o yaml | grep -A3 envFrom
kubectl -n prod patch deployment payment-api --type=json -p='[{"op":"replace","path":"/spec/template/spec/containers/0/envFrom/0/configMapRef/name","value":"payment-config"}]'
kubectl -n prod rollout status deployment/payment-api --timeout=120s
```

</details>
