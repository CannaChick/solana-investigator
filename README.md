# Solana Investigation Toolkit

An automated, open-source Python toolkit for on-chain Solana blockchain investigations combining real-time transaction monitoring, evidence collection, OSINT correlation, network analysis, and professional reporting.

## 🎯 Key Features

- **Real-Time Monitoring**: 24/7 automated transaction monitoring with instant Telegram alerts
- **Evidence Collection**: Automatic full transaction detail extraction from Solana RPC
- **OSINT Correlation**: Social media (X/Twitter Spaces) integration for wallet investigation
- **Network Visualization**: Automatic wallet cluster mapping and connection graphing
- **PDF Reports**: Professional investigation reports with timeline and forensic analysis
- **Case Management**: Track multiple concurrent investigations
- **Production Ready**: Systemd service, cron scheduling, comprehensive error handling

## 📋 Quick Start

### Installation (5 minutes)

```bash
# Clone repository
git clone https://github.com/yourusername/solana-investigator.git
cd solana-investigator

# Create virtual environment
python3 -m venv venv
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Copy and configure
cp config/config.example.yaml config.yaml
nano config.yaml  # Edit with your settings

# Initialize database
python3 src/logger.py

# Start monitoring
sudo systemctl start solana-monitor
```

### Basic Usage

```bash
# Real-time monitoring (24/7)
python3 src/orchestrator.py monitor

# New investigation
python3 src/orchestrator.py new --case-id CASE-001 --wallets <address>

# Generate report
python3 src/orchestrator.py report --case-id CASE-001

# View network graph
python3 src/orchestrator.py graph --case-id CASE-001
```

## 🏗️ Architecture

```
Solana RPC API
    ↓
Monitor (poll every 60s)
    ├→ Log to Database
    ├→ Send Telegram Alert
    └→ Collect Evidence
         ↓
      Extract Wallets
         ↓
      OSINT Search (X Spaces)
         ↓
      Build Network Graph
         ↓
      Generate Report (PDF)
```

## 📦 What's Included

### Core Modules
- `enhanced_monitor_transactions.py` - Real-time transaction monitoring
- `collector.py` - Blockchain evidence collection
- `osint_spaces.py` - Social media correlation
- `cluster_map.py` - Network visualization
- `report_generator.py` - PDF report creation
- `orchestrator.py` - Master command interface

### Configuration
- `config.yaml` - Central configuration (Solana RPC, Telegram, wallets)
- `config.example.yaml` - Template configuration

### Documentation
- `QUICKSTART.md` - 5-minute setup guide
- `INSTALLATION.md` - Detailed installation instructions
- `DEPLOYMENT.md` - Production deployment guide
- `USAGE.md` - Complete usage examples
- `ARCHITECTURE.md` - System architecture details
- `TROUBLESHOOTING.md` - Common issues and solutions

### Deployment
- `scripts/setup.sh` - Automated setup script
- `scripts/deploy.sh` - Production deployment
- `scripts/backup.sh` - Database backup automation
- `Dockerfile` - Docker container support

### Tests & Examples
- `tests/` - Unit tests for all components
- `examples/` - Usage examples and tutorials

## 🔧 Configuration

Edit `config.yaml` with your settings:

```yaml
solana:
  rpc_url: "https://api.mainnet-beta.solana.com"  # Or Helius/QuickNode

monitoring:
  wallets:
    - "YourSolanaAddressHere"
  poll_interval: 60

telegram:
  bot_token: "YOUR_BOT_TOKEN"
  chat_id: "YOUR_CHAT_ID"

database:
  path: "solana_cases.db"
```

See `config/config.example.yaml` for full options.

## 🚀 Deployment

### Development (Testing)
```bash
python3 src/orchestrator.py monitor
```

### Production (24/7)
```bash
sudo systemctl start solana-monitor
sudo journalctl -u solana-monitor -f
```

### Docker
```bash
docker build -t solana-investigator .
docker run -d --name solana-monitor solana-investigator
```

