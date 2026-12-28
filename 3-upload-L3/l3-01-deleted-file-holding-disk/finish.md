# Well done!

**What to remember:** Linux frees the blocks only when the last open handle is closed. For a live log, empty it with `> app.log` instead of using `rm`.

## Interview question

You cannot restart the process. How do you free the space?

<details><summary>Show answer</summary>

Truncate the file through its open handle: `: > /proc/<PID>/fd/<FD>`. The numbers come from `lsof +L1`.

</details>
