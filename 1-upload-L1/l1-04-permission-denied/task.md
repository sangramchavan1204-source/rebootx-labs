Check `/opt/payment/logs/app.log` and the file `/opt/payment/config/app.properties`.

Fix the file so that:

1. Its owner is `appuser` and its group is `appuser`
2. The owner can read and write, the group can only read, and others have **no** access

When you have finished, click **Check**.

<details><summary>Hint</summary>

Use `ls -l` to see the current state, then `chown user:group file` and `chmod`. Read+write is 6, read is 4, nothing is 0.

</details>

<details><summary>Solution</summary>

```bash
tail -3 /opt/payment/logs/app.log
ls -l /opt/payment/config/app.properties
chown appuser:appuser /opt/payment/config/app.properties
chmod 640 /opt/payment/config/app.properties
ls -l /opt/payment/config/app.properties
```

</details>
