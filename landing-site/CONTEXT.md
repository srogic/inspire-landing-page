# INSPIRE Landing Page - Context & Change Log

This file documents the current state of the project and major changes made during development.

## Last Updated
2026-01-05

## Current Project State

### Technology Stack
- **Frontend**: Tailwind CSS (via CDN)
- **Architecture**: Static HTML site with multi-language support
- **Deployment**: Shell script deploying to Google Cloud server via SSH
- **Languages**: English (default), Serbian (SR), Croatian (HR), Bosnian (BA)

### File Structure
```
landing-site/
├── index.html              # English home page
├── contact.html            # English contact page
├── hr-managers.html        # English HR Managers detail page
├── business-owners.html    # English Business Owners detail page
├── managers.html           # English Managers detail page
├── sr/
│   ├── index.html          # Serbian home page
│   ├── contact.html        # Serbian contact page
│   ├── hr-managers.html    # Serbian HR Managers detail page
│   ├── business-owners.html # Serbian Business Owners detail page
│   └── managers.html       # Serbian Managers detail page
├── hr/
│   ├── index.html          # Croatian home page
│   ├── contact.html        # Croatian contact page
│   ├── hr-managers.html    # Croatian HR Managers detail page
│   ├── business-owners.html # Croatian Business Owners detail page
│   └── managers.html       # Croatian Managers detail page
├── ba/
│   ├── index.html          # Bosnian home page
│   ├── contact.html        # Bosnian contact page
│   ├── hr-managers.html    # Bosnian HR Managers detail page
│   ├── business-owners.html # Bosnian Business Owners detail page
│   └── managers.html       # Bosnian Managers detail page
├── images/                 # Image assets
├── nginx-landing.conf      # Nginx configuration
├── deploy.sh               # Deployment script
├── README.md               # Original documentation
└── CONTEXT.md              # This file
```

## Major Changes - January 2026

### 1. Detail Pages Created (Jan 5, 2026)

Created three dedicated detail pages for each audience type, available in all languages:

