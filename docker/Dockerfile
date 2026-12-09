FROM ubuntu:22.04
# Keep the verified lists so freshly started nodes can share the playbooks' one-hour cache.
RUN apt-get -o Acquire::Retries=3 -o APT::Update::Error-Mode=any update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends openssh-server python3 python3-apt procps \
    && apt-get clean \
    && install -d /var/lib/apt/periodic \
    && touch /var/lib/apt/periodic/update-success-stamp \
    && rm -f /etc/ssh/ssh_host_*_key*
COPY entrypoint.sh /usr/local/bin/lab-sshd
RUN chmod 755 /usr/local/bin/lab-sshd
EXPOSE 22
ENTRYPOINT ["/usr/local/bin/lab-sshd"]
