# Well done!

**What to remember:** A restart hides the symptom. Before raising a limit, also check that the application is not leaking files or connections.

## Interview question

How do you tell a file descriptor leak from a limit that is too low?

<details><summary>Show answer</summary>

Count `ls /proc/<PID>/fd | wc -l` over time. If it keeps growing while the load is steady, it is a leak. If it follows the load and levels off, the limit is too low.

</details>
