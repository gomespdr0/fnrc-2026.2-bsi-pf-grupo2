# Problemas encontrados

## 1. Kernel panic com 512 MB de RAM

- **Quando:** depois da instalação, ao reduzir a memória da VM de 1536 MB para 512 MB.
- **Sintoma:** o boot terminava com `Kernel panic - not syncing: System is deadlocked on
  memory`, durante `unpack_to_rootfs` / `initrd_load`.
- **Causa:** a instalação baixa um kernel atualizado (`5.15.0-204-generic`), e o
  initramfs dele é gerado com `MODULES=most` (drivers para quase qualquer hardware).
  O arquivo tinha **109 MB**, e com 512 MB de RAM o kernel não consegue descompactá-lo
  na memória durante o boot.
- **Solução (na VM base, ainda com 1536 MB):** gerar o initramfs só com os módulos que
  a VM usa:

```bash
ls -lh /boot/initrd.img-*          # antes: 109M
sudo sed -i 's/^MODULES=most/MODULES=dep/' /etc/initramfs-tools/initramfs.conf
grep ^MODULES /etc/initramfs-tools/initramfs.conf   # MODULES=dep
sudo update-initramfs -u -k all
ls -lh /boot/initrd.img-*          # depois: 50M
sudo poweroff
```

- **Resultado:** com a memória reduzida para **512 MB**, a VM inicia normalmente;
  `free -h` mostra 454 MiB de memória total e 2 GiB de swap. Como a correção foi feita
  na VM base, ela vale para todas as VMs importadas do `.ova`.
- **Cuidado:** não rodar `apt upgrade` na VM base. Um kernel novo gera um initramfs
  novo, e o problema pode voltar.

## 2. Hostname sem sublinhado

O instalador recebeu `ubuntu_server` (nome do Roteiro 01), mas hostnames só aceitam
letras minúsculas, números e hífen. O sistema ficou como `ubuntuserver` e o
`/etc/hosts` com `127.0.1.1 ubuntu_server`. Na VM base foi corrigido com:

```bash
sudo hostnamectl set-hostname g2-vm-base
sudo sed -i 's/^127\.0\.1\.1.*/127.0.1.1 g2-vm-base/' /etc/hosts
```

Nas 8 VMs, os nomes seguem `g2-pcY-vmZ`.

## 3. Gateway na planilha, mas não no enunciado

A planilha listava `g2-pc1-gw`, mas o enunciado do projeto final não define gateway.
Resolvido: a rede do grupo é isolada, só com as 8 VMs.
