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

> Pendente: colar as saídas e inserir as capturas.

- [ ] `imagens/g2-pc1-vm1_ping.png`
- [ ] `imagens/g2-pc1-vm1_ssh.png`
- [ ] `validacao/validacao-g2-pc1-vm1.txt` e os outros 7
