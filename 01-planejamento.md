# 01 — Planejamento (Etapa 1)

Planejamento de endereçamento, nomes, usuários e topologia da rede do **Grupo 2**
(turma **bsi-26-2**).

## 1. Integrantes e usuários

| Aluno | Nome | Usuário da VM |
|-------|------|---------------|
| Aluno 1 | Caio Vinícius | `caio.vinicius` |
| Aluno 2 | Marcos Antonio | `marcos.antonio` |
| Aluno 3 | Pedro Gomes | `pedro.gomes` |
| Aluno 4 | Wagner Leandro | `wagner.leandro` |

Os nomes de usuário seguem a lista oficial da turma: `caio.vinicius`,
`marcos.antonio`, `pedro.gomes` e `wagner.leandro`.

Senhas: `administrador` com `adminifal`; os 4 integrantes com `senha123`.

Regras: formato `nome.sobrenome`, em minúsculas, sem acentos nem espaços; diretório
`/home/<usuário>` e shell `/bin/bash`; o mesmo conjunto de usuários, mais o
`administrador`, nas 8 VMs.

## 2. Sub-rede

A turma usa a faixa `192.168.26.0/24`, dividida em sub-redes `/28` (uma por grupo).
O Grupo 2 usa `192.168.26.(16 × 2)/28`, ou seja, `192.168.26.32/28`.

- Máscara `/28` = `255.255.255.240`: 28 bits de rede e 4 bits de host.
- 2⁴ = 16 endereços na sub-rede; o primeiro identifica a rede, o último é o
  broadcast e restam 14 endereços para máquinas.
- Último octeto da máscara: `240` = `11110000`. Endereço `.32` = `00100000`, com os 4 bits
  de host zerados.

| Item | Valor |
|------|-------|
| Endereço da rede | `192.168.26.32` |
| Máscara | `255.255.255.240` (`/28`) |
| Broadcast | `192.168.26.47` |
| Hosts utilizáveis | `192.168.26.33` a `192.168.26.46` (14) |
| Endereços das 8 VMs | `192.168.26.33` a `192.168.26.40` |
| Livres | `192.168.26.41` a `192.168.26.46` |
| Gateway | nenhum, conforme o enunciado (ver pendência na seção 6) |

## 3. Nomes, endereços e FQDN

Domínio: `grupo2.bsi-26-2.maceio.lab`. Hostname: `g2-pcY-vmZ`.

| VM | PC | Responsável | Hostname | Interface / modo | IP / máscara | FQDN |
|:--:|:--:|:--|:--|:--|:--|:--|
| VM1 | PC1 | Caio Vinícius | g2-pc1-vm1 | enp0s3 · Bridge | 192.168.26.33/28 | g2-pc1-vm1.grupo2.bsi-26-2.maceio.lab |
| VM2 | PC1 | Caio Vinícius | g2-pc1-vm2 | enp0s3 · Bridge | 192.168.26.34/28 | g2-pc1-vm2.grupo2.bsi-26-2.maceio.lab |
| VM3 | PC2 | Marcos Antonio | g2-pc2-vm1 | enp0s3 · Bridge | 192.168.26.35/28 | g2-pc2-vm1.grupo2.bsi-26-2.maceio.lab |
| VM4 | PC2 | Marcos Antonio | g2-pc2-vm2 | enp0s3 · Bridge | 192.168.26.36/28 | g2-pc2-vm2.grupo2.bsi-26-2.maceio.lab |
| VM5 | PC3 | Pedro Gomes | g2-pc3-vm1 | enp0s3 · Bridge | 192.168.26.37/28 | g2-pc3-vm1.grupo2.bsi-26-2.maceio.lab |
| VM6 | PC3 | Pedro Gomes | g2-pc3-vm2 | enp0s3 · Bridge | 192.168.26.38/28 | g2-pc3-vm2.grupo2.bsi-26-2.maceio.lab |
| VM7 | PC4 | Wagner Leandro | g2-pc4-vm1 | enp0s3 · Bridge | 192.168.26.39/28 | g2-pc4-vm1.grupo2.bsi-26-2.maceio.lab |
| VM8 | PC4 | Wagner Leandro | g2-pc4-vm2 | enp0s3 · Bridge | 192.168.26.40/28 | g2-pc4-vm2.grupo2.bsi-26-2.maceio.lab |

