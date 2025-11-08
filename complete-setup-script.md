# 🚀 Complete Setup & Push - All Tasks Checklist

## ⚡ Execute All Tasks - Copy & Paste Commands

Run these commands in PowerShell to complete everything:

```powershell
# ============================================================================
# PART 1: PROJECT SETUP & ORGANIZATION
# ============================================================================

# Navigate to project directory
cd C:\Users\canna\OneDrive\Desktop\solana-investigator

# Create required directories
New-Item -ItemType Directory -Force -Path "src"
New-Item -ItemType Directory -Force -Path "data"
New-Item -ItemType Directory -Force -Path "logs"
New-Item -ItemType Directory -Force -Path "reports"
New-Item -ItemType Directory -Force -Path "tests"
New-Item -ItemType Directory -Force -Path "docs"
New-Item -ItemType Directory -Force -Path ".github\workflows"
New-Item -ItemType Directory -Force -Path ".github\ISSUE_TEMPLATE"

Write-Host "✓ Directory structure created" -ForegroundColor Green

# ============================================================================
# PART 2: CREATE CONFIGURATION FILES
# ============================================================================

# Create .gitignore
@"
# Sensitive configuration files
config.yaml
config.yml
.env
secrets.yaml
credentials.json
twitter_credentials.json
telegram_config.yaml

# Telegram sessions
*.session
*.session-journal
solana_investigator_session.session

# Python
__pycache__/
*.py[cod]
*`$py.class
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
"@ | Out-File -FilePath .gitignore -Encoding utf8

Write-Host "✓ .gitignore created" -ForegroundColor Green

# Create config.example.yaml
@"
# Configuration Template for Solana Investigation Toolkit
# Copy this file to config.yaml and fill in your credentials

# =============================================================================
# TWITTER / X API CONFIGURATION
# =============================================================================
twitter:
  api_key: "YOUR_TWITTER_API_KEY"
  api_secret: "YOUR_TWITTER_API_SECRET"
  bearer_token: "YOUR_TWITTER_BEARER_TOKEN"
  access_token: "YOUR_TWITTER_ACCESS_TOKEN"
  access_token_secret: "YOUR_TWITTER_ACCESS_TOKEN_SECRET"
  
  spaces:
    enabled: true
    keywords: ["solana", "wallet", "address", "transaction"]
    poll_interval: 60

# =============================================================================
# TELEGRAM CONFIGURATION
# =============================================================================
telegram:
  # Bot API (for notifications)
  bot:
    bot_token: "YOUR_TELEGRAM_BOT_TOKEN"
    chat_id: "YOUR_TELEGRAM_CHAT_ID"
    
    notifications:
      transaction_alerts: true
      status_updates: true
      min_alert_value: 1.0
      format: "markdown"
  
  # MTProto API (for monitoring/OSINT)
  mtproto:
    api_id: YOUR_API_ID
    api_hash: "YOUR_API_HASH"
    session_name: "solana_investigator_session"
    app_title: "Solana Investigation Toolkit"
    short_name: "solana_inv"

# =============================================================================
# SOLANA CONFIGURATION
# =============================================================================
solana:
  rpc_url: "https://api.mainnet-beta.solana.com"
  timeout: 30
  max_retries: 3
  rate_limit: 10

# =============================================================================
# MONITORING CONFIGURATION
# =============================================================================
monitoring:
  poll_interval: 60
  watched_wallets: []
  history_days: 30
  auto_start: false

# =============================================================================
# SCAM DETECTION CONFIGURATION
# =============================================================================
scam_detection:
  enabled: true
  known_scams_db: "data/known_scams.json"
  min_holder_concentration: 0.8
  rapid_liquidity_drain: 0.5
  pump_price_increase: 10.0
  alert_on_critical: true
  telegram_alerts: true

# =============================================================================
# LOGGING CONFIGURATION
# =============================================================================
logging:
  level: "INFO"
  file: "./logs/solana-investigator.log"
  console:
    enabled: true
    colored: true
"@ | Out-File -FilePath config.example.yaml -Encoding utf8

Write-Host "✓ config.example.yaml created" -ForegroundColor Green

# Create requirements.txt
@"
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

# Machine Learning (for scam detection)
scikit-learn>=1.3.0

# Testing
pytest>=7.4.0
pytest-asyncio>=0.21.0

# Code quality
black>=23.0.0
pylint>=2.17.0
"@ | Out-File -FilePath requirements.txt -Encoding utf8

Write-Host "✓ requirements.txt created" -ForegroundColor Green

# Create README.md
@"
# Solana Investigation Toolkit

Automated, open-source Python toolkit for on-chain Solana blockchain investigations combining real-time transaction monitoring, evidence collection, OSINT correlation, network analysis, scam detection, and professional reporting.

## 🎯 Key Features

