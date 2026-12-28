1. Compare `df -h /data` with `du -sh /data`
2. Find the process that still holds the deleted file, and write its **systemd service name** in `/root/answer.txt`
3. Release the space so that `/data` is below 20%, with the service still **running**

When you have finished, click **Check**.

<details><summary>Hint</summary>

`lsof +L1` lists open files that have been deleted. `systemctl status <PID>` shows which service owns a process.

</details>

<details><summary>Solution</summary>

```bash
df -h /data; du -sh /data
lsof +L1 /data
systemctl status $(lsof -t +L1 /data) --no-pager | head -3
echo audit-logger > /root/answer.txt
systemctl restart audit-logger
sleep 1
df -h /data
```

</details>
