# GitHub Repository Setup Checklist

## ✅ Pre-Setup Requirements

- [ ] GitHub account created (https://github.com/join)
- [ ] Git installed locally (`git --version`)
- [ ] GitHub CLI installed (optional, for easier setup: https://cli.github.com)
- [ ] All toolkit files ready in local directory
- [ ] Python 3.8+ installed
- [ ] Virtual environment working

---

## ✅ PHASE 1: Repository Creation

### Step 1.1: Create Repository on GitHub

**Option A: Using Web Interface**
- [ ] Go to https://github.com/new
- [ ] Repository name: `solana-investigator`
- [ ] Description: `Automated Solana blockchain investigation toolkit`
- [ ] Visibility: **Public**
- [ ] Initialize repository: **NO** (we have code already)
- [ ] Click "Create repository"

**Option B: Using GitHub CLI**
- [ ] Run: `gh repo create solana-investigator --public --source=. --remote=origin --push`
- [ ] Verify: `git remote -v`

### Step 1.2: Connect Local Repository

```bash
# Initialize git (if not already done)
git init

# Add all files
git add .

# Create initial commit
git commit -m "Initial commit: Solana investigation automation toolkit"

# Set main branch
git branch -M main

# Add remote
git remote add origin https://github.com/YOUR_USERNAME/solana-investigator.git

# Push to GitHub
git push -u origin main
```

**Verification:**
- [ ] Check GitHub: https://github.com/YOUR_USERNAME/solana-investigator
- [ ] README.md displays correctly
- [ ] All files visible
- [ ] Main branch selected

---

## ✅ PHASE 2: Repository Configuration

### Step 2.1: Add Repository Metadata

**Topics** (Settings > General > Topics)
- [ ] solana
- [ ] blockchain
- [ ] investigation
- [ ] osint
- [ ] automation
- [ ] python
- [ ] cryptocurrency

Command (GitHub CLI):
```bash
gh repo edit solana-investigator \
  --add-topic solana \
  --add-topic blockchain \
  --add-topic investigation \
  --add-topic osint \
  --add-topic automation \
  --add-topic python \
  --add-topic cryptocurrency
```

**Repository Details** (Settings > General)
- [ ] Description: "Automated Solana on-chain investigation toolkit"
- [ ] Homepage URL: (optional)
- [ ] Visibility: Public
- [ ] Issues: Enabled
- [ ] Discussions: Enabled
- [ ] Wiki: Disabled
- [ ] Projects: Enabled

### Step 2.2: Configure Main Branch Protection

**Settings > Branches > Add rule**
- [ ] Branch name pattern: `main`
- [ ] Require pull request reviews: YES (1 reviewer)
- [ ] Require status checks: YES
- [ ] Require branches up to date: YES
- [ ] Include administrators: YES
- [ ] Dismiss stale PR approvals: YES
- [ ] Save changes

### Step 2.3: Configure GitHub Discussions

**Settings > General**
- [ ] Enable Discussions: YES
- [ ] Select template: General discussion

### Step 2.4: Add Collaborators (if team)

**Settings > Collaborators**
- [ ] Add team members as collaborators
- [ ] Assign roles (Admin, Maintain, Write, Triage, Read)

---

## ✅ PHASE 3: Code Quality Setup

### Step 3.1: Create GitHub Actions CI/CD Workflow

**Create file: `.github/workflows/tests.yml`**

```yaml
name: Tests & Lint

on: [push, pull_request]

jobs:
  test:
    runs-on: ubuntu-latest
    strategy:
      matrix:
        python-version: [3.8, 3.9, '3.10', 3.11]

    steps:
    - uses: actions/checkout@v3
    - uses: actions/setup-python@v4
      with:
        python-version: ${{ matrix.python-version }}
    
    - name: Install dependencies
      run: |
        pip install -r requirements.txt
        pip install pytest pytest-asyncio black pylint
    
    - name: Format check
      run: black --check src/
    
    - name: Lint
      run: pylint src/ || true
    
    - name: Run tests
      run: pytest tests/ -v
```

**Verification:**
- [ ] File created in `.github/workflows/tests.yml`
- [ ] Committed and pushed to GitHub
- [ ] Actions tab shows workflow

### Step 3.2: Add Issue Templates

**Create: `.github/ISSUE_TEMPLATE/bug_report.md`**

```markdown
---
name: Bug Report
about: Report a bug
title: "[BUG] "
labels: bug
assignees: ''
---

## Description
<!-- Clear description of the bug -->

## Steps to Reproduce
1. 
2. 
3. 

## Expected Behavior
<!-- What should happen -->

## Actual Behavior
<!-- What actually happened -->

## Environment
- Python version:
- OS:
- Solana RPC:

## Logs
<!-- Include relevant error logs -->
```

**Create: `.github/ISSUE_TEMPLATE/feature_request.md`**

```markdown
---
name: Feature Request
about: Suggest an enhancement
title: "[FEATURE] "
labels: enhancement
---

## Description
<!-- Clear description of requested feature -->

## Use Case
<!-- Why is this needed? -->

## Proposed Solution
<!-- How should it work? -->
```

**Verification:**
- [ ] Files created in `.github/ISSUE_TEMPLATE/`
- [ ] GitHub shows templates when creating issues

### Step 3.3: Add Pull Request Template

**Create: `.github/PULL_REQUEST_TEMPLATE.md`**

```markdown
## Description
<!-- Brief description of changes -->

## Type of Change
- [ ] Bug fix
- [ ] New feature
- [ ] Documentation update
- [ ] Performance improvement

## Testing
<!-- How was this tested? -->

## Checklist
- [ ] Code follows style guidelines
- [ ] Tests added/updated
- [ ] Documentation updated
- [ ] No breaking changes
```

**Verification:**
- [ ] File created in `.github/`
- [ ] Template appears when creating PRs

---

## ✅ PHASE 4: Documentation & Releases

### Step 4.1: Create Initial Release

```bash
# Create version tag
git tag -a v2.0.0 -m "Release version 2.0.0"

# Push tag to GitHub
git push origin v2.0.0
```

**On GitHub: Releases**
- [ ] Go to Releases tab
- [ ] v2.0.0 appears
- [ ] Click "Auto-generate release notes"
- [ ] Review generated content
- [ ] Publish release

**Manual Release Description (if needed):**
```markdown
## Features
- Real-time transaction monitoring
- Automated evidence collection
- OSINT correlation
- Network visualization
- PDF report generation
- Production deployment ready

## Installation
See [QUICKSTART.md](https://github.com/YOUR_USERNAME/solana-investigator/blob/main/QUICKSTART.md)

## Documentation
- [Installation Guide](https://github.com/YOUR_USERNAME/solana-investigator/blob/main/docs/INSTALLATION.md)
- [Usage Examples](https://github.com/YOUR_USERNAME/solana-investigator/blob/main/docs/USAGE.md)
- [Deployment Guide](https://github.com/YOUR_USERNAME/solana-investigator/blob/main/docs/DEPLOYMENT.md)
```

### Step 4.2: Set Up GitHub Pages (Optional)

**Settings > Pages**
- [ ] Source: Deploy from branch
- [ ] Branch: main
- [ ] Directory: /docs
- [ ] Click Save

**Verification:**
- [ ] GitHub Pages URL appears in repository header
- [ ] Documentation accessible at `https://YOUR_USERNAME.github.io/solana-investigator/`

### Step 4.3: Enable Discussions & Releases

**Insights > Community**
- [ ] README present: ✓
- [ ] LICENSE present: ✓
- [ ] Contributing guidelines present: ✓
- [ ] Code of Conduct: Optional

---

## ✅ PHASE 5: Security & Secrets

### Step 5.1: Configure Secrets (for CI/CD)

**Settings > Secrets and variables > Actions**

**New repository secrets:**
- [ ] Name: `TELEGRAM_BOT_TOKEN` | Value: `YOUR_BOT_TOKEN`
- [ ] Name: `DEPLOYMENT_KEY` | Value: `YOUR_SSH_KEY` (optional)

**Usage in workflows:**
```yaml
- name: Notify on failure
  if: failure()
  run: |
    curl -X POST https://api.telegram.org/bot${{ secrets.TELEGRAM_BOT_TOKEN }}/sendMessage
```

### Step 5.2: Security Best Practices

- [ ] Review allowed actions (Settings > Actions)
- [ ] Enable branch protection for main
- [ ] Disable force pushes to main
- [ ] Require PR reviews
- [ ] Set up CODEOWNERS file (optional)

**Create: `.github/CODEOWNERS`**
```
# Default owners for all files
* @YOUR_USERNAME

# Python files
*.py @YOUR_USERNAME

# Documentation
/docs/ @YOUR_USERNAME
```

---

## ✅ PHASE 6: Verify Repository

### Step 6.1: Visual Inspection

- [ ] README.md displays correctly (with images, formatting)
- [ ] All files are listed in the file browser
- [ ] File count shown (should be 35-50 files)
- [ ] Language detection shows Python (correct %)
- [ ] License shows MIT

### Step 6.2: Test CI/CD Pipeline

```bash
# Make a test commit
echo "# Test" >> test.txt
git add test.txt
git commit -m "test: trigger CI"
git push

# Check Actions tab
# Should see workflow running
# Should complete successfully
```

- [ ] Workflow runs on push
- [ ] All jobs pass
- [ ] Badge appears in README

### Step 6.3: Test Pull Request Workflow

```bash
# Create test branch
git checkout -b test/pr-test

# Make change
echo "test" >> test.txt
git add test.txt
git commit -m "test: pr workflow"
git push origin test/pr-test
```

- [ ] Open PR from test branch to main
- [ ] Branch protection rules apply
- [ ] CI/CD runs automatically
- [ ] PR template appears
- [ ] Merge button disabled until checks pass
- [ ] Close PR without merging

```bash
git checkout main
git branch -d test/pr-test
git push origin --delete test/pr-test
```

### Step 6.4: Test Issue Creation

- [ ] Create test issue
- [ ] Bug report template available
- [ ] Feature request template available
- [ ] Close test issue

---

## ✅ PHASE 7: Sharing & Promotion

### Step 7.1: Add Repository Badges

**Add to README.md:**

```markdown
# Solana Investigation Toolkit

[![GitHub Release](https://img.shields.io/github/v/release/YOUR_USERNAME/solana-investigator)](https://github.com/YOUR_USERNAME/solana-investigator/releases)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Python 3.8+](https://img.shields.io/badge/python-3.8+-blue.svg)](https://www.python.org/downloads/)
[![Tests](https://github.com/YOUR_USERNAME/solana-investigator/actions/workflows/tests.yml/badge.svg)](https://github.com/YOUR_USERNAME/solana-investigator/actions)

...rest of README
```

### Step 7.2: Publish to Communities

- [ ] Share on Reddit: r/solana, r/Python, r/cryptocurrency
- [ ] Share on Discord: Solana community servers
- [ ] Share on Twitter/X with #solana #blockchain #automation
- [ ] Add to Product Hunt (optional)
- [ ] Submit to GitHub trending (automatic)

### Step 7.3: Create Blog Post (Optional)

- [ ] Announce project on dev.to
- [ ] Write technical tutorial
- [ ] Share usage examples
- [ ] Link back to GitHub

---

## ✅ FINAL VERIFICATION CHECKLIST

**Repository Page:**
- [ ] Repository name: solana-investigator
- [ ] Description: visible and correct
- [ ] Topics: 7 topics showing
- [ ] Stars/Watchers: showing
- [ ] Main branch: "main"
- [ ] MIT License badge: showing
- [ ] README: renders correctly
- [ ] Latest commit: recent

**Files & Folders:**
- [ ] `/src/` - Python modules (7 files)
- [ ] `/config/` - Configuration templates
- [ ] `/docs/` - Documentation (6+ files)
- [ ] `/scripts/` - Deployment scripts (4 files)
- [ ] `/tests/` - Unit tests
- [ ] `/examples/` - Example usage
- [ ] `.github/` - Actions and templates
- [ ] Root files: README.md, LICENSE, requirements.txt, etc.

**CI/CD:**
- [ ] Tests workflow showing in Actions tab
- [ ] All test runs pass (green checkmarks)
- [ ] Coverage badge (if configured)
- [ ] Latest build: passing

**Features Enabled:**
- [ ] Issues: enabled, templates available
- [ ] Discussions: enabled
- [ ] Projects: enabled (beta)
- [ ] Wiki: disabled
- [ ] GitHub Pages: enabled (optional)

**Security:**
- [ ] Branch protection enabled for main
- [ ] Status checks required
- [ ] PR reviews required (1)
- [ ] Secrets configured (if needed)
- [ ] No sensitive data in public files

---

## ✅ NEXT STEPS (Post-Setup)

### Immediate Actions
- [ ] Add stargazers/watchers
- [ ] Monitor issues and discussions
- [ ] Respond to any activity
- [ ] Keep dependencies updated

### Short Term (1-2 weeks)
- [ ] Gather initial feedback
- [ ] Fix any reported bugs
- [ ] Welcome first contributors
- [ ] Create second release if needed

### Medium Term (1-3 months)
- [ ] Implement priority enhancements
- [ ] Grow contributor base
- [ ] Improve documentation
- [ ] Create tutorial posts

### Long Term (3+ months)
- [ ] Build active community
- [ ] Plan roadmap
- [ ] Consider organization (if large)
- [ ] Explore sponsorship (if applicable)

---

## 📋 REPOSITORY STATISTICS

Expected post-setup:
- **Files:** 35-50
- **Folders:** 8-10
- **Lines of Code:** 2,000+
- **Lines of Documentation:** 5,000+
- **Test Coverage:** 60-80%
- **Dependencies:** ~15
- **Supported Python:** 3.8, 3.9, 3.10, 3.11
- **License:** MIT
- **Status:** Production Ready

---

## 🎉 SUCCESS INDICATORS

✅ Repository is public and discoverable  
✅ All code is properly formatted and tested  
✅ CI/CD pipeline is working  
✅ Branch protection is enforced  
✅ Documentation is complete  
✅ Issues/PRs templates are available  
✅ First release is published  
✅ Community is engaged  

---

## 📞 SUPPORT & RESOURCES

**GitHub Documentation:**
- https://docs.github.com/ - Official docs
- https://cli.github.com/manual/ - GitHub CLI reference
- https://git-scm.com/doc - Git documentation

**Community:**
- https://github.com/topics/solana - Solana projects
- https://github.community/ - GitHub Community

**Tools:**
- https://shields.io/ - README badges
- https://gitignore.io/ - .gitignore generator
- https://www.gitbook.com/ - Documentation hosting

---

## ✅ COMPLETION CHECKLIST

- [ ] All 10 phases completed
- [ ] Repository created and configured
- [ ] Code pushed to GitHub
- [ ] CI/CD pipeline working
- [ ] Documentation complete
- [ ] First release published
- [ ] Community notified
- [ ] Repository URL: `https://github.com/YOUR_USERNAME/solana-investigator`
- [ ] Ready for public contribution
- [ ] Maintenance plan established

---

**Setup Completion Date:** _________________  
**Last Updated:** November 7, 2025  
**Status:** ✅ READY FOR PUBLIC RELEASE

---

For any issues or questions, refer to:
- GitHub Documentation: https://docs.github.com
- Community Discussions: GitHub > Discussions tab
- Issues Tracker: GitHub > Issues tab
