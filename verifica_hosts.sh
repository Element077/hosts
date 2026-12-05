#!/bin/bash

cat /etc/hosts | while read ip nume restul
do
	if [ -z "$ip" ] || [[ "$ip" == "#"* ]]; then
		continue
	fi

	raspuns=$(nslookup "$nume")

	if ! echo "$raspuns" | grep -q "$ip"; then
		echo "Bogus IP for $nume in /etc/hosts!"
	fi
done
