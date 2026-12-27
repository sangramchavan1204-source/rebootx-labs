1. Find the process using the most CPU
2. Write the **full path of its script** in `/root/answer.txt`
3. Stop that process

The `payment-api` service is live. Do **not** stop or restart it.

When you have finished, click **Check**.

<details><summary>Hint</summary>

Use `top`, or `ps -eo pid,pcpu,args --sort=-pcpu | head`. Then use `kill <PID>`.

</details>

<details><summary>Solution</summary>

```bash
ps -eo pid,pcpu,args --sort=-pcpu | head -5
echo /opt/batch/report_gen.py > /root/answer.txt
kill $(pgrep -f '^python3 /opt/batch/report_gen.py')
sleep 1
systemctl is-active payment-api
```

</details>
