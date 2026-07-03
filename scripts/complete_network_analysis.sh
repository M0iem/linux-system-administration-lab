#!/bin/bash

echo "=========================================="
echo "COMPLETE NETWORK ANALYSIS REPORT"
echo "Generated: $(date)"
echo "=========================================="

# 1. HOSTNAME
echo -e "\n1. HOSTNAME INFORMATION:"
echo "----------------------------------------"
echo "Hostname: $(hostname)"
echo "FQDN: $(hostname -f 2>/dev/null || echo 'Not available')"
echo "Hosts file entries:"
cat /etc/hosts | grep -v "^#" | grep -v "^$"

# 2. NETWORK INTERFACES
echo -e "\n2. NETWORK INTERFACES:"
echo "----------------------------------------"
ip addr show 2>/dev/null || ifconfig -a

# 3. ROUTING TABLE
echo -e "\n3. ROUTING TABLE:"
echo "----------------------------------------"
ip route show 2>/dev/null || route -n

# 4. DNS CONFIGURATION
echo -e "\n4. DNS CONFIGURATION:"
echo "----------------------------------------"
echo "DNS Servers:"
cat /etc/resolv.conf
echo ""
echo "DNS Resolution Test:"
nslookup google.com 2>/dev/null | grep -A 2 "Name:" || echo "nslookup not available"

# 5. CONNECTIVITY TESTS
echo -e "\n5. CONNECTIVITY TESTS:"
echo "----------------------------------------"
test_connection() {
    local target=$1
    local desc=$2
    echo -n "  $desc ($target): "
    if ping -c 2 -W 2 $target > /dev/null 2>&1; then
        echo "✅ OK"
        ping -c 1 $target | grep -o "time=.*ms" | head -1
    else
        echo "❌ FAILED"
    fi
}

test_connection "8.8.8.8" "Google DNS"
test_connection "1.1.1.1" "Cloudflare DNS"
test_connection "google.com" "Google Website"
test_connection "github.com" "GitHub"

# 6. OPEN PORTS
echo -e "\n6. OPEN PORTS (LISTENING SERVICES):"
echo "----------------------------------------"
ss -tulpn 2>/dev/null | grep LISTEN || netstat -tulpn 2>/dev/null | grep LISTEN

# 7. NETWORK STATISTICS
echo -e "\n7. NETWORK STATISTICS:"
echo "----------------------------------------"
ip -s link 2>/dev/null | head -20 || netstat -i 2>/dev/null

# 8. ARP CACHE
echo -e "\n8. ARP CACHE:"
echo "----------------------------------------"
ip neigh show 2>/dev/null || arp -n

# 9. MTU SETTINGS
echo -e "\n9. MTU SETTINGS:"
echo "----------------------------------------"
ip link show | grep -E "^[0-9]|mtu"

echo -e "\n=========================================="
echo "END OF ANALYSIS"
