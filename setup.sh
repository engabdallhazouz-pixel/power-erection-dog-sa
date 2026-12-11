#!/bin/sh
# الاستخدام: sh setup.sh USERNAME.github.io/REPO   (بدون https://)
[ -z "$1" ] && echo "engabdallhazouz-pixel.github.io/power-erection-dog-sa/" && exit 1
sed -i "s#https://engabdallhazouz-pixel.github.io/power-erection-dog-sa/#$1#g" robots.txt sitemap.xml
sed -i "s#https://engabdallhazouz-pixel.github.io/power-erection-dog-sa/#https://$1/#g" index.html
echo "تم. الآن ارفع الملفات إلى GitHub."
