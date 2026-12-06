# 02 — Criação das VMs

Hardware e instalação do Ubuntu Server 22.04 LTS. A VM base é instalada uma vez e
reproduzida nos outros PCs (importação do `.ova` e clone vinculado).

## 1. Hardware de cada VM

| Item | Valor |
|------|-------|
| Hipervisor | VirtualBox 7.2.22 (Extension Pack na mesma versão) |
| Sistema | Ubuntu Server 22.04.5 LTS (64 bits) |
| CPU | 1 |
| Disco | 32 GB, VDI, alocação dinâmica |
| RAM | 1536 MB para instalar; 512 MB depois (ver [`docs/problemas.md`](docs/problemas.md)) |
| Rede durante a instalação | NAT (para atualizar e instalar pacotes) |
| ISO | `C:\2026.2\BSI\VM\original\ubuntu-22.04.5-live-server-amd64.iso` |

## 2. Particionamento (LVM)

| Item | Tamanho | Formato | Montagem / nome |
|------|---------|---------|-----------------|
| Partição | 1 GB | ext4 | `/boot` |
| Volume group | restante do disco | — | `ubuntu-vg` |
| Volume lógico | 29 GB | ext4 | `/` (`ubuntu-lv`) |
| Volume lógico | ~2 GB | swap | `swap-lv` |

## 3. Instalação

- Usuário administrador: `administrador` (senha padrão do laboratório).
- **Install OpenSSH Server** marcado; nenhum snap adicional.
- Depois da instalação, remover a ISO da unidade virtual.

## 4. Pós-instalação (ainda em NAT)

```bash
sudo apt-get update
sudo apt install -y net-tools traceroute
wget https://raw.githubusercontent.com/alaelson/fnrc_bsi_2026.2/main/projeto-final/validacao-pf.sh
```

## 5. VM base, importação e clones

Passos do Roteiro 07: limpeza e compactação do disco, exportação do `.ova` com MACs
removidos, importação nos outros PCs com MACs novos e segunda VM de cada PC como clone
vinculado. Em cada VM: hostname, `machine-id` e chaves SSH novos.

## 6. Evidências

> Pendente: inserir saídas e capturas de tela.

- [ ] Resumo da VM no VirtualBox: `imagens/g2-pc1-vm1_virtualbox.png`
- [ ] Particionamento: `imagens/g2-pc1-vm1_particionamento.png`
- [ ] Saída do `free -h` e `df -h`: `imagens/g2-pc1-vm1_free_df.png`
