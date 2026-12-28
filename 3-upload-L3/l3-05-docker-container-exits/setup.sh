#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
mkdir -p /opt/invoice && cd /opt/invoice
cat > start.sh <<'EOF'
#!/bin/sh
trap 'exit 0' TERM
echo "Starting invoice-api 1.0"
if [ -z "$DB_HOST" ]; then echo "FATAL: environment variable DB_HOST is not set"; exit 1; fi
echo "Connected to $DB_HOST, ready"
while true; do sleep 1; done
EOF
printf 'FROM alpine:3.20\nCOPY start.sh /start.sh\nCMD ["sh","/start.sh"]\n' > Dockerfile
until docker info >/dev/null 2>&1; do sleep 1; done
for i in 1 2 3 4 5; do docker build -q -t invoice-api:1.0 . && break; sleep 5; done
docker rm -f invoice-api 2>/dev/null; docker run -d --name invoice-api invoice-api:1.0; true
touch /opt/.lab-ready
