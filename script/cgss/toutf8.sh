#!/usr/bin/env bash

while read LINE
do
  nkf -wd --overwrite $LINE
  # echo $LINE
done < `find .`

