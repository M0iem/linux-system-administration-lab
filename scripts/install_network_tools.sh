#!/bin/bash

echo "=== INSTALLING NETWORK TOOLS ==="

# Update package list
apt update

# Install all network packages with correct names
echo "Installing network tools..."
apt install -y \
    netcat-openbsd \
    traceroute \
    nmap \
    dnsutils \
    net-tools \
    iproute2 \
    bind9-host \
    mtr-tiny \
    tcpdump \
    telnet \
    whois \
    curl \
    wget \
    git \
    vim \
    htop

echo ""
echo "=== VERIFYING INSTALLATION ==="
echo ""

# Check each tool
for tool in nc traceroute nmap nslookup dig host mtr tcpdump telnet whois; do
    echo -n "$tool: "
    if command -v $tool >/dev/null 2>&1; then
        echo "✅ installed"
    else
        echo "❌ not found"
    fi
done

echo ""
echo "Testing some tools..."
echo ""
echo "Netcat version: $(nc -h 2>&1 | head -1)"
echo "Traceroute: $(traceroute --version 2>&1 | head -1)"
echo "Nmap version: $(nmap --version 2>&1 | head -1)"
