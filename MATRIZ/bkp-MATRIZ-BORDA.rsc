# nov/27/2025 07:48:09 by RouterOS 6.48.2
# software id = 
#
#
#
/interface ethernet
set [ find default-name=ether2 ] name=ether2-R3
set [ find default-name=ether3 ] name=ether3-R2
/interface list
add exclude=all include=all name=MNDP
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/ip neighbor discovery-settings
set discover-interface-list=!dynamic
/interface list member
add interface=ether3-R2 list=MNDP
add interface=ether2-R3 list=MNDP
/ip address
add address=100.80.254.1/30 interface=ether3-R2 network=100.80.254.0
add address=100.80.254.5/30 interface=ether2-R3 network=100.80.254.4
add address=100.80.254.22/30 interface=ether4 network=100.80.254.20
/ip dhcp-client
add disabled=no interface=ether1
/ip firewall nat
add action=masquerade chain=srcnat
/ip route
add distance=1 dst-address=100.64.2.0/24 gateway=100.80.254.21
add distance=1 dst-address=100.80.0.0/24 gateway=100.80.254.2
add distance=1 dst-address=100.80.1.0/24 gateway=100.80.254.6
add distance=1 dst-address=100.80.2.0/24 gateway=100.80.254.2
add disabled=yes distance=1 dst-address=100.80.2.0/24 gateway=100.80.254.6
add distance=1 dst-address=100.80.254.8/30 gateway=100.80.254.2
add distance=1 dst-address=100.80.254.12/30 gateway=100.80.254.6
/ip service
set telnet disabled=yes
set ftp disabled=yes
set ssh disabled=yes
set api disabled=yes
set api-ssl disabled=yes
/system clock
set time-zone-name=America/Sao_Paulo
/system identity
set name=Telenet-Borda
/system ntp client
set enabled=yes primary-ntp=200.160.7.186 secondary-ntp=201.49.148.135
/system scheduler
add interval=1d name=bkp-automatico on-event=BKP policy=\
    ftp,reboot,read,write,policy,test,password,sniff,sensitive,romon \
    start-date=nov/21/2025 start-time=14:20:33
/system script
add dont-require-permissions=no name=BKP owner=admin policy=\
    ftp,reboot,read,write,policy,test,password,sniff,sensitive,romon source=\
    "export file=bkp-MATRIZ\r\
    \n"
/tool graphing interface
add
/tool romon
set enabled=yes
