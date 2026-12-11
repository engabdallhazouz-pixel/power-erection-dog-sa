#!/bin/sh
# الاستخدام: sh setup.sh USERNAME.github.io/REPO   (بدون https://)
[ -z "$1" ] && echo "ضع الرابط" && exit 1
sed -i "s#YOUR_SITE_URL#$1#g" robots.txt sitemap.xml
sed -i "s#https://sites.google.com/view/power-erection-dog-sa#https://$1/#g" index.html
echo "تم. الآن ارفع الملفات إلى GitHub."
