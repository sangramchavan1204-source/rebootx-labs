# Well done!

**What to remember:** The URL returned HTTP 200 during the incident, but from the wrong program. Check the response content as well as the status code.

## Interview question

How do you find which process is using a port?

<details><summary>Show answer</summary>

`ss -ltnp | grep :8080` or `lsof -i :8080`. Run it as root to see processes owned by other users.

</details>
