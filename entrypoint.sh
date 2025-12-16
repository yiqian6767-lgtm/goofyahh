#!/usr/bin/env bash
set -e


: "${PORT:=8080}"
: "${USER:=lab}"
: "${HOME:=/home/lab}"


# Link persistent home
if [ ! -e "${HOME}" ]; then
mkdir -p "${HOME}"
fi


if [ ! -L "${HOME}" ]; then
rm -rf "${HOME}"
ln -s /data/home "${HOME}"
fi


chown -R ${USER}:${USER} /data/home


# Start web terminal
exec /usr/local/bin/ttyd -p "${PORT}" bash --login