See `DEPLOYMENT.md` for detailed instructions.

## 📊 Performance

| Component | Time | Cost/Month |
|-----------|------|-----------|
| Transaction Detection | 60s (polling) | Free (public RPC) |
| Evidence Collection | 2-5s | - |
| OSINT Search | 10-30s | - |
| Report Generation | 10-20s | - |
| **Production Setup** | - | **$57-375** |

(Cost includes server + premium RPC provider)

## 🔑 Key Workflows

### Workflow 1: Continuous Monitoring
Monitor wallets 24/7 with instant alerts via Telegram and automatic logging.

### Workflow 2: New Investigation
Initialize case → fetch historical data → run OSINT → build graphs → generate report.

### Workflow 3: Incident Response
Alert → auto-collect evidence → run OSINT → generate incident report → flag for review.

### Workflow 4: Scheduled Reports
Daily/weekly automated report generation with case summaries and statistics.

## 🛠️ Development

### Setup Development Environment
```bash
git clone https://github.com/yourusername/solana-investigator.git
cd solana-investigator
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
pip install pytest pytest-asyncio black pylint
```

### Run Tests
```bash
pytest tests/
pytest -v --cov=src/
```

### Code Style
```bash
black src/
pylint src/
```

## 📚 Documentation

- [Quick Start](QUICKSTART.md) - 5-minute setup
- [Installation Guide](docs/INSTALLATION.md) - Detailed setup
- [Deployment Guide](docs/DEPLOYMENT.md) - Production deployment
- [Usage Examples](docs/USAGE.md) - Command examples
- [Architecture](docs/ARCHITECTURE.md) - System design
- [API Reference](docs/API.md) - Component APIs
- [Troubleshooting](docs/TROUBLESHOOTING.md) - Common issues

## 🐛 Issues & Support

- Report bugs: [GitHub Issues](https://github.com/yourusername/solana-investigator/issues)
- Ask questions: [GitHub Discussions](https://github.com/yourusername/solana-investigator/discussions)
- Security issues: Contact maintainers privately

## 🤝 Contributing

Contributions welcome! Please:

1. Fork repository
2. Create feature branch
3. Follow code style guidelines
4. Add tests for new features
5. Submit Pull Request

See [CONTRIBUTING.md](CONTRIBUTING.md) for detailed guidelines.

## 📈 Roadmap

### High Priority
- [ ] WebSocket real-time updates (replacing polling)
- [ ] Twitter API v2 integration (replacing web scraping)
- [ ] Interactive network graphs (Plotly/Pyvis)
- [ ] Risk scoring system (AML/KYC integration)

### Medium Priority
- [ ] Web dashboard (Flask/FastAPI)
- [ ] SPL token analysis
- [ ] Multi-chain support (Ethereum, Bitcoin)
- [ ] Machine learning anomaly detection

### Low Priority
- [ ] Mobile app
- [ ] REST API
- [ ] Third-party integrations (Salesforce, Jira)
- [ ] Advanced ML features

## 📜 License

MIT License - See [LICENSE](LICENSE) file

## ⚖️ Disclaimer

This toolkit is provided for legal investigation purposes only. Users are responsible for:
- Complying with all applicable laws and regulations
- Respecting privacy and data protection regulations
- Obtaining proper authorization before monitoring wallets
- Using collected data responsibly

## 🙏 Acknowledgments

- Solana Foundation for blockchain infrastructure
- OSINT community for investigation methodologies
- Open-source contributors (NetworkX, ReportLab, BeautifulSoup, etc.)

## 📞 Contact

- GitHub: [@yourusername](https://github.com/yourusername)
- Issues: [GitHub Issues](https://github.com/yourusername/solana-investigator/issues)
- Email: support@example.com

---

**Version:** 2.0 Enhanced  
**Last Updated:** November 2025  
**Status:** Active Development  
**Python Version:** 3.8+  
**License:** MIT