## 4. Bloco do `/etc/hosts` (igual nas 8 VMs)

Arquivo completo em [`configs/hosts`](configs/hosts).

```text
# Grupo 2 - bsi-26-2 - grupo2.bsi-26-2.maceio.lab
192.168.26.33    g2-pc1-vm1.grupo2.bsi-26-2.maceio.lab    g2-pc1-vm1
192.168.26.34    g2-pc1-vm2.grupo2.bsi-26-2.maceio.lab    g2-pc1-vm2
192.168.26.35    g2-pc2-vm1.grupo2.bsi-26-2.maceio.lab    g2-pc2-vm1
192.168.26.36    g2-pc2-vm2.grupo2.bsi-26-2.maceio.lab    g2-pc2-vm2
192.168.26.37    g2-pc3-vm1.grupo2.bsi-26-2.maceio.lab    g2-pc3-vm1
192.168.26.38    g2-pc3-vm2.grupo2.bsi-26-2.maceio.lab    g2-pc3-vm2
192.168.26.39    g2-pc4-vm1.grupo2.bsi-26-2.maceio.lab    g2-pc4-vm1
192.168.26.40    g2-pc4-vm2.grupo2.bsi-26-2.maceio.lab    g2-pc4-vm2
```

Em cada VM, a linha `127.0.1.1` aponta para o nome da própria máquina.

## 5. Topologia

**Topologia física.** 4 PCs do laboratório, cada um com 2 VMs em Placa em Ponte,
ligados ao switch do laboratório.

```mermaid
flowchart TB
  SW["Switch do laboratório<br/>(rede 172.20.20.0/22)"]
  SW --- PC1["PC1"]
  SW --- PC2["PC2"]
  SW --- PC3["PC3"]
  SW --- PC4["PC4"]
  PC1 --- V1["g2-pc1-vm1<br/>192.168.26.33"]
  PC1 --- V2["g2-pc1-vm2<br/>192.168.26.34"]
  PC2 --- V3["g2-pc2-vm1<br/>192.168.26.35"]
  PC2 --- V4["g2-pc2-vm2<br/>192.168.26.36"]
  PC3 --- V5["g2-pc3-vm1<br/>192.168.26.37"]
  PC3 --- V6["g2-pc3-vm2<br/>192.168.26.38"]
  PC4 --- V7["g2-pc4-vm1<br/>192.168.26.39"]
  PC4 --- V8["g2-pc4-vm2<br/>192.168.26.40"]
```

**Topologia lógica.** As 8 VMs estão no mesmo segmento `192.168.26.32/28` e se
encontram pelo nome graças ao `/etc/hosts`.

```mermaid
flowchart LR
  NET(("192.168.26.32/28<br/>grupo2.bsi-26-2.maceio.lab"))
  NET --- A["g2-pc1-vm1 .33"]
  NET --- B["g2-pc1-vm2 .34"]
  NET --- C["g2-pc2-vm1 .35"]
  NET --- D["g2-pc2-vm2 .36"]
  NET --- E["g2-pc3-vm1 .37"]
  NET --- F["g2-pc3-vm2 .38"]
  NET --- G["g2-pc4-vm1 .39"]
  NET --- H["g2-pc4-vm2 .40"]
```

## 6. Pendência: gateway `g2-pc1-gw`

A planilha de definição do grupo lista a máquina `g2-pc1-gw`
(`g2-pc1-gw.grupo2.bsi-26-2.maceio.lab`, com `enp0s3` como WAN e `enp0s8` como LAN,
não usada). O enunciado do projeto descreve uma rede **sem gateway**, com 8 VMs.
Este planejamento segue o enunciado e deixa o gateway sem endereço até a confirmação
do professor. Se ele for exigido, receberá um endereço livre (`.41` a `.46`).

## 7. Hardware de cada VM

1 CPU virtual, disco de 32 GB (VDI, alocação dinâmica), 1536 MB de RAM para instalar
e 512 MB depois da instalação. Detalhes em [`02-criacao-das-vms.md`](02-criacao-das-vms.md).
