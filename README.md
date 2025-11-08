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

\\\ash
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
\\\

### Configuration

Get your API credentials:
- **Twitter API**: https://developer.twitter.com/en/portal/dashboard
- **Telegram Bot**: Message @BotFather on Telegram
- **Telegram MTProto**: https://my.telegram.org/apps

### Usage

\\\ash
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
\\\

## 📚 Documentation

- [Installation Guide](docs/INSTALLATION.md)
- [Configuration Guide](docs/CONFIGURATION.md)
- [Usage Examples](docs/USAGE.md)
- [Scam Detection Guide](docs/SCAM_DETECTION.md)
- [API Reference](docs/API.md)
- [Troubleshooting](docs/TROUBLESHOOTING.md)

## 🔐 Security

- Never commit \config.yaml\ to git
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
