#!/usr/bin/env bash
set -e


# Optional installer — NOT auto-run
# Requires explicit execution by the user


apt-get update
apt-get install -y hydra


hydra -h || true
