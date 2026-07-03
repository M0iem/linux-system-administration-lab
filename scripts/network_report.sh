#!/bin/bash

echo "=========================================="
echo "NETWORK CONFIGURATION REPORT"
echo "Generated: $(date)"
echo "Hostname: $(hostname)"
echo "=========================================="

echo -e "\n1. NETWORK INTERFACES:"
echo "----------------------------------------"
ip addr show 2>/dev/null || ifconfig

echo -e "\n2. ROUTING TABLE:"
echo "----------------------------------------"
ip route show 2>/dev/null || route -n

echo -e "\n3. DNS CONFIGURATION:"
echo "----------------------------------------"
cat /etc/resolv.conf

echo -e "\n4. NETWORK CONNECTIVITY TEST:"
echo "----------------------------------------"
echo "Google DNS:"
ping -c 2 8.8.8.8 | grep -E "bytes from|packet loss"

echo -e "\n5. OPEN PORTS (LISTENING SERVICES):"
echo "----------------------------------------"
ss -tulpn 2>/dev/null || netstat -tulpn 2>/dev/null

echo -e "\n6. ACTIVE NETWORK CONNECTIONS:"
echo "----------------------------------------"
ss -tun 2>/dev/null | grep ESTAB

echo -e "\n7. HOSTS FILE:"
echo "----------------------------------------"
cat /etc/hosts | grep -v "^#"

echo -e "\n8. NETWORK STATISTICS:"
echo "----------------------------------------"
netstat -s 2>/dev/null | head -10 || echo "Install net-tools for statistics"

echo -e "\n=========================================="
echo "Report saved to: ~/labs/network_report.txt"
