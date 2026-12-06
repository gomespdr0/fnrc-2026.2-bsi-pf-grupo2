# 04 — Placa em Ponte e IP estático (Netplan)

## 1. VirtualBox

Com a VM desligada: **Configurações → Rede → Adaptador 1 → Conectado a: Placa em
Ponte**, selecionando a placa de rede física (Ethernet) do PC.

## 2. Netplan

A rede do grupo não tem gateway: o arquivo não tem `routes` nem `nameservers`.
Arquivos prontos em [`configs/netplan/`](configs/netplan/), um por VM.

| VM | Arquivo | Endereço |
|----|---------|----------|
| g2-pc1-vm1 | `g2-pc1-vm1.yaml` | 192.168.26.33/28 |
| g2-pc1-vm2 | `g2-pc1-vm2.yaml` | 192.168.26.34/28 |
| g2-pc2-vm1 | `g2-pc2-vm1.yaml` | 192.168.26.35/28 |
| g2-pc2-vm2 | `g2-pc2-vm2.yaml` | 192.168.26.36/28 |
| g2-pc3-vm1 | `g2-pc3-vm1.yaml` | 192.168.26.37/28 |
| g2-pc3-vm2 | `g2-pc3-vm2.yaml` | 192.168.26.38/28 |
| g2-pc4-vm1 | `g2-pc4-vm1.yaml` | 192.168.26.39/28 |
| g2-pc4-vm2 | `g2-pc4-vm2.yaml` | 192.168.26.40/28 |

Modelo (VM1):

```yaml
network:
  version: 2
  renderer: networkd
  ethernets:
    enp0s3:
      dhcp4: false
      addresses:
        - 192.168.26.33/28
```

Em VMs importadas ou clonadas, o conteúdo do arquivo é **substituído por inteiro**,
para que não sobrem as linhas `match: macaddress` e `set-name`.

## 3. Aplicação e conferência

```bash
ls /etc/netplan/
sudo nano /etc/netplan/00-installer-config.yaml
sudo netplan apply
ip -4 addr show enp0s3
ip route
```

Esperado: `192.168.26.33/28` na `enp0s3` e a rota `192.168.26.32/28 dev enp0s3`.

## 4. Evidências

> Pendente: colar as saídas e inserir as capturas de cada VM.

- [ ] Configuração do adaptador no VirtualBox: `imagens/pc1_virtualbox_bridge.png`
- [ ] `ip -4 addr show enp0s3`: `imagens/g2-pc1-vm1_ip_addr.png`
- [ ] `ip route`: `imagens/g2-pc1-vm1_ip_route.png`
