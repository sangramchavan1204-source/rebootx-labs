# Well done!

**What to remember:** The wrong path and the missing execute permission both show `status=203/EXEC`. After each fix, read the error again.

## Interview question

Why is `systemctl daemon-reload` needed?

<details><summary>Show answer</summary>

systemd keeps unit files in memory. `daemon-reload` makes it read the changed files. It does not restart the services.

</details>
