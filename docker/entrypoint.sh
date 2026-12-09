#!/bin/sh
set -eu

install -d -m 0755 /run/sshd
install -d -m 0700 /root/.ssh
install -m 0600 /run/lab-key.pub /root/.ssh/authorized_keys
ssh-keygen -A
exec /usr/sbin/sshd -D -e \
  -o PermitRootLogin=prohibit-password \
  -o PasswordAuthentication=no \
  -o KbdInteractiveAuthentication=no
