#!/bin/bash

# =============================================================================
# GitHub Push Script for Solana Investigation Toolkit
# This script safely pushes your toolkit to GitHub
# =============================================================================

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}======================================${NC}"
echo -e "${BLUE}  Solana Investigator - GitHub Push${NC}"
echo -e "${BLUE}======================================${NC}"
echo ""

# =============================================================================
# STEP 1: Pre-flight Security Checks
# =============================================================================

echo -e "${YELLOW}[1/8] Running security checks...${NC}"

# Check if .gitignore exists
if [ ! -f ".gitignore" ]; then
    echo -e "${RED}❌ ERROR: .gitignore not found!${NC}"
    echo "Creating .gitignore..."
    cat > .gitignore << 'EOF'
# Sensitive configuration files - DO NOT COMMIT
config.yaml
config.yml
.env
.env.local
.env.production
secrets.yaml
credentials.json
api_keys.txt
twitter_credentials.json
telegram_config.yaml

# Telegram sessions
*.session
*.session-journal
solana_investigator_session.session

# Python
__pycache__/
*.py[cod]
*$py.class
*.so
venv/
env/
ENV/
*.egg-info/
.Python
build/
dist/

# Data and logs
data/
logs/
*.log
*.db
*.sqlite
*.sqlite3

# Reports and outputs
reports/*.pdf
reports/*.html
reports/temp/
backups/
cache/
graphs/
*.png
*.svg

# IDE
.vscode/
.idea/
*.swp
*.swo
.DS_Store
Thumbs.db

# Temporary files
temp/
tmp/
*.tmp
*.temp
*.bak
*.backup
EOF
    echo -e "${GREEN}✓ .gitignore created${NC}"
fi

# Verify config.yaml is not staged
if git ls-files --error-unmatch config.yaml 2>/dev/null; then
    echo -e "${RED}❌ CRITICAL: config.yaml is tracked by git!${NC}"
    echo "Removing config.yaml from git tracking..."
    git rm --cached config.yaml
    echo -e "${GREEN}✓ config.yaml removed from git tracking${NC}"
fi

# Check for sensitive files in staging
SENSITIVE_FILES=(
    "config.yaml"
    "secrets.yaml"
    ".env"
    "credentials.json"
    "*.session"
)

echo "Checking for sensitive files..."
FOUND_SENSITIVE=0
for pattern in "${SENSITIVE_FILES[@]}"; do
    if git ls-files --error-unmatch "$pattern" 2>/dev/null; then
        echo -e "${RED}⚠️  WARNING: $pattern is tracked by git${NC}"
        FOUND_SENSITIVE=1
    fi
done

if [ $FOUND_SENSITIVE -eq 0 ]; then
    echo -e "${GREEN}✓ No sensitive files found in git tracking${NC}"
fi

echo ""

# =============================================================================
# STEP 2: Create Required Files
# =============================================================================

echo -e "${YELLOW}[2/8] Creating required files...${NC}"

# Create config.example.yaml if it doesn't exist
if [ ! -f "config.example.yaml" ]; then
    echo "Creating config.example.yaml..."
    cat > config.example.yaml << 'EOF'
# Configuration Template for Solana Investigation Toolkit
# Copy this file to config.yaml and fill in your credentials

twitter:
  api_key: "YOUR_TWITTER_API_KEY"
  api_secret: "YOUR_TWITTER_API_SECRET"
  bearer_token: "YOUR_TWITTER_BEARER_TOKEN"
  access_token: "YOUR_TWITTER_ACCESS_TOKEN"
  access_token_secret: "YOUR_TWITTER_ACCESS_TOKEN_SECRET"

telegram:
  bot:
    bot_token: "YOUR_TELEGRAM_BOT_TOKEN"
    chat_id: "YOUR_TELEGRAM_CHAT_ID"
  
  mtproto:
    api_id: YOUR_API_ID
    api_hash: "YOUR_API_HASH"
    session_name: "solana_investigator_session"

solana:
  rpc_url: "https://api.mainnet-beta.solana.com"
  timeout: 30
  max_retries: 3

monitoring:
  poll_interval: 60
  watched_wallets: []
  history_days: 30

logging:
  level: "INFO"
  file: "./logs/solana-investigator.log"
EOF
    echo -e "${GREEN}✓ config.example.yaml created${NC}"
fi

# Create requirements.txt if it doesn't exist
if [ ! -f "requirements.txt" ]; then
    echo "Creating requirements.txt..."
    cat > requirements.txt << 'EOF'
# Solana Investigation Toolkit - Python Dependencies

# Telegram
telethon>=1.34.0
python-telegram-bot>=20.7

# Twitter/X
tweepy>=4.14.0

# Solana
solana>=0.30.0
solders>=0.18.0

# Core utilities
requests>=2.31.0
aiohttp>=3.9.0
pyyaml>=6.0

# Data processing
pandas>=2.0.0
numpy>=1.24.0

# Visualization
matplotlib>=3.7.0
networkx>=3.1

# Reporting
reportlab>=4.0.0
Pillow>=10.0.0

# Database
sqlalchemy>=2.0.0

# Testing
pytest>=7.4.0
pytest-asyncio>=0.21.0

# Code quality
black>=23.0.0
pylint>=2.17.0
EOF
    echo -e "${GREEN}✓ requirements.txt created${NC}"
fi

# Create README.md if it doesn't exist
if [ ! -f "README.md" ]; then
    echo "Creating README.md..."
    cat > README.md << 'EOF'
# Solana Investigation Toolkit

Automated, open-source Python toolkit for on-chain Solana blockchain investigations combining real-time transaction monitoring, evidence collection, OSINT correlation, network analysis, and professional reporting.

## 🎯 Key Features

- **Real-Time Monitoring**: 24/7 automated transaction monitoring with instant Telegram alerts
- **Evidence Collection**: Automatic full transaction detail extraction from Solana RPC
- **OSINT Correlation**: Social media (X/Twitter, Telegram) integration for wallet investigation
- **Network Visualization**: Automatic wallet cluster mapping and connection graphing
- **PDF Reports**: Professional investigation reports with timeline and forensic analysis
- **Production Ready**: Docker, systemd service, comprehensive error handling

## 🚀 Quick Start

### Installation

```bash
# Clone repository
git clone https://github.com/CannaChick/solana-investigator.git
cd solana-investigator

# Create virtual environment
python3 -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Configure
cp config.example.yaml config.yaml
# Edit config.yaml with your API credentials
```

### Configuration

Get your API credentials:
- **Twitter API**: https://developer.twitter.com/en/portal/dashboard
- **Telegram Bot**: Message @BotFather on Telegram
- **Telegram MTProto**: https://my.telegram.org/apps

### Usage

```bash
# Authorize Telegram (one-time)
python authorize-telegram.py

# Test configuration
python test-twitter.py
python test-telegram.py
python test-telegram-mtproto.py

# Start monitoring
python src/orchestrator.py --wallet YOUR_WALLET_ADDRESS
```

## 📚 Documentation

- [Installation Guide](docs/INSTALLATION.md)
- [Configuration Guide](docs/CONFIGURATION.md)
- [Usage Examples](docs/USAGE.md)
- [API Reference](docs/API.md)
- [Troubleshooting](docs/TROUBLESHOOTING.md)

## 🔐 Security

- Never commit `config.yaml` to git
- Use GitHub Secrets for CI/CD
- Regenerate exposed API credentials immediately
- Keep Telegram session files private

## 📝 License

MIT License - see [LICENSE](LICENSE) for details

## 🤝 Contributing

Contributions welcome! Please read [CONTRIBUTING.md](CONTRIBUTING.md) first.

## ⚠️ Disclaimer

This toolkit is for legitimate investigation and research purposes only. Users are responsible for compliance with all applicable laws and regulations.
EOF
    echo -e "${GREEN}✓ README.md created${NC}"
fi

echo ""

# =============================================================================
# STEP 3: Initialize Git Repository
# =============================================================================

echo -e "${YELLOW}[3/8] Initializing git repository...${NC}"

if [ ! -d ".git" ]; then
    git init
    echo -e "${GREEN}✓ Git repository initialized${NC}"
else
    echo -e "${GREEN}✓ Git repository already exists${NC}"
fi

echo ""

# =============================================================================
# STEP 4: Configure Git Remote
# =============================================================================

echo -e "${YELLOW}[4/8] Configuring remote repository...${NC}"

REMOTE_URL="https://github.com/CannaChick/solana-investigator.git"

# Check if remote exists
if git remote | grep -q "^origin$"; then
    CURRENT_URL=$(git remote get-url origin)
    if [ "$CURRENT_URL" != "$REMOTE_URL" ]; then
        echo "Updating remote URL..."
        git remote set-url origin "$REMOTE_URL"
        echo -e "${GREEN}✓ Remote URL updated${NC}"
    else
        echo -e "${GREEN}✓ Remote already configured${NC}"
    fi
else
    echo "Adding remote origin..."
    git remote add origin "$REMOTE_URL"
    echo -e "${GREEN}✓ Remote origin added${NC}"
fi

echo "Remote: $REMOTE_URL"
echo ""

# =============================================================================
# STEP 5: Stage Files
# =============================================================================

echo -e "${YELLOW}[5/8] Staging files for commit...${NC}"

# Add all files (respecting .gitignore)
git add .

# Show what's being staged
echo ""
echo "Files to be committed:"
git status --short
echo ""

# Count files
STAGED_COUNT=$(git diff --cached --numstat | wc -l)
echo -e "${GREEN}✓ $STAGED_COUNT files staged${NC}"
echo ""

# =============================================================================
# STEP 6: Final Security Check
# =============================================================================

echo -e "${YELLOW}[6/8] Final security verification...${NC}"

# List staged files that might be sensitive
DANGEROUS_PATTERNS=(
    "config.yaml"
    "*.env"
    "*.pem"
    "*.key"
    "*secret*"
    "*password*"
    "*.session"
)

echo "Checking staged files for sensitive content..."
FOUND_DANGEROUS=0

for pattern in "${DANGEROUS_PATTERNS[@]}"; do
    if git diff --cached --name-only | grep -i "$pattern" > /dev/null 2>&1; then
        echo -e "${RED}⚠️  WARNING: Found potentially sensitive file matching: $pattern${NC}"
        git diff --cached --name-only | grep -i "$pattern"
        FOUND_DANGEROUS=1
    fi
done

if [ $FOUND_DANGEROUS -eq 1 ]; then
    echo ""
    echo -e "${RED}❌ CRITICAL: Sensitive files detected!${NC}"
    echo "Please review the files above and ensure they don't contain credentials."
    echo ""
    read -p "Do you want to continue anyway? (yes/no): " CONTINUE
    if [ "$CONTINUE" != "yes" ]; then
        echo -e "${YELLOW}Push cancelled by user${NC}"
        exit 1
    fi
else
    echo -e "${GREEN}✓ No sensitive files detected${NC}"
fi

echo ""

# =============================================================================
# STEP 7: Commit Changes
# =============================================================================

echo -e "${YELLOW}[7/8] Creating commit...${NC}"

# Get commit message
echo "Enter commit message (or press Enter for default):"
read -p "> " COMMIT_MSG

if [ -z "$COMMIT_MSG" ]; then
    COMMIT_MSG="Update Solana Investigation Toolkit - $(date +%Y-%m-%d)"
fi

# Check if there are changes to commit
if git diff --cached --quiet; then
    echo -e "${YELLOW}⚠️  No changes to commit${NC}"
else
    git commit -m "$COMMIT_MSG"
    echo -e "${GREEN}✓ Changes committed${NC}"
    echo "Commit message: $COMMIT_MSG"
fi

echo ""

# =============================================================================
# STEP 8: Push to GitHub
# =============================================================================

echo -e "${YELLOW}[8/8] Pushing to GitHub...${NC}"

# Set main branch
if git branch --show-current | grep -q "main"; then
    echo "Already on main branch"
else
    echo "Switching to main branch..."
    git branch -M main
fi

# Push to GitHub
echo ""
echo "Pushing to: $REMOTE_URL"
echo ""

if git push -u origin main; then
    echo ""
    echo -e "${GREEN}======================================${NC}"
    echo -e "${GREEN}  ✅ Successfully pushed to GitHub!${NC}"
    echo -e "${GREEN}======================================${NC}"
    echo ""
    echo "Your repository is now available at:"
    echo -e "${BLUE}https://github.com/CannaChick/solana-investigator${NC}"
    echo ""
    echo "Next steps:"
    echo "1. Visit your repository on GitHub"
    echo "2. Add repository description and topics"
    echo "3. Configure GitHub Secrets for CI/CD"
    echo "4. Enable branch protection on main"
    echo "5. Create your first release (v2.0.0)"
    echo ""
else
    echo ""
    echo -e "${RED}❌ Push failed!${NC}"
    echo ""
    echo "Common issues:"
    echo "1. Authentication failed - use a Personal Access Token"
    echo "2. Remote repository doesn't exist - verify URL"
    echo "3. Branch conflicts - try: git pull origin main --rebase"
    echo ""
    echo "To authenticate with a token:"
    echo "  git remote set-url origin https://YOUR_TOKEN@github.com/CannaChick/solana-investigator.git"
    echo ""
    exit 1
fi

# =============================================================================
# Post-Push Summary
# =============================================================================

echo -e "${BLUE}======================================${NC}"
echo -e "${BLUE}  Repository Summary${NC}"
echo -e "${BLUE}======================================${NC}"
echo ""

# Count files by type
echo "Repository contents:"
PYTHON_FILES=$(find . -name "*.py" | wc -l)
MD_FILES=$(find . -name "*.md" | wc -l)
YAML_FILES=$(find . -name "*.yaml" -o -name "*.yml" | wc -l)

echo "  Python files: $PYTHON_FILES"
echo "  Markdown files: $MD_FILES"
echo "  YAML files: $YAML_FILES"
echo ""

# Show latest commit
echo "Latest commit:"
git log -1 --oneline
echo ""

# Show branch
echo "Branch: $(git branch --show-current)"
echo "Remote: $(git remote get-url origin)"
echo ""

echo -e "${GREEN}✅ All done!${NC}"
echo ""
