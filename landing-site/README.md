# INSPIRE Landing Page

Multi-language static landing page for INSPIRE - Happiness at Work

## Overview

This is a static website with support for 4 languages:
- **English** (default): `inspirenow.us/`
- **Serbian**: `inspirenow.us/sr`
- **Croatian**: `inspirenow.us/hr`
- **Bosnian**: `inspirenow.us/ba`

## Project Structure

```
landing-site/
├── index.html              # Main English home page
├── contact.html            # English contact page
├── hr-managers.html        # English HR Managers detail page
├── business-owners.html    # English Business Owners detail page
├── managers.html           # English Managers detail page
├── images/                 # Image assets
├── sr/                     # Serbian versions
│   ├── index.html
│   ├── contact.html
│   ├── hr-managers.html
│   ├── business-owners.html
│   └── managers.html
├── hr/                     # Croatian versions
│   ├── index.html
│   ├── contact.html
│   ├── hr-managers.html
│   ├── business-owners.html
│   └── managers.html
├── ba/                     # Bosnian versions
│   ├── index.html
│   ├── contact.html
│   ├── hr-managers.html
│   ├── business-owners.html
│   └── managers.html
├── nginx-landing.conf      # Nginx configuration
├── deploy.sh               # Deployment script
├── README.md               # This file
└── CONTEXT.md              # Detailed change log and development notes
```

## Features

- ✅ Fully responsive design with Tailwind CSS
- ✅ Multi-language support (EN, SR, HR, BA)
- ✅ Clean, modern design with brand colors
- ✅ Language switcher in header
- ✅ SEO-friendly structure
- ✅ Fast loading (static HTML with CDN CSS)
- ✅ Multiple page types (home, contact, detail pages)
- ✅ Clickable audience cards linking to detail pages
- ✅ Contact form with validation
- ✅ Consistent text-based footer across all pages

## Page Types

### Home Page (index.html)
1. **Header**
   - INSPIRE logo image
   - Navigation (Home, Services, Contact)
   - Language switcher dropdown

2. **Hero Section**
   - Main value proposition
   - CTA button to contact page

3. **Services Section**
   - Three service cards:
     - Selection & Recruitment
     - Working with Teams
     - Communication

4. **Target Audience Banner**
   - Statement about who INSPIRE serves

5. **Audiences Section**
   - Three clickable cards:
     - HR Managers (teal theme) → links to detail page
     - Business Owners (purple theme) → links to detail page
     - Managers (dark blue theme) → links to detail page

6. **Stats Section**
   - "Why INSPIRE Works"
   - Three statistics with circular displays:
     - 25% Higher Profitability
     - 50% Turnover Reduction
     - 100% Better Decisions

7. **CTA Section**
   - "Ready to Transform Your Workplace?"
   - Get Started button

8. **Footer**
   - Text-based "INSPIRE" logo with tagline
   - Four columns: Branding, Quick Links, Programs, Languages
   - Copyright notice

### Detail Pages (hr-managers.html, business-owners.html, managers.html)
1. **Hero Section**
   - Colored background (teal/purple/dark blue)
   - Page badge and title
   - Description
   - Two CTA buttons (Get Started, Back to Home)

2. **Benefits Section**
   - Four benefit cards with colored icons
   - Each card has icon, title, and description

3. **Stats Section**
   - "Why is INSPIRE essential?"
   - Three circular statistics relevant to audience

4. **CTA Section**
   - Encouragement to take action
   - Get Started button

5. **Footer**
   - Same text-based footer as home page

### Contact Page (contact.html)
1. **Hero Section**
   - Teal background
   - "Get in Touch" badge
   - Contact Us heading

2. **Contact Form**
   - Fields: Name, Email, Company, Phone, Interest dropdown, Message
   - Submit button
   - Confirmation text

3. **Info Cards Section**
   - Three cards with colored icons:
     - Email Us (teal)
     - Response Time (purple)
     - Global Reach (coral)

4. **CTA Section**
   - Links to detail pages for self-exploration

5. **Footer**
   - Same text-based footer as other pages

## Development

### Local Testing

Simply open any HTML file in a web browser:
- `index.html` - English home page
- `sr/index.html` - Serbian home page
- `contact.html` - English contact page
- `hr-managers.html` - English HR Managers detail page
- etc.

### Editing Translations

Translations are embedded directly in each HTML file. Each language has its own set of HTML files:
- English: Root directory (`/`)
- Serbian: `sr/` directory
- Croatian: `hr/` directory
- Bosnian: `ba/` directory

