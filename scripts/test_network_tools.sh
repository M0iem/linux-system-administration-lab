#!/bin/bash
echo "=== NETWORK TOOLS TEST ==="
ping -c 2 google.com | tail -2
echo ""
nslookup google.com 2>/dev/null | grep -A 2 "Name:"
echo ""
ss -tulpn | grep LISTEN | head -5
echo "=== TEST COMPLETE ==="
