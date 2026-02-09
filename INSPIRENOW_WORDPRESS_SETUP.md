# ✅ WordPress Setup Complete for inspirenow.us

## 🎉 Installation Summary

WordPress has been successfully installed on your Google Cloud server!

**Server IP:** 35.238.230.205
**Domain:** inspirenow.us
**WordPress Directory:** /var/www/inspirenow.us/html

---

## ✅ What's Been Completed

### 1. Server Software Installed
- ✅ **Nginx** 1.22.1 (Web Server)
- ✅ **PHP** 8.2.29 with PHP-FPM
- ✅ **MariaDB** 10.11.14 (MySQL Database)
- ✅ **WordPress** Latest Version

### 2. Database Configuration
```
Database Name: inspirenow_db
Database User: inspirenow_user
Database Password: Inspire2026!SecurePass
Database Host: localhost
```

### 3. WordPress Files
- Location: `/var/www/inspirenow.us/html`
- Owner: www-data:www-data
- Permissions: 755 (directories), 644 (files)
- wp-config.php: ✅ Configured with database credentials
- Security Keys: ✅ Generated and added

### 4. Nginx Configuration
- Virtual Host: `/etc/nginx/sites-available/inspirenow.us`
- Enabled: ✅ Yes
- PHP Processing: ✅ PHP 8.2-FPM
- Permalinks: ✅ WordPress-friendly URLs configured
- Caching: ✅ Static assets cached for 1 year

---

## ⚠️ NEXT STEPS (REQUIRED)

### Step 1: Update DNS Records

You need to point **inspirenow.us** to your server:

**Go to your domain registrar (GoDaddy, Namecheap, etc.) and add:**

```
A Record:
Type: A
Name: @ (or leave blank for root domain)
Value: 35.238.230.205
TTL: 3600

WWW Record:
Type: A
Name: www
Value: 35.238.230.205
TTL: 3600
```

**Wait 1-24 hours for DNS propagation** (usually takes 5-30 minutes)

---

### Step 2: Verify DNS is Updated

Check if your domain is pointing to the server:

```bash
# From your terminal:
dig inspirenow.us +short

# Should return:
35.238.230.205
```

Or visit: https://www.whatsmydns.net/#A/inspirenow.us

---

### Step 3: Install SSL Certificate (After DNS Updates)

Once DNS is pointing to the server, run this command:

```bash
ssh gcloud "sudo certbot --nginx -d inspirenow.us -d www.inspirenow.us --non-interactive --agree-tos --email office@inspirenow.us --redirect"
```

This will:
- ✅ Install SSL certificate from Let's Encrypt
- ✅ Enable HTTPS
- ✅ Redirect HTTP → HTTPS automatically
- ✅ Auto-renew certificate every 90 days

---

### Step 4: Complete WordPress Installation

After DNS is updated, visit:
```
http://inspirenow.us
```

You'll see the WordPress installation wizard:

