The log is `/opt/portal/logs/portal.log`.

Count the `ERROR` lines logged from `10:00:00` up to and including `10:29:59`.

Write only the number in `/root/answer.txt`.

When you have finished, click **Check**.

<details><summary>Hint</summary>

Look at the columns with `head`. Column 2 is the time and column 3 is the level. `awk` can compare times written as HH:MM:SS.

</details>

<details><summary>Solution</summary>

```bash
head -3 /opt/portal/logs/portal.log
awk '$2>="10:00:00" && $2<"10:30:00" && $3=="ERROR"' /opt/portal/logs/portal.log | wc -l > /root/answer.txt
cat /root/answer.txt
```

</details>
