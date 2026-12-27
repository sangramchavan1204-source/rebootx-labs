In `/opt/app/logs`, find the `.log` files **older than 7 days**.

1. Compress each one with `gzip`
2. Move the `.gz` files to `/opt/app/archive`
3. Leave newer logs exactly where they are

When you have finished, click **Check**.

<details><summary>Hint</summary>

`find /opt/app/logs -name '*.log' -mtime +7` lists the old files. Always print the list and check it before changing anything.

</details>

<details><summary>Solution</summary>

```bash
find /opt/app/logs -name '*.log' -mtime +7
find /opt/app/logs -name '*.log' -mtime +7 -exec gzip {} +
mv /opt/app/logs/*.gz /opt/app/archive/
ls -l /opt/app/logs /opt/app/archive
```

</details>
