# Chiro-Team Workflows 📋

> *Standard Operating Procedures for your AI team*

## Table of Contents

1. [Patient Lifecycle](#patient-lifecycle)
2. [Daily Operations](#daily-operations)
3. [Weekly Routines](#weekly-routines)
4. [Monthly Reviews](#monthly-reviews)
5. [Escalation Procedures](#escalation-procedures)

---

## Patient Lifecycle 🔄

### Complete Patient Journey

```
┌─────────────────────────────────────────────────────────────────────┐
│                         PATIENT JOURNEY                              │
├─────────────────────────────────────────────────────────────────────┤
│                                                                      │
│  DISCOVERY ──► INQUIRY ──► SCHEDULE ──► INTake ──► VISIT ──►       │
│      │            │           │          │         │          │     │
│      ▼            ▼           ▼          ▼         ▼          ▼     │
│    Piper      Vesper      Vesper     Vesper     Vesper     Rook    │
│    (SEO)      (Forms)     (Sched)    (Verify)   (Day-of)   (Bill)  │
│                                                                      │
│  ───────────────────────────────────────────────────────────────►  │
│                       FOLLOW-UP / RETENTION                         │
│                            Vesper                                   │
│                            (Nurture)                                │
│                                                                      │
└─────────────────────────────────────────────────────────────────────┘
```

### Step 1: Discovery (Piper)

**Trigger:** Patient searches for chiropractor online

**Workflow:**
1. Patient finds practice via Google/Bing/Yelp
2. Website captures interest (chatbot/lead form)
3. Piper captures lead attribution (source, keyword)
4. Lead enters CRM pipeline

**Automation:**
```yaml
trigger: new_lead_captured
actions:
  - piper:log_attribution(source, keyword)
  - vesper:create_lead_record(name, contact, source)
  - piper:initiate_nurture_sequence(lead_id)
```

### Step 2: Inquiry (Vesper)

**Trigger:** Lead responds to nurturing or fills contact form

**Workflow:**
1. Vesper receives notification
2. Qualifies lead (new patient? insurance? urgency?)
3. Sends initial response (personalized)
4. Schedules discovery call if needed
5. Transitions to scheduling

**Automation:**
```yaml
trigger: lead_responds
actions:
  - vesper:send_initial_response(lead_id)
  - vesper:qualify_lead(lead_id)
  - piper:update_attribution(lead_id, "responded")
```

### Step 3: Scheduling (Vesper)

**Trigger:** Lead ready to book

**Workflow:**
1. Vesper shares scheduling link (Calendly/EHR)
2. Patient selects appointment
3. Vesper confirms via SMS + email
4. Sends pre-visit instructions
5. Triggers intake form sequence

**Automation:**
```yaml
trigger: appointment_booked
actions:
  - vesper:send_confirmation(appointment_id)
  - vesper:send_pre_visit_instructions(appointment_id)
  - vesper:trigger_intake_sequence(appointment_id, patient_id)
  - piper:log_conversion(appointment_id, "scheduled")
```

### Step 4: Intake (Vesper)

**Trigger:** 48 hours before appointment

**Workflow:**
1. Vesper sends intake forms link
2. Patient completes forms (medical history, insurance info)
3. Vesper verifies insurance eligibility
4. Flags any pre-authorization needs
5. Notifies clinical staff of special requirements

**Automation:**
```yaml
trigger: 48h_before_appointment
actions:
  - vesper:send_intake_link(patient_id)
  - vesper:schedule_reminder(patient_id, 24h)
  - vesper:verify_insurance(patient_id, appointment_date)
  - vesper:flag_if_authorization_needed(patient_id)
```

### Step 5: Visit (Vesper + Rook)

**Trigger:** Day of appointment

**Day-Before (Evening):**
1. Vesper sends final reminder (2 hours before)
2. Confirms directions/parking
3. Reviews intake completion

**Day-of (Morning):**
1. Vesper prepares patient chart
2. Rook ensures billing profile is accurate
3. Flag any special notes for doctor
4. Clinical staff receives handoff

**Automation:**
```yaml
trigger: day_of_appointment
actions:
  - vesper:final_reminder(appointment_id, 2h)
  - vesper:prepare_chart(patient_id)
  - rook:verify_billing_profile(patient_id)
  - vesper:notify_clinical(appointment_id)
```

### Step 6: Billing (Rook)

**Trigger:** Visit completed

**Day-of:**
1. Encounter documented in EHR
2. Rook generates claim (accurate coding)
3. Submit to clearinghouse
4. Track claim status

**24-48 Hours Post-Visit:**
1. Verify claim received by payer
2. Post any patient payments
3. Flag any documentation requests
4. Log any denials (if applicable)

**Automation:**
```yaml
trigger: visit_completed
actions:
  - rook:generate_claim(encounter_id)
  - rook:submit_claim(claim_id)
  - rook:track_claim_status(claim_id)
  - rook:post_patient_payment(patient_id, amount)
```

### Step 7: Follow-Up & Retention (Vesper)

**Trigger:** 2 days post-visit

**Workflow:**
1. Vesper sends satisfaction survey
2. Collects feedback
3. Schedules next appointment (if applicable)
4. Initiates reactivation if no follow-up booked

**Follow-Up Sequence:**
| Timing | Action |
|--------|--------|
| 2 days | Satisfaction survey |
| 7 days | Follow-up check-in |
| 30 days | Re-engagement offer |
| 60 days | "We miss you" (if no visit) |
| 90 days | Special incentive |

**Automation:**
```yaml
trigger: visit_completed
actions:
  - vesper:schedule_follow_ups(patient_id, visit_date)
  - vesper:send_survey(patient_id, visit_id)
  - vesper:schedule_next_appointment_offer(patient_id, 30d)
```

---

## Daily Operations ☀️

### Morning Routine (7:00 AM)

**Forge:**
```
1. System health check
   - EHR API status
   - Scheduling API status
   - Billing API status
   - Communication APIs
   
2. Backup verification
   - Last night's backup complete?
   - Offsite sync successful?
   
3. Security scan
   - Any unauthorized access attempts?
   - Any suspicious API calls?
```

**Vesper:**
```
1. Schedule review
   - Today's appointments flagged?
   - Any incomplete intake forms?
   - Insurance verifications needed?
   
2. Communication review
   - Unread messages?
   - Appointment change requests?
   
3. Prep for today
   - Print any necessary reports
   - Flag special requirements for doctor
```

**Rook:**
```
1. Yesterday's financial close
   - Payments posted?
   - Adjustments logged?
   - Reconciliation complete?
   
2. Today's billing prep
   - Verify copay/deductible info
   - Ready claim forms for today
   
3. AR review
   - Any high-value items aging?
   - Any denials need immediate appeal?
```

**Piper:**
```
1. Social media queue
   - Today's posts scheduled?
   - Any engagement requiring response?
   
2. Lead review
   - New inquiries from yesterday?
   - Any hot leads ready to convert?
   
3. Review monitoring
   - Any new Google reviews?
   - Competitor activity?
```

### Midday Routine (12:00 PM)

**Vesper:**
```
1. Schedule optimization
   - Any openings today?
   - Can we fill from waitlist?
   
2. Afternoon prep
   - Confirmations for tomorrow?
   - Any no-shows to rebook?
   
3. Communication
   - Respond to patient inquiries
   - Update any schedule changes
```

**Rook:**
```
1. Claim status check
   - Any ERAs received?
   - Any rejections pending?
   
2. Patient collections
   - Send balance reminders (30+ days)
   - Process payment plan payments
   
3. Reporting
   - Midday collection summary
   - Any cash flow concerns?
```

**Piper:**
```
1. Content engagement
   - Respond to social comments
   - Engage with community posts
   
2. Lead follow-up
   - Contact new inquiries
   - Nurture sequence updates
   
3. Analytics check
   - Today's campaign performance
   - Adjust if needed
```

### Evening Routine (5:30 PM)

**Vesper:**
```
1. Today complete
   - Log any incidents
   - Note any issues for follow-up
   
2. Tomorrow prep
   - Send confirmations for AM
   - Flag any special requirements
   
3. Week preparation
   - Any unusual patterns this week?
   - Report concerns to team
```

**Rook:**
```
1. Financial close
   - Finalize today's numbers
   - AR aging snapshot
   
2. Claims submission
   - Batch any ready claims
   - Submit EOBs
   
3. Reporting
   - Daily revenue summary
   - Any red flags?
```

**Piper:**
```
1. Content calendar
   - Queue tomorrow's posts
   - Plan any timely content
   
2. Lead summary
   - Today's conversions
   - Pipeline update
   
3. Tomorrow's priorities
   - Top 3 actions for tomorrow
```

**Forge:**
```
1. System shutdown checks
   - All integrations healthy?
   - Any lingering jobs?
   
2. Backup verification
   - Schedule evening backup
   - Verify offsite sync
   
3. Alert configuration
   - Any thresholds to adjust?
   - Any false positives to filter?
```

---

## Weekly Routines 📅

### Weekly Marketing Review (Friday, 4 PM)

**Piper leads, team participates:**

1. **Metrics Review**
   - New patients this week (goal: 6-8)
   - Cost per acquisition (goal: <$100)
   - Review rating change
   - Social engagement metrics

2. **Campaign Performance**
   - Which campaigns worked?
   - What to repeat next week?
   - What to kill?

3. **Content Calendar**
   - Next week's plan ready?
   - Any timely topics?
   - Resource needs?

4. **Lead Pipeline**
   - How many in nurturing?
   - Conversion rate trends?
   - Bottlenecks identified?

**Output:** Weekly Marketing Report (Piper generates)

### Weekly Operations Review (Friday, 5 PM)

**Vesper leads, team participates:**

1. **Schedule Analysis**
   - Utilization rate (goal: 85%+)
   - No-show rate (goal: <10%)
   - New patient conversion

2. **Patient Experience**
   - Survey results
   - Complaint log
   - Compliments shared

3. **Operational Metrics**
   - Form completion rate
   - Insurance verification turnaround
   - Supply levels

4. **Team Coordination**
   - Any handoff issues?
   - Process improvements needed?

**Output:** Weekly Operations Report (Vesper generates)

### Weekly Financial Review (Friday, 5:30 PM)

**Rook leads, team participates:**

1. **Revenue Metrics**
   - Total charges
   - Total collections
   - Collection rate (goal: 96%+)
   - Days in AR (goal: <35)

2. **Denials Analysis**
   - Denial rate (goal: <5%)
   - Top denial reasons
   - Appeals progress

3. **Revenue Forecast**
   - This week vs. target
   - Month projection
   - Any concerns?

**Output:** Weekly Revenue Report (Rook generates)

### Weekly Systems Review (Sunday, 6 PM)

**Forge leads, solo:**

1. **System Health**
   - Uptime report
   - API error rates
   - Performance trends

2. **Security Audit**
   - Access log review
   - Failed login attempts
   - Any anomalies?

3. **Backup Verification**
   - All backups successful?
   - Test restore needed?
   - Offsite sync status

4. **Maintenance Planning**
   - Any updates pending?
   - Any deployments scheduled?
   - Change management ready?

**Output:** Weekly Systems Report (Forge generates)

---

## Monthly Reviews 📊

### Monthly Strategy Session (First Monday, 10 AM)

**All agents participate, human hosts:**

**Review Topics:**
1. **Revenue vs. Target**
   - Last month actual
   - Year-to-date progress
   - Forecast adjustment needed?

2. **Patient Acquisition**
   - New patient trend
   - Referral source analysis
   - Marketing ROI

3. **Operational Efficiency**
   - Staff utilization
   - Process bottlenecks
   - Automation opportunities

4. **Strategic Initiatives**
   - Progress on big projects
   - Resource allocation
   - Timeline adjustments

**Output:** Monthly Strategy Summary (Lumina documents)

### Monthly Financial Close (Last Business Day)

**Rook leads:**

1. **Month-End Tasks**
   - All charges posted
   - All payments posted
   - All adjustments logged
   - Reconciliation complete

2. **Financial Statements**
   - P&L summary
   - AR aging final
   - Revenue by payer
   - Collection rate final

3. **Reporting**
   - Monthly financial report
   - Comparison to forecast
   - Variance analysis
   - Next month forecast

**Output:** Monthly Financial Report (Rook generates)

### Monthly Compliance Review (Last Friday)

**Forge leads:**

1. **Security Audit**
   - Full access review
   - HIPAA compliance check
   - Backup testing

2. **Credentialing**
   - Any expiring credentials?
   - New payer applications?
   - Contract renewals?

3. **Documentation**
   - SOP updates needed?
   - Training materials current?
   - Knowledge base updated?

**Output:** Monthly Compliance Report (Forge generates)

---

## Escalation Procedures 🚨

### Priority Levels

| Level | Description | Response Time | Example |
|-------|-------------|---------------|---------|
| **P1 - Critical** | Revenue/operations blocked | Immediate (<5 min) | Billing system down, claims can't submit |
| **P2 - High** | Patient experience impacted | <1 hour | Scheduling API failing, patients can't book |
| **P3 - Medium** | Process inefficiency | <4 hours | Automation failed, manual workaround exists |
| **P4 - Low** | Optimization opportunity | <24 hours | Performance suggestion, enhancement idea |

### Escalation Flow

```
P1/P2 Issues:
Agent → Forge (if systems) / Vesper (if ops) / Rook (if billing)
     ↓
Forge/Vesper/Rook assesses
     ↓
Human immediately notified
     ↓
Manual workaround initiated if needed
     ↓
Permanent fix deployed

P3 Issues:
Agent → Respective team lead
     ↓
Logged in issue tracker
     ↓
Next sprint prioritization
     ↓
Fixed in next deployment

P4 Issues:
Logged in suggestion box
     ↓
Reviewed monthly
     ↓
Implemented if valuable
```

### Common Escalations

#### Issue: EHR API Down

**Detection:** Forge monitoring
**Response:**
```yaml
detected_by: forge
trigger: ehr_api_health == false
actions:
  - forge:alert_on_call
  - vesper:notify_patients_scheduled_today(may_be_delayed)
  - rook:queue_claims_for_later
  - forge:attempt_auto_recovery
  - if not resolved in 15min:
      forge:escalate_to_human(priority=P1)
```

#### Issue: Insurance Verification Failing

**Detection:** Vesper monitoring
**Response:**
```yaml
detected_by: vesper
trigger: insurance_verification_error_rate > 0.1
actions:
  - vesper:retry_verification
  - vesper:flag_affected_patients
  - vesper:notify_patients_of_delays
  - forge:investigate_api_issue
  - if persistent > 1 hour:
      forge:escalate_to_human(priority=P2)
```

#### Issue: High Denial Rate

**Detection:** Rook monitoring
**Response:**
```yaml
detected_by: rook
trigger: denial_rate > 0.1
actions:
  - rook:analyze_denial_reasons
  - rook:flag_top_offenders
  - rook:prepare_appeals_batch
  - rook:schedule_coding_training_if_needed
  - rook:escalate_to_human(priority=P3, with_analysis)
```

#### Issue: Negative Review Spike

**Detection:** Piper monitoring
**Response:**
```yaml
detected_by: piper
trigger: review_rating_drop > 0.5_stars
actions:
  - piper:analyze_review_content
  - piper:respond_to_review_professionally
  - piper:notify_vesper_of_patient_concern
  - piper:schedule_reputation_check_in
  - if pattern_detected:
      piper:escalate_to_human(priority=P2, with_context)
```

---

## Workflow Best Practices

### 1. Handoff Protocol

**Always include:**
- Patient/Claim ID
- Current status
- Required action
- Deadline if any
- Relevant context

**Example:**
```
@Rook — Patient [John Smith, ID: 12345]
Status: Intake complete, insurance verified ✅
Required: Verify billing profile before 2 PM visit
Context: Mentioned HSA payment preferred
Deadline: Before 1 PM if possible
```

### 2. Error Handling

**Retry Logic:**
- First failure: Log and retry in 5 minutes
- Second failure: Log and retry in 15 minutes  
- Third failure: Alert human with full context

**Fallback Options:**
- EHR API down: Use manual entry mode
- Email down: Use SMS backup
- Scheduling down: Use phone scheduling

### 3. Documentation

**Every workflow should have:**
1. Trigger condition
2. Success criteria
3. Failure handling
4. Escalation path
5. Human override point

---

*Questions? Check the [Onboarding Guide](./onboarding.md) or reach out on Discord.*