# CIS-245 Linux Administration

This repository documents my hands-on coursework and technical projects for CIS-245 Linux Administration at Northern Essex Community College during Fall 2026.

Throughout this course, I developed practical experience installing, configuring, managing, securing, and troubleshooting Linux servers using Ubuntu and CentOS Stream 10 in Oracle VirtualBox.

This repository serves as both an academic portfolio and a demonstration of my technical skills in Linux administration, networking, Bash scripting, automation, and cybersecurity.

## Lab Environment

| Component | Technology |
|---|---|
| Virtualization | Oracle VirtualBox |
| Linux Distributions | Ubuntu and CentOS Stream 10 |
| Package Management | APT and DNF |
| Scripting | Bash |
| Text Processing | Grep, AWK, and Sed |
| Firewall Management | IPTables, nftables, and firewalld |
| Network Configuration | Netplan and NetworkManager |
| Network Analysis | Wireshark and tcpdump |
| Performance Testing | Apache Benchmark and curl |
| Service Management | systemd and systemctl |
| Log Analysis | journalctl |
| Task Scheduling | Cron |
| System Recovery | GRUB, Emergency Mode, and Recovery Mode |
| Version Control | Git and GitHub |

## Coursework and Technical Projects

- **Linux Server Setup:** Installing, configuring, and managing Linux virtual machines.

- **Packages and Updates:** Managing software installations, repositories, system updates, and services using APT and DNF, including practical application functionality testing.

- **Text Processing:** Using Grep, AWK, and Sed to search, filter, extract, and modify text using regular expressions.

- **Networking and Bash Scripting:** Examining Ubuntu and CentOS network configurations, troubleshooting connectivity issues, and developing Bash scripts for network information collection and diagnostics.

- **Firewall Administration and DDoS Mitigation:** Configuring firewall rules, implementing network access controls, redirecting ports, analyzing network traffic, and implementing connection rate limiting.

- **Security Lab Part I — Security Monitoring:** Comparing, implementing, and testing Bash-based Linux security monitoring scripts.

- **Security Lab Part II — Report Server Troubleshooting:** Investigating Linux server failures, restoring services and network connectivity, developing automated diagnostic scripts, and testing system recovery procedures.

## Repository Contents

| Section | Description | Status |
|---|---|---|
| [01 - Server Setup](01_Server_Setup/) | Installing and configuring Ubuntu and CentOS Stream 10 virtual machines. | Complete |
| [02 - Packages, Repositories, and Services](02_Packages_Repositories_Services/) | Software installation, repository management, system updates, service configuration, and application functionality testing. | Complete / Revised |
| [03 - Text Processing](03_Text_Processing/) | Grep, AWK, Sed, regular expressions, and text-processing scripts. | Complete / Revised |
| [04 - Networking and Bash Scripting](04_Networking_and_Bash/) | Ubuntu and CentOS networking documentation, network information collection, and interactive troubleshooting scripts. | Complete / Revised |
| [05 - Midterm Portfolio](05_Midterm_Portfolio/) | Academic portfolio highlighting coursework, accomplishments, challenges, and professional development. | Complete |
| [06 - IPTables and Firewall Administration](06_IPTables_Lab/) | Firewall implementation, network access controls, packet analysis, Bash scripts, and DDoS mitigation. | Complete |
| [07 - Security Lab Part I](07_Security_Lab/) | Linux security monitoring, Bash script comparison, SSH authentication testing, and automation. | Complete |
| [08 - Security Lab Part II](08_Security_Lab_p2/) | Linux server troubleshooting, automated system diagnostics, service restoration, and system recovery. | Complete |

## Featured Security Projects

### ACME-7219 — Firewall Administration and DDoS Mitigation

Implemented and tested firewall configurations across Ubuntu and CentOS virtual machines using IPTables, nftables, and firewalld.

#### Key Accomplishments

- Configured network access controls and traffic filtering.
- Implemented HTTP port redirection from TCP port 80 to 8080.
- Tested SSH, MySQL, Telnet, and ICMP traffic.
- Implemented IP-based and MAC-based access control rules.
- Developed Bash scripts for temporary SSH access restrictions.
- Implemented per-source IP connection rate limiting.
- Analyzed network traffic using Wireshark.
- Troubleshot firewall rule ordering and DNAT behavior.
- Documented original and final firewall configurations.
- Validated rate-limiting behavior using Apache Benchmark and firewall packet counters.

