# Well done!

**What to remember:** Freeing space restores the service. The permanent fix is log rotation, plus an alert at 80%.

## Interview question

A disk is full and you may not delete anything. What can you do?

<details><summary>Show answer</summary>

Compress old logs, move files to another filesystem, or extend the volume. Check inodes too with `df -i`, because many small files can also cause `No space left on device`.

</details>
