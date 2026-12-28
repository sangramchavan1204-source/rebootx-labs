In the namespace `shop`:

1. Find out why the service `orders` does not reach its pods
2. Fix the **service** so that `curl http://<cluster-ip>` works on port 80

Do not change the deployment. The containers listen on port 80.

When you have finished, click **Check**.

<details><summary>Hint</summary>

`kubectl -n shop get endpoints orders` should list the pod addresses. Compare the service selector with `kubectl -n shop get pods --show-labels`, and then check `targetPort`.

</details>

<details><summary>Solution</summary>

```bash
kubectl -n shop get endpoints orders
kubectl -n shop get pods --show-labels
kubectl -n shop get svc orders -o yaml
kubectl -n shop patch svc orders -p '{"spec":{"selector":{"app":"orders"},"ports":[{"port":80,"targetPort":80}]}}'
kubectl -n shop get endpoints orders
sleep 2
curl -s -m 5 http://$(kubectl -n shop get svc orders -o jsonpath='{.spec.clusterIP}') | head -5
```

</details>
