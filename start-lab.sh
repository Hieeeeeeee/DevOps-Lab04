#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
umask 077

mkdir -p .lab
if [[ ! -f .lab/id_ed25519 ]]; then
    ssh-keygen -q -t ed25519 -N '' -C 'devops-lab04-local' -f .lab/id_ed25519
elif [[ ! -f .lab/id_ed25519.pub ]]; then
    ssh-keygen -y -f .lab/id_ed25519 > .lab/id_ed25519.pub
fi

docker compose up --build --detach --wait --wait-timeout 120

tmp_known_hosts=$(mktemp .lab/known_hosts.XXXXXX)
trap 'rm -f "$tmp_known_hosts"' EXIT
nodes=(web-server-1 web-server-2 db-server-1)
ports=(2201 2202 2203)
for index in "${!nodes[@]}"; do
    public_host_key=$(docker compose exec -T "${nodes[$index]}" cat /etc/ssh/ssh_host_ed25519_key.pub)
    printf '[127.0.0.1]:%s %s\n' "${ports[$index]}" "$public_host_key" >> "$tmp_known_hosts"
done
mv "$tmp_known_hosts" .lab/known_hosts
