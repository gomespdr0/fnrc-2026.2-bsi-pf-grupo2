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

> **Validação em sala.** A Placa em Ponte e o IP estático das 8 VMs foram
> demonstrados no laboratório, na entrega do projeto em sala, e o professor Alaelson
> Jatobá conferiu e aceitou o resultado. Dessa sessão ficou salvo o log do script de
> validação da `g2-pc3-vm2`
> ([`validacao/validacao-g2-pc3-vm2.txt`](validacao/validacao-g2-pc3-vm2.txt)); as
> capturas das demais VMs e do VirtualBox não foram salvas.

Trecho do log da `g2-pc3-vm2` (seção 1, rede):

```text
→ 1. Configuração de rede (enp0s3)
[PASSOU] Interface enp0s3 está UP
[PASSOU] Endereço 192.168.26.38 pertence ao Grupo 2 (esperado para g2-pc3-vm2)
[PASSOU] Máscara /28
[PASSOU] Apenas um endereço IPv4 em enp0s3
[PASSOU] Netplan com dhcp4 desativado (IP estático)
[PASSOU] Endereço 192.168.26.38/28 declarado no Netplan
[INFO]   Sem rota padrão (esperado: a rede do grupo não tem gateway)
```

No mesmo log, a `g2-pc3-vm2` alcança por ping as outras 7 VMs, inclusive as dos
PCs 1, 2 e 4, o que só acontece com as placas em Bridge na mesma rede física
(ver [06-testes.md](06-testes.md)).

- [x] IP estático, máscara `/28` e ausência de gateway: log da `g2-pc3-vm2`
- [x] Placa em Ponte no VirtualBox e IP de cada uma das 8 VMs: conferidos pelo professor na entrega em sala
