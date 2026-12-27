Find the **largest file** anywhere under `/opt/orders`.

Write its **full path** in `/root/answer.txt`. Do not delete anything.

When you have finished, click **Check**.

<details><summary>Hint</summary>

Combine `find /opt/orders -type f` with `du`, then sort by size with `sort -n`.

</details>

<details><summary>Solution</summary>

```bash
find /opt/orders -type f -exec du -m {} + | sort -n | tail -3
find /opt/orders -type f -printf '%s %p\n' | sort -n | tail -1 | cut -d' ' -f2- > /root/answer.txt
cat /root/answer.txt
```

</details>
