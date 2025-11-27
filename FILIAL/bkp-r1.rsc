# nov/27/2025 07:23:36 by RouterOS 6.48.2
# software id = 
#
#
#
/interface ethernet
set [ find default-name=ether1 ] name=ether1-borda
set [ find default-name=ether2 ] name=ether2-r3
set [ find default-name=ether3 ] name=ether3-cliente
/interface list
add exclude=all include=all name=MNDP
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/ip pool
add name=PPOE ranges=100.64.0.0/24
/ppp profile
set *0 dns-server=8.8.8.8 local-address=100.64.254.2 rate-limit=500k/500k \
    remote-address=PPOE session-timeout=1d
/ip neighbor discovery-settings
set discover-interface-list=MNDP
/interface list member
add interface=ether1-borda list=MNDP
add interface=ether2-r3 list=MNDP
/interface pppoe-server server
add disabled=no interface=ether3-cliente service-name=eth3-PPOE
/ip address
add address=100.64.254.2/30 interface=ether1-borda network=100.64.254.0
add address=100.64.254.9/30 interface=ether2-r3 network=100.64.254.8
/ip dhcp-client
add disabled=no interface=ether1-borda
/ip route
add distance=1 gateway=100.64.254.1
add distance=1 dst-address=100.64.2.0/24 gateway=100.64.254.10
add distance=1 dst-address=100.80.2.0/24 gateway=100.64.254.1
/ip service
set telnet disabled=yes
set ftp disabled=yes
set ssh disabled=yes
set api disabled=yes
set api-ssl disabled=yes
/ppp secret
add name=cliente1 password=teste service=pppoe
/system clock
set time-zone-name=America/Sao_Paulo
/system identity
set name=Telecom-r1
/system ntp client
set enabled=yes primary-ntp=200.160.7.186 secondary-ntp=201.49.148.135
/system scheduler
add interval=1d name=bkp-automatico on-event=BKP policy=\
    ftp,reboot,read,write,policy,test,password,sniff,sensitive,romon \
    start-date=nov/21/2025 start-time=14:30:00
/system script
add dont-require-permissions=no name=BKP owner=Anderson policy=\
    ftp,reboot,read,write,policy,test,password,sniff,sensitive,romon source=\
    "export file=bkp-r1"
/tool romon
set enabled=yes
