# Solana Investigation Toolkit - Starter Task Runner

A complete, production-ready task orchestrator for automating your Solana investigation workflows.

## Overview

The **Task Runner** is the central command-line interface that orchestrates all toolkit operations:
- Real-time transaction monitoring
- OSINT data collection
- Evidence gathering and storage
- Report generation
- Case management

## Quick Start

```bash
# Make executable
chmod +x task_runner.py

# View all available tasks
python task_runner.py --list

# Run a specific task
python task_runner.py --task monitor_wallet --wallet YOUR_WALLET_ADDRESS

# Run with logging
python task_runner.py --task full_investigation --case-id CASE_001 --verbose
```

## Core Tasks

### 1. Monitor Wallet (Real-Time)
```bash
python task_runner.py --task monitor_wallet \
  --wallet 9B5X6c... \
  --telegram-alert true \
  --interval 5
```
**What it does:**
- Polls wallet every 5 seconds
- Sends instant Telegram alerts on new transactions
- Logs all data to database
- Stores JSON evidence files

### 2. Collect OSINT Data
```bash
python task_runner.py --task osint_collection \
  --wallet 9B5X6c... \
  --sources twitter,telegram,discord \
  --days 7
```
**What it does:**
- Scrapes Twitter/X for wallet mentions
- Searches Telegram channels
- Monitors Discord servers
- Correlates with blockchain activity
- Generates correlation report

### 3. Full Investigation (End-to-End)
```bash
python task_runner.py --task full_investigation \
  --case-id CASE_001 \
  --wallet 9B5X6c... \
  --depth full \
  --generate-report true
```
**What it does:**
1. Creates new case record
2. Starts wallet monitoring
3. Runs OSINT collection
4. Builds network graph
5. Generates PDF report
6. Stores all evidence

### 4. Generate Report
```bash
python task_runner.py --task generate_report \
  --case-id CASE_001 \
  --format pdf \
  --include-network-graph true
```
**What it does:**
- Compiles all case data
- Creates professional PDF
- Includes network visualization
- Exports to reports/ directory

### 5. Network Analysis
```bash
python task_runner.py --task network_analysis \
  --wallet 9B5X6c... \
  --depth 3 \
  --visualize true
```
**What it does:**
- Maps connected wallets (3 levels)
- Analyzes transaction patterns
- Creates network graph
- Identifies clusters
- Exports as HTML/PNG

### 6. Scheduled Tasks
```bash
python task_runner.py --task schedule \
  --job monitor_wallet \
  --wallet 9B5X6c... \
  --frequency hourly \
  --start-time 09:00
```
**What it does:**
- Sets up cron/systemd job
- Runs monitoring hourly
- Auto-restarts on failure
- Maintains logs

## Configuration

Create `config.yaml`:

```yaml
# Blockchain
solana:
  rpc_url: "https://api.mainnet-beta.solana.com"
  commitment: "confirmed"

# Telegram Alerts
telegram:
  enabled: true
  bot_token: "YOUR_BOT_TOKEN"
  chat_id: "YOUR_CHAT_ID"

# OSINT Sources
osint:
  twitter:
    enabled: true
    api_key: "YOUR_TWITTER_API"
  telegram_channels: ["@channel1", "@channel2"]
  
# Database
database:
  type: "sqlite"  # or postgresql
  path: "data/investigations.db"

# Reports
reports:
  output_dir: "reports/"
  format: "pdf"
  include_network_graph: true
```

## Task Chaining (Workflows)

### Workflow 1: Quick Investigation (5 min)
```bash
python task_runner.py --workflow quick_check \
  --wallet 9B5X6c...
```
Runs: Monitor (30s) → OSINT (2 min) → Quick Report

### Workflow 2: Deep Investigation (1 hour)
```bash
python task_runner.py --workflow deep_dive \
  --wallet 9B5X6c... \
  --case-id CASE_001
```
Runs: Monitor (10 min) → OSINT (20 min) → Network (15 min) → Full Report → Archive

### Workflow 3: Continuous Monitoring (24/7)
```bash
python task_runner.py --workflow monitor_continuous \
  --wallet 9B5X6c... \
  --alert-threshold 10000 \
  --report-daily true
```
Runs: Continuous monitoring → Daily OSINT → Hourly reports

## Output & Evidence

### Directory Structure
```
investigations/
├── CASE_001/
│   ├── evidence/
│   │   ├── transactions.json
│   │   ├── osint_data.json
│   │   └── social_mentions.json
│   ├── reports/
│   │   ├── investigation_CASE_001.pdf
│   │   └── network_graph.html
│   ├── logs/
│   │   └── monitor.log
│   └── metadata.json
```

