#!/bin/bash
# Instala o NBFC-Linux no Acer Predator G3-572 com a curva deste repositório.
# Rode como usuário comum: o script pede a senha do sudo quando precisa.

set -euo pipefail

PERFIL="Acer Predator G3-572"
PASTA_DO_SCRIPT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CURVA="$PASTA_DO_SCRIPT/$PERFIL.json"
CONFIGS="/usr/share/nbfc/configs"
FONTE="$HOME/nbfc-linux"

if [ ! -f "$CURVA" ]; then
    echo "Não achei \"$PERFIL.json\" ao lado do instalador." >&2
    echo "Baixe o repositório inteiro, e não só o script." >&2
    exit 1
fi

echo "=== Instalação NBFC Acer Predator G3-572 ==="

sudo apt update
sudo apt install -y \
    git \
    build-essential \
    autoconf \
    automake \
    pkg-config \
    lua5.4 \
    liblua5.4-dev \
    libxml2-dev \
    libcurl4-openssl-dev \
    python3

# Confere a curva antes de mexer no sistema
python3 -m json.tool "$CURVA" > /dev/null

if [ ! -d "$FONTE" ]; then
    git clone https://github.com/nbfc-linux/nbfc-linux.git "$FONTE"
fi

cd "$FONTE"

# Compila como o projeto original manda
./autogen.sh
./configure --prefix=/usr --sysconfdir=/etc
make -j"$(nproc)"
sudo make install

# Escrita no controlador embarcado (EC), que move as ventoinhas
echo "ec_sys" | sudo tee /etc/modules-load.d/ec_sys.conf > /dev/null
echo "options ec_sys write_support=1" | sudo tee /etc/modprobe.d/ec_sys.conf > /dev/null

# As opções só valem na hora de carregar o módulo
sudo modprobe -r ec_sys 2> /dev/null || true
sudo modprobe ec_sys write_support=1 ||
    echo "Aviso: este kernel não trouxe o módulo ec_sys. Veja as alternativas na página do NBFC-Linux."

# Guarda o perfil original uma vez só e aplica a curva deste repositório
if [ -f "$CONFIGS/$PERFIL.json" ] && [ ! -f "$CONFIGS/$PERFIL.backup.json" ]; then
    sudo cp "$CONFIGS/$PERFIL.json" "$CONFIGS/$PERFIL.backup.json"
fi

echo "Aplicando a curva personalizada..."
sudo install -m 644 "$CURVA" "$CONFIGS/$PERFIL.json"
sudo nbfc config --set "$PERFIL"

sudo systemctl daemon-reload
sudo systemctl enable nbfc_service
sudo systemctl restart nbfc_service

echo
echo "=== CONCLUIDO ==="
echo
sudo nbfc status
