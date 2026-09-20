#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Expected 2 arguments"
    exit 1
fi

writefile="$1"
writestr="$2"

dirname=$(dirname "$writefile")

mkdir -p "$dirname"
echo "$writestr" > "$writefile"

if [ "$?" -ne 0 ]; then
    echo "error while writing to file"
    exit 1
fi