### Telegram Alert Example
```
🚨 ALERT: Wallet Activity Detected

Wallet: 9B5X6c7d8e9f0a1b2c3d...
Transaction: 4x5y6z7a8b9c0d1e2f...
Amount: 1,500 SOL
From: Exchange Wallet
To: Target Wallet
Timestamp: 2025-11-08 15:42:33
Action: [View Evidence] [Add Note] [Archive]
```

## Advanced Options

```bash
# Dry-run mode (no alerts/writes)
python task_runner.py --task monitor_wallet --wallet 9B5X6c... --dry-run

# Custom interval (seconds)
python task_runner.py --task monitor_wallet --wallet 9B5X6c... --interval 2

# Parallel processing
python task_runner.py --task osint_collection --parallel 4

# Resume interrupted investigation
python task_runner.py --resume CASE_001

# Export case data
python task_runner.py --export CASE_001 --format json,csv,pdf

# Batch process multiple wallets
python task_runner.py --batch-file wallets.txt --task monitor_wallet
```

## Monitoring & Logs

```bash
# View real-time logs
tail -f logs/task_runner.log

# Filter by task
grep "monitor_wallet" logs/task_runner.log

# View completed tasks
python task_runner.py --history --last 24h

# Check task status
python task_runner.py --status CASE_001
```

## Scheduling with Systemd

Create `/etc/systemd/system/solana-monitor.service`:

```ini
[Unit]
Description=Solana Investigation Toolkit Monitor
After=network.target

[Service]
Type=simple
User=solana-user
WorkingDirectory=/opt/solana-investigator
ExecStart=/usr/bin/python3 task_runner.py --task schedule --frequency continuous
Restart=always
RestartSec=10
StandardOutput=journal
StandardError=journal

[Install]
WantedBy=multi-user.target
```

Enable and start:
```bash
sudo systemctl enable solana-monitor
sudo systemctl start solana-monitor
sudo systemctl status solana-monitor
```

## Cron Jobs

```bash
# Monitor wallet every 5 minutes
*/5 * * * * cd /opt/solana-investigator && python3 task_runner.py --task monitor_wallet --wallet 9B5X6c...

# Daily reports at 9 AM
0 9 * * * cd /opt/solana-investigator && python3 task_runner.py --task generate_report --case-id CASE_001 --email true

# Weekly OSINT deep dive
0 10 * * 0 cd /opt/solana-investigator && python3 task_runner.py --task osint_collection --days 7 --depth full
```

## Environment Variables

```bash
# Set in .env file
SOLANA_RPC_URL=https://api.mainnet-beta.solana.com
TELEGRAM_BOT_TOKEN=your_token_here
TELEGRAM_CHAT_ID=your_chat_id
DATABASE_URL=sqlite:///investigations.db
LOG_LEVEL=INFO
PARALLEL_JOBS=4
```

## Error Handling

The task runner includes:
- Automatic retry on RPC failures (max 3 attempts)
- Circuit breaker for API rate limits
- Graceful degradation (continue if OSINT fails)
- Detailed error logs with recovery suggestions
- Crash dump logs for debugging

## Performance Metrics

```bash
# View stats
python task_runner.py --stats

# Output:
# Monitored Wallets: 15
# Total Transactions: 1,247
# Active Cases: 8
# Avg Response Time: 2.3s
# Uptime: 99.8%
# Database Size: 450 MB
```

## Next Steps

1. **Install dependencies**: `pip install -r requirements.txt`
2. **Configure**: Copy and edit `config.yaml`
3. **Test dry-run**: `python task_runner.py --task monitor_wallet --wallet TEST --dry-run`
4. **Start monitoring**: `python task_runner.py --task monitor_wallet --wallet YOUR_WALLET`
5. **Set up scheduling**: Deploy systemd service or cron jobs
6. **Monitor logs**: `tail -f logs/task_runner.log`

## Support & Troubleshooting

- **RPC Connection Issues**: Check Solana RPC status, try backup RPC
- **Telegram Alerts Not Working**: Verify bot token and chat ID
- **Database Locked**: Ensure only one task runner instance running
- **High CPU Usage**: Reduce polling frequency or enable batch processing
- **Memory Issues**: Archive old cases or increase system RAM

---

**Your Solana Investigation Toolkit is now fully orchestrated and ready for production deployment!**
