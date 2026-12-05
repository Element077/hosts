#!/bin/bash

verifica_ip() {
    local nume="$1"
    local ip="$2"
    local server="$3"
    nslookup "$nume" "$server" | grep -qwF "$ip"
}

server_dns="8.8.8.8"

cat /etc/hosts | while read ip nume restul
do
    if [ -z "$ip" ] || [[ "$ip" == "#"* ]]; then
        continue
    fi

    if ! verifica_ip "$nume" "$ip" "$server_dns"; then
        echo "Bogus IP for $nume in /etc/hosts!"
    fi
done
