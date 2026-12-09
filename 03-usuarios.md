# 03 — Usuários

Cada VM tem o `administrador` e **um usuário por integrante**, os mesmos nas 8 VMs.
Os nomes seguem a lista oficial da turma.

| Usuário | Senha |
|---------|-------|
| `administrador` | `adminifal` |
| integrantes (os 4 abaixo) | `senha123` |

| Integrante | Usuário |
|------------|---------|
| Caio Vinícius | `caio.vinicius` |
| Marcos Antonio | `marcos.antonio` |
| Pedro Gomes | `pedro.gomes` |
| Wagner Leandro | `wagner.leandro` |

## Comandos

Script: [`scripts/criar-usuarios.sh`](scripts/criar-usuarios.sh).

```bash
sudo bash criar-usuarios.sh
```

Equivalente manual:

```bash
for u in caio.vinicius marcos.antonio pedro.gomes wagner.leandro; do
  sudo useradd -m -s /bin/bash "$u"
  sudo passwd "$u"
done

getent passwd caio.vinicius marcos.antonio pedro.gomes wagner.leandro
ls -l /home
```

## Evidências

Usuários criados com o laço manual, executado como `administrador`, na **VM base**,
antes da exportação do `.ova`. As quatro senhas foram definidas como `senha123`
(`password updated successfully`). Como as 8 VMs foram importadas e clonadas dessa
VM base, todas herdaram os mesmos usuários. O log da `g2-pc3-vm2`
([`validacao/validacao-g2-pc3-vm2.txt`](validacao/validacao-g2-pc3-vm2.txt), seção 4)
confirma os 5 usuários, com `/home` e shell `/bin/bash`, em uma das VMs clonadas.

> **Validação em sala.** Os usuários nas 8 VMs foram demonstrados no laboratório, na
> entrega do projeto em sala, e o professor Alaelson Jatobá conferiu e aceitou o
> resultado.

```text
administrador@ubuntuserver:~$ getent passwd caio.vinicius marcos.antonio pedro.gomes wagner.leandro
caio.vinicius:x:1001:1001::/home/caio.vinicius:/bin/bash
marcos.antonio:x:1002:1002::/home/marcos.antonio:/bin/bash
pedro.gomes:x:1003:1003::/home/pedro.gomes:/bin/bash
wagner.leandro:x:1004:1004::/home/wagner.leandro:/bin/bash

administrador@ubuntuserver:~$ ls -l /home
total 20
drwxr-x--- 4 administrador  administrador  4096 Nov 29 19:14 administrador
drwxr-x--- 2 caio.vinicius  caio.vinicius  4096 Dec  6 14:50 caio.vinicius
drwxr-x--- 2 marcos.antonio marcos.antonio 4096 Dec  6 14:51 marcos.antonio
drwxr-x--- 2 pedro.gomes    pedro.gomes    4096 Dec  6 14:51 pedro.gomes
drwxr-x--- 2 wagner.leandro wagner.leandro 4096 Dec  6 14:51 wagner.leandro
```

![Criação dos usuários e conferência com getent e ls -l /home](imagens/vm-base_usuarios.png)

- [x] `imagens/vm-base_usuarios.png`: usuários criados, shell `/bin/bash`, UIDs 1001 a 1004 e diretórios em `/home`
- [x] Usuários na `g2-pc3-vm2`: log de validação
- [x] Usuários nas 8 VMs: conferidos pelo professor na entrega em sala
