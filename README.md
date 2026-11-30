# Cybersecurity Portfolio

Welcome to my cybersecurity portfolio!

I'm currently learning cybersecurity and building my skills through hands-on labs and personal projects. I'm especially interested in security monitoring, network security, Linux, threat intelligence, and understanding how cybersecurity professionals investigate suspicious activity.

I created this portfolio to document what I've learned, practice using different security tools, and show the progress I'm making.

## My Projects

### 01 — Windows Event Viewer: Authentication Log Investigation

[View Project](01-Security-Monitoring/Windows-Event-Viewer/README.md)

In this project, I used Windows Event Viewer to investigate authentication activity inside my Windows 11 virtual machine.

I focused on identifying successful and failed login attempts, understanding Windows Security event IDs, and learning how to recognize unusual authentication activity.

**What I practiced:**
- Using Windows Event Viewer
- Investigating Event IDs 4624 and 4625
- Filtering Windows Security logs
- Reviewing failed login attempts
- Understanding why multiple failed logins might need further investigation

**Tools:** Windows 11, Event Viewer, VirtualBox

### 02 — Network Fundamentals & Wireshark Traffic Analysis

[View Project](02-Network-Security/Network-Fundamentals/README.md)

For this project, I focused on understanding how computers communicate over networks.

I started by using PowerShell to examine IP addresses, network connections, DNS lookups, and running processes.

After that, I installed Wireshark and practiced capturing and analyzing network packets.

One of the more interesting parts was learning about QUIC traffic and seeing how encrypted communication appears in Wireshark.

**What I practiced:**
- Understanding IPv4 and IPv6 addresses
- Testing network connectivity
- Using PowerShell networking commands
- Investigating TCP and UDP connections
- Identifying processes and Windows services
- Capturing packets with Wireshark
- Analyzing DNS requests and responses
- Using Wireshark display filters
- Examining QUIC network traffic

**Tools:** Windows 11, PowerShell, Wireshark, Npcap, VirtualBox

### 03 — Linux Security Baseline Assessment

[View Project](03-Linux-Security/Linux-Security-Baseline/README.md)

For this project, I completed 26 Linux Fundamentals exercises using an Ubuntu virtual machine.

I started by learning basic Linux commands, including how to navigate directories, create files, and manage file permissions.

As I became more comfortable using the terminal, I started learning how to investigate running processes, system services, authentication logs, and network connections.

For my final exercise, I performed a basic security assessment of my Ubuntu system. I checked the operating system version, Linux kernel, available software updates, and package health. I also reviewed some of the security-related findings from my earlier exercises.

One thing I learned was that not every error message or unfamiliar service means something malicious is happening. It's important to understand what the results actually show before making assumptions.

**What I practiced:**
- Navigating Linux using the terminal
- Creating files and directories
- Understanding and changing file permissions
- Checking user accounts and group memberships
- Investigating running processes
- Reviewing system services
- Reading system logs and authentication events
- Checking TCP and UDP listening ports
- Examining network interfaces and routing
- Reviewing firewall configuration using UFW
- Checking available software updates
- Identifying potential security and system maintenance concerns
- Documenting findings from a basic security investigation

**Tools:** Ubuntu, Linux Terminal, VirtualBox

### 04 — GitHub Repository Threat Investigation

[View Project](04-Threat-Intelligence/GitHub-Repository-Investigation/README.md)

For this project, I wanted to learn how cybersecurity analysts investigate publicly available software without having to run it.

I started by preparing my Ubuntu virtual machine and reviewing its security settings. I then used GitHub's REST API to collect information about the public curl repository, including its history, ownership, development activity, and file structure.

During the investigation, I enumerated 4,658 repository entries and narrowed 4,611 file entries down to 89 files that matched the extensions I was interested in reviewing.

I selected a Windows batch script for further analysis. Using Linux command-line tools, I decoded its source code, searched for potentially suspicious instructions, and investigated the purpose of two file deletion commands.

