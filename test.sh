#!/bin/bash
# ============================================================
#   OSINT Toolkit - Script de Pruebas
#   Verifica que cada herramienta responde correctamente
# ============================================================

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}"
echo "╔══════════════════════════════════════════╗"
echo "║       OSINT Toolkit - Test Suite         ║"
echo "╚══════════════════════════════════════════╝"
echo -e "${NC}"

pass=0
fail=0

check() {
    local name="$1"
    local cmd="$2"
    echo -ne "${YELLOW}[?] Probando $name...${NC} "
    if eval "$cmd" > /dev/null 2>&1; then
        echo -e "${GREEN}✓ OK${NC}"
        ((pass++))
    else
        echo -e "${RED}✗ FALLO${NC}"
        ((fail++))
    fi
}

echo -e "${CYAN}── Verificando binarios en PATH ──────────────${NC}"
check "GHunt"       "command -v ghunt"
check "Holehe"      "command -v holehe"
check "Toutatis"    "command -v toutatis"
check "Maigret"     "command -v maigret"
check "Ignorant"    "command -v ignorant"
check "Xeuledoc"    "command -v xeuledoc"
check "PhoneInfoga" "command -v phoneinfoga"

echo ""
echo -e "${CYAN}── Verificando versiones ─────────────────────${NC}"

version_check() {
    local name="$1"
    local cmd="$2"
    echo -ne "${YELLOW}[?] $name version...${NC} "
    local ver
    ver=$(eval "$cmd" 2>/dev/null | head -1)
    if [ -n "$ver" ]; then
        echo -e "${GREEN}✓ $ver${NC}"
    else
        echo -e "${RED}✗ No responde${NC}"
    fi
}

version_check "GHunt"       "ghunt --version 2>/dev/null || ghunt -h 2>&1 | head -1"
version_check "Holehe"      "holehe --version 2>/dev/null || holehe -h 2>&1 | head -1"
version_check "Maigret"     "maigret --version 2>/dev/null"
version_check "PhoneInfoga" "phoneinfoga version 2>/dev/null"
version_check "Xeuledoc"    "xeuledoc --version 2>/dev/null || xeuledoc -h 2>&1 | head -1"

echo ""
echo -e "${CYAN}── Verificando repos clonados ────────────────${NC}"

repo_check() {
    local name="$1"
    local path="$2"
    local main="$3"
    echo -ne "${YELLOW}[?] $name...${NC} "
    if [ -f "$path/$main" ]; then
        echo -e "${GREEN}✓ Encontrado en $path${NC}"
        ((pass++))
    else
        echo -e "${RED}✗ No encontrado en $path${NC}"
        ((fail++))
    fi
}

repo_check "Pika's OSINT ToolBox" "$HOME/osint-tools/Pikas-OSINT" "main.py"
repo_check "Mr.Holmes"            "$HOME/osint-tools/Mr.Holmes"   "main.py"

echo ""
echo -e "${CYAN}── Prueba funcional básica ───────────────────${NC}"

# Holehe con email de prueba público
echo -ne "${YELLOW}[?] Holehe (email test)...${NC} "
if holehe test@example.com --no-update > /dev/null 2>&1; then
    echo -e "${GREEN}✓ Responde correctamente${NC}"
    ((pass++))
else
    echo -e "${YELLOW}~ Ejecuta pero puede requerir config${NC}"
fi

# Maigret con usuario de prueba
echo -ne "${YELLOW}[?] Maigret (username test)...${NC} "
if maigret testuser123 --no-progressbar -T 5 > /dev/null 2>&1; then
    echo -e "${GREEN}✓ Responde correctamente${NC}"
    ((pass++))
else
    echo -e "${YELLOW}~ Puede requerir conexión o config${NC}"
fi

# PhoneInfoga
echo -ne "${YELLOW}[?] PhoneInfoga (help)...${NC} "
if phoneinfoga help > /dev/null 2>&1; then
    echo -e "${GREEN}✓ Responde correctamente${NC}"
    ((pass++))
else
    echo -e "${RED}✗ No responde${NC}"
    ((fail++))
fi

echo ""
echo -e "${CYAN}══════════════════════════════════════════════${NC}"
echo -e "${GREEN}  Pasaron: $pass${NC}  ${RED}Fallaron: $fail${NC}"
echo -e "${CYAN}══════════════════════════════════════════════${NC}"
echo ""

if [ $fail -gt 0 ]; then
    echo -e "${YELLOW}Herramientas con fallo — intenta reinstalar:${NC}"
    echo "  pipx install <nombre>  o  pip3 install <nombre> --break-system-packages"
fi

echo ""
echo -e "${CYAN}Recuerda configurar GHunt con:${NC}"
echo "  ghunt login"
echo ""
echo -e "${RED}⚠  Úsalas solo con autorización explícita.${NC}"
