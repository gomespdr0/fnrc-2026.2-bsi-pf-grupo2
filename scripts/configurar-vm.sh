#!/usr/bin/env bash
################################################################################
# CONFIGURAR VM — Projeto Final FNRC (BSI 2026.02) — Grupo 2
#
# Dá identidade própria e rede a uma VM importada/clonada da VM base, em um só
# comando. Faz, nesta ordem, o que os roteiros mandam fazer à mão:
#
#   1. Hostname FQDN ........................ Roteiro 07 (7.4, passo 1) / enunciado 11
#   2. /etc/hosts (127.0.1.1 + bloco do grupo) Roteiro 07 (7.4, passo 2) / enunciado 11
#   3. machine-id novo ...................... Roteiro 07 (7.4, passos 3 a 5)
#   4. Chaves de host SSH novas ............. Roteiro 07 (7.4, passos 6 e 7)
#   5. Netplan com IP estático, sem gateway . Roteiro 05 / enunciado 10
#
# Uso (na VM, como administrador, ainda em NAT ou já em Placa em Ponte):
#     sudo bash configurar-vm.sh g2-pc4-vm1
#
# Depois: desligar (sudo poweroff), mudar o Adaptador 1 para Placa em Ponte no
# VirtualBox e ligar a VM. O IP estático passa a valer no boot.
#
# Pode ser executado mais de uma vez na mesma VM: o resultado é o mesmo.
# Adaptação do grupo: este script não faz parte dos roteiros do professor.
################################################################################
set -euo pipefail

# ============================ DADOS DO GRUPO =================================
GRUPO=2
TURMA="bsi-26-2"
REDE_BASE="192.168.26"
MASCARA=28
IFACE="enp0s3"
# ==============================================================================

DOMINIO="grupo${GRUPO}.${TURMA}.maceio.lab"
INICIO=$((16 * GRUPO))                 # 32: endereço da rede do Grupo 2

# Caminhos (podem ser trocados por variáveis de ambiente só para testes)
HOSTS_FILE="${HOSTS_FILE:-/etc/hosts}"
NETPLAN_DIR="${NETPLAN_DIR:-/etc/netplan}"
NETPLAN_FILE="${NETPLAN_DIR}/00-installer-config.yaml"
BACKUP_DIR="${BACKUP_DIR:-/root/backup-configurar-vm}"

uso(){
  echo "Uso: sudo bash $0 g2-pcY-vmZ   (Y = 1 a 4, Z = 1 ou 2)"
  echo "Exemplo: sudo bash $0 g2-pc4-vm1"
  exit 1
}

