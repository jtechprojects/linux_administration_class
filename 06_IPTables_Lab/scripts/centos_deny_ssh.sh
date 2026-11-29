# !/bin/bash

# Block incoming SSH connections from Ubuntu
firewall-cmd --add-rich-rule='rule family="ipv4" source address="10.0.0.61" service name="ssh" drop'