#### Testing Results

| Metric | CentOS | Ubuntu |
|---|---|---|
| HTTP benchmark requests | 10 | 10 |
| Concurrent requests | 10 | 10 |
| Packets dropped by rate-limiting rule | 15 | 15 |
| Bytes dropped | 900 | 900 |
| Benchmark completion time | 1.041 seconds | 1.046 seconds |

The results demonstrated that the firewall rate-limiting rules dropped excessive connection attempts while allowing HTTP requests to complete through TCP retransmission.

Testing was conducted in a controlled two-server lab environment and was not intended to represent a full-scale distributed denial-of-service attack.

#### Project Deliverables

- Firewall implementation report
- Firewall rules documentation
- DDoS protection report
- Original and final firewall rulesets
- CentOS and Ubuntu SSH denial scripts
- Network architecture diagram
- Testing evidence and technical references

[View Firewall Administration and DDoS Mitigation Project](06_IPTables_Lab/)

---

### ACME-1842 — Security Lab Part I: Linux Security Monitoring

Implemented, compared, and tested Bash-based security monitoring scripts generated using ChatGPT and Claude as part of a Linux security scripting exercise.

#### Key Accomplishments

- Evaluated two approaches to Linux security monitoring.
- Implemented and tested security monitoring scripts.
- Conducted testing on Ubuntu and CentOS Stream 10.
- Tested SSH authentication activity.
- Examined script execution and exit codes.
- Configured automated execution using cron.
- Documented troubleshooting procedures and testing results.
- Compared script functionality and implementation approaches.

#### Project Deliverables

- ChatGPT security monitoring script
- Claude security monitoring script
- Complete security lab report
- Implementation and testing documentation
- Technical references and supporting screenshots

This project strengthened my understanding of Linux security monitoring, Bash scripting, automation, and the importance of validating AI-generated scripts before relying on their output.

[View Security Lab Part I](07_Security_Lab/)

---

### ACME-6390 — Security Lab Part II: Report Server Troubleshooting

Investigated Linux server failures, developed automated diagnostic reporting, and tested system recovery procedures using CentOS Stream 10 and Ubuntu 26.04.1 LTS.

#### Key Accomplishments

- Created VirtualBox clones to preserve original server configurations.
- Investigated CPU, memory, storage, networking, and system health.
- Examined failed systemd services and system journal entries.
- Restored Apache web server functionality on CentOS.
- Identified invalid DNS settings and a missing default route on Ubuntu.
- Investigated and resolved a damaged Netplan configuration.
- Developed a cross-distribution Bash diagnostic script.
- Generated timestamped system diagnostic reports.
- Verified automated script execution through cron.
- Configured daily diagnostic report generation.
- Successfully tested CentOS emergency mode.
- Successfully tested Ubuntu recovery mode.

#### Automated System Diagnostics

The `system_diag.sh` script collects and organizes the following information:

| Diagnostic Category | Information Collected |
|---|---|
| System Information | Hostname, operating system, kernel version, and uptime |
| CPU and Memory | Processor information, memory usage, and system load |
| Storage | Filesystem utilization and block devices |
| Networking | IP addresses, routing, DNS, and connectivity |
| Systemd Services | Overall system status, failed units, and running services |
| System Logs | Recent errors and boot-related warnings |
| Report Summary | Completion timestamp and diagnostic report information |

The script was tested on both Linux distributions without requiring separate distribution-specific versions.

#### Troubleshooting Results

| Platform | Result |
|---|---|
| CentOS Stream 10 | Restored Apache functionality and verified successful HTTP responses. |
| Ubuntu 26.04.1 LTS | Resolved the damaged Netplan configuration and associated networking issues. |
| Automation | Verified automatic diagnostic report generation through cron. |
| System Recovery | Successfully tested emergency and recovery environments. |

Although Apache functionality was restored on CentOS, the original failure scenario introduced by the troubleshooting script could not be conclusively identified. This limitation is documented in the lab report.

#### Project Deliverables

- Complete 62-page troubleshooting report
- Cross-distribution Bash diagnostic script
- System health investigation documentation
- Cron configuration and testing evidence
- Emergency and recovery mode procedures
- Supporting screenshots and technical references

[View Security Lab Part II](08_Security_Lab_p2/)

