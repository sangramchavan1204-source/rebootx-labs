1. Find out why `order-api` cannot start
2. Remove the cause
3. Start `order-api` and confirm that `curl http://localhost:8192` returns `order-api OK`

Do not change the port of `order-api`.

When you have finished, click **Check**.

<details><summary>Hint</summary>

`journalctl -u order-api` shows the error. `ss -ltnp | grep 8192` shows who owns the port.

</details>

<details><summary>Solution</summary>

```bash
journalctl -u order-api -n 5 --no-pager
ss -ltnp | grep 8192
kill $(ss -ltnp | grep ':8192 ' | grep -o 'pid=[0-9]*' | cut -d= -f2)
sleep 1
systemctl restart order-api
sleep 1
curl http://localhost:8192
```

</details>
