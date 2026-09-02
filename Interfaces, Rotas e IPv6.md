## Configurando interfaces, rotas e desabilitando o IPv6

### Listando as interfaces de rede

```bash
lshw -class network
```

### Configurando interfaces, rotas e verficando serviços rodando

| Comando antigo | Comando novo |
| ------- | ----- |
| arp | ip n (ip neighbor) |
| ifconfig | ip a (ip addr), ip link, ip -s (ip -stats) |
| iptunnel  | ip tunnel |
| iwconfig | iw |
| nameif | ip link, ifrename |
| netstat | ss, ip route (for netstat -r), ip -s link (for netstat -i), ip maddr (for netstat -g) |
| route | ip r (ip route) |

### Exemplos

```bash
# Configurando o IP na interface em1
 ip addr add 192.168.1.1/24 dev em1

# Removendo o IP da interface em1
 ip addr del 192.168.1.1/24 dev em1

# Adicionando a rota default vai interface em1
 ip route add default via 192.168.1.1 dev em1

# Adicionando rota para outra rede por meio de um interface diferente
ip route add 192.168.1.0/24 via 10.10.1.1


# Alternado o status UP/DOWN das interfaces
ip link set em1 up
ip link set em1 down
 
# Configurando o tamanho do MTU
ip link set em1 mtu 9000
 
# Permitindo o uso de sniffers na interface
ip link set em1 promisc on
```

### Desabilitando IPv6

```bash
sudo sysctl -w net.ipv6.conf.all.disable_ipv6=1
sudo sysctl -w net.ipv6.conf.default.disable_ipv6=1
sudo sysctl -w net.ipv6.conf.lo.disable_ipv6=1
```

```bash
vim /etc/sysctl.conf
```

```bash
net.ipv6.conf.all.disable_ipv6=1
net.ipv6.conf.default.disable_ipv6=1
net.ipv6.conf.lo.disable_ipv6=1
```

### Para aplicar as configurações via CLI

```bash
sysctl -p
```

### Modificando o Grub para não carregar o IPv6

```bash
vim  /etc/default/grub
```

```bash
GRUB_CMDLINE_LINUX_DEFAULT="quiet splash ipv6.disable=1"
GRUB_CMDLINE_LINUX="ipv6.disable=1"
```

```bash
update-grub
```
