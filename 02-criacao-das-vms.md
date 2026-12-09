# 02 — Criação das VMs

Hardware e instalação do Ubuntu Server 22.04 LTS. A VM base é instalada uma vez e
reproduzida nos outros PCs (importação do `.ova` e clone vinculado, Roteiro 07).

## 1. Hardware de cada VM

| Item                      | Valor                                                                                 |
| ------------------------- | ------------------------------------------------------------------------------------- |
| Hipervisor                | VirtualBox 7.2.22 (Extension Pack na mesma versão)                                    |
| Sistema                   | Ubuntu Server 22.04.5 LTS (64 bits)                                                   |
| CPU                       | 1                                                                                     |
| Disco                     | 32 GB, VDI, alocação dinâmica                                                         |
| RAM                       | 1536 MB para instalar; 512 MB depois (ver [`docs/problemas.md`](docs/problemas.md))   |
| Firmware                  | BIOS                                                                                  |
| Rede durante a instalação | NAT (para atualizar e instalar pacotes)                                               |
| ISO                       | `ubuntu-22.04.5-live-server-amd64.iso` (no laboratório: `C:\2026.2\BSI\VM\original\`) |

## 2. Particionamento (LVM)

| Item          | Tamanho                   | Formato | Montagem / nome   |
| ------------- | ------------------------- | ------- | ----------------- |
| Partição      | 1 GB                      | ext4    | `/boot`           |
| Volume group  | restante do disco (31 GB) | —       | `ubuntu-vg`       |
| Volume lógico | 29 GB                     | ext4    | `/` (`ubuntu-lv`) |
| Volume lógico | 2 GB                      | swap    | `swap-lv`         |

No instalador (_Custom storage layout_), o volume group só aceita uma partição sem
formatação. Por isso a sequência foi: disco como _boot device_ → partição de 1 GB em
`/boot` → partição com o restante do disco **sem formatar** → volume group `ubuntu-vg`
nessa partição → volumes lógicos `ubuntu-lv` (29 GB, `/`) e `swap-lv` (restante, swap).

## 3. Instalação

- Usuário administrador: `administrador`, senha `adminifal` (padrão do laboratório).
- **Install OpenSSH Server** marcado; nenhum snap adicional.
- Na tela **Novo** do VirtualBox, marcar **Pular instalação desassistida** (ou montar a
  ISO depois em Configurações → Armazenamento). Sem isso, o VirtualBox instala sozinho,
  com o usuário `vboxuser` e sem o particionamento LVM do roteiro.
- Depois da instalação, remover a ISO da unidade virtual.

## 4. Pós-instalação (ainda em NAT)

```bash
sudo apt-get update
sudo apt install -y net-tools traceroute
wget https://raw.githubusercontent.com/gomespdr0/fnrc-2026.2-bsi-pf-grupo2/main/scripts/validacao-pf.sh
```

O script é baixado do repositório do grupo, já configurado com `GRUPO=2` e os 4 usuários.

Ajuste para rodar com 512 MB (detalhes em [`docs/problemas.md`](docs/problemas.md)):

```bash
sudo sed -i 's/^MODULES=most/MODULES=dep/' /etc/initramfs-tools/initramfs.conf
sudo update-initramfs -u -k all
```

## 5. VM base, importação e clones

Passos do Roteiro 07: limpeza e compactação do disco, exportação do `.ova` com MACs
removidos, importação nos outros PCs com MACs novos e segunda VM de cada PC como clone
vinculado. Em cada VM: hostname, `machine-id` e chaves SSH novos.

## 6. Evidências

### 6.1 VM base (preparada por Wagner Leandro)

A VM base foi preparada em um host **Fedora Linux** (VirtualBox 7.2.22 do RPM Fusion),
e não nos PCs Windows do laboratório. Por isso os caminhos e os prints do hospedeiro
são de Linux. O `.ova` exportado é importado normalmente no VirtualBox do Windows.

**Configuração da VM no VirtualBox** (no hospedeiro):

```text
$ VBoxManage --version
7.2.22_RPMFUSIONr175245

$ VBoxManage list extpacks | grep -E "Pack no|Version"
Pack no. 0:   Oracle VirtualBox Extension Pack
Version:      7.2.22

$ VBoxManage showvminfo "ubuntu_server" --machinereadable | grep -E '^(name|memory|cpus|firmware|nic1)='
name="ubuntu_server"
memory=512
firmware="BIOS"
cpus=1
nic1="nat"
```

![Configuração da VM base no VirtualBox (VBoxManage no hospedeiro)](imagens/vm-base_virtualbox.png)

**Sistema e hostname:**

```text
$ lsb_release -d; uname -r; hostname
Description:    Ubuntu 22.04.5 LTS
5.15.0-204-generic
g2-vm-base
```

**Particionamento LVM:**

```text
$ lsblk
NAME                      MAJ:MIN RM  SIZE RO TYPE MOUNTPOINTS
loop0                       7:0    0 38.8M  1 loop /snap/snapd/21759
loop1                       7:1    0 63.9M  1 loop /snap/core20/2318
loop2                       7:2    0   87M  1 loop /snap/lxd/29351
sda                         8:0    0   32G  0 disk
├─sda1                      8:1    0    1M  0 part
├─sda2                      8:2    0    1G  0 part /boot
└─sda3                      8:3    0   31G  0 part
  ├─ubuntu--vg-ubuntu--lv 253:0    0   29G  0 lvm  /
  └─ubuntu--vg-swap--lv   253:1    0    2G  0 lvm  [SWAP]
sr0                        11:0    1 1024M  0 rom

$ df -h /
Filesystem                         Size  Used Avail Use% Mounted on
/dev/mapper/ubuntu--vg-ubuntu--lv   29G  3.4G   24G  13% /
```

A `sda1` (1 MB) é a _BIOS grub spacer_, criada automaticamente pelo instalador em VMs
com firmware BIOS.

**Memória (512 MB) e initramfs reduzido:**

```text
$ free -h
               total        used        free      shared  buff/cache   available
Mem:           454Mi       176Mi        36Mi       1.0Mi       241Mi       256Mi
Swap:          2.0Gi       0.0Ki       2.0Gi

$ grep ^MODULES /etc/initramfs-tools/initramfs.conf
MODULES=dep

$ ls -lh /boot/initrd.img-*
-rw-r--r-- 1 root root 50M Nov 29 19:45 /boot/initrd.img-5.15.0-204-generic
```

**OpenSSH Server:**

```text
$ systemctl is-active ssh
active

$ ss -tln | grep ':22 '
LISTEN 0      128          0.0.0.0:22        0.0.0.0:*
LISTEN 0      128             [::]:22           [::]:*
```

**Pacotes e script de validação:**

```text
$ dpkg -l net-tools traceroute | grep ^ii
ii  net-tools      1.60+git20181103.0eebece-1ubuntu5.4 amd64  NET-3 networking toolkit
ii  traceroute     1:2.1.0-2                           amd64  Traces the route taken by packets over an IPv4/IPv6 network

$ ls -l ~/validacao-pf.sh
-rw-rw-r-- 1 administrador administrador 9698 Dec  6 15:56 /home/administrador/validacao-pf.sh

$ grep -E "^GRUPO|^USUARIOS" ~/validacao-pf.sh
GRUPO=2                       # número do grupo
USUARIOS=( "caio.vinicius" "marcos.antonio" "pedro.gomes" "wagner.leandro" )
```

![Verificação da VM base: sistema, disco, memória, initramfs, SSH, pacotes e script](imagens/vm-base_verificacao.png)

- [x] VM base instalada, com LVM, OpenSSH, 512 MB, pacotes e script
- [x] Limpeza e exportação do `.ova` (Roteiro 07)

**Limpeza e exportação (Roteiro 07, seções 3 a 7.1):**

| Etapa                                                       | Resultado                                                                    |
| ----------------------------------------------------------- | ---------------------------------------------------------------------------- |
| Uso do `/` antes da limpeza                                 | 3,4 GB                                                                       |
| Limpeza (cache, logs, firmware, headers genéricos, `fwupd`) | 2,2 GB                                                                       |
| Snaps                                                       | mantidos (a remoção do `snapd` levaria o metapacote `ubuntu-server-minimal`) |
| `.vdi` antes da compactação                                 | 6,8 GB                                                                       |
| `.vdi` depois do `dd` de zeros e do `--compact`             | 2,8 GB                                                                       |
| `ubuntu-base.ova` (OVF 2.0, MACs removidos)                 | **799 MB**                                                                   |

```text
$ sha256sum ubuntu-base.ova
9dce3347dca352fe4623a51a6e6b9be1ac9824a4af621f1ea926475587894d8c  ubuntu-base.ova
```

Cada integrante confere o hash depois de copiar o arquivo (no Windows:
`Get-FileHash .\ubuntu-base.ova -Algorithm SHA256`).

### 6.2 Importação e clones nos PCs

Cada integrante importou o `ubuntu-base.ova` no seu PC, criou a segunda VM por clone
vinculado e nomeou as duas conforme o planejamento.

> **Validação em sala.** A importação, os clones e as 8 VMs em funcionamento foram
> demonstrados no laboratório, na entrega do projeto em sala, e o professor Alaelson
> Jatobá conferiu e aceitou o resultado. As capturas do VirtualBox de cada PC não
> foram salvas.

- [x] PC1 — Caio Vinícius: `g2-pc1-vm1` e `g2-pc1-vm2`
- [x] PC2 — Marcos Antonio: `g2-pc2-vm1` e `g2-pc2-vm2`
- [x] PC3 — Pedro Gomes: `g2-pc3-vm1` e `g2-pc3-vm2`
- [x] PC4 — Wagner Leandro: `g2-pc4-vm1` e `g2-pc4-vm2`
