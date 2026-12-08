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

> Os testes foram feitos e conferidos ao vivo pelo professor no laboratório, com as
> 8 VMs ligadas. Da sessão ficou salvo apenas o log do script de validação da
> `g2-pc3-vm2`, gerado em 08/12/2026 às 00:20:58:
> [`validacao/validacao-g2-pc3-vm2.txt`](validacao/validacao-g2-pc3-vm2.txt).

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
- [ ] Logs das outras 7 VMs: não foram salvos
- [ ] Captura de login SSH entre VMs de PCs diferentes: não foi salva
