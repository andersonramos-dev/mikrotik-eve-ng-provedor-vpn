# nov/27/2025 07:26:46 by RouterOS 6.48.2
# software id = 
#
#
#
/interface ethernet
set [ find default-name=ether1 ] name=ether1-r1
set [ find default-name=ether2 ] name=ether2-r2
set [ find default-name=ether4 ] name=ether4-cliente
/interface list
add exclude=all include=all name=MNDP
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/ip pool
add name=pppoe ranges=100.64.2.0/24
/ppp profile
set *0 dns-server=8.8.8.8 local-address=100.64.254.10 remote-address=pppoe
/ip neighbor discovery-settings
set discover-interface-list=!dynamic
/interface list member
add interface=ether1-r1 list=MNDP
add interface=ether2-r2 list=MNDP
/interface pppoe-server server
add disabled=no interface=ether4-cliente service-name=service
/ip address
add address=100.64.254.10/30 interface=ether1-r1 network=100.64.254.8
add address=100.64.254.14/30 interface=ether2-r2 network=100.64.254.12
/ip dhcp-client
add disabled=no interface=ether1-r1
/ip route
add distance=1 gateway=100.64.254.9
add check-gateway=ping disabled=yes distance=1 gateway=100.64.254.13
add distance=1 dst-address=100.80.2.0/24 gateway=100.64.254.9
/ip service
set telnet disabled=yes
set ftp disabled=yes
set ssh disabled=yes
set api disabled=yes
set api-ssl disabled=yes
/ppp secret
add name=cliente3 password=teste service=pppoe
/system clock
set time-zone-name=America/Sao_Paulo
/system identity
set name=Telecom-r3
/system ntp client
set enabled=yes primary-ntp=200.160.7.186 secondary-ntp=201.49.148.135
/system scheduler
add interval=1d name=bkp-automatico on-event=BKP policy=\
    ftp,reboot,read,write,policy,test,password,sniff,sensitive,romon \
    start-date=nov/23/2025 start-time=15:00:00
/system script
add dont-require-permissions=no name=BKP owner=admin policy=\
    ftp,reboot,read,write,policy,test,password,sniff,sensitive,romon source=\
    "export file=bkp-r3"
/tool romon
set enabled=yes
