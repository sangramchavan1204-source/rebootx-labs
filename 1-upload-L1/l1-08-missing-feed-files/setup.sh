#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
mkdir -p /opt/feeds/incoming; rm -f /opt/feeds/expected.txt
for i in $(seq -w 1 20); do
  f="feed_branch${i}_20261215.csv"; echo "$f" >> /opt/feeds/expected.txt
  case $i in 07|13|18) ;; 04|16) : > /opt/feeds/incoming/$f;; *) echo "id,amount" > /opt/feeds/incoming/$f; echo "$i,100" >> /opt/feeds/incoming/$f;; esac
done
touch /opt/.lab-ready
