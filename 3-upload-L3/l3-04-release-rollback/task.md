Releases are in `/opt/shop/releases`. The link `/opt/shop/current` points to the live version, and the service is `shop`.

1. Roll back to the previous version
2. Confirm that `http://localhost:8199/health` returns HTTP 200
3. Keep the failed release on disk, because the developers need it

When you have finished, click **Check**.

<details><summary>Hint</summary>

`ls -l /opt/shop` shows the link. `ln -sfn <target> <link>` changes a directory link. The service must be restarted afterwards.

</details>

<details><summary>Solution</summary>

```bash
curl -i http://localhost:8199/health
ls -l /opt/shop /opt/shop/releases
ln -sfn /opt/shop/releases/2.3.0 /opt/shop/current
systemctl restart shop
sleep 1
curl -i http://localhost:8199/health
```

</details>
