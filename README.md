# FNRC 2026.2 — Projeto Final (Grupo 2)

Repositório do Projeto Final da disciplina **Fundamentos de Redes de Computadores**
do curso de **Bacharelado em Sistemas de Informação (BSI)** do
**Instituto Federal de Alagoas (IFAL) – Campus Maceió**, semestre letivo **2026.02**.

## Objetivo

Montar uma rede virtualizada com **8 VMs Ubuntu Server 22.04 LTS** distribuídas em
**4 PCs do laboratório**, todas com o adaptador de rede em modo **Placa em Ponte
(Bridge)**, aplicando na prática endereçamento IP, resolução de nomes, acesso
remoto e administração de usuários.

## Integrantes

| Aluno | Nome | Usuário da VM |
|-------|------|---------------|
| Aluno 1 | Caio Vinícius | `caio.vinicius` |
| Aluno 2 | Marcos Antonio | `marcos.antonio` |
| Aluno 3 | Pedro Gomes | `pedro.gomes` |
| Aluno 4 | Wagner Leandro | `wagner.leandro` |

Todas as VMs também têm o usuário administrativo `administrador`.

## Rede do Grupo 2

| Item | Valor |
|------|-------|
| Sub-rede | `192.168.26.32/28` |
| Máscara | `255.255.255.240` |
| Broadcast | `192.168.26.47` |
| Hosts utilizáveis | `192.168.26.33` a `192.168.26.46` |
| Endereços das 8 VMs | `192.168.26.33` a `192.168.26.40` |
| Endereços livres | `192.168.26.41` a `192.168.26.46` |
| Domínio (zona) | `grupo2.bsi-26-2.maceio.lab` |
| Interface em uso | `enp0s3` (Placa em Ponte) |
| Interface `enp0s8` | não usada |
| Endereçamento | IP estático (Netplan) em todas as VMs |

## Máquinas, nomes e endereços

| PC | VM | Hostname | IP/máscara | FQDN |
|----|----|----------|------------|------|
| PC1 | VM1 | `g2-pc1-vm1` | `192.168.26.33/28` | `g2-pc1-vm1.grupo2.bsi-26-2.maceio.lab` |
| PC1 | VM2 | `g2-pc1-vm2` | `192.168.26.34/28` | `g2-pc1-vm2.grupo2.bsi-26-2.maceio.lab` |
| PC2 | VM3 | `g2-pc2-vm1` | `192.168.26.35/28` | `g2-pc2-vm1.grupo2.bsi-26-2.maceio.lab` |
| PC2 | VM4 | `g2-pc2-vm2` | `192.168.26.36/28` | `g2-pc2-vm2.grupo2.bsi-26-2.maceio.lab` |
| PC3 | VM5 | `g2-pc3-vm1` | `192.168.26.37/28` | `g2-pc3-vm1.grupo2.bsi-26-2.maceio.lab` |
| PC3 | VM6 | `g2-pc3-vm2` | `192.168.26.38/28` | `g2-pc3-vm2.grupo2.bsi-26-2.maceio.lab` |
| PC4 | VM7 | `g2-pc4-vm1` | `192.168.26.39/28` | `g2-pc4-vm1.grupo2.bsi-26-2.maceio.lab` |
| PC4 | VM8 | `g2-pc4-vm2` | `192.168.26.40/28` | `g2-pc4-vm2.grupo2.bsi-26-2.maceio.lab` |

> **Pendência — gateway `g2-pc1-gw`.** A planilha de definição do grupo lista uma máquina
> `g2-pc1-gw` (FQDN `g2-pc1-gw.grupo2.bsi-26-2.maceio.lab`), mas o enunciado do projeto
> descreve uma rede **sem gateway**, com 8 VMs. Enquanto isso não é confirmado com o
> professor, o gateway não recebe endereço e não consta no `/etc/hosts` nem nos
> arquivos Netplan.

## Andamento

- [x] Etapa 1: planejamento ([`01-planejamento.md`](01-planejamento.md))
- [x] VM base instalada (Ubuntu Server 22.04.5, LVM, OpenSSH)
- [ ] 8 VMs criadas e nomeadas ([`02-criacao-das-vms.md`](02-criacao-das-vms.md))
- [ ] Usuários criados nas 8 VMs ([`03-usuarios.md`](03-usuarios.md))
- [ ] Placa em Ponte e IP estático nas 8 VMs ([`04-rede-netplan.md`](04-rede-netplan.md))
- [ ] Hostname/FQDN e `/etc/hosts` nas 8 VMs ([`05-hostname-e-hosts.md`](05-hostname-e-hosts.md))
- [ ] Testes de `ping` e `ssh` ([`06-testes.md`](06-testes.md))
- [ ] Script de validação executado nas 8 VMs (`validacao/`)

## Estrutura do repositório

```text
.
├── README.md
├── 01-planejamento.md        # endereçamento, nomes, usuários e topologia
├── 02-criacao-das-vms.md     # hardware e instalação do Ubuntu Server
├── 03-usuarios.md            # usuários dos integrantes
├── 04-rede-netplan.md        # Placa em Ponte e IP estático
├── 05-hostname-e-hosts.md    # hostname, FQDN e /etc/hosts
├── 06-testes.md              # ping, ssh e resolução de nomes
├── configs/
│   ├── hosts                 # bloco do /etc/hosts das 8 VMs
│   └── netplan/              # um arquivo por VM
├── scripts/                  # criação de usuários e validação da rede
├── validacao/                # saída do script em cada VM
├── imagens/                  # capturas de tela
├── docs/                     # endereçamento e problemas encontrados
└── evidencias/               # pastas iniciais (pings, ssh, validacao)
```
