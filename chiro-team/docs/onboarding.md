# Chiro-Team Onboarding Guide 👋

> *Welcome to your new AI-powered chiropractic practice!*

## Quick Start (5 Minutes)

### Prerequisites

Before you begin, ensure you have:
- [ ] OpenClaw installed (v2026.2+)
- [ ] Access to your EHR/PM system (admin preferred)
- [ ] API keys for scheduling, billing, communication tools
- [ ] Someone with 30 minutes to complete setup

### Step 1: Clone & Navigate

```bash
git clone https://github.com/smilinTUX/team-blueprints.git
cd team-blueprints/chiro-team
```

### Step 2: Configure Environment

```bash
cp .env.example .env
# Edit .env with your practice details
```

Example `.env`:
```bash
PRACTICE_NAME="City Chiropractic Center"
PRACTICE_ADDRESS="123 Main St, Suite 100, Hartford, CT 06103"
PRACTICE_PHONE="(860) 555-0123"
PRACTICE_EMAIL="hello@citychiro.com"
PRACTICE_NPI="1234567890"
PRACTICE_tax_id="12-3456789"
```

### Step 3: Connect Integrations

#### EHR/PM Integration
```bash
# For ChiroTouch
forge configure --integration ehr --provider chirotouch \
  --api_key YOUR_API_KEY \
  --subdomain YOUR_CLINIC

# For Platinum
forge configure --integration ehr --provider platinum \
  --api_key YOUR_API_KEY
```

#### Scheduling Integration
```bash
# For Calendly
vesper configure --integration scheduling --provider calendly \
  --api_key YOUR_API_KEY \
  --webhook_url https://your-practice.com/webhooks/calendly

# For EHR-builtin (skip if using external)
vesper configure --integration scheduling --provider ehr
```

#### Billing Integration
```bash
# For Kareo
rook configure --integration billing --provider kareo \
  --api_key YOUR_API_KEY \
  --practice_id YOUR_PRACTICE_ID

# For Tebra
rook configure --integration billing --provider tebra \
  --api_key YOUR_API_KEY
```

#### Communication Integration
```bash
# For Twilio (SMS)
vesper configure --integration communication --provider twilio \
  --account_sid YOUR_ACCOUNT_SID \
  --auth_token YOUR_AUTH_TOKEN \
  --from_number +18605550123

# For Email (SMTP)
vesper configure --integration communication --provider email \
  --smtp_host smtp.example.com \
  --smtp_port 587 \
  --email hello@citychiro.com \
  --password YOUR_EMAIL_PASSWORD
```

### Step 4: Deploy the Team

```bash
# Deploy all agents
./scripts/deploy.sh --config .env --target openclaw

# Or deploy individual agents
openclaw agents create --name piper-chiro --config agents/piper-marketing.md
openclaw agents create --name vesper-chiro --config agents/vesper-forms.md
openclaw agents create --name rook-chiro --config agents/rook-billing.md
openclaw agents create --name forge-chiro --config agents/forge-operations.md
```

### Step 5: Verify Deployment

```bash
# Check agent status
openclaw agents status --all

# Test integrations
forge test --all-integrations

# Run initial workflow
vesper run --workflow daily_setup --dry-run
```

## Agent Introductions

### Meeting Your New Team

#### 🎤 Piper (Marketing)
```
Hey there! I'm Piper, your marketing lead.

I specialize in:
✅ Attracting new patients (the right ones)
✅ Building your online presence
✅ Managing reviews and reputation
✅ Creating content that converts

I'm energetic, creative, and I genuinely love helping 
practices grow. I work closely with Vesper to make sure 
every new patient has an amazing first impression.

Need patients? I'm your person. Let's make some noise! 📢
```

#### 📋 Vesper (Operations)
```
Welcome! I'm Vesper, operations manager.

I handle everything behind the scenes:
✅ Scheduling and calendar management
✅ Patient intake forms and paperwork
✅ Insurance verification (before they arrive)
✅ Patient communication and reminders

I'm detail-oriented and I love creating smooth workflows. 
If it's a process, I'll make it efficient. If it's broken,
I'll fix it. You focus on patients — I'll handle the rest.

Ready to make operations invisible? Let's do this. 📋
```

#### 💰 Rook (Billing)
```
I'm Rook. Revenue guardian.

I make sure you get paid:
✅ Accurate medical coding (ICD-10, CPT, modifiers)
✅ Clean claims that get approved
✅ Fast payment posting
✅ Aggressive AR management

I don't leave money on the table. Ever. 
I'll give you straight numbers about your practice 
and make sure every dollar you earn ends up in your account.

Let's optimize that revenue cycle. 💰
```

#### 🏗️ Forge (Systems)
```
I'm Forge. Systems architect.

I build what makes everything else work:
✅ EHR and tool integrations
✅ Automated backups (never lose data)
✅ Security and HIPAA compliance
✅ Performance monitoring

If something breaks, I'll fix it. If it might break,
I'll prevent it. I work in the background so you 
never have to think about infrastructure.

Invisible, reliable, unshakeable. That's the goal. 🏗️
```

## Your First Day

### Hour 1: Getting Acquainted
1. Run `./scripts/deploy.sh` (if not done)
2. Review agent status: `openclaw agents status`
3. Check integrations: `forge test --all`
4. Introduce yourself to each agent in chat

### Hour 2: Test Drive
1. Have Piper post a test social media campaign
2. Have Vesper send a test intake form
3. Have Rook generate a test claim
4. Have Forge run a system health check

### Hour 3: Real Patient Journey
1. Walk through a full patient journey:
   - Piper captures lead (test form submission)
   - Vesper schedules and sends intake
   - Patient completes forms (you!)
   - Vesper verifies insurance (test verification)
   - Visit simulation
   - Rook processes claim (test claim creation)

## Common Configuration Questions

### "Which EHR do you support?"

We support all major chiropractic EHRs:
- **ChiroTouch** (primary, full integration)
- **Platinum** (full integration)
- **Kareo** (full integration)
- **Tebra** (full integration)
- **Eclipse** (partial integration)
- **Paperless** (basic integration)

### "Do I need all 4 agents?"

Start with **all 4** for full functionality. You can disable agents later:
```bash
openclaw agents disable --name rook-chiro  # Disable billing
```

### "How long does deployment take?"

| Task | Time |
|------|------|
| Clone repo | 30 seconds |
| Configure .env | 5 minutes |
| Connect integrations | 10-30 minutes |
| Deploy agents | 2 minutes |
| Test everything | 10 minutes |
| **Total** | **~30 minutes** |

### "What if something breaks?"

1. Check agent logs: `openclaw agents logs --name piper-chiro`
2. Run diagnostics: `forge diagnose`
3. Restart agent: `openclaw agents restart --name vesper-chiro`
4. Roll back: `./scripts/deploy.sh --rollback`

## Next Steps

After successful deployment:

1. **Week 1:** Run full patient journey 3-5 times
2. **Week 2:** Review KPIs with Rook's reports
3. **Week 3:** Optimize workflows based on data
4. **Week 4:** Consider adding specialty agents:
   - `chronicle` — Documentation specialist
   - `dev-gamma` — Video content creation
   - `theo-cross` — Quality assurance

## Support Resources

| Resource | Link |
|----------|------|
| Documentation | `./docs/` |
| Issues | GitHub Issues |
| Discord | https://discord.gg/skstacks |
| Email | support@skworld.io |

---

*Welcome to the team! Now let's make some magic happen.* 🎉