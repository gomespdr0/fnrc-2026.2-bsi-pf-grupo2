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

> **Validação em sala.** O hostname, o `/etc/hosts` e o machine-id das 8 VMs foram
> demonstrados no laboratório, na entrega do projeto em sala, e o professor Alaelson
> Jatobá conferiu e aceitou o resultado. Dessa sessão ficou salvo o log do script de
> validação da `g2-pc3-vm2`
> ([`validacao/validacao-g2-pc3-vm2.txt`](validacao/validacao-g2-pc3-vm2.txt)).

Trecho do log da `g2-pc3-vm2` (seções 2 e 3):

```text
→ 2. Hostname
[PASSOU] Hostname é o FQDN g2-pc3-vm2.grupo2.bsi-26-2.maceio.lab
[PASSOU] /etc/hostname contém g2-pc3-vm2.grupo2.bsi-26-2.maceio.lab

→ 3. /etc/hosts e resolução de nomes
[PASSOU] Linha 127.0.1.1 aponta para g2-pc3-vm2.grupo2.bsi-26-2.maceio.lab
[PASSOU] /etc/hosts: 192.168.26.33  g2-pc1-vm1.grupo2.bsi-26-2.maceio.lab  g2-pc1-vm1
[PASSOU] getent hosts g2-pc1-vm1 -> 192.168.26.33
[PASSOU] getent hosts g2-pc1-vm1.grupo2.bsi-26-2.maceio.lab -> 192.168.26.33
...
[PASSOU] /etc/hosts: 192.168.26.40  g2-pc4-vm2.grupo2.bsi-26-2.maceio.lab  g2-pc4-vm2
[PASSOU] getent hosts g2-pc4-vm2 -> 192.168.26.40
[PASSOU] getent hosts g2-pc4-vm2.grupo2.bsi-26-2.maceio.lab -> 192.168.26.40
```

As 8 entradas do `/etc/hosts` e a resolução pelo apelido e pelo FQDN passaram;
a saída completa está no log.

- [x] Hostname, `/etc/hostname` e `/etc/hosts`: log da `g2-pc3-vm2`
- [x] Hostname e `/etc/hosts` nas demais VMs: conferidos pelo professor na entrega em sala
- [x] `cat /etc/machine-id` nas 8 VMs, todos diferentes: conferido pelo professor na entrega em sala
