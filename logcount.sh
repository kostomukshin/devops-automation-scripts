#!/bin/bash

echo "Counting log files.."

for file in /var/log/*.log; do
	if [ -f $file ]; then
		lines=$(wc - l < "$file")
		echo "$file file has $lines lines"
	fi
done
