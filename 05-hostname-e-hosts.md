# 05 — Hostname, FQDN e `/etc/hosts`

## 1. Hostname

Em cada VM, com o nome da própria máquina (exemplo da VM1):

```bash
sudo hostnamectl set-hostname g2-pc1-vm1.grupo2.bsi-26-2.maceio.lab
hostname
hostname -s
cat /etc/hostname
```

O hostname só usa letras minúsculas, números e hífen (sem `_`).

## 2. `/etc/hosts`

O bloco de [`configs/hosts`](configs/hosts) é acrescentado ao final do arquivo em
**todas as 8 VMs**:

```bash
sudo nano /etc/hosts
```

A linha `127.0.1.1` aponta para a própria VM (exemplo da VM1):

```text
127.0.1.1    g2-pc1-vm1.grupo2.bsi-26-2.maceio.lab    g2-pc1-vm1
```

## 3. Identidade das VMs importadas ou clonadas

```bash
sudo rm -f /etc/machine-id /var/lib/dbus/machine-id
sudo systemd-machine-id-setup
sudo ln -sf /etc/machine-id /var/lib/dbus/machine-id
sudo rm -f /etc/ssh/ssh_host_*
sudo ssh-keygen -A
sudo reboot
```

## 4. Conferência

```bash
getent hosts g2-pc4-vm2
cat /etc/machine-id
```

## 5. Evidências

> Pendente: colar as saídas e inserir as capturas.

- [ ] `hostname` e `cat /etc/hostname`: `imagens/g2-pc1-vm1_hostname.png`
- [ ] `cat /etc/hosts`: `imagens/g2-pc1-vm1_hosts.png`
- [ ] `cat /etc/machine-id` nas 8 VMs, todos diferentes
