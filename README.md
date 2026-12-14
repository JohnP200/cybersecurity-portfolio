# Cybersecurity Portfolio

Welcome to my cybersecurity portfolio!

I'm currently learning cybersecurity and building my skills through hands-on labs and personal projects. I'm especially interested in security operations, endpoint monitoring, detection engineering, network security, Linux, threat intelligence, and investigating suspicious activity.

I created this portfolio to document what I've learned, practice using different security tools, demonstrate my technical skills, and show the progress I'm making toward a career in cybersecurity.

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

### 08 — Endpoint Monitoring and Threat Detection

[View Project](08-endpoint-monitoring-and-threat-detection/README.md)

For this project, I wanted to learn how cybersecurity analysts monitor endpoints, investigate suspicious process activity, develop security detection rules, and respond to security alerts.

I started by investigating running Windows processes using PowerShell. I examined parent-child process relationships, verified executable locations, reviewed digital signatures, and generated SHA-256 hashes to investigate file reputation through VirusTotal.

During my investigation, I examined ten sampled svchost processes and verified that all ten were running from the expected Windows system directory. The investigated executable had a valid Microsoft digital signature, and its hash returned zero detections from 68 security vendors on VirusTotal at the time of the investigation.

After installing Sysmon, I investigated actual process creation and termination events inside my Windows virtual machine. I used Process GUIDs to correlate historical process activity and extracted structured XML event information to improve search precision.

I also generated harmless PowerShell test activity to practice identifying specific command-line behavior. All four selected test events produced the expected detection outcomes.

As I became more comfortable with endpoint monitoring, I started learning about detection engineering. I developed two experimental Sigma detection rules designed to identify Microsoft Excel launching PowerShell or Command Prompt and successfully converted both rules into Splunk SPL using Sigma CLI.

During detection validation, I created five simulated process events and used PowerShell to evaluate the detection logic. All five initial tests passed.

I identified a potentially unnecessary detection exception in my original rule, created an improved version, and performed regression testing. Four test results remained unchanged, while one changed as intended.

To conclude the project, I practiced prioritizing security alerts and completed a simulated SOC investigation. This included reviewing evidence, determining business authorization, classifying the activity, documenting investigation findings, and deciding whether the alert should be closed or escalated.

One of the most important things I learned was that detecting unusual activity does not automatically mean an attack has occurred. Security analysts must investigate supporting evidence and business context before reaching a conclusion.

**What I practiced:**
- Windows endpoint monitoring
- Process enumeration and investigation
- Parent-child process analysis
- Executable path verification
- Digital signature verification
- SHA-256 file hashing
- File reputation analysis
- Sysmon installation and monitoring
- Investigating Sysmon Event IDs 1 and 5
- Historical process analysis
- Event correlation using Process GUIDs
- Structured XML field extraction
- PowerShell scripting and automation
- Boolean logic and regular expressions
- Sigma detection rule development
- YAML formatting
- Sigma-to-Splunk SPL conversion
- Detection validation and tuning
- Regression testing
- Identifying potential detection gaps
- SOC alert triage and prioritization
- Alert classification and escalation decisions
- Simulated security investigations
- Security ticket documentation
- Evidence-based decision-making

**Project Results:**

| Exercise | Result |
| --- | --- |
| Sampled process executable locations verified | 10 of 10 |
| Executable digital signature | Valid |
| VirusTotal hash detections | 0 of 68 |
| Recorded marker test outcomes as expected | 4 of 4 |
| Sigma detection rules developed | 2 |
| Successful SPL conversions | 2 |
| Initial simulated detection tests passed | 5 of 5 |
| Initial simulated test pass rate | 100% |
| Regression comparison cases | 5 |
| Unexpected regression changes | 0 |
| Simulated alerts prioritized | 4 |
| Simulated SOC investigations completed | 1 |

**Tools:** Windows 11, VirtualBox, PowerShell, Sysmon, VirusTotal, Python, Winget, PIP, Sigma, Sigma CLI, Splunk SPL

**Testing limitations:** Endpoint monitoring involved actual Windows VM activity. Detection logic was evaluated using equivalent PowerShell conditions and simulated events. The SOC investigation was fictional. The generated SPL queries were not executed inside a live Splunk environment, and the actual Sigma matcher was not tested. The experimental test results do not establish real-world threat detection accuracy.

## Skills I'm Learning

I'm currently building my knowledge in several areas of cybersecurity through hands-on laboratory exercises, technical investigations, detection development, and independent study.

