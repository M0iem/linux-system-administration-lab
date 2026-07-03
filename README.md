# 🐧 Linux System Administration Lab

## ENSET Mohammedia - University Hassan II Casablanca

**Student:** Meriem Yafir  
**Course:** Linux System Administration  
**Professor:** Prof. Azeddine KHIAT  
**Date:** July 2026  
**Environment:** Docker on Mac M1 (ARM64)

---

# 📋 Lab Overview

This repository contains my complete lab work for the Linux System Administration course. All exercises were completed successfully using a Docker container running Ubuntu on an ARM64 architecture (Mac M1).

## ✅ Lab Completion Status

| Category | Status |
|----------|--------|
| Linux Environment | ✅ Complete |
| Network Configuration | ✅ Complete |
| DNS Resolution | ✅ Complete |
| Tools Installation | ✅ Complete |
| Testing & Validation | ✅ Complete |
| Documentation | ✅ Complete |

---

# 🛠️ Tools Installed & Verified

- ✅ Netcat (`nc`)
- ✅ Traceroute
- ✅ Nmap
- ✅ nslookup
- ✅ dig
- ✅ host
- ✅ MTR
- ✅ tcpdump
- ✅ telnet
- ✅ whois

---

# ✅ Test Results Summary

## Connectivity

- Google DNS (8.8.8.8): ✅ Working
- Cloudflare DNS (1.1.1.1): ✅ Working
- Google Website: ✅ Working
- Packet Loss: **0%**

## DNS Resolution

- google.com: ✅ Resolved
- github.com: ✅ Resolved

## Network Path

- Traceroute: ✅ Successful (2 hops to internet)
- MTR: ✅ 0% packet loss

---

# 📁 Repository Structure

```text
.
├── README.md                         # This file
├── PROFESSOR_LAB_REPORT.md           # Complete lab report
├── SUBMISSION_PACKAGE.txt            # Complete lab results
├── VERIFICATION_CHECKLIST.txt        # All tasks verified
├── QUICK_REFERENCE.txt               # Linux commands reference
├── scripts/
│   ├── test_network_tools.sh         # Network testing script
│   ├── full_lab_test.sh              # Comprehensive test suite
│   ├── network_diagnostic.sh         # Network diagnostics tool
│   └── verify_network_config.sh      # Configuration verification
└── FINAL_LAB_REPORT.txt              # Final lab summary
```

---

# 🚀 How to Verify My Work

## Clone the Repository

```bash
git clone https://github.com/MeriemYafir/linux-system-administration-lab.git
cd linux-system-administration-lab
```

## Run the Test Scripts

```bash
# Make scripts executable
chmod +x scripts/*.sh

# Run the full test suite
./scripts/full_lab_test.sh
```

## View Documentation

```bash
# View the complete lab report
cat PROFESSOR_LAB_REPORT.md

# View verification checklist
cat VERIFICATION_CHECKLIST.txt
```

---

# 📚 Key Commands Learned

## Network Diagnostics

```bash
ip addr show
ping -c 4 google.com
traceroute google.com
nslookup google.com
```

## Port Scanning

```bash
nmap -sS localhost
nc -zv google.com 80
telnet google.com 80
```

---

# 🎓 Acknowledgements

**Professor:** Prof. Azeddine KHIAT

**Institution:** ENSET Mohammedia

**University:** Hassan II Casablanca

**Course:** Linux System Administration

---

# 👩‍🎓 Student Information

| Information | Details |
|------------|---------|
| Name | Meriem Yafir |
| Institution | ENSET Mohammedia |
| University | Hassan II Casablanca |
| Course | Linux System Administration |
| Academic Year | 2025–2026 |

---

# 📅 Last Updated

July 3, 2026
