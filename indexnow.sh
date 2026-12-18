#!/bin/sh
# الاستخدام بعد النشر: sh indexnow.sh USERNAME.github.io/REPO
# يرسل الصفحة الرئيسية وكل المقالات إلى IndexNow (Bing وغيره)
H=${1%%/*}
KEY=3ed9cffa22689d079aceb2eaef8f2bf1
URLS="\"https://$1/\""
for f in articles/*.html; do URLS="$URLS,\"https://$1/$f\""; done
curl -s -o /dev/null -w "%{http_code}\n" -X POST "https://api.indexnow.org/indexnow" \
  -H "Content-Type: application/json; charset=utf-8" \
  -d "{\"host\":\"$H\",\"key\":\"$KEY\",\"keyLocation\":\"https://$1/$KEY.txt\",\"urlList\":[$URLS]}"
