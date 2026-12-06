#!/bin/bash

cat /etc/hosts | while read ip nume rest; do
    if [[ "$ip" =~ ^[0-9]+\. && "$ip" != 127.* ]]; then
        if ! nslookup "$nume" 8.8.8.8 | grep -qw "Address: $ip"; then
            echo "Bogus IP for $nume in /etc/hosts!"
        fi
    fi
done

