The application log is at `/opt/app/logs/app.log`.

1. Look at the log.
2. Count the lines that contain `ERROR`.
3. Save only the number in `/root/answer.txt`.
4. Click **Check**.

<details><summary>Hint</summary>

`grep` has an option that counts matching lines. Use `>` to save output to a file.

</details>

<details><summary>Solution</summary>

```bash
grep -c ERROR /opt/app/logs/app.log > /root/answer.txt
```

</details>
