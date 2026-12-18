#!/bin/sh
# الاستخدام: sh setup.sh USERNAME.github.io/REPO   (بدون https://)
[ -z "$1" ] && echo "ضع الرابط" && exit 1
OLD="engabdallhazouz-pixel.github.io/power-erection-dog-sa"
sed -i "s#$OLD#$1#g" robots.txt sitemap.xml index.html articles/*.html
echo "تم. الآن ارفع الملفات إلى GitHub."