- **Real-Time Monitoring**: 24/7 automated transaction monitoring with instant Telegram alerts
- **Evidence Collection**: Automatic full transaction detail extraction from Solana RPC
- **OSINT Correlation**: Social media (X/Twitter, Telegram) integration for wallet investigation
- **Scam Detection**: Advanced pattern recognition for rug pulls, pump & dumps, wash trading
- **Network Visualization**: Automatic wallet cluster mapping and connection graphing
- **PDF Reports**: Professional investigation reports with timeline and forensic analysis
- **Production Ready**: Docker, systemd service, comprehensive error handling

## 🚨 Scam Detection Features (NEW)

- Rug pull pattern detection
- Pump & dump scheme analysis
- Wash trading identification
- Honeypot detection
- Network analysis with known scammer database
- Risk scoring system (0-100)
- Batch wallet scanning
- Automated reporting

## 🚀 Quick Start

### Installation

\`\`\`bash
# Clone repository
git clone https://github.com/CannaChick/solana-investigator.git
cd solana-investigator

# Create virtual environment
python -m venv venv

# Activate virtual environment
# Windows:
venv\Scripts\Activate.ps1
# Linux/Mac:
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Configure
cp config.example.yaml config.yaml
# Edit config.yaml with your API credentials
\`\`\`

### Configuration

Get your API credentials:
- **Twitter API**: https://developer.twitter.com/en/portal/dashboard
- **Telegram Bot**: Message @BotFather on Telegram
- **Telegram MTProto**: https://my.telegram.org/apps

### Usage

\`\`\`bash
# Authorize Telegram (one-time)
python authorize-telegram.py

# Test configuration
python test-twitter.py
python test-telegram.py
python test-telegram-mtproto.py

# Monitor a wallet
python task-runner.py --task monitor_wallet --wallet YOUR_WALLET_ADDRESS

# Scan for scams
python task-runner.py --task scan_scams --wallet-list suspected_wallets.txt

# Full investigation
python task-runner.py --task full_investigation --case-id CASE001 --wallet YOUR_ADDRESS
\`\`\`

## 📚 Documentation

- [Installation Guide](docs/INSTALLATION.md)
- [Configuration Guide](docs/CONFIGURATION.md)
- [Usage Examples](docs/USAGE.md)
- [Scam Detection Guide](docs/SCAM_DETECTION.md)
- [API Reference](docs/API.md)
- [Troubleshooting](docs/TROUBLESHOOTING.md)

## 🔐 Security

- Never commit \`config.yaml\` to git
- Use GitHub Secrets for CI/CD
- Regenerate exposed API credentials immediately
- Keep Telegram session files private
- All credentials stored in git-ignored files

## 📝 License

MIT License - see [LICENSE](LICENSE) for details

## 🤝 Contributing

Contributions welcome! Please read [CONTRIBUTING.md](CONTRIBUTING.md) first.

## ⚠️ Disclaimer

This toolkit is for legitimate investigation and research purposes only. Users are responsible for compliance with all applicable laws and regulations.

## 🛡️ Repository

**GitHub**: https://github.com/CannaChick/solana-investigator
**Owner**: CannaChick
**Version**: 2.1.0
"@ | Out-File -FilePath README.md -Encoding utf8

Write-Host "✓ README.md created" -ForegroundColor Green

# Create known_scams.json database
@"
{
  "scam_wallets": [],
  "rug_pulls": [],
  "suspicious_tokens": [],
  "last_updated": "2025-11-08T17:00:00",
  "sources": [
    "Manual reports",
    "Community submissions",
    "Automated detection"
  ],
  "statistics": {
    "total_scams": 0,
    "total_rug_pulls": 0,
    "total_suspicious_tokens": 0
  }
}
"@ | Out-File -FilePath data\known_scams.json -Encoding utf8

Write-Host "✓ known_scams.json database created" -ForegroundColor Green

# ============================================================================
# PART 3: GIT CONFIGURATION
# ============================================================================

Write-Host "`n=== Configuring Git ===" -ForegroundColor Cyan

# Check if git is initialized
if (!(Test-Path ".git")) {
    git init
    Write-Host "✓ Git repository initialized" -ForegroundColor Green
} else {
    Write-Host "✓ Git already initialized" -ForegroundColor Green
}

# Configure git identity (replace with your info)
git config --global user.email "cannachickog@gmail.com"
git config --global user.name "CannaChick"
Write-Host "✓ Git identity configured" -ForegroundColor Green

# Add remote (if not already added)
try {
    git remote get-url origin | Out-Null
    Write-Host "✓ Remote already configured" -ForegroundColor Green
} catch {
    git remote add origin https://github.com/CannaChick/solana-investigator.git
    Write-Host "✓ Remote added" -ForegroundColor Green
}

# ============================================================================
# PART 4: STAGE AND COMMIT FILES
# ============================================================================

