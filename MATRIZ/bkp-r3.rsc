# nov/27/2025 10:51:05 by RouterOS 6.48.2
# software id = 
#
#
#
/interface ethernet
set [ find default-name=ether1 ] name=ether1-r1
set [ find default-name=ether2 ] name=ether2-r2
set [ find default-name=ether4 ] name=ether4-cliente
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/ip pool
add name=pppoe ranges=100.80.2.0/24
/ppp profile
set *0 dns-server=8.8.8.8 local-address=100.80.254.10 remote-address=pppoe
/interface pppoe-server server
add disabled=no interface=ether4-cliente service-name=service1
/ip address
add address=100.80.254.10/30 interface=ether1-r1 network=100.80.254.8
add address=100.80.254.14/30 interface=ether2-r2 network=100.80.254.12
/ip dhcp-client
add disabled=no interface=ether1-r1
/ip route
add check-gateway=ping distance=1 gateway=100.80.254.9
add check-gateway=ping disabled=yes distance=1 gateway=100.80.254.13
add distance=1 dst-address=100.64.2.0/24 gateway=100.80.254.9
/ppp secret
add name=cliente3 password=teste service=pppoe
/system identity
set name=Telnet-r3
/system script
add dont-require-permissions=no name=BKP owner=admin policy=\
    ftp,reboot,read,write,policy,test,password,sniff,sensitive,romon source=\
    "export file=bkp-r3"
/tool romon
set enabled=yes
