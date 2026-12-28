The service is `session-api`, with a health URL at `http://localhost:8198/health`.

1. Find the reason in `/opt/session/logs/app.log`
2. Check the limit of the **running process**
3. Set the service limit to at least **1024** permanently, and get HTTP 200 from `/health`

When you have finished, click **Check**.

<details><summary>Hint</summary>

Look at `/proc/<PID>/limits`. For a systemd service, `ulimit` in your shell has no effect. The setting is `LimitNOFILE` in the unit file.

</details>

<details><summary>Solution</summary>

```bash
tail -3 /opt/session/logs/app.log
grep 'open files' /proc/$(systemctl show -p MainPID --value session-api)/limits
mkdir -p /etc/systemd/system/session-api.service.d
printf '[Service]\nLimitNOFILE=65536\n' > /etc/systemd/system/session-api.service.d/limits.conf
systemctl daemon-reload
systemctl restart session-api
sleep 1
grep 'open files' /proc/$(systemctl show -p MainPID --value session-api)/limits
curl -i http://localhost:8198/health
```

</details>
