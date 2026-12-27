# Well done!

**What to remember:** A health check gives you a baseline, so you can tell later whether something has changed.

## Interview question

Load average is 8 on a 2-CPU server. What does it mean?

<details><summary>Show answer</summary>

On average about 8 tasks were running or waiting, for 2 CPUs, so tasks are queuing. Check `top` for CPU use and for I/O wait, because Linux load also counts tasks blocked on disk.

</details>
