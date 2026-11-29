# Linux Firewall Administration & DDoS Mitigation Lab

## Project Overview

This project demonstrates the implementation, configuration, testing, and troubleshooting of Linux-based firewalls in a controlled virtualized environment. I configured security controls across CentOS and Ubuntu servers to manage network traffic, restrict unauthorized access, protect network services, and mitigate excessive TCP connection attempts.

The project was completed as part of my CIS-245 Linux Administration coursework and provided hands-on experience with network security, firewall administration, packet analysis, and security troubleshooting.

## Project Objectives

- Configure and manage Linux firewall rules.
- Implement HTTP port forwarding using NAT.
- Manage access to web, database, and SSH services.
- Implement IP and MAC address filtering.
- Restrict Telnet and ICMP echo requests.
- Develop Bash scripts for SSH access restrictions.
- Implement and test connection-rate-based DDoS mitigation.
- Analyze network traffic using Wireshark and tcpdump.
- Preserve and document firewall configurations.

## Lab Environment

| Component | CentOS Server | Ubuntu Server |
|---|---|---|
| Operating System | CentOS Stream 10 | Ubuntu |
| Virtualization | VirtualBox | VirtualBox |
| IP Address | 10.0.0.107 | 10.0.0.61 |
| Firewall | firewalld / nftables | iptables |
| Web Server | Apache | Apache |
| HTTP Port | 8080 | 8080 |
| Database Port | 3306 | 3306 |
| SSH Port | 22 | 22 |

## Network Architecture

```mermaid
flowchart LR
    A["CentOS Server<br/>10.0.0.107<br/><br/>Firewall: firewalld / nftables<br/><br/>HTTP 80 to 8080<br/>SSH 22<br/>MySQL 3306"]

    B["Ubuntu Server<br/>10.0.0.61<br/><br/>Firewall: iptables<br/><br/>HTTP 80 to 8080<br/>SSH 22<br/>MySQL 3306"]

    A <-->|Cross-server testing| B
```

Both CentOS and Ubuntu virtual machines operated as independent firewall targets and testing systems. Bidirectional testing was performed to validate firewall rules, network access controls, port forwarding, and DDoS mitigation. All security testing was conducted exclusively against authorized systems within the controlled lab environment.

## Tools and Technologies

- Linux — CentOS and Ubuntu
- Oracle VirtualBox
- iptables
- nftables
- firewalld
- Wireshark
- tcpdump
- Apache HTTP Server
- ApacheBench
- Bash scripting
- Netcat
- cURL
- SSH
- WinSCP

## Firewall Implementation

The following security controls were implemented and tested across both servers.

| Security Control | Purpose |
|---|---|
| HTTP Port Forwarding | Redirect incoming TCP port 80 traffic to port 8080 |
| MySQL Access | Permit database connections on TCP port 3306 |
| SSH Access | Manage incoming and outgoing SSH connections |
| SSH Denial Scripts | Automate temporary SSH access restrictions |
| IP Filtering | Allow and block traffic from specific IP addresses |
| MAC Filtering | Allow and block traffic based on source MAC addresses |
| Telnet Blocking | Drop incoming TCP port 23 traffic |
| ICMP Filtering | Block incoming IPv4 echo requests |
| Connection Rate Limiting | Drop excessive TCP SYN packets targeting the web server |
| Firewall Persistence | Save firewall configurations for future system startup |

Temporary denial rules were removed after testing to restore required connectivity. Not all tested rules were retained in the final configuration.

## DDoS Mitigation

I implemented connection-rate-based protection to reduce the impact of excessive TCP connection attempts targeting both Apache web servers.

The final protection used the following specifications:

- Threshold: 5 TCP SYN packets per second per source IP.
- Burst allowance: 5 packets.
- Protected service: TCP port 8080, including redirected HTTP traffic.
- Firewall action: DROP.
- Testing tool: ApacheBench.
- Traffic analysis: Wireshark and tcpdump.

### Ubuntu Implementation

Ubuntu used the iptables hashlimit extension to identify and drop excessive TCP SYN packets.

```bash
sudo iptables -I INPUT 1 -p tcp --syn --dport 8080 \
-m hashlimit --hashlimit-above 5/second \
--hashlimit-burst 5 --hashlimit-mode srcip \
--hashlimit-name http_limit -j DROP
```

### CentOS Implementation

CentOS initially used a firewalld rich rule for rate limiting. After discovering that redirected HTTP traffic bypassed the initial protection, I implemented an iptables-compatible direct rule through firewalld.

```bash
sudo firewall-cmd --direct --add-rule ipv4 filter INPUT 0 \
-p tcp --syn --dport 8080 \
-m hashlimit --hashlimit-above 5/second \
--hashlimit-burst 5 --hashlimit-mode srcip \
--hashlimit-name http_limit -j DROP
```

## Troubleshooting and Problem Resolution

One of the most significant challenges encountered during this project was identifying why the initial CentOS rate-limiting rule did not restrict HTTP traffic redirected from port 80 to port 8080.

### Problem

ApacheBench testing showed that redirected HTTP traffic was bypassing the initial firewalld rate-limiting rule.