# ------------------------------------------------------------------------------
# Conferências iniciais
# ------------------------------------------------------------------------------
[[ $# -eq 1 ]] || uso
NOME="$1"

if [[ ! "$NOME" =~ ^g${GRUPO}-pc([1-4])-vm([12])$ ]]; then
  echo "ERRO: nome '$NOME' inválido. Use o padrão g${GRUPO}-pcY-vmZ, com Y de 1 a 4 e Z = 1 ou 2."
  uso
fi
PC=${BASH_REMATCH[1]}
VM=${BASH_REMATCH[2]}

if [[ -z "${PULAR_ROOT:-}" && $EUID -ne 0 ]]; then
  echo "ERRO: execute com sudo:  sudo bash $0 $NOME"
  exit 1
fi

# IP da VM: VM1 a VM8 = 1º ao 8º endereço útil da sub-rede (.33 a .40)
K=$(( (PC - 1) * 2 + VM ))
IP="${REDE_BASE}.$((INICIO + K))"
FQDN="${NOME}.${DOMINIO}"

echo "==============================================================="
echo " Configurando: $NOME"
echo "   FQDN: $FQDN"
echo "   IP:   $IP/$MASCARA em $IFACE (sem gateway)"
echo "==============================================================="

mkdir -p "$BACKUP_DIR"
CARIMBO=$(date +%Y%m%d-%H%M%S)

# ------------------------------------------------------------------------------
# 1. Hostname (FQDN)
# ------------------------------------------------------------------------------
passo_hostname(){
  echo ""
  echo "→ 1. Hostname"
  hostnamectl set-hostname "$FQDN"
  echo "   hostname: $(hostname)"
}

# ------------------------------------------------------------------------------
# 2. /etc/hosts: linha 127.0.1.1 da própria VM + bloco das 8 VMs do grupo
# ------------------------------------------------------------------------------
passo_hosts(){
  echo ""
  echo "→ 2. /etc/hosts"
  cp "$HOSTS_FILE" "$BACKUP_DIR/hosts.$CARIMBO"

  # Remove o bloco do grupo de uma execução anterior (deixa o script repetível)
  sed -i "/^# Grupo ${GRUPO} - /d; /^${REDE_BASE//./\\.}\.[0-9]\+[[:space:]]\+g${GRUPO}-pc[1-4]-vm[12]\./d" "$HOSTS_FILE"

  # Linha 127.0.1.1 apontando para a própria VM (troca a existente ou cria uma)
  local linha="127.0.1.1    ${FQDN}    ${NOME}"
  if grep -q '^127\.0\.1\.1[[:space:]]' "$HOSTS_FILE"; then
    sed -i "s/^127\.0\.1\.1[[:space:]].*/${linha}/" "$HOSTS_FILE"
  else
    sed -i "/^127\.0\.0\.1[[:space:]]/a ${linha}" "$HOSTS_FILE"
  fi

  # Bloco das 8 VMs (mesmo conteúdo de configs/hosts do repositório)
  {
    echo "# Grupo ${GRUPO} - ${TURMA} - ${DOMINIO}"
    local p v k ip nome
    for p in 1 2 3 4; do
      for v in 1 2; do
        k=$(( (p - 1) * 2 + v ))
        ip="${REDE_BASE}.$((INICIO + k))"
        nome="g${GRUPO}-pc${p}-vm${v}"
        printf '%-16s %-42s %s\n' "$ip" "${nome}.${DOMINIO}" "$nome"
      done
    done
  } >> "$HOSTS_FILE"

  grep -E "^127\.0\.1\.1|^# Grupo ${GRUPO}|^${REDE_BASE//./\\.}\." "$HOSTS_FILE" | sed 's/^/   /'
}

# ------------------------------------------------------------------------------
# 3. machine-id novo (e a cópia do D-Bus como link para ele)
# ------------------------------------------------------------------------------
passo_machine_id(){
  echo ""
  echo "→ 3. machine-id"
  local antigo
  antigo=$(cat /etc/machine-id 2>/dev/null || echo "-")
  rm -f /etc/machine-id /var/lib/dbus/machine-id
  systemd-machine-id-setup >/dev/null
  ln -sf /etc/machine-id /var/lib/dbus/machine-id
  echo "   antes:  $antigo"
  echo "   agora:  $(cat /etc/machine-id)"
}

# ------------------------------------------------------------------------------
# 4. Chaves de host SSH novas
# ------------------------------------------------------------------------------
passo_ssh(){
  echo ""
  echo "→ 4. Chaves de host SSH"
  rm -f /etc/ssh/ssh_host_*
  ssh-keygen -A >/dev/null
  ls /etc/ssh/ssh_host_*_key.pub | sed 's/^/   /'
}

# ------------------------------------------------------------------------------
# 5. Netplan: IP estático, sem routes e sem nameservers
# ------------------------------------------------------------------------------
passo_netplan(){
  echo ""
  echo "→ 5. Netplan"
  mkdir -p "$BACKUP_DIR/netplan.$CARIMBO"
  # Tira de /etc/netplan os arquivos antigos (da VM base, com DHCP ou com
  # 'match: macaddress'), guardando uma cópia no backup
  local f
  for f in "$NETPLAN_DIR"/*.yaml; do
    [[ -e "$f" ]] || continue
    mv "$f" "$BACKUP_DIR/netplan.$CARIMBO/"
  done

  cat > "$NETPLAN_FILE" <<EOF
# Netplan da VM ${NOME} (Grupo ${GRUPO}) — gerado por configurar-vm.sh
# Rede do grupo sem gateway: sem 'routes' e sem 'nameservers'.
network:
  version: 2
  renderer: networkd
  ethernets:
    ${IFACE}:
      dhcp4: false
      addresses:
        - ${IP}/${MASCARA}
EOF
  chmod 600 "$NETPLAN_FILE"

  # Garante que o cloud-init não recrie uma configuração de rede com DHCP
  if [[ -d /etc/cloud/cloud.cfg.d ]]; then
    echo "network: {config: disabled}" > /etc/cloud/cloud.cfg.d/99-disable-network-config.cfg
  fi

  sed 's/^/   /' "$NETPLAN_FILE"
  echo "   (arquivos antigos guardados em $BACKUP_DIR/netplan.$CARIMBO/)"
}

passo_hostname
passo_hosts
passo_machine_id
passo_ssh
passo_netplan

echo ""
echo "==============================================================="
echo " Pronto: $FQDN ($IP/$MASCARA)"
echo ""
echo " Próximos passos:"
echo "   1. sudo poweroff"
echo "   2. VirtualBox: Configurações → Rede → Adaptador 1 →"
echo "      Placa em Ponte (placa de rede cabeada do PC)"
echo "   3. Ligar a VM e conferir:  hostname ; ip -c -4 a ; ip route"
echo "==============================================================="
