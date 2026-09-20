#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Error expected 2 arguments"
    exit 1
fi

filesdir="$1"
searchstr="$2"

if [ ! -d "$filesdir" ]; then
    echo " $filesdir is not a directory"
    exit 1
fi

num_files=$(find "$filesdir" -type f | wc -l)

num_of_matching_lines=$(grep -r -F -e "$searchstr" "$filesdir" 2>/dev/null | wc -l)

echo "The number of files are $num_files and the number of matching lines are $num_of_matching_lines"