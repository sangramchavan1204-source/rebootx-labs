# Well done!

**What to remember:** A container lives only as long as its main process. The exit code and logs tell you why that process ended.

## Interview question

What does container exit code 137 mean?

<details><summary>Show answer</summary>

The process received SIGKILL (128 + 9). It is often an out-of-memory kill, so check `docker inspect` for `OOMKilled`.

</details>
