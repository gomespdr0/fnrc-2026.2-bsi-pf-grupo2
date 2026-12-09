# FNRC 2026.2 — Projeto Final (Grupo 2)

| | |
|---|---|
| Instituição | Instituto Federal de Alagoas (IFAL) – Campus Maceió |
| Curso | Bacharelado em Sistemas de Informação (BSI) |
| Disciplina | Fundamentos de Redes de Computadores (FNRC) — 2026.2 |
| Professor | Alaelson Jatobá |
| Grupo | 2 |
| Integrantes | Caio Vinícius, Marcos Antonio, Pedro Gomes e Wagner Leandro |
| Repositório | <https://github.com/gomespdr0/fnrc-2026.2-bsi-pf-grupo2> |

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

| Usuário | Senha |
|---------|-------|
| `administrador` | `adminifal` |
| `caio.vinicius`, `marcos.antonio`, `pedro.gomes`, `wagner.leandro` | `senha123` |

## Rede do Grupo 2

A turma usa a faixa `192.168.26.0/24`, dividida em sub-redes `/28`; a do Grupo 2 é a
`192.168.26.32/28`.

| Item | Valor |
|------|-------|
| Faixa da turma | `192.168.26.0/24` |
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
- [x] 8 VMs criadas e nomeadas ([`02-criacao-das-vms.md`](02-criacao-das-vms.md))
- [x] Usuários criados nas 8 VMs ([`03-usuarios.md`](03-usuarios.md))
- [x] Placa em Ponte e IP estático nas 8 VMs ([`04-rede-netplan.md`](04-rede-netplan.md))
- [x] Hostname/FQDN e `/etc/hosts` nas 8 VMs ([`05-hostname-e-hosts.md`](05-hostname-e-hosts.md))
- [x] Testes de `ping` e `ssh` ([`06-testes.md`](06-testes.md))
- [x] Script de validação executado nas 8 VMs (`validacao/`)

> **Validação em sala.** Todas as etapas foram executadas e demonstradas no
> laboratório, na entrega do projeto em sala, com as 8 VMs ligadas nos 4 PCs. O
> professor Alaelson Jatobá conferiu e aceitou o resultado. Dessa sessão ficou salvo
> o log do script de validação da `g2-pc3-vm2`
> ([`validacao/validacao-g2-pc3-vm2.txt`](validacao/validacao-g2-pc3-vm2.txt), 64 de 64
> verificações); os demais registros (logs das outras VMs e capturas) não foram salvos.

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
