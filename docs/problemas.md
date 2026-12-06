# Problemas encontrados

## 1. Kernel panic com 512 MB de RAM

- **Quando:** 22/11/2026, depois da instalação, da primeira atualização e da redução da
  memória da VM de 1536 MB para 512 MB.
- **Sintoma:** o boot terminava com `Kernel panic - not syncing: System is deadlocked on
  memory`, durante `unpack_to_rootfs`.
- **Solução usada:** voltar a memória para **1024 MB**. A VM iniciou normalmente e o
  `free -h` mostrou cerca de 957 MiB de memória total.
- **Situação:** o enunciado pede 512 MB. A causa não foi determinada; a limpeza do
  Roteiro 07 pode permitir 512 MB e deve ser testada depois.

## 2. Hostname sem sublinhado

O nome `ubuntu_server` aparecia no terminal como `ubuntuserver`. O hostname só aceita
letras minúsculas, números e hífen; por isso os nomes das VMs seguem `gX-pcY-vmZ`.

## 3. Gateway na planilha, mas não no enunciado

Ver a pendência da seção 6 de [`../01-planejamento.md`](../01-planejamento.md).