One of the most interesting parts was learning that commands that appear suspicious at first can actually serve a legitimate purpose. By tracing the arguments used by the deletion commands, I found that the observed behavior was consistent with generating and cleaning software development project files.

I also encountered unexpected API results and command errors throughout the investigation. Troubleshooting these issues helped me understand why validating evidence is important before reaching a conclusion.

No malicious behavior was confirmed within the scope of my investigation. I did not execute the script or handle live malware.

**What I practiced:**
- Open-source intelligence (OSINT)
- Operational security (OPSEC)
- Virtual machine hardening
- Collecting information through REST APIs
- Processing and filtering JSON data
- Investigating repository and account history
- Recursive file enumeration
- Using regular expressions
- Security triage
- Base64 decoding
- Static source code analysis
- Searching for potentially suspicious commands
- Basic data flow analysis
- Identifying potentially misleading keyword matches
- Troubleshooting and validating evidence
- Documenting security findings and limitations

**Tools:** Ubuntu, VirtualBox, GitHub REST API, curl, jq, base64, head, sed, grep

## Skills I'm Learning

I'm currently building my knowledge in several areas of cybersecurity.

**Security Monitoring**
- Windows Security logs
- Authentication events
- Basic security investigations
- Reviewing system activity

**Networking**
- TCP/IP
- DNS
- TCP and UDP
- IP addressing
- Network troubleshooting

**Network Analysis**
- Wireshark
- Packet captures
- Network protocols
- TCP flags
- DNS traffic analysis

**Linux Fundamentals**
- Linux terminal commands
- File and directory permissions
- User accounts and groups
- Running processes and services
- System and authentication logs
- Network connections and listening ports
- Basic firewall configuration
- Software updates and package management
- Basic system hardening

**Threat Intelligence**
- Open-source intelligence (OSINT)
- Operational security (OPSEC)
- Repository and account investigations
- API-based intelligence collection
- Security triage
- Evidence validation
- False-positive analysis
- Security investigation reporting

**Static Analysis**
- Source code inspection
- Behavioral pattern searching
- Base64 decoding
- Regular expressions
- File extension analysis
- Basic data flow analysis
- Understanding potentially suspicious software behavior

**Technical Tools and Data Analysis**
- GitHub REST API
- JSON processing with jq
- Data collection with curl
- Linux command pipelines
- Text processing with grep, sed, and head
- Data filtering and aggregation
- Command-line troubleshooting

I'm still developing these skills and plan to continue adding projects as I learn more.

## My Lab Setup

For my projects, I use Windows 11 and Ubuntu virtual machines in VirtualBox.

This gives me a controlled environment where I can practice commands, explore security tools, and investigate system and network activity.

For threat intelligence investigations, I also review my virtual machine's security settings, apply available software updates, and create snapshots before beginning my work.

I use GitHub to organize my projects and Obsidian to keep track of what I'm learning.

My investigations are limited to authorized lab environments, publicly available information, and read-only analysis of public resources.

## What I'm Working Toward

My goal is to continue improving my technical skills and eventually work in cybersecurity.

I'm particularly interested in security monitoring, threat intelligence, malware analysis, and investigating suspicious activity.

I enjoy learning how different operating systems, networks, and software applications work. I also enjoy investigating unfamiliar behavior and using technical evidence to understand what is happening.

I'm currently working toward developing stronger skills in:

- Security operations (SOC)
- Threat intelligence
- Threat hunting
- Malware analysis
- Incident response
- Digital forensics

I'm still learning, and I know there's a lot more to cybersecurity than what I've practiced so far.

I'll continue updating this portfolio as I complete more labs, learn new tools, and work on more challenging projects.

---

*These projects are part of my learning experience. They represent hands-on practice rather than professional incident-response work. I review and redact screenshots before publishing to avoid sharing unnecessary personal or system information. Raw authentication logs, packet captures, and live malware samples are not included.*
