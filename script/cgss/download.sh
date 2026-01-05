#!/usr/env/bin bash

while read LINE
do
  curl -O $LINE
  sleep 1
done < urls

