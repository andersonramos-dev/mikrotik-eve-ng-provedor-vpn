# nov/27/2025 10:55:06 by RouterOS 6.48.2
# software id = 
#
#
#
/interface pppoe-client
add add-default-route=yes disabled=no interface=ether1 name=pppoe-out2 \
    password=teste user=cliente3
/interface eoip
add local-address=100.80.2.255 mac-address=02:B9:90:3C:6B:71 mtu=1500 name=\
    eoip-tunnel1-FILIAL remote-address=100.64.2.255 tunnel-id=123
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/ip pool
add name=dhcp_pool3 ranges=192.168.20.2-192.168.20.254
/ip dhcp-server
add address-pool=dhcp_pool3 disabled=no interface=ether2 name=dhcp1
/ip address
add address=192.168.20.1/24 interface=ether2 network=192.168.20.0
add address=100.70.254.2/30 interface=eoip-tunnel1-FILIAL network=\
    100.70.254.0
/ip dhcp-client
add disabled=no interface=ether1
/ip dhcp-server network
add address=192.168.10.0/24 dns-server=8.8.8.8 gateway=192.168.10.1
add address=192.168.20.0/24 dns-server=8.8.8.8 gateway=192.168.20.1
/ip firewall nat
add action=masquerade chain=srcnat
/ip route
add distance=1 dst-address=192.168.10.0/24 gateway=100.70.254.1
/system identity
set name=MATRIZ
/system script
add dont-require-permissions=no name=BKP owner=admin policy=\
    ftp,reboot,read,write,policy,test,password,sniff,sensitive,romon source=\
    "export file=bkp-MATRIZ "
/tool romon
set enabled=yes
