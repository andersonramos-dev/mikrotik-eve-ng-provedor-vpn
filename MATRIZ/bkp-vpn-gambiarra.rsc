# nov/27/2025 11:02:38 by RouterOS 6.48.2
# software id = 
#
#
#
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/ip address
add address=100.64.254.17/30 interface=ether1 network=100.64.254.16
add address=100.80.254.21/30 interface=ether2 network=100.80.254.20
/ip dhcp-client
add disabled=no interface=ether1
/ip firewall nat
add action=masquerade chain=srcnat
/ip route
add distance=1 dst-address=100.64.2.0/24 gateway=100.64.254.18
add distance=1 dst-address=100.80.2.0/24 gateway=100.80.254.22
/system identity
set name=GambiarraVPN
/system script
add dont-require-permissions=no name=BKP owner=admin policy=\
    ftp,reboot,read,write,policy,test,password,sniff,sensitive,romon source=\
    "export file=bkp-vpn-gambiarra"
/tool romon
set enabled=yes
