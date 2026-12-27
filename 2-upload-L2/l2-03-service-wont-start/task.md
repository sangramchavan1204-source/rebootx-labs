Fix the service so that:

1. `payment-api` is **active**
2. `curl http://localhost:8194` returns `payment-api OK`

The correct start script is in `/opt/payment/bin`.

When you have finished, click **Check**.

<details><summary>Hint</summary>

Read `systemctl status payment-api` and `journalctl -u payment-api`. Compare the `ExecStart` path with `ls -l /opt/payment/bin`. After editing a unit file, run `systemctl daemon-reload`.

</details>

<details><summary>Solution</summary>

```bash
systemctl status payment-api --no-pager
journalctl -u payment-api -n 10 --no-pager
ls -l /opt/payment/bin
sed -i 's/strat.sh/start.sh/' /etc/systemd/system/payment-api.service
chmod +x /opt/payment/bin/start.sh
systemctl daemon-reload
systemctl restart payment-api
sleep 1
curl http://localhost:8194
```

</details>
