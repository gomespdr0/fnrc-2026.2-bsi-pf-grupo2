#!/usr/bin/env bash
# Cria, em uma VM do Grupo 2, os usuários dos integrantes (mesmo conjunto nas 8 VMs).
# Uso: sudo bash criar-usuarios.sh
# Cada usuário é criado com /home/<usuário> e shell /bin/bash; a senha é pedida em seguida.

USUARIOS=( "caio.vinicius" "marcos.antonio" "pedro.gomes" "wagner.leandro" )

for u in "${USUARIOS[@]}"; do
  if id "$u" &>/dev/null; then
    echo "Usuário $u já existe, pulando."
  else
    useradd -m -s /bin/bash "$u" && echo "Usuário $u criado."
  fi
  passwd "$u"
done

echo
echo "Verificação:"
getent passwd "${USUARIOS[@]}"
ls -l /home
