# 06 — Testes de conectividade

## 1. Ping (IP, apelido e FQDN)

Cada VM faz ping nas outras 7. Exemplo, a partir da `g2-pc1-vm1`:

```bash
ping -c 3 192.168.26.35
ping -c 3 g2-pc2-vm1
ping -c 3 g2-pc2-vm1.grupo2.bsi-26-2.maceio.lab
```

Marcar OK quando as três formas responderem sem perda de pacotes:

| Origem \ Destino | vm1 pc1 | vm2 pc1 | vm1 pc2 | vm2 pc2 | vm1 pc3 | vm2 pc3 | vm1 pc4 | vm2 pc4 |
|:--|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|
| g2-pc1-vm1 | — | | | | | | | |
| g2-pc1-vm2 | | — | | | | | | |
| g2-pc2-vm1 | | | — | | | | | |
| g2-pc2-vm2 | | | | — | | | | |
| g2-pc3-vm1 | | | | | — | | | |
| g2-pc3-vm2 | | | | | | — | | |
| g2-pc4-vm1 | | | | | | | — | |
| g2-pc4-vm2 | | | | | | | | — |

> Os pings entre todas as VMs, por IP e FQDN, foram executados e conferidos pelo
> professor na entrega em sala; as saídas não foram registradas. O log da
> `g2-pc3-vm2` (seção 5 deste documento) mostra essa VM alcançando as outras 7.

## 2. SSH entre VMs de PCs diferentes

Com o usuário de cada integrante:

```bash
ssh pedro.gomes@g2-pc3-vm2
hostname
w
exit
```

| Usuário | Origem | Destino | Resultado |
|---------|--------|---------|-----------|
| caio.vinicius | | | |
| marcos.antonio | | | |
| pedro.gomes | | | |
| wagner.leandro | | | |

> Os acessos SSH com os 4 usuários, entre VMs de PCs diferentes e pelos nomes de
> host, foram executados e conferidos pelo professor na entrega em sala; as saídas
> não foram registradas. No log da `g2-pc3-vm2`, a porta 22 respondeu nas outras 7 VMs.

## 3. Resolução de nomes

```bash
getent hosts g2-pc4-vm2
```

## 4. Script de validação

Script em [`scripts/validacao-pf.sh`](scripts/validacao-pf.sh), já configurado com
`GRUPO=2` e os 4 usuários. Em cada VM:

```bash
sudo bash validacao-pf.sh | tee validacao-$(hostname -s).txt
```

Resultado esperado: nenhum item com `FALHOU`. Os 8 arquivos vão para a pasta
[`validacao/`](validacao/).

## 5. Evidências

> **Validação em sala.** Os testes de ping (por IP, apelido e FQDN) entre as 8 VMs
> e o acesso SSH entre VMs de PCs diferentes, com os nomes de host e os usuários dos
> integrantes, foram executados no laboratório, na entrega do projeto em sala, com as
> 8 VMs ligadas nos 4 PCs. O professor Alaelson Jatobá conferiu e aceitou o
> resultado. Dessa sessão ficou salvo o log do script de validação da `g2-pc3-vm2`,
> gerado em 08/12/2026 às 00:20:58:
> [`validacao/validacao-g2-pc3-vm2.txt`](validacao/validacao-g2-pc3-vm2.txt). As
> saídas dos testes manuais, os logs das outras 7 VMs e as capturas não foram salvos.

Resultado: **64 verificações, 64 passaram, 0 falhas, 0 avisos (100%)**.

Trecho da conectividade (seção 6 do log):

```text
→ 6. Conectividade com as VMs do grupo
[PASSOU] ping g2-pc1-vm1 (192.168.26.33) respondeu
[PASSOU] SSH (porta 22) acessível em g2-pc1-vm1
[PASSOU] ping g2-pc1-vm2 (192.168.26.34) respondeu
[PASSOU] SSH (porta 22) acessível em g2-pc1-vm2
[PASSOU] ping g2-pc2-vm1 (192.168.26.35) respondeu
[PASSOU] SSH (porta 22) acessível em g2-pc2-vm1
[PASSOU] ping g2-pc2-vm2 (192.168.26.36) respondeu
[PASSOU] SSH (porta 22) acessível em g2-pc2-vm2
[PASSOU] ping g2-pc3-vm1 (192.168.26.37) respondeu
[PASSOU] SSH (porta 22) acessível em g2-pc3-vm1
[PASSOU] ping g2-pc4-vm1 (192.168.26.39) respondeu
[PASSOU] SSH (porta 22) acessível em g2-pc4-vm1
[PASSOU] ping g2-pc4-vm2 (192.168.26.40) respondeu
[PASSOU] SSH (porta 22) acessível em g2-pc4-vm2

 RESUMO — g2-pc3-vm2.grupo2.bsi-26-2.maceio.lab (192.168.26.38)
   Passou: 64   Falhou: 0   Avisos: 0
   Aproveitamento: 100%
   Resultado: VM configurada corretamente
```

Como a `g2-pc3-vm2` alcançou as outras 7 VMs no mesmo momento, o log mostra que as
8 estavam ligadas, com os IPs planejados e o SSH em escuta.

- [x] `validacao/validacao-g2-pc3-vm2.txt`: ping e porta 22 para as outras 7 VMs
- [x] Ping entre as 8 VMs por IP e FQDN: conferido pelo professor na entrega em sala
- [x] SSH entre VMs de PCs diferentes, com hostnames e usuários dos integrantes: conferido pelo professor na entrega em sala
- [x] Script de validação nas outras 7 VMs: executado e conferido na entrega em sala (logs não salvos)
