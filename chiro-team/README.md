# Chiro-Team 🏥

> *"Deploy a complete chiropractic practice AI team in one command."*

## The Complete Chiropractic AI Team

Transform a solo chiropractic practice with a **4-agent AI team** handling marketing, operations, billing, and infrastructure.

## The Team

| Agent | Name | Role | Superpowers |
|-------|------|------|-------------|
| 🎤 | **Piper** | Marketing Lead | Patient acquisition, social media, local SEO, referral programs |
| 📋 | **Vesper** | Operations Manager | Scheduling, intake forms, insurance verification, compliance |
| 💰 | **Rook** | Revenue Guardian | Billing, coding, collections, financial forecasting |
| 🏗️ | **Forge** | Systems Architect | Automation, integrations, data pipeline, security |

## Quick Deploy

### OpenClaw (Recommended)

```bash
# Clone and deploy
git clone https://github.com/smilinTux/team-blueprints.git
cd team-blueprints/chiro-team

# Configure
 cp .env.example .env
# Edit .env with your practice details

# Deploy all 4 agents
openclaw team deploy --config ./chiro-team.yml
```

### Manual Setup

```bash
# Deploy each agent
openclaw agents create --name piper-chiro --config ./agents/piper-marketing.md
openclaw agents create --name vesper-chiro --config ./agents/vesper-forms.md
openclaw agents create --name rook-chiro --config ./agents/rook-billing.md
openclaw agents create --name forge-chiro --config ./agents/forge-operations.md
```

## What They Do

### Piper (Marketing) 🎤
**Patient Acquisition Engine**

- Local SEO optimization (Google Business Profile)
- Social media content calendar
- Patient referral programs
- Community outreach campaigns
- Review generation systems
- New patient nurture sequences

**KPIs:** New patients/month, cost per acquisition, review rating

---

### Vesper (Operations) 📋
**Practice Orchestrator**

- Patient intake form automation
- Appointment scheduling optimization
- Insurance verification workflows
- HIPAA compliance monitoring
- Supply inventory tracking
- Staff coordination

**KPIs:** Patient satisfaction, schedule utilization, form completion rate

---

### Rook (Billing) 💰
**Revenue Guardian**

- ICD-10 coding verification
- Claims submission and tracking
- Payment posting and reconciliation
- Accounts receivable management
- Financial reporting
- Revenue forecasting

**KPIs:** Collection rate, days in AR, denial rate, revenue per visit

---

### Forge (Systems) 🏗️
**Infrastructure Architect**

- EHR integration management
- Automated backup systems
- Data pipeline architecture
- Security compliance (HIPAA)
- API integrations (scheduling, billing)
- Performance monitoring

**KPIs:** System uptime, API response time, data accuracy

## Workflows

### New Patient Journey

```
Piper (Marketing)
    ↓ Captures lead
Vesper (Operations)
    ↓ Schedules, sends intake forms
Patient visits
    ↓
Vesper (Forms)
    ↓ Confirms completion, insurance verified
Rook (Billing)
    ↓ Processes claim, tracks payment
Forge (Systems)
    ↓ Logs to CRM, triggers follow-up
```

### Daily Operations

**Morning (7 AM):**
- Vesper: Checks schedule, flags issues
- Rook: Reviews overnight payments, denials
- Piper: Posts social content for the day
- Forge: Verifies backups, system health

**Midday:**
- Vesper: Manages walk-ins, forms
- Rook: Submits claims, follows up on AR
- Piper: Responds to reviews, inquiries
- Forge: Monitors integrations

**Evening:**
- Vesper: Confirms tomorrow's appointments
- Rook: Posts payments, reconciles
- Piper: Analyzes campaign performance
- Forge: Runs reports, optimizes

## Configuration

### Required Integrations

| System | Purpose | Agents |
|--------|---------|--------|
| **EHR** (Chirotouch/Platinum/etc) | Patient records | All |
| **Scheduler** (Calendly/Acuity) | Appointments | Vesper, Piper |
| **Billing** (Kareo/Tebra) | Claims/AR | Rook |
| **Communication** (Twilio/email) | Patient contact | Vesper, Piper |
| **Storage** (Nextcloud/Google Drive) | Documents | Forge, Vesper |

### Environment Variables

```bash
# Practice Details
PRACTICE_NAME="Your Practice Name"
PRACTICE_PHONE="(555) 123-4567"
PRACTICE_ADDRESS="123 Main St, City, ST 12345"
PRACTICE_NPI="1234567890"

# Team Assignments
PIPER_ENABLED=true
VESPER_ENABLED=true
ROOK_ENABLED=true
FORGE_ENABLED=true

# Revenue Target
MONTHLY_REVENUE_TARGET=50000
```

## Success Metrics

### 30-Day Targets

| Metric | Baseline | Target |
|--------|----------|--------|
| New Patients | 10 | 25 |
| Schedule Utilization | 60% | 85% |
| Collection Rate | 85% | 95% |
| Reviews Generated | 2 | 15 |

### 90-Day Targets

| Metric | Target |
|--------|--------|
| Monthly Revenue | +30% |
| Patient Retention | 80% |
| Staff Hours Saved | 20+/week |
| Automation Coverage | 90% |

## Customization

### Adding a Soul

Pair with `soul-blueprints/professional/the-chiropractor.md`:

```yaml
# In chiro-team.yml
soul_overlay:
  enabled: true
  source: "soul-blueprints/professional/the-chiropractor.md"
  agents:
    - piper
    - vesper
```

### Scaling Up

Add specialized agents:
- **Chronicle**: Documentation specialist
- **Theo Cross**: QA/testing for workflows
- **Dev-Gamma**: Video content creation

## Troubleshooting

### Common Issues

**Agent not responding:**
```bash
openclaw agents logs --name piper-chiro --tail 50
```

**Integration broken:**
```bash
# Check Forge's integration monitor
openclaw agents run --name forge-chiro --task "check_all_integrations"
```

**Billing delays:**
- Rook automatically flags, but check:
```bash
openclaw agents run --name rook-chiro --task "ar_report --days=30"
```

## Support

- 📚 [Documentation](./docs/onboarding.md)
- 🐛 [Issues](https://github.com/smilinTux/team-blueprints/issues)
- 💬 [Discord](https://discord.gg/skstacks)

## License

Apache 2.0 — Commercial use permitted. Attribution appreciated.

---

*Built with 💙 for chiropractors who want to focus on patients, not paperwork.*  
*Want to become a King/Queen Pengu? → https://skworld.io*