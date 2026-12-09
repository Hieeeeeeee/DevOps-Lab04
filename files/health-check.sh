#!/bin/sh
set -eu

printf 'Hostname: '
hostname
uptime
df -h /
free -m
