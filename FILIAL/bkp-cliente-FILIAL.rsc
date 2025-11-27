# nov/27/2025 10:31:52 by RouterOS 6.48.2
# software id = 
#
#
#
/interface pppoe-client
add add-default-route=yes disabled=no interface=ether1 name=pppoe-out1 \
    password=teste user=cliente3
/interface eoip
add local-address=100.64.2.255 mac-address=02:A8:71:B2:49:65 mtu=1500 name=\
    eoip-tunnel1-MATRIZ remote-address=100.80.2.255 tunnel-id=123
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/ip pool
add name=dhcp_pool0 ranges=192.168.10.2-192.168.10.254
/ip dhcp-server
add address-pool=dhcp_pool0 disabled=no interface=ether2 name=dhcp1
/ip address
add address=192.168.10.1/24 interface=ether2 network=192.168.10.0
add address=100.70.254.1/30 interface=eoip-tunnel1-MATRIZ network=\
    100.70.254.0
/ip dhcp-client
add disabled=no interface=ether1
/ip dhcp-server network
add address=192.168.10.0/24 dns-server=8.8.8.8 gateway=192.168.10.1
/ip firewall nat
add action=masquerade chain=srcnat
/ip route
add distance=1 dst-address=192.168.20.0/24 gateway=100.70.254.2
/system identity
set name=FILIAL
/system script
add dont-require-permissions=no name=BKP owner=admin policy=\
    ftp,reboot,read,write,policy,test,password,sniff,sensitive,romon source=\
    "export file=bkp-filial-vpn"
/tool romon
set enabled=yes
