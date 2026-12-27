Read these files:

- `/opt/incident/alert.txt`
- `/opt/incident/priority_matrix.txt`
- `/opt/incident/app.log`

Create `/root/ticket.txt` with:

```
SERVICE=<failing service named in the alert>
START_TIME=<time of its first ERROR, HH:MM:SS>
ERROR_COUNT=<number of ERROR lines for this service>
PRIORITY=<P1, P2, P3 or P4>
```

When you have finished, click **Check**.

<details><summary>Hint</summary>

Another service has an old error in the same log, so filter by the service name as well as ERROR. Compare the alert with each line of the matrix.

</details>

<details><summary>Solution</summary>

```bash
cat /opt/incident/alert.txt /opt/incident/priority_matrix.txt
grep ' ERROR upi-gateway ' /opt/incident/app.log | head -1
S=$(grep ' ERROR upi-gateway ' /opt/incident/app.log | head -1 | awk '{print $2}')
C=$(grep -c ' ERROR upi-gateway ' /opt/incident/app.log)
printf 'SERVICE=upi-gateway\nSTART_TIME=%s\nERROR_COUNT=%s\nPRIORITY=P2\n' "$S" "$C" > /root/ticket.txt
cat /root/ticket.txt
```

</details>