1. **Choose Language**
2. **Enter Site Information:**
   - Site Title: Your site name
   - Username: Your admin username (don't use 'admin')
   - Password: Strong password
   - Email: your@email.com
3. **Click "Install WordPress"**
4. **Login** and start building your site!

---

## 📊 Server Access Information

### SSH Connection
```bash
ssh gcloud
# or
ssh bubanallc@35.238.230.205
```

### WordPress Files Location
```bash
cd /var/www/inspirenow.us/html
```

### Nginx Configuration
```bash
sudo nano /etc/nginx/sites-available/inspirenow.us
sudo nginx -t  # Test configuration
sudo systemctl reload nginx  # Reload after changes
```

### PHP-FPM Service
```bash
sudo systemctl status php8.2-fpm
sudo systemctl restart php8.2-fpm
```

### MariaDB Database
```bash
sudo mysql
# or with password:
mysql -u inspirenow_user -p inspirenow_db
```

### View Nginx Logs
```bash
# Access logs
sudo tail -f /var/log/nginx/inspirenow.us-access.log

# Error logs
sudo tail -f /var/log/nginx/inspirenow.us-error.log
```

---

## 🔐 Important Credentials

**SAVE THESE SECURELY!**

### Database Credentials
```
Database: inspirenow_db
User: inspirenow_user
Password: Inspire2026!SecurePass
Host: localhost
```

### WordPress Admin (You'll set this during installation)
```
URL: https://inspirenow.us/wp-admin
Username: (you choose during setup)
Password: (you choose during setup)
```

---

## 🚀 After DNS Update - Quick Commands

### 1. Install SSL Certificate
```bash
ssh gcloud "sudo certbot --nginx -d inspirenow.us -d www.inspirenow.us --non-interactive --agree-tos --email office@inspirenow.us --redirect"
```

### 2. Verify Site is Live
```bash
curl -I https://inspirenow.us
# Should return: HTTP/2 200
```

### 3. Check WordPress Installation
Visit: `https://inspirenow.us`

---

## 📝 WordPress Configuration

### wp-config.php Location
```
/var/www/inspirenow.us/html/wp-config.php
```

### Database Settings (Already Configured)
```php
define( 'DB_NAME', 'inspirenow_db' );
define( 'DB_USER', 'inspirenow_user' );
define( 'DB_PASSWORD', 'Inspire2026!SecurePass' );
define( 'DB_HOST', 'localhost' );
```

---

## 🔧 Useful Commands

### Restart Services
```bash
# Restart Nginx
sudo systemctl restart nginx

# Restart PHP-FPM
sudo systemctl restart php8.2-fpm

# Restart MariaDB
sudo systemctl restart mariadb
```

### Update WordPress
```bash
cd /var/www/inspirenow.us/html
sudo -u www-data wp core update  # If WP-CLI is installed
# Or update through WordPress admin panel
```

### Backup WordPress
```bash
# Backup files
tar -czf inspirenow-backup-$(date +%Y%m%d).tar.gz /var/www/inspirenow.us/html

# Backup database
mysqldump -u inspirenow_user -p inspirenow_db > inspirenow-db-backup-$(date +%Y%m%d).sql
```

### Fix Permissions (if needed)
```bash
sudo chown -R www-data:www-data /var/www/inspirenow.us/html
sudo find /var/www/inspirenow.us/html -type d -exec chmod 755 {} \;
sudo find /var/www/inspirenow.us/html -type f -exec chmod 644 {} \;
```

---

## 🌐 What Happens Next

### Timeline:

**Now → 24 hours:**
- Update DNS records at your registrar
- Wait for DNS propagation

**After DNS updates:**
1. Run SSL certificate command
2. Visit https://inspirenow.us
3. Complete WordPress installation wizard
4. Start building your site!

---

## ✅ Installation Checklist

- [x] Nginx installed and configured
- [x] PHP 8.2 installed with required extensions
- [x] MariaDB installed and secured
- [x] WordPress downloaded and extracted
- [x] Database created with user and permissions
- [x] wp-config.php configured with database credentials
- [x] Security keys generated and added
- [x] File permissions set correctly
- [x] Nginx virtual host configured
- [x] Site enabled in Nginx
- [ ] **DNS updated to point to server** ← YOU DO THIS
- [ ] **SSL certificate installed** ← RUN AFTER DNS UPDATES
- [ ] **WordPress installation completed** ← AFTER SSL

---

## 🆘 Troubleshooting

### Site not loading?
1. Check DNS: `dig inspirenow.us +short`
2. Check Nginx: `sudo nginx -t`
3. Check logs: `sudo tail -f /var/log/nginx/inspirenow.us-error.log`

### Database connection error?
1. Check credentials in `/var/www/inspirenow.us/html/wp-config.php`
2. Test database: `mysql -u inspirenow_user -p inspirenow_db`

### Permission denied errors?
```bash
sudo chown -R www-data:www-data /var/www/inspirenow.us/html
```

### PHP not working?
```bash
sudo systemctl status php8.2-fpm
sudo systemctl restart php8.2-fpm
```

---

## 📞 Support

If you need help:
1. Check error logs: `/var/log/nginx/inspirenow.us-error.log`
2. Check PHP logs: `/var/log/php8.2-fpm.log`
3. SSH into server: `ssh gcloud`

---

## 🎯 Summary

**Server is ready!** ✅
**WordPress is installed!** ✅
**All you need to do:**

1. **Update DNS** records to point to `35.238.230.205`
2. **Wait** for DNS to propagate (5-30 minutes)
3. **Run SSL** command provided above
4. **Visit** https://inspirenow.us and complete WordPress setup
5. **Start building** your website!

---

**Created:** 2026-01-04
**Server:** 35.238.230.205 (Google Cloud)
**WordPress Version:** Latest
**PHP Version:** 8.2.29
**Database:** MariaDB 10.11.14
**Web Server:** Nginx 1.22.1
