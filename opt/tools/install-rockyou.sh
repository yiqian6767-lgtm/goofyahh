#!/usr/bin/env bash
set -e


# Optional installer — NOT auto-run
# Downloads common wordlists including rockyou


apt-get update
apt-get install -y wordlists


# rockyou is typically compressed
if [ -f /usr/share/wordlists/rockyou.txt.gz ]; then
gunzip -f /usr/share/wordlists/rockyou.txt.gz
fi


ls -lh /usr/share/wordlists || true
