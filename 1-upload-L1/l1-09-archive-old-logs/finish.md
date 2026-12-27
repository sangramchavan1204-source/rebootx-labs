# Well done!

**What to remember:** Print the list first, and act on it second. This simple habit prevents most housekeeping accidents.

## Interview question

How do you search inside a compressed log without extracting it?

<details><summary>Show answer</summary>

Use `zgrep ERROR app.log.gz`, or `zcat app.log.gz | grep ERROR`.

</details>
