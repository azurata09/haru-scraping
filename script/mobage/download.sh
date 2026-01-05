#!/usr/bin/env bash

URLS=(
  "https://seesaawiki.jp/harupedia/d/%b7%eb%be%eb%c0%b2%a1%camobage%a1%cb"
  "https://seesaawiki.jp/harupedia/d/%a1%ce%a5%d6%a5%e9%a5%a4%a5%c0%a5%eb%a5%bb%a5%ec%a5%af%a5%b7%a5%e7%a5%f3%a1%cf%b7%eb%be%eb%c0%b2%a1%camobage%a1%cb"
  "https://seesaawiki.jp/harupedia/d/%a1%ce%a5%ca%a5%c7%a5%b7%a5%b3I%2eC%a1%cf%b7%eb%be%eb%c0%b2%2b%a1%camobage%a1%cb"
  "https://seesaawiki.jp/harupedia/d/%a1%ce%c3%e3%c6%bb%a4%ce%c2%e7%cf%c2%c9%ef%bb%d2%a1%cf%b7%eb%be%eb%c0%b2%a1%camobage%a1%cb"
  "https://seesaawiki.jp/harupedia/d/%a1%ce%a5%aa%a1%bc%a5%d0%a1%bc%a5%e9%a5%c3%a5%d7%a1%cf%b7%eb%be%eb%c0%b2%a1%camobage%a1%cb"
  "https://seesaawiki.jp/harupedia/d/%a1%ce%a5%d5%a5%ec%a5%c3%a5%b7%a5%e5%a5%bb%a5%ec%a5%af%a5%c8%a1%cf%b7%eb%be%eb%c0%b2%a1%camobage%a1%cb"
  "https://seesaawiki.jp/harupedia/d/%a1%ce%a5%e2%a1%bc%a5%c9%a5%b9%a5%c8%a5%e9%a5%a4%a5%ab%a1%bc%a1%cf%b7%eb%be%eb%c0%b2%a1%camobage%a1%cb"
  "https://seesaawiki.jp/harupedia/d/%a1%ce%c0%b2%c5%b7%a4%ce%a5%d5%a5%a1%a5%f3%a5%bf%a5%b8%a5%b9%a5%bf%a1%cf%b7%eb%be%eb%c0%b2%a1%camobage%a1%cb"
  "https://seesaawiki.jp/harupedia/d/%a1%ce%a5%cb%a5%d5%a5%c6%a5%a3%a1%bc%a5%c0%a5%a4%a5%ca%a5%e2%a1%cf%b7%eb%be%eb%c0%b2%a1%camobage%a1%cb"
  "https://seesaawiki.jp/harupedia/d/%a1%ce7th%a5%a2%a5%cb%a5%d0%a1%bc%a5%b5%a5%ea%a1%bc%a1%cf%b7%eb%be%eb%c0%b2%a1%camobage%a1%cb"
  "https://seesaawiki.jp/harupedia/d/%a1%ce%a5%af%a5%e9%a5%b7%a5%ab%a5%eb%a5%d5%a5%a3%a1%bc%a5%eb%a5%c9%a1%cf%b7%eb%be%eb%c0%b2%a1%camobage%a1%cb"
  "https://seesaawiki.jp/harupedia/d/%a1%ce%a5%d6%a5%eb%a1%bc%a5%df%a5%f3%a5%b0%a5%a8%a5%ea%a5%a2%a1%cf%b7%eb%be%eb%c0%b2%a1%camobage%a1%cb"
  "https://seesaawiki.jp/harupedia/d/%a1%ce%a5%d0%a5%cb%a1%bc%a5%ac%a1%bc%a5%eb%a1%cf%b7%eb%be%eb%c0%b2%a1%camobage%a1%cb"
  "https://seesaawiki.jp/harupedia/d/%a1%ce%a5%ed%a5%ef%a5%a4%a5%e4%a5%eb%a5%b9%a5%bf%a5%a4%a5%ebNP%a1%cf%b7%eb%be%eb%c0%b2%a1%camobage%a1%cb"
  "https://seesaawiki.jp/harupedia/d/%a1%ce%bc%c0%c9%f7%a4%ce%a5%b9%a5%c8%a5%e9%a5%a4%a5%ab%a1%bc%a1%cf%b7%eb%be%eb%c0%b2%a1%camobage%a1%cb"
  "https://seesaawiki.jp/harupedia/d/%a1%ce%a5%a2%a5%af%a5%c6%a5%a3%a5%d6%a5%b5%a5%d5%a5%a1%a5%ea%a1%cf%b7%eb%be%eb%c0%b2%a1%camobage%a1%cb"
  "https://seesaawiki.jp/harupedia/d/%a1%ce%cc%c0%c6%fc%a4%d8%a4%ce%a5%d5%a5%e9%a5%c3%a5%b0%a1%cf%b7%eb%be%eb%c0%b2%a1%camobage%a1%cb"
)

for url in "${URLS[@]}"
do
  curl -O $url
  sleep 1
done

for file_name in `ls`
do
  new_file_name=`echo $file_name | nkf --url-input -w`
  mv $file_name $new_file_name
  nkf -wd --overwrite $new_file_name
done

