# Well done!

**What to remember:** A plain `grep ERROR` also matches WARN lines that mention the word ERROR. Checking the level column gives the correct count.

## Interview question

How do you watch only new errors in a live log?

<details><summary>Show answer</summary>

`tail -F app.log | grep --line-buffered ERROR`. Capital `-F` keeps following after the log is rotated.

</details>
