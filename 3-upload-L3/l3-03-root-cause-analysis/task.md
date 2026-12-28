The logs in `/opt/rca` are `gateway.log`, `app.log` and `db.log`. Requests share a transaction id such as `TXN100123`.

Create `/root/rca.txt` with:

```
FIRST_FAILED_TXN=<first transaction that got a 504 in the gateway>
ROOT_CAUSE=<gateway, app or db>
BLOCKING_JOB=<name of the job that caused the problem>
```

When you have finished, click **Check**.

<details><summary>Hint</summary>

Find the first 504 in the gateway, then `grep` that id in all three logs. In `db.log`, find which session blocked it, and then what that session was running.

</details>

<details><summary>Solution</summary>

```bash
cd /opt/rca
grep ' 504 ' gateway.log | head -1
T=$(grep ' 504 ' gateway.log | head -1 | grep -o 'TXN[0-9]*')
grep $T *.log
S=$(grep "$T" db.log | grep -o 'blocked by session [0-9]*' | awk '{print $4}')
grep "session=$S " db.log
J=$(grep "session=$S " db.log | grep -o 'job=[A-Z_]*' | head -1 | cut -d= -f2)
printf 'FIRST_FAILED_TXN=%s\nROOT_CAUSE=db\nBLOCKING_JOB=%s\n' "$T" "$J" > /root/rca.txt
cat /root/rca.txt
```

</details>
