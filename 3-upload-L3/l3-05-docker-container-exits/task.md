The container is `invoice-api`, from the image `invoice-api:1.0`.

1. Find out why it exits
2. Start it again with the **same name** and the missing setting. The database host is `invoicedb.internal`
3. Confirm that it stays running

Do not change the image.

When you have finished, click **Check**.

<details><summary>Hint</summary>

`docker ps -a` shows stopped containers and `docker logs invoice-api` shows the reason. You cannot add a variable to an existing container, so remove it and run a new one with `-e`.

</details>

<details><summary>Solution</summary>

```bash
docker ps -a
docker logs invoice-api
docker rm invoice-api
docker run -d --name invoice-api -e DB_HOST=invoicedb.internal invoice-api:1.0
sleep 2
docker ps
docker logs invoice-api
```

</details>
