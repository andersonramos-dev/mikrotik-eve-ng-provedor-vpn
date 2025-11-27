# Projeto de Roteamento MikroTik – Matriz, Filial, Provedores e VPN

Este projeto foi desenvolvido no EVE-NG utilizando roteadores MikroTik com o objetivo de simular um ambiente real composto por provedores, clientes, uma matriz, uma filial e comunicação remota por VPN. Toda a estrutura foi configurada usando **roteamento estático**, aplicando conceitos fundamentais de planejamento IP, links ponto a ponto e distribuição manual de rotas.

A topologia foi organizada com múltiplos segmentos, incluindo redes /24 para clientes e redes /30 para enlaces entre roteadores. Além das rotas estáticas, o laboratório também utiliza serviços como **PPPoE**, **DHCP** e **NTP em algums roteadores**, garantindo autenticação, entrega automática de endereços e sincronização de horário entre os dispositivos.

O cenário também inclui uma **VPN dedicada**, construída especificamente para conectar um computador da matriz a outro da filial, permitindo testes práticos de comunicação segura entre unidades distintas.

Este repositório contém:

- A imagem da **topologia completa**  
- Pastas separadas com configurações da **FILIAL** e **MATRIZ**  
- Arquivos de configuração gerados nos roteadores MikroTik (`.rsc`)  

Este projeto reforça conceitos essenciais de redes, incluindo roteamento estático, serviços essenciais, planejamento de endereçamento e comunicação segura por VPN.