To modify translations:
1. Edit the HTML file for the specific language
2. Update the text content
3. Ensure consistency across all pages in that language
4. Deploy changes

**Note**: For bulk translation updates, create a temporary Node.js script to automate the process (see CONTEXT.md for examples).

### Editing Styles

This project uses Tailwind CSS loaded via CDN. Styles are applied using utility classes directly in HTML:
- No separate CSS files
- All styling done with Tailwind classes
- Custom colors defined in tailwind.config within each HTML file
- Responsive design using Tailwind's responsive prefixes (sm:, md:, lg:)

## Deployment

### Automatic Deployment

Use the provided deployment script:

```bash
chmod +x deploy.sh
./deploy.sh
```

This will:
1. Create a deployment package
2. Upload files to the server
3. Extract and set permissions
4. Upload Nginx configuration
5. Provide manual steps for Nginx reload

### Manual Deployment

If you prefer to deploy manually:

```bash
# 1. Create archive
tar -czf landing-site.tar.gz css/ js/ images/ sr/ hr/ ba/ index.html

# 2. Upload to server
scp landing-site.tar.gz gcloud:/tmp/

# 3. SSH into server
ssh gcloud

# 4. Extract files
sudo mkdir -p /var/www/inspirenow.us/landing
cd /var/www/inspirenow.us/landing
sudo tar -xzf /tmp/landing-site.tar.gz

# 5. Set permissions
sudo chown -R www-data:www-data /var/www/inspirenow.us/landing
sudo find /var/www/inspirenow.us/landing -type d -exec chmod 755 {} \;
sudo find /var/www/inspirenow.us/landing -type f -exec chmod 644 {} \;
```

### Nginx Configuration

After uploading files, update Nginx:

```bash
# Backup existing config
sudo cp /etc/nginx/sites-available/inspirenow.us /etc/nginx/sites-available/inspirenow.us.backup

# Copy new config
sudo cp /tmp/nginx-landing.conf /etc/nginx/sites-available/inspirenow.us

# Test configuration
sudo nginx -t

# Reload Nginx
sudo systemctl reload nginx
```

## Server Information

- **Server IP**: 35.238.230.205
- **SSH Alias**: `gcloud` or `bubanallc@35.238.230.205`
- **Web Directory**: `/var/www/inspirenow.us/landing`
- **Nginx Config**: `/etc/nginx/sites-available/inspirenow.us`

## URLs

After deployment, the site will be available at:

- **English**: https://inspirenow.us
- **Serbian**: https://inspirenow.us/sr
- **Croatian**: https://inspirenow.us/hr
- **Bosnian**: https://inspirenow.us/ba

## Important Notes

1. **Existing Applications Preserved**: The deployment preserves the existing `/conduct` application that's already running on the server

2. **WordPress Removed**: This configuration replaces WordPress at the root domain with the static landing page

3. **SSL/HTTPS**: If SSL is already configured via Certbot, it will continue to work. The Nginx config supports HTTPS.

4. **Language Detection**: The JavaScript automatically detects the current language based on the URL path and applies the appropriate translations.

5. **No Database Required**: This is a pure static site - no backend, no database, just HTML/CSS/JS.

## Troubleshooting

### Landing page not showing
```bash
# Check if files exist
ls -la /var/www/inspirenow.us/landing/

# Check Nginx error logs
sudo tail -f /var/log/nginx/error.log
```

### Language versions not working
```bash
# Check if language directories exist
ls -la /var/www/inspirenow.us/landing/sr/
ls -la /var/www/inspirenow.us/landing/hr/
ls -la /var/www/inspirenow.us/landing/ba/

# Test Nginx configuration
sudo nginx -t
```

### 404 errors
```bash
# Verify Nginx configuration is loaded
sudo nginx -t

# Check file permissions
sudo ls -la /var/www/inspirenow.us/landing/
```

## Updates

To update the site after making changes:

1. Edit the local files
2. Run `./deploy.sh` again
3. Files will be overwritten on the server
4. Nginx will continue serving the updated files

No need to restart Nginx for content changes, only for config changes.

**For detailed change history and development patterns, see CONTEXT.md**

## Support

For questions or issues:
- Check the Nginx error logs: `sudo tail -f /var/log/nginx/error.log`
- Verify file permissions are correct
- Ensure all paths in nginx config match the actual file structure

## License

© INSPIRE - Happiness at Work
