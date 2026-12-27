Bring `/data` **below 60%** used.

Rules from the application team:

- Rotated logs (`app.log.*`) and heap dumps (`*.hprof`) may be deleted
- Do **not** delete the live log `/data/logs/app.log`
- Do **not** touch anything in `/data/orders`

When you have finished, click **Check**.

<details><summary>Hint</summary>

Start with `df -h /data`, then `du -ah /data | sort -h | tail`. Delete only what the rules allow.

</details>

<details><summary>Solution</summary>

```bash
df -h /data
du -ah /data | sort -h | tail
rm -f /data/logs/app.log.* /data/dumps/*.hprof
df -h /data
```

</details>
