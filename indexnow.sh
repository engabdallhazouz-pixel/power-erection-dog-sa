#!/bin/sh
# الاستخدام بعد النشر: sh indexnow.sh USERNAME.github.io/REPO
H=${1%%/*}
curl -s -o /dev/null -w "%{http_code}\n" "https://api.indexnow.org/indexnow?url=https://$1/&key=3ed9cffa22689d079aceb2eaef8f2bf1&keyLocation=https://$1/3ed9cffa22689d079aceb2eaef8f2bf1.txt"
