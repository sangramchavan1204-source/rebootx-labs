In the namespace `web`:

1. Find out why the new pod does not start
2. Roll the deployment **back** to the previous version
3. Confirm that both pods are ready

When you have finished, click **Check**.

<details><summary>Hint</summary>

Use `kubectl -n web describe pod <name>` and read the events. Then use `kubectl -n web rollout history` and `rollout undo`.

</details>

<details><summary>Solution</summary>

```bash
kubectl -n web get pods
kubectl -n web describe pods | grep -E 'Failed|Image:'
kubectl -n web rollout history deployment/customer-web
kubectl -n web rollout undo deployment/customer-web
kubectl -n web rollout status deployment/customer-web --timeout=120s
kubectl -n web get pods
```

</details>
