#!/usr/bin/env bash
# ============================================================
# Deploy da landing do Conecta para a VPS.
#
#   bash conecta_landing/deploy.sh
#
# Vai pedir a senha de root duas vezes (scp e ssh) enquanto não houver chave
# SSH na máquina. Para parar de digitar:  ssh-copy-id root@187.127.4.157
#
# Só mexe em /var/www/hub/parceria. NUNCA toca /var/www/helppecas (Help Peças
# divide esta VPS) nem /var/www/motoos (app Flutter, deploy próprio em
# oficina_app/DEPLOY-WEB.md).
# ============================================================
set -euo pipefail

VPS="${VPS:-root@187.127.4.157}"
DESTINO="/var/www/hub/parceria"
AQUI="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Conferindo o que vai subir"
test -f "$AQUI/index.html" || { echo "index.html não encontrado em $AQUI"; exit 1; }
test -d "$AQUI/assets"     || { echo "assets/ não encontrado em $AQUI"; exit 1; }

# Se alguém deixar um localhost hardcoded como base da API, o deploy sobe uma
# página que não grava lead nenhum. A trava olha o LITERAL entre aspas (o que o
# código realmente usa) — comentário citando a URL não conta, senão explicar o
# fallback de dev num comentário derrubaria o deploy.
ocorrencias=$(grep -c "'http://localhost:8787'" "$AQUI/index.html" || true)
if [ "$ocorrencias" != "1" ]; then
  echo "ERRO: esperava 1 uso de 'http://localhost:8787' (o fallback de dev),"
  echo "      encontrei $ocorrencias. Revise a base da API antes de subir."
  exit 1
fi
if ! grep -q "EH_LOCAL ? 'http://localhost:8787'" "$AQUI/index.html"; then
  echo "ERRO: o localhost não está mais atrás do EH_LOCAL — revise antes de subir."
  exit 1
fi
# E a base de produção precisa estar lá.
if ! grep -q "hub.motochefeconecta.com.br/api" "$AQUI/index.html"; then
  echo "ERRO: base absoluta da API sumiu do index.html."
  exit 1
fi

echo "==> Empacotando (index.html + assets)"
PACOTE="$(mktemp -t hub-parceria-XXXXXX).tgz"
tar -czf "$PACOTE" -C "$AQUI" index.html assets
echo "    $(du -h "$PACOTE" | cut -f1) em $PACOTE"

echo "==> Enviando para a VPS"
scp "$PACOTE" "$VPS:/tmp/hub-parceria.tgz"

echo "==> Extraindo em $DESTINO"
ssh "$VPS" "set -e
  mkdir -p $DESTINO
  tar xzf /tmp/hub-parceria.tgz -C $DESTINO
  rm -f /tmp/hub-parceria.tgz
  chown -R www-data:www-data $DESTINO
  echo '    conteudo:' && ls $DESTINO"

rm -f "$PACOTE"

echo
echo "==> Conferindo o que a VPS ENTREGA ao vivo (md5 tem que bater)"
LOCAL_MD5=$(md5sum "$AQUI/index.html" | cut -d' ' -f1)
VIVO_MD5=$(ssh "$VPS" "curl -sk https://127.0.0.1/parceria/1 -H 'Host: hub.motochefeconecta.com.br' | md5sum | cut -d' ' -f1")
echo "    local: $LOCAL_MD5"
echo "    vivo : $VIVO_MD5"
if [ "$LOCAL_MD5" = "$VIVO_MD5" ]; then
  echo "    OK — deploy no ar."
else
  echo "    DIFERENTE. Causas comuns: nginx ainda sem o vhost do hub"
  echo "    (nginx -t && systemctl reload nginx), ou o certbot ainda não rodou."
fi

echo
echo "Abra: https://hub.motochefeconecta.com.br/parceria/1"
