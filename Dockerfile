[Cancer666]
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# Install paket dasar
RUN apt-get update && apt-get install -y \
    openssh-server \
    curl wget git nano vim htop neofetch \
    python3 python3-pip nodejs npm \
    net-tools dnsutils iproute2 \
    tmux screen unzip zip tar \
    && rm -rf /var/lib/apt/lists/*

# Setup SSH (Benerin host keys & permission)
RUN mkdir /var/run/sshd && \
    ssh-keygen -A && \
    echo 'root:password_placeholder' | chpasswd && \
    sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config && \
    sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

# Copy script banner & entrypoint, lalu bikin executable
COPY sajo-welcome.sh /etc/profile.d/sajo-welcome.sh
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /etc/profile.d/sajo-welcome.sh /entrypoint.sh

# Biar banner kebaca pas login
RUN echo "source /etc/profile.d/sajo-welcome.sh" >> /etc/bash.bashrc

EXPOSE 22
ENTRYPOINT ["/entrypoint.sh"]
