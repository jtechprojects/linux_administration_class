# !/bin/bash

# Block incoming SSH connections from CentOS
iptables -I INPUT 1 -p tcp -s 10.0.0.107 --dport 22 -j DROP

