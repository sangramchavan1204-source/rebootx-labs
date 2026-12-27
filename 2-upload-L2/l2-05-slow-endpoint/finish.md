# Well done!

**What to remember:** The slowest single request was a login that took 30 seconds, but that happened once. Averages and percentiles show the real pattern.

## Interview question

Why do teams use the 95th percentile (p95) and not only the average?

<details><summary>Show answer</summary>

An average can hide a bad experience for some users. p95 means 95% of requests were faster than this value, so the slowest 5% become visible.

</details>