#### HR Managers Page (`hr-managers.html`)
- **Hero Color**: Teal (#2C9B94)
- **Sections**:
  - Hero with "For HR Managers" badge
  - 4 benefit cards with icons (Better Selection, Team Optimization, Data-Driven Insights, Retention Focus)
  - Stats section showing impact metrics
  - CTA section with "Get Started" button
  - Text-based footer matching home page
- **Icons**: Teal colored with `bg-inspire-teal/10` backgrounds
- **Navigation**: Links to Services, Contact, and back to Home

#### Business Owners Page (`business-owners.html`)
- **Hero Color**: Purple (#6B4380)
- **Sections**:
  - Hero with "For Business Owners" badge
  - 4 benefit cards (Strategic Growth, Culture Building, ROI Focus, Long-term Success)
  - Stats section
  - CTA section
  - Text-based footer
- **Icons**: Purple colored with `bg-inspire-purple/10` backgrounds

#### Managers Page (`managers.html`)
- **Hero Color**: Dark Blue (#2C3E50)
- **Sections**:
  - Hero with "For Managers" badge
  - 4 benefit cards (Team Communication, Role Clarity, Performance Optimization, Conflict Resolution)
  - Stats section with dark background (`bg-inspire-dark`)
  - CTA section with dark button (`bg-inspire-dark`)
  - Text-based footer
- **Icons**: Dark colored with `bg-inspire-dark/10` backgrounds

### 2. Home Page Updates (Jan 5, 2026)

#### Clickable Audience Cards
- Converted static `<div>` cards to clickable `<a>` elements
- Added hover effects (`hover:shadow-2xl`)
- Each card links to its respective detail page:
  - HR Managers → `/hr-managers.html` (or `/sr/hr-managers.html`, etc.)
  - Business Owners → `/business-owners.html`
  - Managers → `/managers.html`
- Cards include "Learn More" text with arrow icon

#### Stats Section Translation
- **English**: "Why INSPIRE Works"
- **Serbian**: "Zašto INSPIRE funkcioniše"
- **Croatian**: "Zašto INSPIRE funkcionira"
- **Bosnian**: "Zašto INSPIRE funkcionira"

Stats translated:
- "Higher Profitability" / "Veća profitabilnost"
- "Turnover Reduction" / "Smanjenje fluktuacije"
- "Better Decisions" / "Bolje odluke"

#### CTA Section Translation
- **English**: "Ready to Transform Your Workplace?"
- **Serbian**: "Spremni ste da transformišete svoje radno mesto?"
- **Croatian**: "Spremni ste za transformaciju svog radnog mjesta?"
- **Bosnian**: "Spremni ste da transformišete svoje radno mjesto?"

Button text:
- **English**: "Get Started Now"
- **All other languages**: "Započnite Sada"

### 3. Contact Page Updates (Jan 5, 2026)

#### Footer Replacement
**Before**: Image-based logo with simple centered layout
**After**: Text-based logo with 4-column grid layout matching other pages

New footer structure:
1. **Column 1**: "INSPIRE" heading + "Happiness at Work" tagline + description
2. **Column 2**: Quick Links (Home, Services, Contact)
3. **Column 3**: Programs (HR Managers, Business Owners, Managers)
4. **Column 4**: Languages (English, Srpski, Hrvatski, Bosanski)

#### Missing Translations Fixed
Form labels and text that were still in English:
- "Your Message" → "Vaša poruka"
- "We'll get back to you within 24 hours" → Language-specific translations
- Info card titles: "Email Us", "Response Time", "Global Reach"
- Footer sections: All translated to match respective languages

#### Icon Visibility Fixed
**Problem**: White icons on white backgrounds (invisible)

**Solution**: Applied colored backgrounds with light opacity
- Email icon: `bg-inspire-teal/10` with `text-inspire-teal`
- Clock icon: `bg-inspire-purple/10` with `text-inspire-purple`
- Location icon: `bg-inspire-coral/10` with `text-inspire-coral`

#### CTA Section Background Fixed
**Problem**: White text on white background (unreadable)
**Solution**: Changed from `bg-white` to `bg-inspire-teal`

### 4. Common Issues Fixed

#### Invisible Icons Issue
**Root Cause**: Icons had `bg-white` backgrounds with `text-white` SVG fill
**Fix**: Changed to colored backgrounds with `/10` opacity
- Pattern: `bg-inspire-{color}/10` with `text-inspire-{color}`
- Applied to all benefit cards across all detail pages
- Applied to contact page info cards

#### Unreadable Hero Sections
**Root Cause**: Light backgrounds with white text
**Fix**: Applied solid colored backgrounds
- HR Managers: `#2C9B94` (teal)
- Business Owners: `#6B4380` (purple)
- Managers: `#2C3E50` (dark blue)

#### Stats Section Visibility (Managers Page)
**Problem**: White text on white background
**Solution**: Changed section background from `bg-white` to `bg-inspire-dark`

#### CTA Button Visibility (Managers Page)
**Problem**: White button on white background
**Solution**: Changed button from `bg-white text-white` to `bg-inspire-dark text-white`

## Design System

### Color Palette
```javascript
{
    'inspire-teal': '#2C9B94',      // Primary - HR Managers
    'inspire-purple': '#6B4380',     // Business Owners
    'inspire-coral': '#D94848',      // Accents
    'inspire-green': '#5FB89C',      // Secondary accents
    'inspire-dark': '#2C3E50',       // Managers, footers
    'inspire-navy': '#34495E'        // Alternative dark
}
```

### Icon Style Convention
All benefit icons and info cards follow this pattern:
- Container: `w-20 h-20` (or `w-16 h-16` for smaller icons)
- Background: `bg-inspire-{color}/10` (10% opacity of brand color)
- Icon color: `text-inspire-{color}` (full brand color)
- Border radius: `rounded-lg`
- Hover effect: `group-hover:scale-110 transition-transform`
- Shadow: `shadow-lg`

### Footer Style Convention
All pages use consistent text-based footer:
- Logo: Text "INSPIRE" with "Happiness at Work" tagline
- Layout: 4-column grid on desktop, stacked on mobile
- Background: `bg-inspire-dark` with white text
- Hover states: `hover:text-inspire-teal`
- Bottom border: `border-t border-gray-700`
- Copyright: "© 2026 INSPIRE. All rights reserved."

## Translation Coverage

### Fully Translated Pages
- ✅ Home page (index.html) - All sections
- ✅ Contact page (contact.html) - All text including form
- ✅ HR Managers detail page - Complete
- ✅ Business Owners detail page - Complete
- ✅ Managers detail page - Complete

### Translation Keys by Section

#### Home Page
- Hero section
- Services section (3 cards)
- Audience banner
- Target audiences (3 cards with descriptions)
- Stats section (titles and descriptions)
- CTA section (heading, text, button)
- Footer (all links and text)

#### Detail Pages
- Hero badge ("For [Audience Type]")
- Hero heading and description
- CTA buttons ("Get Started", "Back to Home")
- Benefit cards (4 per page, titles and descriptions)
- Stats section ("Why is INSPIRE essential?")
- Footer (matching home page)

#### Contact Page
- Hero section ("Get in Touch", "Contact Us")
- Form labels (Name, Email, Company, Phone, Interest, Message)
- Form placeholders (adjusted per language)
- Submit button and confirmation text
- Info cards (Email Us, Response Time, Global Reach)
- CTA section ("Prefer to explore on your own first?")
- Footer (complete)

## Deployment Process

### Standard Deployment
```bash
./deploy.sh
```

This script:
1. Creates tar.gz package of all HTML, CSS, JS, and images
2. Uploads to server via SCP
3. Extracts files to `/var/www/inspirenow.us/landing/`
4. Sets correct permissions (755 for dirs, 644 for files)
5. Uploads Nginx configuration

### Manual Nginx Reload Required
After deployment, SSH into server and run:
```bash
sudo nginx -t
sudo systemctl reload nginx
```

## Known Issues & Solutions

### Browser Caching
**Issue**: Users may see old versions after deployment
**Solution**: Hard refresh (Ctrl+Shift+R / Cmd+Shift+R) or clear cache

### Translation Script Errors
**Past Issue**: Escaped apostrophes in JavaScript strings caused syntax errors
**Solution**: Use sed to replace `\\'` with `'` or use double quotes for strings with apostrophes

### Icon Visibility
**Past Issue**: White-on-white icons throughout the site
**Prevention**: Always use `bg-inspire-{color}/10` with `text-inspire-{color}` for icons

## Development Patterns

### Creating New Detail Pages
1. Copy an existing detail page as template
2. Update hero section color and badge text
3. Replace benefit card icons, titles, and descriptions
4. Update stats section content
5. Ensure footer matches current text-based design
6. Create translations for all new text
7. Test icon visibility (should use colored backgrounds)

### Adding New Languages
1. Create new language directory (e.g., `/de/` for German)
2. Copy all HTML files from English version
3. Update language attribute in HTML
4. Create translation dictionary
5. Run translation script
6. Update all language switchers in navigation
7. Update footer language links
8. Update Nginx configuration
9. Test all pages

### Updating Translations
1. Identify English source text
2. Add to translation dictionary in script
3. Run translation script for affected pages
4. Verify translations in browser
5. Deploy changes

## Auto-Generated Scripts

Scripts are created temporarily to automate bulk updates and deleted after use:

1. **translate-detail-pages.js**: Translates detail pages to SR/HR/BA
2. **translate-remaining.js**: Translates home page stats/CTA and creates contact pages
3. **fix-contact-pages.js**: Fixes contact page footer, icons, and translations
4. **fix-detail-pages.js**: Bulk fixes icon visibility across detail pages

These scripts follow pattern:
- Read HTML files
- Use regex to find and replace text/attributes
- Write updated HTML back
- Console log success messages
- Self-delete after successful deployment

## Important Implementation Details

### Navigation Links
- Home page audience cards: Use relative paths (`/hr-managers.html`)
- Language versions: Include language prefix (`/sr/hr-managers.html`)
- Footer links: Always include language prefix in language versions
- Language switcher: Points to equivalent page in other language

### Form Handling
Contact form currently uses:
- Client-side validation
- Placeholder gamification code (XP awards)
- `event.preventDefault()` to prevent actual submission
- Success message display on submit

**Note**: Form does not currently send data to backend

### Responsive Design
All pages use Tailwind's responsive utilities:
- Mobile-first approach
- Grid layouts: `md:grid-cols-2`, `md:grid-cols-3`, `md:grid-cols-4`
- Text sizes: `text-xl lg:text-2xl`, etc.
- Padding/margins: `py-8 lg:py-12`, etc.

### SEO Considerations
- Each page has unique `<title>` tag
- HTML lang attribute set correctly per language
- Semantic HTML structure (header, nav, section, footer)
- Alt text on images
- No meta description tags currently (could be added)

## Future Enhancements (Not Implemented)

Potential improvements to consider:
- Add meta descriptions for SEO
- Implement actual form submission (backend API or email service)
- Add animation/scroll effects
- Implement dark mode toggle
- Add testimonials section
- Add FAQ section
- Add blog integration
- Add analytics tracking
- Optimize images (currently PNGs, could use WebP)
- Add structured data for rich snippets

## Troubleshooting Guide

### Page Shows English Text on Language Versions
1. Clear browser cache
2. Hard refresh (Cmd+Shift+R or Ctrl+Shift+R)
3. Check if translation script ran successfully
4. Verify file was deployed to server
5. Check server file directly via SSH

### Icons Not Visible
1. Inspect element to check classes
2. Should have `bg-inspire-{color}/10` background
3. Should have `text-inspire-{color}` for SVG
4. Not `bg-white text-white`

### Footer Looks Wrong
1. Should be text-based logo (not image)
2. Should have 4-column grid
3. Check if correct footer code was deployed
4. Compare with working page (e.g., hr-managers.html)

### Detail Pages Don't Link Properly
1. Check home page audience cards use `<a href="...">` not `<div>`
2. Verify href paths include language prefix for language versions
3. Test each card click in browser

## File Changelog

### 2026-01-05
**Created**:
- hr-managers.html (EN, SR, HR, BA)
- business-owners.html (EN, SR, HR, BA)
- managers.html (EN, SR, HR, BA)
- CONTEXT.md (this file)

**Modified**:
- index.html (EN, SR, HR, BA) - Made audience cards clickable, translated stats/CTA
- contact.html (EN, SR, HR, BA) - Updated footer, fixed icons, completed translations

**Scripts Created & Deleted**:
- translate-detail-pages.js
- translate-remaining.js
- fix-contact-pages.js
- fix-detail-pages.js

## Contact Information

**Live Site**: https://inspirenow.us
**Server**: 35.238.230.205
**SSH**: `ssh gcloud` or `ssh bubanallc@35.238.230.205`
**Deploy Directory**: `/var/www/inspirenow.us/landing/`

## Notes for Future Sessions

1. **Always check icon visibility**: New cards should use `bg-{color}/10` pattern
2. **Always update all language versions**: Don't forget SR, HR, BA
3. **Text-based footer is standard**: No image logos in footers
4. **Deploy script handles permissions**: No need to manually set
5. **Browser cache is persistent**: Always test with hard refresh after deploy
6. **Translation scripts are temporary**: Create, run, delete pattern
7. **Keep this context file updated**: Document major changes here

## Version History

- **v1.0** (Jan 4, 2026): Initial landing page with home page only
- **v2.0** (Jan 5, 2026): Added detail pages, complete translations, fixed visibility issues
