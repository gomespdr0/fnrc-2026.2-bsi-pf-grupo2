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

> Pendente: colar a saída e inserir a captura de cada VM.

```text
(saída de getent passwd e ls -l /home)
```

- [ ] `imagens/g2-pc1-vm1_usuarios.png`
