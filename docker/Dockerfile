FROM ubuntu:22.04
RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends openssh-server python3 procps \
    && rm -rf /var/lib/apt/lists/* /etc/ssh/ssh_host_*_key*
COPY entrypoint.sh /usr/local/bin/lab-sshd
RUN chmod 755 /usr/local/bin/lab-sshd
EXPOSE 22
ENTRYPOINT ["/usr/local/bin/lab-sshd"]