### Investigation

I inspected the nftables INPUT chain and discovered that destination NAT traffic was accepted before the public-zone firewall rules were evaluated.

### Resolution

I implemented a direct iptables-compatible rule through firewalld that evaluated excessive TCP SYN packets before the existing DNAT acceptance rule.

### Validation

After implementing the correction, I repeated the benchmark and verified that the firewall successfully dropped excessive TCP SYN packets.

This troubleshooting process demonstrated the importance of firewall rule ordering, NAT processing, packet flow, and validating security controls rather than assuming that a configured rule is effective.

## Testing and Validation

Firewall configurations were validated using service connectivity tests, packet captures, firewall counters, and controlled HTTP benchmarks.

| Test | Result |
|---|---|
| HTTP Port Forwarding | Successful |
| MySQL Connectivity | Successful |
| SSH Connectivity | Successful |
| Temporary SSH Blocking | Successful |
| IP Address Blocking | Successful |
| MAC Address Blocking | Successful |
| Telnet Blocking | Successful |
| ICMP Echo Request Blocking | Successful |
| Initial Below-Threshold HTTP Traffic | Successful |
| Excessive TCP SYN Packet Dropping | Successful |
| Saved Firewall Configuration Verification | Successful |

### Final DDoS Mitigation Results

| Metric | CentOS | Ubuntu |
|---|---|---|
| HTTP Requests | 10 | 10 |
| Concurrent Requests | 10 | 10 |
| Dropped Packets | 15 | 15 |
| Dropped Bytes | 900 | 900 |
| Benchmark Duration | 1.041 seconds | 1.046 seconds |

Both servers demonstrated successful packet dropping during controlled connection-rate testing. HTTP requests eventually completed because TCP retransmissions allowed delayed connections to be established.

## Project Limitations

- Testing simulated excessive connection attempts rather than an actual distributed denial-of-service attack.
- Per-source rate limiting does not provide complete protection against distributed attacks.
- CentOS used firewalld and nftables alongside an iptables-compatible direct rule.
- The firewalld direct interface is deprecated.
- A separate Wireshark capture was not collected after the final CentOS DDoS correction.
- Saved firewall configurations were verified but were not tested through an additional reboot.
- CentOS IP and MAC allow rules were tested but were not retained in the final configuration.
- The Ubuntu MAC allow rule was not independently validated through its rule counter.
- Ubuntu retained default ACCEPT policies, so its explicit allow rules did not establish an exclusive allowlist.

## Skills Demonstrated

- Linux System Administration
- Network Security
- Firewall Configuration and Management
- Network Address Translation (NAT)
- TCP/IP Networking
- Network Traffic Analysis
- Packet Capture Analysis
- Access Control
- DDoS Mitigation Fundamentals
- Bash Scripting
- Security Troubleshooting
- Technical Documentation
- Security Control Validation

## Project Documentation

### Lab Reports

- [Firewall Implementation](documentation/ip_tableslab.pdf) — Configuration commands, explanations, screenshots, and testing procedures.
- [Firewall Rules Documentation](documentation/firewall_rules.pdf) — Original and updated firewall configurations and modification history.
- [DDoS Protection Report](documentation/DDOS_protection_report.pdf) — Protection specifications, troubleshooting, implementation, and benchmark results.

### Firewall Rulesets

- [CentOS Original Ruleset](rulesets/centos_nft_baseline.txt)
- [CentOS Final Ruleset](rulesets/centos_nft_final.txt)
- [Ubuntu Final Ruleset](rulesets/ubuntu_iptables_final.txt)

The original Ubuntu nftables baseline was empty because no nftables rules were configured at the time of capture.

### Bash Scripts

- [CentOS SSH Denial Script](scripts/centos_deny_ssh.sh)
- [Ubuntu SSH Denial Script](scripts/ubuntu_deny_ssh.sh)

### Testing Evidence

Terminal screenshots, Wireshark analysis, firewall counters, and benchmark results are included in the project PDF documentation.

## Lessons Learned

Through this project, I gained practical experience configuring Linux firewalls and understanding how firewall rules interact with network traffic. I learned how rule ordering, NAT, connection tracking, and firewall backends can affect the effectiveness of security controls.

I also strengthened my ability to investigate unexpected network behavior, analyze packet captures, interpret firewall counters, and validate security configurations through controlled testing.

## References

- [iptables Manual](https://man7.org/linux/man-pages/man8/iptables.8.html)
- [iptables Extensions Manual](https://man7.org/linux/man-pages/man8/iptables-extensions.8.html)
- [nftables Documentation](https://wiki.nftables.org/wiki-nftables/index.php/Main_Page)
- [firewalld Documentation](https://firewalld.org/documentation/)
- [Wireshark User Guide](https://www.wireshark.org/docs/wsug_html_chunked/)
- [ApacheBench Documentation](https://httpd.apache.org/docs/2.4/programs/ab.html)
- [cURL Documentation](https://curl.se/docs/manpage.html)

---

**Project Category:** Cybersecurity | Network Security | Linux Administration

**Project Status:** Implementation and testing completed in a controlled lab environment.
