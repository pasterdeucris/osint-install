#!/bin/bash
# ============================================================
#   OSINT Toolkit Installer
#   Herramientas: GHunt, Toutatis, Holehe, Maigret, Ignorant,
#                 Xeuledoc, PhoneInfoga, Mr.Holmes, Pika's Box
# ============================================================

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

INSTALL_DIR="$HOME/osint-tools"

echo -e "${CYAN}"
echo "╔══════════════════════════════════════════╗"
echo "║        OSINT Toolkit Installer           ║"
echo "║  Uso ético y legal únicamente            ║"
echo "╚══════════════════════════════════════════╝"
echo -e "${NC}"

# Verificar dependencias base
echo -e "${YELLOW}[*] Verificando dependencias base...${NC}"
apt update -qq
apt install -y python3 python3-pip python3-venv git pipx curl wget golang-go 2>/dev/null

# Asegurar pipx en PATH
export PATH="$PATH:$HOME/.local/bin"
pipx ensurepath > /dev/null 2>&1

mkdir -p "$INSTALL_DIR"
cd "$INSTALL_DIR"

# ─────────────────────────────────────────
ok()   { echo -e "${GREEN}[✓] $1 instalado correctamente${NC}"; }
fail() { echo -e "${RED}[✗] Error instalando $1 — revisa manualmente${NC}"; }
info() { echo -e "${CYAN}[*] Instalando $1...${NC}"; }
# ─────────────────────────────────────────

# 1. GHunt
info "GHunt"
pipx install ghunt 2>/dev/null && ok "GHunt" || {
    pip3 install ghunt --break-system-packages 2>/dev/null && ok "GHunt" || fail "GHunt"
}

# 2. Holehe
info "Holehe"
pipx install holehe 2>/dev/null && ok "Holehe" || {
    pip3 install holehe --break-system-packages 2>/dev/null && ok "Holehe" || fail "Holehe"
}

# 3. Toutatis
info "Toutatis"
pipx install toutatis 2>/dev/null && ok "Toutatis" || {
    pip3 install toutatis --break-system-packages 2>/dev/null && ok "Toutatis" || fail "Toutatis"
}

# 4. Maigret
info "Maigret"
pipx install maigret 2>/dev/null && ok "Maigret" || {
    pip3 install maigret --break-system-packages 2>/dev/null && ok "Maigret" || fail "Maigret"
}

# 5. Ignorant
info "Ignorant"
pipx install ignorant 2>/dev/null && ok "Ignorant" || {
    pip3 install ignorant --break-system-packages 2>/dev/null && ok "Ignorant" || fail "Ignorant"
}

# 6. Xeuledoc
info "Xeuledoc"
pipx install xeuledoc 2>/dev/null && ok "Xeuledoc" || {
    pip3 install xeuledoc --break-system-packages 2>/dev/null && ok "Xeuledoc" || fail "Xeuledoc"
}

# 7. PhoneInfoga (binario precompilado)
info "PhoneInfoga"
PHONEINFOGA_VERSION=$(curl -s https://api.github.com/repos/sundowndev/phoneinfoga/releases/latest | grep tag_name | cut -d '"' -f4)
ARCH=$(uname -m)
if [ "$ARCH" = "aarch64" ]; then
    PIF_ARCH="arm64"
else
    PIF_ARCH="amd64"
fi
curl -sL "https://github.com/sundowndev/phoneinfoga/releases/download/${PHONEINFOGA_VERSION}/phoneinfoga_Linux_${PIF_ARCH}.tar.gz" -o /tmp/phoneinfoga.tar.gz
tar -xzf /tmp/phoneinfoga.tar.gz -C /tmp/
mv /tmp/phoneinfoga /usr/local/bin/phoneinfoga
chmod +x /usr/local/bin/phoneinfoga
phoneinfoga version > /dev/null 2>&1 && ok "PhoneInfoga" || fail "PhoneInfoga"

# 8. Mr.Holmes
info "Mr.Holmes"
if [ ! -d "$INSTALL_DIR/Mr.Holmes" ]; then
    git clone https://github.com/Lucksi/Mr.Holmes "$INSTALL_DIR/Mr.Holmes" -q
fi
cd "$INSTALL_DIR/Mr.Holmes"
pip3 install -r requirements.txt --break-system-packages -q 2>/dev/null && ok "Mr.Holmes" || fail "Mr.Holmes"
cd "$INSTALL_DIR"

# 9. Pika's OSINT ToolBox
info "Pika's OSINT ToolBox"
if [ ! -d "$INSTALL_DIR/Pikas-OSINT" ]; then
    git clone https://github.com/passthesh3ll/The-Pika-s-OSINT-ToolBox "$INSTALL_DIR/Pikas-OSINT" -q
fi
cd "$INSTALL_DIR/Pikas-OSINT"
[ -f requirements.txt ] && pip3 install -r requirements.txt --break-system-packages -q 2>/dev/null
ok "Pika's OSINT ToolBox"
cd "$INSTALL_DIR"

# ─────────────────────────────────────────
echo ""
echo -e "${GREEN}╔══════════════════════════════════════════╗"
echo -e "║     Instalación completada ✓             ║"
echo -e "╚══════════════════════════════════════════╝${NC}"
echo ""
echo -e "${CYAN}Herramientas instaladas en: ${INSTALL_DIR}${NC}"
echo ""
echo -e "${YELLOW}Comandos rápidos:${NC}"
echo "  ghunt               → GHunt"
echo "  holehe EMAIL        → Holehe"
echo "  toutatis            → Toutatis"
echo "  maigret USERNAME    → Maigret"
echo "  ignorant PHONE      → Ignorant"
echo "  xeuledoc DOC_URL    → Xeuledoc"
echo "  phoneinfoga scan    → PhoneInfoga"
echo "  cd ~/osint-tools/Mr.Holmes && python3 main.py"
echo "  cd ~/osint-tools/Pikas-OSINT && python3 main.py"
echo ""
echo -e "${RED}⚠  Recuerda: úsalas solo con autorización explícita.${NC}"
