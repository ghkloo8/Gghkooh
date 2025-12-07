# Use Ubuntu 22.04 as the base image
FROM ubuntu:22.04

# Set environment variables to prevent interactive prompts during the build process
ENV DEBIAN_FRONTEND=noninteractive

# Install sudo, curl, and necessary packages
RUN apt-get update && \
    apt-get install -y sudo curl unzip tigervnc-standalone-server qemu-kvm qemu-system-x86 firefox openbox neofetch kitty && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

# Create a new user and give it sudo privileges
RUN useradd -ms /bin/bash myuser && \
    echo "myuser:password" | chpasswd && \
    adduser myuser sudo && \
    echo "myuser ALL=(ALL) NOPASSWD: ALL" >> /etc/sudoers

# Install Node.js (required for Code Server)
RUN curl -fsSL https://deb.nodesource.com/setup_14.x | bash - && \
    apt-get install -y nodejs

# Install Code Server
RUN curl -fsSL https://code-server.dev/install.sh | sh

# Expose ports for VNC and Code Server
EXPOSE 8080 5901

# Start Code Server with customizations and Blue Light Theme
CMD ["code-server", "--auth", "none", "--host", "0.0.0.0", "--bind-addr", "0.0.0.0:8080"]
