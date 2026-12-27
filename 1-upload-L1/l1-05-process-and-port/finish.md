# Well done!

**What to remember:** Documents go out of date. `ss -ltnp` shows what is really listening right now.

## Interview question

An application is running, but users cannot connect to its port. What do you check?

<details><summary>Show answer</summary>

Check it is listening with `ss -ltnp`, check whether it is bound to 127.0.0.1 only, test with `curl` locally and then remotely, and then check the firewall or security group.

</details>