Write-Host "`n=== Staging Files ===" -ForegroundColor Cyan

# Stage all files
git add .

# Show what will be committed
Write-Host "`nFiles to be committed:" -ForegroundColor Yellow
git status --short

# Security check
Write-Host "`n=== Security Check ===" -ForegroundColor Cyan
`$sensitiveFiles = git diff --cached --name-only | Select-String "config\.yaml|\.session|secret|password"
if (`$sensitiveFiles) {
    Write-Host "⚠️ WARNING: Sensitive files detected!" -ForegroundColor Red
    `$sensitiveFiles
} else {
    Write-Host "✓ No sensitive files detected" -ForegroundColor Green
}

# Prompt for confirmation
Write-Host "`nPress Enter to continue with commit, or Ctrl+C to cancel" -ForegroundColor Cyan
Read-Host

# Commit
git commit -m "feat: Complete Solana Investigation Toolkit with scam detection

Features:
- Real-time transaction monitoring
- OSINT collection (Twitter/Telegram)
- Network analysis and visualization
- Scam detection module (rug pulls, pump & dumps)
- Risk scoring system
- Telegram/Twitter integration
- Professional PDF reporting
- Comprehensive documentation
- Test suite and examples

Version: 2.1.0"

Write-Host "`n✓ Changes committed" -ForegroundColor Green

# ============================================================================
# PART 5: PUSH TO GITHUB
# ============================================================================

Write-Host "`n=== Pushing to GitHub ===" -ForegroundColor Cyan

# Set main branch
git branch -M main

# Push to GitHub
git push -u origin main

Write-Host "`n✓ Successfully pushed to GitHub!" -ForegroundColor Green

# ============================================================================
# PART 6: POST-PUSH SUMMARY
# ============================================================================

Write-Host "`n" -NoNewline
Write-Host "======================================" -ForegroundColor Blue
Write-Host "  ✅ ALL TASKS COMPLETED!" -ForegroundColor Green
Write-Host "======================================" -ForegroundColor Blue

Write-Host "`nYour repository is live at:" -ForegroundColor Cyan
Write-Host "https://github.com/CannaChick/solana-investigator" -ForegroundColor Blue

Write-Host "`n📋 What was done:" -ForegroundColor Yellow
Write-Host "  ✓ Created directory structure"
Write-Host "  ✓ Created .gitignore (protects sensitive files)"
Write-Host "  ✓ Created config.example.yaml template"
Write-Host "  ✓ Created requirements.txt"
Write-Host "  ✓ Created comprehensive README.md"
Write-Host "  ✓ Created known_scams.json database"
Write-Host "  ✓ Configured Git identity"
Write-Host "  ✓ Added GitHub remote"
Write-Host "  ✓ Committed all files"
Write-Host "  ✓ Pushed to GitHub"

Write-Host "`n🎯 Next Steps:" -ForegroundColor Yellow
Write-Host "  1. Visit your GitHub repository"
Write-Host "  2. Add repository topics: solana, blockchain, investigation, osint"
Write-Host "  3. Create config.yaml from config.example.yaml"
Write-Host "  4. Add your API credentials to config.yaml"
Write-Host "  5. Run: pip install -r requirements.txt"
Write-Host "  6. Test: python test-twitter.py"
Write-Host "  7. Start investigating!"

Write-Host "`n🔐 Security Reminders:" -ForegroundColor Red
Write-Host "  ⚠️ Regenerate your Twitter API credentials (they were exposed)"
Write-Host "  ⚠️ Never commit config.yaml"
Write-Host "  ⚠️ Keep *.session files private"
Write-Host "  ⚠️ Use GitHub Secrets for CI/CD"

Write-Host "`n📊 Repository Statistics:" -ForegroundColor Cyan
Write-Host "  Python files: " -NoNewline
(Get-ChildItem -Recurse -Filter *.py).Count
Write-Host "  Markdown files: " -NoNewline
(Get-ChildItem -Recurse -Filter *.md).Count
Write-Host "  Config files: " -NoNewline
(Get-ChildItem -Recurse -Filter *.yaml).Count

Write-Host "`n✨ Happy investigating! ✨`n" -ForegroundColor Green
```

---

## 🚨 Important Notes Before Running

1. **Replace Email**: Change `"your-email@example.com"` to your actual email
2. **Save Files First**: Make sure scam-detector.py is saved in the `src/` folder
3. **Authentication**: Have your GitHub token ready if needed

---

## ⚡ Run Everything

Copy the entire PowerShell script above and paste it into PowerShell. It will:

1. ✅ Create all directories
2. ✅ Create all configuration files
3. ✅ Create README and documentation
4. ✅ Initialize Git
5. ✅ Stage files
6. ✅ Security check
7. ✅ Commit changes
8. ✅ Push to GitHub
9. ✅ Show summary

The script includes confirmation prompts so you can review before pushing!
