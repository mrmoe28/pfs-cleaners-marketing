# Facebook Lead Ad Configuration - PFS Cleaners

## Campaign Structure

### Campaign Level
```
Campaign Name: PFS_LeadGen_Feb2026
Objective: Lead Generation
Budget: $50/day ($1,500/month)
Bid Strategy: Lowest Cost
```

### Ad Set A: Broad Atlanta Professionals
```
Ad Set Name: PFS_Broad_ATL_Professionals
Audience:
  Location: Atlanta, GA + 15 mile radius
  Age: 25-55
  Gender: All
  Interests:
    - Business and industry
    - Professional services
    - Fashion and style
    - Fitness and wellness
    - Home and garden
  Behaviors:
    - Online shopping
    - Mobile app users
    - Engaged shoppers
  Exclusions:
    - People who already like PFS page
    - Existing customer list (upload)
Placements:
  - Facebook Feed
  - Facebook Stories
  - Instagram Feed
  - Instagram Stories
  - Instagram Reels
Budget: $25/day
Schedule: Ongoing
```

### Ad Set B: Lookalike Audience
```
Ad Set Name: PFS_Lookalike_1pct
Audience:
  Source: Customer email list (upload)
  Lookalike: 1% (USA - Atlanta metro)
  Age: 25-55
  Location: Atlanta, GA + 15 mile radius
Placements: Automatic
Budget: $15/day
Schedule: Ongoing
```

### Ad Set C: Retargeting
```
Ad Set Name: PFS_Retarget_WebVisitors
Audience:
  Custom Audience: Website visitors (last 30 days)
  Custom Audience: Video viewers (75%+, last 14 days)
  Custom Audience: IG/FB engagers (last 30 days)
  Exclusions: Existing customers
Placements: All
Budget: $10/day
Schedule: Ongoing
```

---

## Ad Creatives

### Ad 1: Hero Image - Convenience
```
Format: Single Image (1080x1080)
Image: Lifestyle - person receiving delivery at door
Primary Text: "Stop wasting weekends on laundry. PFS picks up your
  clothes and delivers them fresh to your door in 24 hours.
  Atlanta's highest-rated dry cleaning service."
Headline: "Dry Cleaning Delivered to Your Door"
Description: "20% off your first order. Schedule your free pickup today."
CTA Button: "Get Quote"
Link: Voxly Lead Form A
```

### Ad 2: Carousel - Services
```
Format: Carousel (5 cards, 1080x1080 each)
Card 1: "Atlanta's Premium Dry Cleaning" (hero image)
Card 2: "Dry Cleaning" - suits, dresses
Card 3: "Wash & Fold" - everyday laundry
Card 4: "Wedding Dress Care" - delicate garments
Card 5: "Schedule Your Free Pickup" - CTA card
Primary Text: "From suits to sneakers, PFS handles it all.
  20,000+ items cleaned with a 99.99% success rate."
Headline per card: Service name
CTA: "Sign Up"
Link: Voxly Lead Form B
```

### Ad 3: Video - How It Works
```
Format: Video (15 seconds, 9:16 for Stories + 1:1 for Feed)
Script:
  [0-3s] "Dry cleaning at YOUR door?"
  [3-7s] Quick montage: app order > pickup > cleaning
  [7-12s] Fresh clothes delivered, customer smiles
  [12-15s] Logo + "20% Off First Order" + CTA
Primary Text: "It's this easy. Schedule online, we pick up,
  clean with care, and deliver back to you. Try PFS today."
Headline: "Free Pickup & Delivery in Atlanta"
CTA: "Learn More"
Link: Voxly Lead Form A
```

### Ad 4: Social Proof
```
Format: Single Image (1080x1080)
Image: Stats graphic - "20,375+ items | 0 damage | 4.8 stars"
Primary Text: "There's a reason Atlanta trusts PFS.
  99.99% success rate. Zero reports of damage. Ever.
  Join 1,000+ happy customers today."
Headline: "Atlanta's Most Trusted Dry Cleaner"
Description: "First order 20% off. Free pickup and delivery."
CTA: "Get Quote"
Link: Voxly Lead Form A
```

---

## Facebook Pixel Setup

### Events to Track
```
- PageView (all pages)
- Lead (form submission)
- Schedule (pickup scheduled)
- Contact (phone/email click)
- ViewContent (service pages)
- AddToCart (order started)
- Purchase (order completed)
```

### Custom Conversions
```
1. Lead Form Submit → URL contains "thank-you"
2. New Customer Signup → URL contains "welcome"
3. Order Placed → URL contains "order-confirmation"
```

---

## Audience Build Checklist

- [ ] Upload customer email list as Custom Audience
- [ ] Create 1% Lookalike from customer list
- [ ] Install Facebook Pixel on pfscleaners.com
- [ ] Create Website Visitor Custom Audience (30 days)
- [ ] Create Video Viewer Custom Audience (75%, 14 days)
- [ ] Create Page Engager Custom Audience (30 days)
- [ ] Create Instagram Engager Custom Audience (30 days)
