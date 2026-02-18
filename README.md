# Team Blueprints 🏢

> *"Don't just hire an agent. Deploy a team."*

**Universal Agent Team Templates** for OpenClaw, OpenAI, and beyond.

## The Franchise Model

Every profession gets **BOTH:**
- 🎭 **Character Soul** → `soul-blueprints/professional/the-{profession}.md`
- 🏗️ **Operational Team** → `team-blueprints/{industry}-team/`

## Industry Rollout Priority

| # | Industry | Status | Template |
|---|----------|--------|----------|
| 1 | **Chiropractic** | 🏗️ IN PROGRESS | chiro-team |
| 2 | **Education** | 📋 PLANNED | education-suite |
| 3 | **Tech Companies** | 📋 PLANNED | tech-startup-team |
| 4 | **Legal** | 📋 PLANNED | legal-practice-team |
| 5 | **Medical** | 📋 PLANNED | medical-practice-team |
| 6 | **Trades** | 📋 PLANNED | trades-business-team |
| 7 | **Creative** | 📋 PLANNED | creative-agency-team |

## Quick Start

```bash
# Deploy chiro-team
cd team-blueprints/chiro-team
./scripts/deploy.sh --target openclaw --config production.env
```

## Structure

```
team-blueprints/
├── chiro-team/
│   ├── README.md                 # Team overview
│   ├── agents/
│   │   ├── piper-marketing.md    # Patient acquisition
│ │   ├── vesper-forms.md       # Insurance/scheduling
│   │   ├── rook-billing.md       # Revenue/collections
│   │   └── forge-operations.md    # Systems/architecture
│   ├── docs/
│   │   ├── onboarding.md         # King/Queen Pengu welcome
│   │   └── workflows.md          # SOPs and playbooks
│   ├── templates/
│   │   ├── patient-intake.yml    # Form templates
│   │   └── marketing-campaign.yml # Campaign blueprints
│   └── scripts/
│       └── deploy.sh             # One-command deploy
```

## The Team Roles

Every team includes these **4 core agents:**

| Role | Agent | Purpose | Personality |
|------|-------|---------|-------------|
| 🎤 **Marketing** | Piper | Lead gen, patient acquisition | Enthusiastic, creative |
| 📋 **Operations** | Vesper | Forms, scheduling, compliance | Detail-oriented, organized |
| 💰 **Finance** | Rook | Billing, collections, revenue | Analytical, direct |
| 🏗️ **Systems** | Forge | Infrastructure, automation | Technical, builder |

## Universal Compatibility

These blueprints work with:
- ✅ **OpenClaw** (primary)
- ✅ **OpenAI Agents**
- ✅ **Claude Computer Use**
- ✅ **Custom agent frameworks**

## Brand Tiers

| Tier | Branding | Use Case |
|------|----------|----------|
| **Enterprise** | Minimal | Corporate deployments |
| **Premium** | Subtle | Professional practices |
| **Open Source** | Full Pengu | Community/community builds |

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for blueprint creation guidelines.

---

*Built with 💙 by the Pengu Empire*  
*#staycuriousANDkeepsmilin*