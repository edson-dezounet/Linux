# Hardening em Linux: frameworks, ferramentas e validações

## 1. Frameworks e benchmarks

| Framework | O que é | Quando usar |
|---|---|---|
| **CIS Benchmarks** | Guias de configuração para cada distribuição (RHEL, Ubuntu, Debian, SUSE, Amazon Linux). Têm dois níveis: o Level 1 é básico e de baixo impacto, o Level 2 é mais restritivo. | É o ponto de partida mais comum e o padrão de fato do mercado. |
| **CIS Controls v8** | Controles de segurança em nível organizacional. O controle 4 trata de configuração segura. | Serve para justificar o programa de hardening para a gestão. |
| **DISA STIG** | Guias do Departamento de Defesa dos EUA, mais rígidos que o CIS. | Ambientes regulados ou de alta criticidade. |
| **ANSSI BP-028** | Recomendações da agência francesa para GNU/Linux, em quatro níveis (minimal, intermediário, reforçado, alto). | Boa referência técnica, com foco em kernel e boot. |
| **BSI IT-Grundschutz** (módulo SYS.1.3) | Padrão alemão para servidores Unix. | Complementa o CIS. |
| **NIST SP 800-53 / 800-123 / 800-70** | Catálogo de controles, guia de segurança de servidores e o National Checklist Program. | Mapeamento de conformidade. |
| **KSPP** (Kernel Self Protection Project) | Opções recomendadas de kernel e sysctl. | Hardening profundo do kernel. |
| **MITRE ATT&CK (Linux) / D3FEND** | Técnicas de ataque e as defesas correspondentes. | Priorizar controles com base em ameaças reais. |
| **PCI DSS 4.0, ISO 27001 (Anexo A 8.9), HIPAA, LGPD (art. 46)** | Normas de conformidade que exigem configuração segura, mas não dizem como fazê-la. | Na prática, costumam ser atendidas aplicando CIS ou STIG. |

Na prática, a maioria das empresas adota o **CIS Level 1** como baseline, aplica Level 2 ou STIG nos servidores críticos e documenta as exceções.

## 2. Ferramentas

### Auditoria e conformidade
- **OpenSCAP + SCAP Security Guide (ComplianceAsCode)**: avalia e corrige com perfis prontos de CIS, STIG, ANSSI, PCI-DSS e HIPAA, e gera relatórios em HTML. É gratuito e vem integrado ao RHEL.
- **Lynis**: auditoria rápida e sem agente, que dá um "hardening index". Funciona bem para ter uma visão geral inicial.
- **CIS-CAT Lite/Pro**: o avaliador oficial do CIS.
- **Chef InSpec + DevSec Baselines**: conformidade escrita como código, com testes legíveis.
- **Ubuntu Security Guide (USG)**: aplica e audita CIS e STIG no Ubuntu Pro.
- **kernel-hardening-checker** (a13xp0p0v): confere a configuração do kernel, a linha de comando de boot e os sysctl.
- **ssh-audit**: analisa algoritmos e configuração do SSH.
- **docker-bench-security / kube-bench**: aplicam o CIS a Docker e Kubernetes.

### Remediação e automação
- **Ansible Lockdown** (roles `RHEL9-CIS`, `UBUNTU22-CIS`, `RHEL9-STIG` e outras) e **dev-sec/ansible-collection-hardening**.
- **OpenSCAP `--remediate`**, que também gera playbooks Ansible e scripts bash.
- **Packer + Image Builder** para criar golden images já endurecidas.
- Puppet, Chef ou Salt, se algum deles já fizer parte da sua stack.

### Monitoramento contínuo e detecção
- **Wazuh**: módulo SCA com políticas CIS, monitoramento de integridade de arquivos (FIM), detecção de vulnerabilidades e SIEM. Cobre muita coisa e é gratuito.
- **osquery + Fleet**: permite consultar o estado das máquinas com SQL e detectar drift de configuração.
- **auditd** (com regras do CIS ou do Neo23x0/auditd), **AIDE** e **Tripwire** para integridade.
- **Falco, Tetragon e Tracee**: detecção em tempo de execução com eBPF.
- **CrowdSec ou fail2ban** contra força bruta.

### Vulnerabilidades
- **OpenVAS/Greenbone, Nessus e Qualys** para scan de rede e de host.
- **Vuls, Trivy e Grype** para pacotes e imagens.

### Controles nativos que devem estar ativos
SELinux ou AppArmor, nftables/firewalld, seccomp, fapolicyd (allowlisting), USBGuard e `systemd` sandboxing.

## 3. Validações nas máquinas

### Boot e disco
- `/tmp`, `/var/tmp` e `/dev/shm` montados com `nodev,nosuid,noexec`. Verificar com `findmnt -o TARGET,OPTIONS`.
- Partições separadas para `/var`, `/var/log`, `/var/log/audit` e `/home`.
- Senha no GRUB, Secure Boot ativo (`mokutil --sb-state`) e LUKS em laptops e VMs sensíveis.

