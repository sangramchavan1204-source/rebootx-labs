#!/bin/bash
[ "$(docker inspect -f '{{.State.Running}} {{.Config.Image}}' invoice-api 2>/dev/null)" = "true invoice-api:1.0" ] &&
docker inspect -f '{{range .Config.Env}}{{println .}}{{end}}' invoice-api | grep -qx DB_HOST=invoicedb.internal && docker logs invoice-api 2>&1 | grep -q ready
