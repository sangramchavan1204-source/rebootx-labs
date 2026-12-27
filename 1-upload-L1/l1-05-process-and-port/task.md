Several applications run on this server. For **order-api** only, create `/root/answer.txt` with:

```
PID=<process id>
PORT=<listening port>
```

When you have finished, click **Check**.

<details><summary>Hint</summary>

`ps -ef | grep order-api` shows the PID. `ss -ltnp` shows which PID is listening on which port.

</details>

<details><summary>Solution</summary>

```bash
ps -ef | grep [o]rder-api
ss -ltnp
PID=$(pgrep -f /opt/apps/order-api.py)
PORT=$(ss -ltnp | grep "pid=$PID," | awk '{print $4}' | awk -F: '{print $NF}')
printf 'PID=%s\nPORT=%s\n' "$PID" "$PORT" > /root/answer.txt
cat /root/answer.txt
```

</details>
