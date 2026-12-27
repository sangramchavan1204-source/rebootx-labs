1. Check the status of the `payment-api` service
2. Start it
3. Make sure it starts automatically after the next reboot
4. Confirm that `http://localhost:8194` responds

When you have finished, click **Check**.

<details><summary>Hint</summary>

Use `systemctl status`, `systemctl start` and `systemctl enable`. In the status output, look at whether it says `enabled` or `disabled`.

</details>

<details><summary>Solution</summary>

```bash
systemctl status payment-api --no-pager
systemctl enable --now payment-api
sleep 1
curl http://localhost:8194
```

</details>
