# Voxly LaunchPad - Lead Form Configuration

## Overview
Lead capture forms for Facebook/Instagram ad campaigns driving new customer acquisition for PFS Cleaners.

---

## FORM A: QUICK QUOTE FORM

### Purpose
Quick lead capture for users who want a price estimate. Low friction, high conversion.

### Form Configuration
```yaml
form_name: "PFS Quick Quote"
form_type: lead_generation
redirect_url: "https://pfscleaners.com"
thank_you_message: "Thanks! We'll send your quote within 1 hour."

fields:
  - name: first_name
    label: "First Name"
    type: text
    required: true
    placeholder: "Your first name"

  - name: last_name
    label: "Last Name"
    type: text
    required: true
    placeholder: "Your last name"

  - name: email
    label: "Email"
    type: email
    required: true
    placeholder: "your@email.com"

  - name: phone
    label: "Phone Number"
    type: phone
    required: true
    placeholder: "(404) 555-0000"

  - name: zip_code
    label: "Zip Code"
    type: text
    required: true
    placeholder: "30342"

  - name: service_needed
    label: "What service do you need?"
    type: dropdown
    required: true
    options:
      - "Dry Cleaning"
      - "Wash & Fold"
      - "Wedding Dress Care"
      - "Alterations"
      - "Shoe Cleaning"
      - "Rug Cleaning"
      - "Multiple Services"

  - name: how_often
    label: "How often do you need service?"
    type: dropdown
    required: false
    options:
      - "One-time"
      - "Weekly"
      - "Bi-weekly"
      - "Monthly"

cta_button:
  text: "Get My Free Quote"
  color: "#EB876C"
  text_color: "#FFFFFF"

branding:
  logo: true
  colors:
    primary: "#EB876C"
    secondary: "#253544"
    background: "#FFFFFF"
```

### Connected Ads
- Facebook Lead Gen Campaign - Ad Set A
- Instagram Lead Gen Campaign - Story Ads

---

## FORM B: SCHEDULE PICKUP FORM

### Purpose
Higher-intent form for users ready to schedule their first pickup. More fields but higher quality leads.

### Form Configuration
```yaml
form_name: "PFS Schedule Pickup"
form_type: lead_generation
redirect_url: "https://pfscleaners.com/order"
thank_you_message: "Your pickup is being scheduled! We'll confirm within 30 minutes."

fields:
  - name: first_name
    label: "First Name"
    type: text
    required: true

  - name: last_name
    label: "Last Name"
    type: text
    required: true

  - name: email
    label: "Email Address"
    type: email
    required: true

  - name: phone
    label: "Phone Number"
    type: phone
    required: true

  - name: address
    label: "Pickup Address"
    type: text
    required: true
    placeholder: "123 Main St, Atlanta, GA"

  - name: zip_code
    label: "Zip Code"
    type: text
    required: true

  - name: preferred_day
    label: "Preferred Pickup Day"
    type: dropdown
    required: true
    options:
      - "Monday"
      - "Tuesday"
      - "Wednesday"
      - "Thursday"
      - "Friday"
      - "Saturday"

  - name: preferred_time
    label: "Preferred Time"
    type: dropdown
    required: true
    options:
      - "Morning (7am-10am)"
      - "Midday (10am-1pm)"
      - "Afternoon (1pm-4pm)"
      - "Evening (4pm-7pm)"

  - name: service_type
    label: "Service Type"
    type: checkbox
    required: true
    options:
      - "Dry Cleaning"
      - "Wash & Fold"
      - "Alterations"
      - "Shoe Cleaning"
      - "Other"

  - name: special_instructions
    label: "Special Instructions (optional)"
    type: textarea
    required: false
    placeholder: "Any special care instructions..."

cta_button:
  text: "Schedule My Free Pickup"
  color: "#EB876C"
  text_color: "#FFFFFF"

branding:
  logo: true
  colors:
    primary: "#EB876C"
    secondary: "#253544"
    background: "#FFFFFF"
```

---

## LEAD FOLLOW-UP AUTOMATION

### Immediate (0-5 min)
```
Trigger: New form submission
Actions:
  1. Send confirmation email
     Subject: "Welcome to PFS! Your [quote/pickup] is confirmed"
     Body: Thank you + what to expect + intro offer
  2. Send SMS confirmation
     Message: "Hi [name]! PFS Cleaners here. We received your request
              and will be in touch within 1 hour. Reply STOP to opt out."
  3. Add to CRM/spreadsheet
  4. Notify PFS team via email/Slack
```

### 1-Hour Follow-Up
```
Trigger: 1 hour after submission (if no response)
Actions:
  1. Phone call from PFS team
  2. Log call attempt in CRM
```

### 24-Hour Follow-Up
```
Trigger: 24 hours after submission (if not converted)
Actions:
  1. Send email: "Still interested? Here's 20% off your first order"
  2. Send SMS reminder
```

### 3-Day Nurture
```
Trigger: 3 days after submission (if not converted)
Actions:
  1. Send email: "What Atlanta professionals love about PFS"
     Include: Social proof, testimonials, service overview
```

### 7-Day Final Touch
```
Trigger: 7 days after submission (if not converted)
Actions:
  1. Send email: "Last chance: Exclusive 25% off expires soon"
  2. Move to "cold lead" segment
  3. Add to retargeting audience on Facebook
```

---

## FORM INTEGRATION POINTS

### Data Flow
```
Voxly Form Submission
    ├── Google Sheets (lead database)
    ├── Email automation (welcome sequence)
    ├── SMS platform (confirmation + follow-up)
    ├── PFS team notification
    ├── Facebook Custom Audience (retargeting)
    └── Monthly analytics report
```

### Webhook Configuration
```json
{
  "webhook_url": "https://hooks.zapier.com/hooks/catch/XXXXX/XXXXX/",
  "events": ["form_submission"],
  "payload": {
    "form_name": "{{form_name}}",
    "lead_name": "{{first_name}} {{last_name}}",
    "email": "{{email}}",
    "phone": "{{phone}}",
    "service": "{{service_needed}}",
    "source": "{{utm_source}}",
    "timestamp": "{{submitted_at}}"
  }
}
```

---

## UTM TRACKING PARAMETERS

### Facebook Ads
```
utm_source=facebook
utm_medium=paid
utm_campaign=pfs_leadgen_2026
utm_content=[ad_name]
utm_term=[audience_name]
```

### Instagram Ads
```
utm_source=instagram
utm_medium=paid
utm_campaign=pfs_leadgen_2026
utm_content=[ad_name]
utm_term=[audience_name]
```

### Organic Social
```
utm_source=instagram
utm_medium=organic
utm_campaign=pfs_organic_2026
```

---

## FORM A/B TESTING PLAN

| Test | Variable | Version A | Version B | Metric |
|------|----------|-----------|-----------|--------|
| 1 | CTA Text | "Get My Free Quote" | "See Pricing Now" | Conversion Rate |
| 2 | Form Length | 5 fields | 7 fields | Completion Rate |
| 3 | Offer | "20% Off First Order" | "Free Pickup & Delivery" | Lead Quality |
| 4 | Header Image | Lifestyle photo | Before/After | Click-Through |
