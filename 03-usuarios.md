# 03 — Usuários

Cada VM tem o `administrador` e **um usuário por integrante**, os mesmos nas 8 VMs.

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

Usuários criados com o laço manual, executado como `administrador`. As quatro senhas foram definidas (`password updated successfully`).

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

![Criação dos usuários e conferência com getent e ls -l /home](imagens/criacao_usuarios.png)

- [x] `imagens/criacao_usuarios.png`: usuários criados, shell `/bin/bash`, UIDs 1001 a 1004 e diretórios em `/home`
