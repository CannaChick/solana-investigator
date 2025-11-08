#!/bin/bash
# setup.sh - Automated setup for Solana Investigation Toolkit

set -e  # Exit on error

echo "======================================"
echo "Solana Investigation Toolkit Setup"
echo "======================================"
echo

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check Python version
echo "[*] Checking Python version..."
PYTHON_VERSION=$(python3 --version 2>&1 | awk '{print $2}')
echo "    Python $PYTHON_VERSION"

if ! command -v python3 &> /dev/null; then
    echo -e "${RED}[!] Python 3 not found. Please install Python 3.8+${NC}"
    exit 1
fi

# Create virtual environment
echo "[*] Creating virtual environment..."
if [ ! -d "venv" ]; then
    python3 -m venv venv
    echo -e "${GREEN}    ✓ Virtual environment created${NC}"
else
    echo -e "${YELLOW}    ! Virtual environment already exists${NC}"
fi

# Activate virtual environment
echo "[*] Activating virtual environment..."
source venv/bin/activate
echo -e "${GREEN}    ✓ Virtual environment activated${NC}"

# Upgrade pip
echo "[*] Upgrading pip..."
pip install --upgrade pip > /dev/null 2>&1
echo -e "${GREEN}    ✓ pip upgraded${NC}"

# Install dependencies
echo "[*] Installing dependencies..."
if [ -f "requirements.txt" ]; then
    pip install -r requirements.txt > /dev/null 2>&1
    echo -e "${GREEN}    ✓ Dependencies installed${NC}"
else
    echo -e "${RED}[!] requirements.txt not found${NC}"
    exit 1
fi

# Create directories
echo "[*] Creating directories..."
mkdir -p reports evidence graphs backups logs config/backups
echo -e "${GREEN}    ✓ Directories created${NC}"

# Copy configuration
echo "[*] Setting up configuration..."
if [ ! -f "config.yaml" ]; then
    if [ -f "config/config.example.yaml" ]; then
        cp config/config.example.yaml config.yaml
        echo -e "${GREEN}    ✓ config.yaml created from example${NC}"
        echo -e "${YELLOW}    [!] Edit config.yaml with your settings${NC}"
    fi
else
    echo -e "${YELLOW}    ! config.yaml already exists${NC}"
fi

# Initialize database
echo "[*] Initializing database..."
if [ ! -f "solana_cases.db" ]; then
    python3 src/logger.py > /dev/null 2>&1
    echo -e "${GREEN}    ✓ Database initialized${NC}"
else
    echo -e "${YELLOW}    ! Database already exists${NC}"
fi

# Test imports
echo "[*] Testing imports..."
python3 -c "
import sys
try:
    from src import logger, collector, cluster_map
    print('✓ All imports successful')
except Exception as e:
    print(f'✗ Import error: {e}')
    sys.exit(1)
" && echo -e "${GREEN}    ✓ All modules importable${NC}" || {
    echo -e "${RED}    [!] Import test failed${NC}"
    exit 1
}

echo
echo "======================================"
echo "Setup Complete!"
echo "======================================"
echo
echo "Next steps:"
echo "1. Edit config.yaml with your settings:"
echo "   nano config.yaml"
echo
echo "2. Test the toolkit:"
echo "   python3 src/orchestrator.py monitor"
echo
echo "3. For production deployment:"
echo "   bash scripts/deploy.sh"
echo
echo "4. View documentation:"
echo "   cat docs/QUICKSTART.md"
echo
echo "======================================"
