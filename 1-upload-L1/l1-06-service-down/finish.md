# Well done!

**What to remember:** Starting the service fixes today's alert. Enabling it prevents the same incident after the next patching.

## Interview question

What is the difference between `systemctl start` and `systemctl enable`?

<details><summary>Show answer</summary>

`start` runs the service now. `enable` makes it start at boot. `systemctl enable --now` does both.

</details>
