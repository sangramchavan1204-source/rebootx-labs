Create the file `/root/health.txt` with exactly these four lines, using the real values from this server:

```
HOSTNAME=<server name>
CPUS=<number of CPUs>
MEM_MB=<total memory in MB>
ROOT_DISK=<used % of the / filesystem, number only>
```

When you have finished, click **Check**.

<details><summary>Hint</summary>

Use `hostname`, `nproc`, `free -m` and `df -h /`. Total memory is the first number on the `Mem:` line.

</details>

<details><summary>Solution</summary>

```bash
echo "HOSTNAME=$(hostname)" > /root/health.txt
echo "CPUS=$(nproc)" >> /root/health.txt
echo "MEM_MB=$(free -m | awk '/Mem:/{print $2}')" >> /root/health.txt
echo "ROOT_DISK=$(df / | awk 'NR==2{gsub("%","",$5); print $5}')" >> /root/health.txt
cat /root/health.txt
```

</details>
