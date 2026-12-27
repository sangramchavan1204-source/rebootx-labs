The expected file names are in `/opt/feeds/expected.txt`. The received files are in `/opt/feeds/incoming`.

1. Write the names of files that **did not arrive** in `/root/missing.txt`
2. Write the names of files that arrived but are **empty (0 bytes)** in `/root/empty.txt`

Write one file name per line, without the path.

When you have finished, click **Check**.

<details><summary>Hint</summary>

`comm -23` compares two sorted lists. `find -size 0` finds empty files, and `-printf '%f\n'` prints only the name.

</details>

<details><summary>Solution</summary>

```bash
comm -23 <(sort /opt/feeds/expected.txt) <(ls /opt/feeds/incoming | sort) > /root/missing.txt
find /opt/feeds/incoming -type f -size 0 -printf '%f\n' > /root/empty.txt
cat /root/missing.txt
cat /root/empty.txt
```

</details>