## Additional Technical Projects

### Network Information and Troubleshooting

Developed Bash scripts to support Linux network administration and troubleshooting.

- Network information dump script for collecting system and network configuration details.
- Interactive troubleshooting script providing diagnostic commands based on selected networking issues.
- Networking research and documentation covering Ubuntu and CentOS.

This project demonstrates practical experience with network configuration, connectivity testing, DNS, routing, and Bash scripting.

[View Networking and Bash Scripting Project](04_Networking_and_Bash/)

## Technical Skills Demonstrated

### Linux Administration

- Linux installation and configuration
- Virtual machine creation and cloning
- Package and repository management
- System updates and service management
- Systemd service administration
- System health monitoring
- CPU, memory, and storage diagnostics
- System log analysis
- Server troubleshooting and recovery
- Command-line administration

### Networking

- TCP/IP fundamentals
- IP addressing and routing
- DNS and DHCP
- Network interface configuration
- Netplan and NetworkManager
- Connectivity testing
- Network troubleshooting
- Network packet analysis

### Cybersecurity

- Linux firewall administration
- IPTables, nftables, and firewalld
- Network access controls
- IP-based and MAC-based traffic filtering
- Port forwarding and redirection
- SSH authentication monitoring
- Security monitoring
- DDoS mitigation and connection rate limiting
- Firewall rule ordering and troubleshooting
- Controlled security testing

### Scripting and Automation

- Bash scripting
- Conditional statements and loops
- Interactive command-line menus
- Regular expressions
- Automated system information collection
- Security monitoring scripts
- Cross-distribution diagnostic scripts
- Cron job scheduling
- Timestamped report generation
- Script testing and validation

### Technical Documentation

- Step-by-step implementation guides
- System and firewall configuration documentation
- Network architecture diagrams
- Testing and validation procedures
- Troubleshooting reports
- Research and technical citations
- GitHub repository management
- Documentation revision and improvement

## Coursework Revisions and Continuous Improvement

Several labs were revised based on instructor feedback to improve technical accuracy, documentation quality, and testing procedures.

| Lab | Improvements |
|---|---|
| Installs and Updates | Added practical application functionality testing and supporting documentation. |
| Sed Lab | Expanded command and regular expression explanations and implemented a Bash script addressing Questions 10A–10C. |
| Networking Lab | Expanded Ubuntu and CentOS networking research and improved supporting technical documentation. |

Both original and revised documentation are retained in their respective repository sections to demonstrate my learning progression, ability to incorporate feedback, and commitment to continuous improvement.

## Midterm Portfolio

My midterm portfolio highlights selected labs, screenshots, troubleshooting experiences, accomplishments, and technical skills developed during the first half of the course.

The portfolio represents my academic progress at the time of the midterm. Subsequent coursework, completed projects, and revisions are documented in their respective repository sections.

[View Midterm Portfolio](05_Midterm_Portfolio/)

## Key Lessons Learned

Throughout this course, I developed a greater appreciation for the importance of:

- Establishing system baselines before making configuration changes.
- Preserving original environments before performing potentially disruptive testing.
- Understanding commands and configuration changes rather than simply executing them.
- Verifying troubleshooting results instead of assuming an issue has been resolved.
- Recognizing differences between Linux distributions.
- Automating repetitive administrative and diagnostic tasks.
- Testing and validating security configurations.
- Documenting both successful outcomes and unresolved findings.
- Incorporating technical feedback into future work.

## Career Goals

As an IT support professional transitioning into cybersecurity, my goal is to continue strengthening my technical skills in Linux administration, networking, system administration, and infrastructure security.

I am focused on combining my professional IT experience with hands-on technical projects to develop practical skills in:

- Cybersecurity operations
- Infrastructure security
- Vulnerability management
- Security monitoring and analysis
- System administration
- Security automation

This repository represents an important step in my continued professional development and transition into cybersecurity.

## Academic Information

- **Institution:** Northern Essex Community College
- **Course:** CIS-245 Linux Administration
- **Semester:** Fall 2026
- **Purpose:** Academic coursework and professional technical portfolio

## Security and Testing Disclaimer

All security testing, firewall configuration, and system troubleshooting activities documented in this repository were conducted against authorized virtual machines within a controlled lab environment for educational purposes.

## GitHub Profile

[View My Other Technical Projects](https://github.com/jtechprojects)
