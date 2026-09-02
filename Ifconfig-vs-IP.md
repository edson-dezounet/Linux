## Listando as interfaces de rede

```bash
lshw -class network
```

## Configurando interfaces, rotas e verficando serviços rodando

| Comando antigo | Comando novo |
| ------- | ----- |
| arp | ip n (ip neighbor) |
| ifconfig | ip a (ip addr), ip link, ip -s (ip -stats) |
| iptunnel  | ip tunnel |
| iwconfig | iw |
| nameif | ip link, ifrename |
| netstat | ss, ip route (for netstat -r), ip -s link (for netstat -i), ip maddr (for netstat -g) |
| route | ip r (ip route) |

## Exemplos

```bash
# addr add Add an address
 ip addr add 192.168.1.1/24 dev em1

# addr del Delete an address
 ip addr del 192.168.1.1/24 dev em1

# route add Add an entry to the routing table
 ip route add default via 192.168.1.1 dev em1

# Add a default route (for all addresses) via the local gateway
# 192.168.1.1 that can be reached on device em1
# Add a route to 192.168.1.0/24 via the gateway at 192.168.1.1
ip route add 192.168.1.0/24 via 192.168.1.1


# link set Alter the status of the interface
# Bring em1 online
 ip link set em1 up

# Bring em1 offline
ip link set em1 down
 
# Set the MTU on em1 to 9000
ip link set em1 mtu 9000
 
# Enable promiscuous mode for em1
ip link set em1 promisc on
```

## Temporarily disables IPv6

```bash
sudo sysctl -w net.ipv6.conf.all.disable_ipv6=1
sudo sysctl -w net.ipv6.conf.default.disable_ipv6=1
sudo sysctl -w net.ipv6.conf.lo.disable_ipv6=1
```

`vim /etc/sysctl.conf`

```bash
net.ipv6.conf.all.disable_ipv6=1
net.ipv6.conf.default.disable_ipv6=1
net.ipv6.conf.lo.disable_ipv6=1
```

## For the settings to take effect use

```bash
sysctl -p
```

## Modificando o Grub

`vim  /etc/default/grub`

```bash
GRUB_CMDLINE_LINUX_DEFAULT="quiet splash ipv6.disable=1"
GRUB_CMDLINE_LINUX="ipv6.disable=1"
```

```bash
update-grub
```
