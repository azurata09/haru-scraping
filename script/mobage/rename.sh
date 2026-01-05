#!/usr/bin/env bash

find . -type f -name "［*" | while read -r file; do
    new_name=`echo "$file" | sed -E 's/.*［([^］]+)］.*/\1/'`
    mv "$file" "$new_name"
done