**Security Monitoring**
- Windows Security logs
- Authentication events
- Sysmon event logs
- Endpoint telemetry
- Process creation and termination events
- Security event filtering
- Historical event analysis
- Event correlation
- Basic security investigations

**Endpoint Security**
- Windows process enumeration
- Parent-child process relationships
- Executable path verification
- Digital signature verification
- SHA-256 file hashing
- File reputation analysis
- Process GUID correlation
- Process lifecycle investigation
- Windows integrity levels
- Structured XML event extraction

**Detection Engineering**
- Sigma detection rule development
- YAML rule formatting
- Boolean detection logic
- AND, OR, and NOT operators
- Wildcard matching
- Regular expression matching
- Detection exceptions
- Sigma CLI
- Splunk SPL fundamentals
- Detection rule conversion
- Simulated detection validation
- Detection tuning
- Regression testing
- Identifying potential detection gaps
- Understanding detection coverage and limitations

**Security Operations (SOC)**
- Alert triage
- Alert prioritization
- Security evidence review
- Security event correlation
- Alert severity assessment
- Alert classification
- Benign-positive analysis
- Business authorization verification
- Incident escalation decisions
- Simulated incident investigation
- Security ticket documentation
- Understanding containment, mitigation, and remediation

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

**PowerShell Scripting and Automation**
- PowerShell cmdlets
- Variables and arrays
- Hashtables and custom objects
- Conditional statements
- Loops and pipelines
- Object filtering
- Structured XML processing
- Automated detection logic testing
- Automated test result calculations
- Regression comparison scripts

**Technical Tools and Data Analysis**
- GitHub REST API
- JSON processing with jq
- Data collection with curl
- Linux command pipelines
- Text processing with grep, sed, and head
- Data filtering and aggregation
- Windows Package Manager (Winget)
- Python package management (PIP)
- Command-line troubleshooting
- Software installation and configuration

**Security Documentation**
- Evidence-based investigation reporting
- Security findings documentation
- Simulated SOC ticket writing
- Documenting detection rules
- Recording expected and actual test results
- Documenting investigation limitations
- Protecting sensitive information
- Understanding evidence integrity
- Distinguishing facts from assumptions

I'm still developing these skills and plan to continue adding projects as I learn more.

## My Lab Setup

For my projects, I use Windows 11 and Ubuntu virtual machines in VirtualBox.

This gives me a controlled environment where I can practice commands, explore security tools, and investigate system and network activity.

For threat intelligence investigations, I also review my virtual machine's security settings, apply available software updates, and create snapshots before beginning my work.

For endpoint monitoring and detection engineering, I use Sysmon, PowerShell, Sigma, and Sigma CLI to investigate Windows endpoint activity, develop experimental detection rules, and validate detection logic.

I also create harmless test activity and simulated security events to practice investigating alerts and testing detection behavior within a controlled environment.

I use GitHub to organize my projects and Obsidian to maintain detailed study notes, technical references, command breakdowns, troubleshooting instructions, and investigation documentation.

My investigations are limited to authorized lab environments, publicly available information, and read-only analysis of public resources.

## What I'm Working Toward

My goal is to continue improving my technical skills and pursue a career as a cybersecurity analyst, particularly within security operations.

I'm particularly interested in endpoint security, detection engineering, threat intelligence, threat hunting, malware analysis, and investigating suspicious activity.

I enjoy learning how different operating systems, networks, and software applications work. I also enjoy investigating unfamiliar behavior and using technical evidence to understand what is happening.

I'm currently working toward developing stronger skills in:

- Security operations (SOC)
- Endpoint detection and response (EDR)
- Security information and event management (SIEM)
- Detection engineering
- Threat intelligence
- Threat hunting
- Vulnerability assessment
- Malware analysis
- Incident response
- Digital forensics
- Security automation

I want to continue building practical experience with security monitoring tools, investigating security events, developing detection rules, and documenting technical findings.

I'm still learning, and I know there's a lot more to cybersecurity than what I've practiced so far.

I'll continue updating this portfolio as I complete more labs, learn new tools, and work on more challenging projects.

---

*These projects are part of my learning experience. They represent hands-on laboratory practice rather than professional incident-response work. I distinguish actual recorded laboratory activity from simulated investigations and document the limitations of my findings. I review and redact screenshots before publishing to avoid sharing unnecessary personal or system information. Raw authentication logs, packet captures, and live malware samples are not included.*
