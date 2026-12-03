## Exibindo atividades

```bash
journalctl -u cron.service
```

## Timezone

```bash
timedatectl
timedatectl list-timezones
timedatectl set-timezone America/Sao_Paulo
ls -l /etc/localtime
```

## SnmpWalk

```bash
snmpwalk -v1 -c public 10.10.1.254
snmpwalk -v2c -c Z@BB1XMonitor 10.10.1.254

snmpwalk -v3  -l authPriv -u zabbix -a SHA -A "teste@666" -x AES -X "teste1357" 10.10.1.254
snmpwalk -v3 -u zabbix  -l authNoPriv -a SHA -A TESTE666 10.10.1.254
snmpwalk -v3 -u monitoramento -l authPriv -a SHA384 -A TESTE666$#@1357 -x AES256 -X TESTE666$#@1357 10.10.1.254
```

## Habilitando a autenticação via fingerprint para usar o sudo com digital no Ubuntu

```bash
sudo apt update
sudo apt install fprintd libpam-fprintd

fprintd-enroll
pam-auth-update
 Select “Fingerprint authentication”, navigate to OK with Tab, and press the space bar to save the configuration.
```

## Cache DNS

```bash
rndc flush && rndc reload && rndc dumpdb -cache
```

## FOR - Exemplos

```bash
for a in {1..10}; do curl https://<URL>/; sleep 2; done

for ((i=1;i<=10;i++)); do echo $i; done
```

## CURL - Exemplos

```bash
curl https://ipinfo.io/8.8.8.8
```
