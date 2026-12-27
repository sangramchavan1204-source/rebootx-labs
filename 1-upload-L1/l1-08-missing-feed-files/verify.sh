#!/bin/bash
n() { tr -d ' \r' < "$1" | grep . | sort; }
diff -q <(printf 'feed_branch%s_20261215.csv\n' 07 13 18) <(n /root/missing.txt) >/dev/null &&
diff -q <(printf 'feed_branch%s_20261215.csv\n' 04 16) <(n /root/empty.txt) >/dev/null
