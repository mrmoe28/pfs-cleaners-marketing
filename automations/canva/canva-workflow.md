# Canva Workflow Automation - PFS Cleaners

## Overview
Automated content creation pipeline using Canva Pro for Facebook & Instagram posts, stories, and carousel slides.

---

## BRAND KIT SETUP (Canva)

### Colors
| Name | Hex | Usage |
|------|-----|-------|
| Coral (Primary) | #EB876C | CTAs, accents, highlights |
| Dark Blue (Secondary) | #253544 | Text, headers, backgrounds |
| Navy | #02082B | Headlines, overlays |
| White | #FFFFFF | Text on dark backgrounds |

### Fonts (Recommended)
- **Headlines:** Montserrat Bold / Poppins Bold
- **Body:** Open Sans / Lato Regular
- **Accent:** Playfair Display (for premium feel)

### Logo
- Upload PFS Cleaners logo to Canva Brand Kit
- Create variations: full color, white, dark, icon-only

---

## TEMPLATE LIBRARY (Create in Canva)

### 1. Instagram Feed Post (1080x1080)
**Templates to Create:**
- [ ] Service Spotlight Template (image + text overlay)
- [ ] Customer Testimonial Template (quote card)
- [ ] Before/After Template (split layout)
- [ ] Tip/Hack Template (numbered list)
- [ ] Promotional Offer Template (bold CTA)
- [ ] Stats/Social Proof Template (numbers focus)

### 2. Instagram Story (1080x1920)
**Templates to Create:**
- [ ] "Did You Know?" Template
- [ ] Poll/Question Template
- [ ] Behind-the-Scenes Template
- [ ] Swipe Up CTA Template
- [ ] New Customer Welcome Template
- [ ] Weekly Promo Template

### 3. Instagram Carousel (1080x1080, multi-slide)
**Templates to Create:**
- [ ] "5 Reasons to Choose PFS" (6 slides)
- [ ] Service Overview Carousel (8 slides)
- [ ] How It Works (4 slides: Order > Pickup > Clean > Deliver)
- [ ] FAQ Carousel (5 slides)
- [ ] Customer Results Carousel (5 slides)

### 4. Facebook Feed Post (1200x630)
**Templates to Create:**
- [ ] Service Ad Template
- [ ] Lead Gen Post Template
- [ ] Community Post Template
- [ ] Event/Promo Template

### 5. Facebook/Instagram Ad Creatives (various sizes)
**Templates to Create:**
- [ ] Lead Gen Ad - Single Image (1080x1080)
- [ ] Lead Gen Ad - Story Format (1080x1920)
- [ ] Carousel Ad Template (1080x1080 per card)
- [ ] Video Thumbnail Template

---

## CANVA CONTENT PLANNER AUTOMATION

### Setup Steps
1. Connect Facebook Business Page to Canva
2. Connect Instagram Business Account to Canva
3. Enable Content Planner (Canva Pro required)

### Weekly Batch Workflow
```
EVERY SUNDAY:
1. Open Canva > Content Planner
2. Create 7 posts using brand templates
3. Customize each with weekly content from content calendar
4. Schedule posts for the week:
   - Mon: Instagram Feed + Facebook Feed
   - Tue: Instagram Story
   - Wed: Instagram Feed + Facebook Feed
   - Thu: Instagram Reel (upload from CapCut)
   - Fri: Instagram Feed + Facebook Feed
   - Sat: Instagram Story
   - Sun: Facebook Promo Post
5. Review all scheduled content
6. Confirm all posts are scheduled
```

---

## MAKE.COM / ZAPIER AUTOMATION (Advanced)

### Automation 1: Auto-Generate Posts from Template
```
Trigger: New row in Google Sheets (content calendar)
Action 1: Canva - Create Design from Brand Template
Action 2: Canva - Autofill template with:
  - Headline text
  - Body text
  - Image (from URL or upload)
Action 3: Download generated image
Action 4: Upload to Meta Business Suite
Action 5: Schedule post for specified date/time
```

### Automation 2: Lead Form to Content Trigger
```
Trigger: New lead from Voxly LaunchPad (webhook)
Action 1: Add lead to Google Sheets
Action 2: Send welcome email (via email tool)
Action 3: Tag lead in CRM
Action 4: Trigger follow-up sequence
```

### Automation 3: Weekly Report Generation
```
Trigger: Every Monday at 8am
Action 1: Pull Instagram Insights via Meta API
Action 2: Pull Facebook Insights via Meta API
Action 3: Compile data into Google Sheets
Action 4: Generate Canva report from template
Action 5: Email report to team
```

---

## CANVA BULK CREATE WORKFLOW

### For Batch Post Creation:
1. Create a CSV/spreadsheet with columns:
   - headline
   - body_text
   - cta_text
   - image_url
   - post_date
   - platform
   - hashtags

2. Use Canva Bulk Create feature:
   - Open brand template
   - Click "Apps" > "Bulk Create"
   - Upload CSV
   - Map columns to template fields
   - Generate all variations
   - Review and export

### Sample CSV Structure:
```csv
headline,body_text,cta_text,image_url,post_date,platform
"Fresh Clothes Delivered","Never visit a dry cleaner again. PFS picks up & delivers.","Schedule Now","img1.jpg","2026-02-17","instagram"
"99.99% Perfect","20,000+ items cleaned. Zero damage. That's our promise.","Book Today","img2.jpg","2026-02-18","facebook"
"Eco-Friendly Clean","Good for your clothes. Good for the planet.","Learn More","img3.jpg","2026-02-19","instagram"
```

---

## IMAGE SPECS REFERENCE

| Platform | Format | Size | Aspect Ratio |
|----------|--------|------|-------------|
| IG Feed | JPG/PNG | 1080x1080 | 1:1 |
| IG Story | JPG/PNG | 1080x1920 | 9:16 |
| IG Reel Cover | JPG/PNG | 1080x1920 | 9:16 |
| IG Carousel | JPG/PNG | 1080x1080 | 1:1 |
| FB Feed | JPG/PNG | 1200x630 | 1.91:1 |
| FB Story | JPG/PNG | 1080x1920 | 9:16 |
| FB Ad | JPG/PNG | 1080x1080 | 1:1 |
| FB Cover | JPG/PNG | 820x312 | 2.63:1 |
