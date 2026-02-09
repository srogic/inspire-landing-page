#!/bin/bash

# INSPIRE Landing Page Deployment Script
# This script deploys the static landing page to inspirenow.us

set -e  # Exit on any error

echo "======================================"
echo "INSPIRE Landing Page Deployment"
echo "======================================"
echo ""

# Configuration
SERVER="gcloud"
SERVER_IP="35.238.230.205"
SERVER_USER="bubanallc"
REMOTE_DIR="/var/www/inspirenow.us/landing"
LOCAL_DIR="$(pwd)"

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Step 1: Create tarball
echo -e "${YELLOW}Step 1: Creating deployment package...${NC}"
tar -czf landing-site.tar.gz \
    --exclude='*.tar.gz' \
    --exclude='.git' \
    --exclude='node_modules' \
    --exclude='deploy.sh' \
    --exclude='README.md' \
    --exclude='nginx-landing.conf' \
    * 2>/dev/null || true

if [ -f "landing-site.tar.gz" ]; then
    echo -e "${GREEN}✓ Package created successfully${NC}"
else
    echo -e "${RED}✗ Failed to create package${NC}"
    exit 1
fi

# Step 2: Upload to server
echo ""
echo -e "${YELLOW}Step 2: Uploading to server...${NC}"
scp landing-site.tar.gz $SERVER:/tmp/
echo -e "${GREEN}✓ Files uploaded${NC}"

# Step 3: Deploy on server
echo ""
echo -e "${YELLOW}Step 3: Deploying on server...${NC}"
ssh $SERVER << 'ENDSSH'
    set -e

    echo "Creating directory structure..."
    sudo mkdir -p /var/www/inspirenow.us/landing/{css,js,images,sr,hr,ba}

    echo "Extracting files..."
    cd /var/www/inspirenow.us/landing
    sudo tar -xzf /tmp/landing-site.tar.gz

    echo "Setting permissions..."
    sudo chown -R www-data:www-data /var/www/inspirenow.us/landing
    sudo find /var/www/inspirenow.us/landing -type d -exec chmod 755 {} \;
    sudo find /var/www/inspirenow.us/landing -type f -exec chmod 644 {} \;

    echo "Cleaning up..."
    rm /tmp/landing-site.tar.gz

    echo "✓ Deployment complete"
ENDSSH

echo -e "${GREEN}✓ Server deployment complete${NC}"

# Step 4: Upload Nginx configuration
echo ""
echo -e "${YELLOW}Step 4: Uploading Nginx configuration...${NC}"
scp nginx-landing.conf $SERVER:/tmp/
echo -e "${GREEN}✓ Nginx config uploaded${NC}"

# Step 5: Instructions for Nginx
echo ""
echo -e "${YELLOW}======================================"
echo "MANUAL STEPS REQUIRED:"
echo "======================================${NC}"
echo ""
echo "SSH into the server and run the following commands:"
echo ""
echo "  ssh $SERVER"
echo ""
echo "1. Backup existing Nginx configuration:"
echo "  sudo cp /etc/nginx/sites-available/inspirenow.us /etc/nginx/sites-available/inspirenow.us.backup"
echo ""
echo "2. Update Nginx configuration:"
echo "  sudo cp /tmp/nginx-landing.conf /etc/nginx/sites-available/inspirenow.us"
echo ""
echo "3. Test Nginx configuration:"
echo "  sudo nginx -t"
echo ""
echo "4. If test passes, reload Nginx:"
echo "  sudo systemctl reload nginx"
echo ""
echo "5. Verify the site is working:"
echo "  curl https://inspirenow.us"
echo "  curl https://inspirenow.us/sr"
echo "  curl https://inspirenow.us/hr"
echo "  curl https://inspirenow.us/ba"
echo ""
echo -e "${GREEN}======================================"
echo "Deployment package uploaded successfully!"
echo "======================================${NC}"
echo ""
echo "Visit your site at:"
echo "  - English: https://inspirenow.us"
echo "  - Serbian: https://inspirenow.us/sr"
echo "  - Croatian: https://inspirenow.us/hr"
echo "  - Bosnian: https://inspirenow.us/ba"
echo ""

# Cleanup
rm landing-site.tar.gz
echo "Local cleanup complete."
