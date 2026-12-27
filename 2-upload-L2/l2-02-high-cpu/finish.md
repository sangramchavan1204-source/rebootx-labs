# Well done!

**What to remember:** Record the evidence before you kill a process. Afterwards there is nothing left to investigate.

## Interview question

What is the difference between `kill` and `kill -9`?

<details><summary>Show answer</summary>

`kill` sends SIGTERM, so the process can close files and exit cleanly. `kill -9` sends SIGKILL, which stops it at once with no cleanup. Use -9 only when SIGTERM does not work.

</details>