### Kernel (sysctl)
```bash
sysctl kernel.kptr_restrict           # 2
sysctl kernel.dmesg_restrict          # 1
sysctl kernel.yama.ptrace_scope       # >=1
sysctl kernel.unprivileged_bpf_disabled  # 1
sysctl kernel.randomize_va_space      # 2
sysctl fs.suid_dumpable               # 0
sysctl fs.protected_symlinks fs.protected_hardlinks  # 1
sysctl net.ipv4.ip_forward            # 0 (se não for roteador)
sysctl net.ipv4.conf.all.accept_redirects net.ipv4.conf.all.send_redirects  # 0
sysctl net.ipv4.conf.all.rp_filter    # 1
sysctl net.ipv4.tcp_syncookies        # 1
```
Também vale bloquear módulos sem uso (`cramfs`, `udf`, `usb-storage`, `dccp`, `sctp`, `rds`, `tipc`) via `/etc/modprobe.d/`.

### Contas e autenticação
```bash
awk -F: '$3==0' /etc/passwd             # só root deve ter UID 0
awk -F: '$2==""' /etc/shadow            # nenhuma senha vazia
grep -r NOPASSWD /etc/sudoers*          # revisar
```
- A política de senha deve passar por `pam_pwquality` e o bloqueio de tentativas por `pam_faillock`.
- A umask deve ser `027`, o sudo deve ter `Defaults use_pty` e `logfile`, e contas de serviço devem usar o shell `nologin`.

### SSH (`sshd -T`)
- `PermitRootLogin no` e `PasswordAuthentication no` (somente chaves ou MFA).
- `MaxAuthTries 4`, `X11Forwarding no`, `AllowGroups` restrito e `LoginGraceTime 60`.
- Somente algoritmos modernos, conferidos com `ssh-audit localhost`.

### Serviços e rede
- `ss -tulpn` para listar portas abertas. Toda porta aberta precisa ter um motivo.
- `systemctl list-unit-files --state=enabled` para desabilitar o que não for necessário.
- `systemd-analyze security` para ver a nota de exposição de cada serviço.
- Firewall com política padrão de bloqueio: `nft list ruleset` ou `firewall-cmd --list-all`.

### Arquivos e permissões
```bash
find / -xdev \( -perm -4000 -o -perm -2000 \) -type f 2>/dev/null   # SUID/SGID
find / -xdev -type f -perm -0002 2>/dev/null                         # world-writable
find / -xdev \( -nouser -o -nogroup \) 2>/dev/null                   # sem dono
stat -c '%a %U %n' /etc/shadow /etc/passwd /etc/crontab
```

### Logs e auditoria
- `auditd` ativo, com regras para `execve` de root, alterações em `/etc/passwd`, `/etc/sudoers` e `/etc/ssh`, mudanças de hora e carga de módulos. Verificar com `auditctl -l`.
- journald persistente, envio de logs para um servidor remoto (SIEM) e hora sincronizada com chrony.
- AIDE inicializado e executado periodicamente.

### Atualizações e MAC
- Atualizações automáticas de segurança (`unattended-upgrades` ou `dnf-automatic`), sem reboot de kernel pendente (`needs-restarting -r`).
- SELinux em `Enforcing` (`getenforce`) ou perfis AppArmor em modo enforce (`aa-status`).

## 4. Fluxo sugerido
1. **Inventário**: distribuições, versões e função de cada máquina.
2. **Baseline**: CIS Level 1, com exceções documentadas.
3. **Auditoria inicial**: OpenSCAP ou Lynis para medir o estado atual.
4. **Remediação automatizada**: Ansible Lockdown, testando primeiro em homologação, porque alguns controles podem quebrar aplicações.
5. **Golden image**: máquinas novas já nascem endurecidas.
6. **Monitoramento contínuo**: Wazuh SCA ou osquery para detectar drift, mais scans de vulnerabilidade periódicos.
7. **Revisão**: nova auditoria a cada ciclo, com o score acompanhado ao longo do tempo.

## Referências
- [CIS Benchmarks](https://www.cisecurity.org/cis-benchmarks)
- [DISA STIGs](https://public.cyber.mil/stigs/)
- [ComplianceAsCode](https://github.com/ComplianceAsCode/content)
- [ANSSI BP-028](https://cyber.gouv.fr/publications/recommandations-de-securite-relatives-un-systeme-gnulinux)
- [KSPP Recommended Settings](https://kspp.github.io/Recommended_Settings)
- [Ansible Lockdown](https://github.com/ansible-lockdown)
- [DevSec Hardening Framework](https://dev-sec.io/)
- [Lynis](https://cisofy.com/lynis/)
- [Wazuh](https://wazuh.com/)
