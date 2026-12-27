The application runs at `http://localhost:8195`. Check these five endpoints:

`/login` `/accounts` `/transfer` `/statement` `/offers`

In `/root/failed.txt`, write one line for each endpoint that does **not** return HTTP 200, in this format:

```
/endpoint code
```

When you have finished, click **Check**.

<details><summary>Hint</summary>

`curl -s -o /dev/null -w '%{http_code}' URL` prints only the status code. A `for` loop saves typing.

</details>

<details><summary>Solution</summary>

```bash
for e in /login /accounts /transfer /statement /offers; do
  code=$(curl -s -o /dev/null -w '%{http_code}' http://localhost:8195$e)
  echo "$e $code"
done | tee /root/all.txt
grep -v ' 200$' /root/all.txt > /root/failed.txt
cat /root/failed.txt
```

</details>
