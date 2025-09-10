
Make it executable: 


chmod +x ip_scanner.sh



#Use 

./ip_scanner.sh 192.168.1




##Features:

Use ping to check for live hosts.

Scans from .1 to .254.

Easy to modify for specific ranges.



##Optional Enhancements 


Use nmap for faster scanning or more info:

nmap -sn 192.168.1.0/24


Add parallelization using background jobs for speed:

ping -c 1 -W 1 "$IP" &  # with job control

