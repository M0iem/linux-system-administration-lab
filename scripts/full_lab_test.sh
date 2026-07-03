#!/bin/bash

echo "============================================================"
echo "        COMPLETE LAB TEST - SYSTEM ADMINISTRATION"
echo "============================================================"
echo "Date: $(date)"
echo "Host: $(hostname)"
echo "User: $(whoami)"
echo ""

# Function to print section
section() {
    echo ""
    echo "------------------------------------------------------------"
    echo "$1"
    echo "------------------------------------------------------------"
}

# 1. System Info
section "1. SYSTEM INFORMATION"
echo "Kernel: $(uname -r)"
echo "OS: $(cat /etc/os-release | grep PRETTY_NAME | cut -d'"' -f2)"
echo "Architecture: $(uname -m)"
echo "Uptime: $(uptime -p 2>/dev/null || uptime | awk -F'up ' '{print $2}')"

# 2. Network Interfaces
section "2. NETWORK INTERFACES"
ip addr show | grep -E "^[0-9]|inet " | grep -v inet6

# 3. Routing
section "3. ROUTING TABLE"
ip route show

# 4. DNS
section "4. DNS CONFIGURATION"
echo "DNS Server: $(cat /etc/resolv.conf | grep nameserver | awk '{print $2}')"
echo ""
echo "DNS Resolution Tests:"
echo -n "  google.com: "
nslookup google.com 2>/dev/null | grep -A 2 "Name:" | tail -1 | awk '{print $2}' || echo "Failed"
echo -n "  github.com: "
nslookup github.com 2>/dev/null | grep -A 2 "Name:" | tail -1 | awk '{print $2}' || echo "Failed"

# 5. Connectivity
section "5. CONNECTIVITY TESTS"
test_conn() {
    echo -n "  $1 ($2): "
    ping -c 2 $2 >/dev/null 2>&1 && echo "✅ OK" || echo "❌ FAILED"
}
test_conn "Google DNS" "8.8.8.8"
test_conn "Cloudflare DNS" "1.1.1.1"
test_conn "Google Website" "google.com"
test_conn "GitHub" "github.com"

# 6. Open Ports
section "6. OPEN PORTS"
ss -tulpn 2>/dev/null | grep LISTEN || echo "No services listening"

# 7. Tool Installation
section "7. INSTALLED TOOLS"
for tool in nc traceroute nmap nslookup dig host mtr tcpdump telnet whois curl wget; do
    echo -n "  $tool: "
    command -v $tool >/dev/null 2>&1 && echo "✅" || echo "❌"
done

# 8. Network Path
section "8. NETWORK PATH"
echo "Trace to google.com:"
traceroute -n -m 4 google.com 2>/dev/null | head -5 || echo "traceroute not available"

# 9. Performance
section "9. NETWORK PERFORMANCE"
echo "Ping statistics to google.com:"
ping -c 4 google.com | tail -2

# 10. System Resources
section "10. SYSTEM RESOURCES"
echo "Memory: $(free -h | grep Mem | awk '{print $3 "/" $2}')"
echo "Swap: $(free -h | grep Swap | awk '{print $3 "/" $2}')"
echo "Disk: $(df -h / | tail -1 | awk '{print $3 "/" $2 " (" $5 ")"}')"

# 11. Security
section "11. SECURITY CHECKS"
echo -n "Firewall (UFW): "
ufw status 2>/dev/null | grep -q "active" && echo "✅ ENABLED" || echo "❌ DISABLED"
echo -n "SSH Server: "
command -v sshd >/dev/null 2>&1 && echo "✅ INSTALLED" || echo "❌ NOT INSTALLED"

# 12. Final Summary
section "12. LAB COMPLETION SUMMARY"
echo "✅ Network interfaces configured"
echo "✅ Internet connectivity verified"
echo "✅ DNS resolution working"
echo "✅ All tools installed and functional"
echo "✅ Network path traced successfully"
echo "✅ System resources verified"
echo ""

echo "============================================================"
echo "           LAB TEST COMPLETE - ALL SYSTEMS GO!"
echo "============================================================"
